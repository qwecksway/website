create or replace function public.student_get_my_details()
returns table (
  full_name text,
  first_name text,
  other_names text,
  last_name text,
  date_of_birth date,
  gender text,
  index_number text,
  programme text,
  residency text,
  form_class text,
  place_of_birth text,
  hometown text,
  guardian_name text,
  guardian_contact text,
  photo_path text
)
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  if (select public.current_portal_role())::text is distinct from 'student' then
    raise exception using errcode = '42501', message = 'Student access required.';
  end if;

  return query
    select
      p.full_name,
      coalesce(
        nullif(trim(sd.first_name), ''),
        nullif(split_part(regexp_replace(trim(p.full_name), '\s+', ' ', 'g'), ' ', 1), '')
      ),
      coalesce(
        nullif(trim(sd.other_names), ''),
        case
          when regexp_count(trim(p.full_name), '\s+') > 1 then nullif(
            regexp_replace(
              regexp_replace(trim(p.full_name), '^\S+\s+', ''),
              '\s+\S+$', ''
            ),
            ''
          )
        end
      ),
      coalesce(
        nullif(trim(sd.last_name), ''),
        case
          when regexp_count(trim(p.full_name), '\s+') > 0
            then nullif(regexp_replace(trim(p.full_name), '^.*\s+', ''), '')
        end
      ),
      sd.date_of_birth,
      sd.gender,
      sd.index_number,
      sd.programme,
      sd.residency,
      sd.form_class,
      sd.place_of_birth,
      sd.hometown,
      sd.guardian_name,
      sd.guardian_contact,
      sd.photo_path
    from public.profiles as p
    left join public.student_details as sd on sd.profile_id = p.id
    where p.id = (select auth.uid());
end;
$$;

revoke all on function public.student_get_my_details() from public, anon;
grant execute on function public.student_get_my_details() to authenticated;
