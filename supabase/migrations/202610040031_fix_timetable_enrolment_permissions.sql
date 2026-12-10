create or replace function public.student_can_read_class_timetable(
  target_class_id uuid,
  target_academic_year_id uuid
)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select (select public.current_portal_role())::text = 'student'
    and exists (
      select 1
      from public.academic_enrolments as e
      where e.student_id = (select auth.uid())
        and e.class_id = target_class_id
        and e.academic_year_id = target_academic_year_id
    )
$$;

revoke all on function public.student_can_read_class_timetable(uuid, uuid) from public, anon;
grant execute on function public.student_can_read_class_timetable(uuid, uuid) to authenticated;

create or replace function public.student_can_read_class_timetable_path(
  target_class_id text,
  target_academic_year_id text
)
returns boolean
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  if target_class_id !~* '^[0-9a-f]{8}-[0-9a-f]{4}-[1-5][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$'
    or target_academic_year_id !~* '^[0-9a-f]{8}-[0-9a-f]{4}-[1-5][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$' then
    return false;
  end if;
  return public.student_can_read_class_timetable(target_class_id::uuid, target_academic_year_id::uuid);
end;
$$;

revoke all on function public.student_can_read_class_timetable_path(text, text) from public, anon;
grant execute on function public.student_can_read_class_timetable_path(text, text) to authenticated;

drop policy if exists "Students read their assigned class timetable"
on public.class_timetable_documents;
create policy "Students read their assigned class timetable"
on public.class_timetable_documents for select to authenticated
using (
  public.student_can_read_class_timetable(class_id, academic_year_id)
);

drop policy if exists "Assigned students read school timetables"
on storage.objects;
create policy "Assigned students read school timetables"
on storage.objects for select to authenticated
using (
  bucket_id = 'school-timetables'
  and (
    (select public.current_portal_role())::text = 'admin'
    or (
      (select public.current_portal_role())::text = 'student'
      and public.student_can_read_class_timetable_path(
        (storage.foldername(name))[2],
        (storage.foldername(name))[1]
      )
    )
  )
);
