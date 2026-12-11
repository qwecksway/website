-- Classes carry the student year they belong to.
alter table public.academic_classes
  add column if not exists year_level smallint check (year_level between 1 and 3);

update public.academic_classes as c
set year_level = case
  when c.name ~* '(^|\D)3(\D|$)' then 3
  when c.name ~* '(^|\D)2(\D|$)' then 2
  when c.name ~* '(^|\D)1(\D|$)' then 1
end
where c.year_level is null;

update public.academic_classes as c
set year_level = matched.year_level
from (
  select e.class_id, min(case
    when sd.form_class ~* '(^|\D)3(\D|$)' then 3
    when sd.form_class ~* '(^|\D)2(\D|$)' then 2
    when sd.form_class ~* '(^|\D)1(\D|$)' then 1
  end)::smallint as year_level
  from public.academic_enrolments as e
  join public.student_details as sd on sd.profile_id = e.student_id
  group by e.class_id
) as matched
where c.id = matched.class_id and c.year_level is null and matched.year_level is not null;

create or replace function public.admin_list_class_years()
returns table (class_id uuid, year_level smallint)
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  if (select public.current_portal_role())::text is distinct from 'admin' then
    raise exception using errcode = '42501', message = 'Administrator access required.';
  end if;
  return query select c.id, c.year_level from public.academic_classes as c order by c.name;
end;
$$;
revoke all on function public.admin_list_class_years() from public, anon;
grant execute on function public.admin_list_class_years() to authenticated;

create or replace function public.admin_save_academic_class(
  target_name text,
  target_programme_id uuid,
  target_year_level smallint
)
returns uuid
language plpgsql
security definer
set search_path = ''
as $$
declare
  saved_id uuid;
  normalized_name text := trim(target_name);
begin
  if (select public.current_portal_role())::text is distinct from 'admin' then
    raise exception using errcode = '42501', message = 'Administrator access required.';
  end if;
  if normalized_name is null or length(normalized_name) not between 1 and 80
    or target_year_level not between 1 and 3
    or not exists (select 1 from public.academic_programmes where id = target_programme_id)
  then
    raise exception using errcode = '22023', message = 'Provide a valid class, programme, and student year.';
  end if;
  insert into public.academic_classes (name, programme_id, year_level)
  values (normalized_name, target_programme_id, target_year_level)
  on conflict (programme_id, name_key) do update
    set name = excluded.name,
        year_level = excluded.year_level
  returning id into saved_id;
  return saved_id;
end;
$$;
revoke all on function public.admin_save_academic_class(text, uuid, smallint) from public, anon;
grant execute on function public.admin_save_academic_class(text, uuid, smallint) to authenticated;

create or replace function public.admin_assign_student_class(
  target_student_id uuid,
  target_class_id uuid,
  target_year_id uuid
)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  student_programme text;
  student_year smallint;
  class_year smallint;
  year_is_current boolean;
begin
  if (select public.current_portal_role())::text is distinct from 'admin' then
    raise exception using errcode = '42501', message = 'Administrator access required.';
  end if;
  select case
    when sd.form_class ~* '(^|\D)3(\D|$)' then 3
    when sd.form_class ~* '(^|\D)2(\D|$)' then 2
    when sd.form_class ~* '(^|\D)1(\D|$)' then 1
  end::smallint
  into student_year
  from public.profiles as p
  left join public.student_details as sd on sd.profile_id = p.id
  where p.id = target_student_id and p.role::text = 'student';
  if not found or student_year is null then
    raise exception using errcode = '22023', message = 'Set the student year before assigning a class.';
  end if;
  select p.name, c.year_level into student_programme, class_year
  from public.academic_classes as c
  join public.academic_programmes as p on p.id = c.programme_id
  where c.id = target_class_id;
  if not found or class_year is null or not exists (select 1 from public.academic_years where id = target_year_id) then
    raise exception using errcode = '22023', message = 'Select a valid class with a year and academic year.';
  end if;
  if class_year <> student_year then
    raise exception using errcode = '22023', message = 'The selected class must match the student year.';
  end if;
  select y.is_current into year_is_current from public.academic_years as y where y.id = target_year_id;
  insert into public.academic_enrolments (student_id, class_id, academic_year_id)
  values (target_student_id, target_class_id, target_year_id)
  on conflict (student_id, academic_year_id) do update set class_id = excluded.class_id;
  if year_is_current then
    update public.student_details
    set programme = student_programme, updated_at = now()
    where profile_id = target_student_id;
  end if;
end;
$$;

-- Programme fee charges can now be limited to a student year.
alter table public.fee_charges add column if not exists scope_year text;

create or replace function public.fee_charge_targets(
  scope_type text,
  scope_value text,
  target_student_id uuid,
  target_year text default null
)
returns table (student_id uuid)
language sql
stable
security definer
set search_path = ''
as $$
  select p.id
  from public.profiles as p
  left join public.student_details as sd on sd.profile_id = p.id
  where p.role::text = 'student'
    and case scope_type
      when 'all' then true
      when 'year' then lower(trim(coalesce(sd.form_class, ''))) = lower(trim(coalesce(scope_value, '')))
      when 'programme' then lower(trim(coalesce(sd.programme, ''))) = lower(trim(coalesce(scope_value, '')))
        and lower(trim(coalesce(sd.form_class, ''))) = lower(trim(coalesce(target_year, '')))
      when 'student' then p.id = target_student_id
      else false
    end
$$;
revoke all on function public.fee_charge_targets(text, text, uuid, text) from public, anon, authenticated;

create or replace function public.preview_fee_charge(
  scope_type text,
  scope_value text,
  target_student_id uuid,
  target_year text default null
)
returns integer
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  perform public.require_admin_for_fees();
  return (select count(*) from public.fee_charge_targets(scope_type, scope_value, target_student_id, target_year))::integer;
end;
$$;
revoke all on function public.preview_fee_charge(text, text, uuid, text) from public, anon;
grant execute on function public.preview_fee_charge(text, text, uuid, text) to authenticated;

create or replace function public.apply_fee_charge(
  charge_description text,
  charge_amount numeric,
  scope_type text,
  scope_value text,
  target_student_id uuid,
  target_year text default null
)
returns integer
language plpgsql
security definer
set search_path = ''
as $$
declare
  caller_id uuid := (select auth.uid());
  new_id uuid;
  affected integer;
  sid uuid;
  clean_description text := left(trim(coalesce(charge_description, '')), 200);
begin
  perform public.require_admin_for_fees();
  if clean_description = '' then
    raise exception using errcode = '22023', message = 'Enter a description for the charge.';
  end if;
  if charge_amount is null or charge_amount = 0 or abs(charge_amount) > 100000000 then
    raise exception using errcode = '22023', message = 'Enter a valid, non-zero amount.';
  end if;
  if scope_type not in ('all', 'year', 'programme', 'student') then
    raise exception using errcode = '22023', message = 'Choose who the charge applies to.';
  end if;
  if scope_type in ('year', 'programme') and nullif(trim(coalesce(scope_value, '')), '') is null then
    raise exception using errcode = '22023', message = 'Choose a year or programme.';
  end if;
  if scope_type = 'programme' and nullif(trim(coalesce(target_year, '')), '') is null then
    raise exception using errcode = '22023', message = 'Choose the student year for this programme.';
  end if;
  if scope_type = 'student' and target_student_id is null then
    raise exception using errcode = '22023', message = 'Choose a student.';
  end if;
  insert into public.fee_charges (description, amount, scope_type, scope_value, scope_year, created_by)
  values (clean_description, round(charge_amount, 2), scope_type,
    case scope_type when 'student' then coalesce(target_student_id::text, '') else coalesce(trim(scope_value), '') end,
    case when scope_type = 'programme' then trim(target_year) else null end, caller_id)
  returning id into new_id;
  insert into public.student_fee_statements (student_id, updated_by)
  select t.student_id, caller_id from public.fee_charge_targets(scope_type, scope_value, target_student_id, target_year) as t
  on conflict (student_id) do nothing;
  insert into public.student_fee_items (charge_id, student_id, description, amount)
  select new_id, t.student_id, clean_description, round(charge_amount, 2)
  from public.fee_charge_targets(scope_type, scope_value, target_student_id, target_year) as t;
  get diagnostics affected = row_count;
  if affected = 0 then
    raise exception using errcode = 'P0002', message = 'No students matched, so nothing was charged.';
  end if;
  update public.fee_charges set student_count = affected where id = new_id;
  for sid in select i.student_id from public.student_fee_items as i where i.charge_id = new_id loop
    perform public.refresh_fee_summary(sid, caller_id);
  end loop;
  return affected;
end;
$$;
revoke all on function public.apply_fee_charge(text, numeric, text, text, uuid, text) from public, anon;
grant execute on function public.apply_fee_charge(text, numeric, text, text, uuid, text) to authenticated;

create or replace function public.list_fee_charges()
returns jsonb
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  perform public.require_admin_for_fees();
  return coalesce((
    select jsonb_agg(jsonb_build_object(
      'id', c.id, 'description', c.description, 'amount', c.amount, 'scope_type', c.scope_type,
      'scope_label', case c.scope_type
        when 'all' then 'All students'
        when 'student' then coalesce((select full_name from public.profiles where id::text = c.scope_value), 'One student')
        when 'year' then 'Year: ' || c.scope_value
        when 'programme' then 'Programme: ' || c.scope_value || coalesce(' - ' || c.scope_year, '')
      end,
      'student_count', c.student_count, 'created_at', c.created_at, 'voided', c.voided_at is not null
    ) order by c.created_at desc)
    from (select * from public.fee_charges order by created_at desc limit 100) as c
  ), '[]'::jsonb);
end;
$$;

-- Staff names and generated temporary passwords.
alter table public.staff_details
  add column if not exists first_name text,
  add column if not exists other_names text,
  add column if not exists last_name text;

create or replace function public.staff_initial_password(target_first_name text)
returns text
language sql
immutable
strict
set search_path = ''
as $$
  select case when length(letters) = 0 then null
    else upper(left(letters, 1)) || lower(substr(letters, 2, 3)) || '@Afastech'
  end
  from (select regexp_replace(coalesce(target_first_name, ''), '[^A-Za-z]', '', 'g') as letters) as normalized
$$;
revoke all on function public.staff_initial_password(text) from public, anon, authenticated;

create or replace function public.admin_reset_staff_password(target_staff_id uuid)
returns text
language plpgsql
security definer
set search_path = ''
as $$
declare
  temporary_password text;
  full_name_value text;
begin
  if (select public.current_portal_role())::text is distinct from 'admin' then
    raise exception using errcode = '42501', message = 'Administrator access required.';
  end if;
  select p.full_name, public.staff_initial_password(coalesce(sd.first_name, split_part(trim(p.full_name), ' ', 1)))
  into full_name_value, temporary_password
  from public.profiles as p
  left join public.staff_details as sd on sd.profile_id = p.id
  where p.id = target_staff_id and p.role::text = 'staff';
  if not found or temporary_password is null then
    raise exception 'Select a staff member with a valid first name.';
  end if;
  update public.profiles set must_change_password = true where id = target_staff_id;
  update auth.users
  set encrypted_password = extensions.crypt(temporary_password, extensions.gen_salt('bf')),
      updated_at = now()
  where id = target_staff_id;
  insert into public.staff_initial_passwords (profile_id, temp_password, created_at)
  values (target_staff_id, temporary_password, now())
  on conflict (profile_id) do update set temp_password = excluded.temp_password, created_at = excluded.created_at;
  delete from auth.sessions where user_id = target_staff_id;
  return temporary_password;
end;
$$;
revoke all on function public.admin_reset_staff_password(uuid) from public, anon;
grant execute on function public.admin_reset_staff_password(uuid) to authenticated;
