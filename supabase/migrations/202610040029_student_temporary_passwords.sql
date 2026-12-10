-- Student passwords are derived from the normalized surname and birth year.
create extension if not exists pgcrypto with schema extensions;

create function public.student_initial_password(target_last_name text, target_date_of_birth date)
returns text
language sql
immutable
strict
set search_path = ''
as $$
  select case
    when length(letters) = 0 then null
    when target_date_of_birth is null then null
    else upper(left(letters, 1)) || lower(substr(letters, 2, 3)) || extract(year from target_date_of_birth)::integer::text
  end
  from (select regexp_replace(coalesce(target_last_name, ''), '[^A-Za-z]', '', 'g') as letters) as normalized
$$;
revoke all on function public.student_initial_password(text, date) from public, anon, authenticated;

create function public.reset_student_temporary_password(target_student_id uuid)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  student_index text;
  login_email text;
  temporary_password text;
begin
  select upper(trim(sd.index_number)),
    public.student_initial_password(sd.last_name, sd.date_of_birth)
  into student_index, temporary_password
  from public.profiles p
  join public.student_details sd on sd.profile_id = p.id
  where p.id = target_student_id and p.role::text = 'student'
  for update of p, sd;

  if temporary_password is null then
    raise exception 'Student % needs a surname and date of birth before their password can be reset.', target_student_id;
  end if;
  if student_index is null or student_index !~ '^[A-Z0-9]{12}$' then
    raise exception 'Student % needs a valid 12-character CassRefID before their password can be reset.', target_student_id;
  end if;
  if exists (
    select 1 from public.student_details sd
    join public.profiles p on p.id = sd.profile_id
    where p.role::text = 'student' and p.id <> target_student_id
      and upper(trim(sd.index_number)) = student_index
  ) then
    raise exception 'CassRefID % is used by more than one student.', student_index;
  end if;

  login_email := 'refid-' || lower(student_index) || '@students.afastech.invalid';
  if exists (select 1 from auth.users where lower(email) = login_email and id <> target_student_id) then
    raise exception 'The login alias for CassRefID % belongs to another account.', student_index;
  end if;
  if not exists (select 1 from auth.identities where user_id = target_student_id and provider = 'email')
    or exists (select 1 from auth.identities where user_id = target_student_id and provider <> 'email') then
    raise exception 'Student % needs a password-based email identity before resetting.', target_student_id;
  end if;

  update public.profiles set must_change_password = true where id = target_student_id;
  update auth.users
  set email = login_email,
      email_confirmed_at = coalesce(email_confirmed_at, now()),
      encrypted_password = extensions.crypt(temporary_password, extensions.gen_salt('bf')),
      updated_at = now()
  where id = target_student_id;
  update auth.identities
  set identity_data = jsonb_set(identity_data, '{email}', to_jsonb(login_email), true),
      updated_at = now()
  where user_id = target_student_id and provider = 'email';
  delete from auth.sessions where user_id = target_student_id;
end;
$$;

revoke all on function public.reset_student_temporary_password(uuid) from public, anon, authenticated;

create function public.admin_reset_student_password(target_student_id uuid)
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  if (select public.current_portal_role())::text is distinct from 'admin' then
    raise exception using errcode = '42501', message = 'Administrator access required.';
  end if;
  perform public.reset_student_temporary_password(target_student_id);
end;
$$;
revoke all on function public.admin_reset_student_password(uuid) from public, anon;
grant execute on function public.admin_reset_student_password(uuid) to authenticated;

create function public.guard_password_change_flag()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if current_user = 'authenticated' and new.must_change_password is distinct from old.must_change_password then
    raise exception using errcode = '42501', message = 'Password change status cannot be edited directly.';
  end if;
  return new;
end;
$$;
create trigger guard_password_change_flag
before update of must_change_password on public.profiles
for each row execute function public.guard_password_change_flag();

create or replace function public.complete_forced_password_change()
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  if exists (
    select 1 from public.profiles p
    join public.student_details sd on sd.profile_id = p.id
    join auth.users u on u.id = p.id
    where p.id = (select auth.uid()) and p.role::text = 'student'
      and p.must_change_password
      and public.student_initial_password(sd.last_name, sd.date_of_birth) is not null
      and u.encrypted_password = extensions.crypt(
        public.student_initial_password(sd.last_name, sd.date_of_birth),
        u.encrypted_password
      )
  ) then
    raise exception 'Choose a password different from your temporary password.';
  end if;
  update public.profiles set must_change_password = false where id = (select auth.uid());
  delete from public.staff_initial_passwords where profile_id = (select auth.uid());
end;
$$;

-- Block PostgREST data and RPC access while a student must change their password.
create function public.enforce_student_password_change()
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  request_path text := current_setting('request.path', true);
  request_method text := current_setting('request.method', true);
begin
  if exists (
    select 1 from public.profiles
    where id = (select auth.uid()) and role::text = 'student' and must_change_password
  ) and not (
    (request_method = 'GET' and request_path = '/profiles')
    or (request_method = 'POST' and request_path in
      ('/rpc/my_must_change_password', '/rpc/complete_forced_password_change'))
  ) then
    raise exception using errcode = '42501', message = 'Change your temporary password before accessing the portal.';
  end if;
end;
$$;

do $$
declare
  previous_hook text;
  student record;
begin
  select split_part(setting, '=', 2) into previous_hook
  from pg_catalog.pg_db_role_setting s
  join pg_catalog.pg_roles r on r.oid = s.setrole
  cross join lateral unnest(s.setconfig) setting
  where r.rolname = 'authenticator' and setting like 'pgrst.db_pre_request=%'
  limit 1;
  if previous_hook is not null and previous_hook <> 'public.enforce_student_password_change' then
    raise exception 'An existing PostgREST pre-request hook (%) must be integrated before applying this migration.', previous_hook;
  end if;

  for student in
    select p.id
    from public.profiles p
    join public.student_details sd on sd.profile_id = p.id
    where p.role::text = 'student'
      and public.student_initial_password(sd.last_name, sd.date_of_birth) is not null
    order by p.id
  loop
    perform public.reset_student_temporary_password(student.id);
  end loop;
end;
$$;

alter role authenticator set pgrst.db_pre_request = 'public.enforce_student_password_change';
notify pgrst, 'reload config';
