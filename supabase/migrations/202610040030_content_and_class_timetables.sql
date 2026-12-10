create table public.website_posts (
  id uuid primary key default gen_random_uuid(),
  content_type text not null check (content_type in ('news', 'event')),
  title text not null check (length(trim(title)) between 1 and 180),
  summary text not null check (length(trim(summary)) between 1 and 500),
  body text not null default '',
  event_date date,
  event_time text check (event_time is null or length(event_time) <= 80),
  location text check (location is null or length(location) <= 160),
  link_url text check (link_url is null or length(link_url) <= 500),
  is_published boolean not null default false,
  published_at timestamptz,
  created_by uuid references public.profiles (id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (content_type <> 'event' or event_date is not null),
  check (not is_published or published_at is not null)
);

create index website_posts_public_idx
  on public.website_posts (content_type, is_published, published_at desc, event_date);

create table public.class_timetable_documents (
  id uuid primary key default gen_random_uuid(),
  class_id uuid not null references public.academic_classes (id) on delete cascade,
  academic_year_id uuid not null references public.academic_years (id) on delete cascade,
  title text not null check (length(trim(title)) between 1 and 180),
  file_name text not null check (length(file_name) between 1 and 255),
  file_path text not null unique check (length(file_path) <= 600),
  uploaded_by uuid references public.profiles (id),
  published_at timestamptz not null default now(),
  unique (class_id, academic_year_id)
);

alter table public.website_posts enable row level security;
alter table public.class_timetable_documents enable row level security;
revoke all on public.website_posts, public.class_timetable_documents from public, anon, authenticated;
grant select on public.website_posts to anon, authenticated;
grant select, insert, update, delete on public.website_posts, public.class_timetable_documents to authenticated;
grant select, insert, update, delete on public.portal_announcements to authenticated;

create policy "Public reads published website posts"
on public.website_posts for select to anon, authenticated
using (is_published);

create policy "Administrators manage website posts"
on public.website_posts for all to authenticated
using ((select public.current_portal_role())::text = 'admin')
with check ((select public.current_portal_role())::text = 'admin');

create policy "Administrators manage portal announcements"
on public.portal_announcements for all to authenticated
using ((select public.current_portal_role())::text = 'admin')
with check ((select public.current_portal_role())::text = 'admin');

create policy "Administrators manage class timetables"
on public.class_timetable_documents for all to authenticated
using ((select public.current_portal_role())::text = 'admin')
with check ((select public.current_portal_role())::text = 'admin');

create policy "Students read their assigned class timetable"
on public.class_timetable_documents for select to authenticated
using (
  exists (
    select 1
    from public.academic_enrolments e
    where e.student_id = (select auth.uid())
      and e.class_id = class_timetable_documents.class_id
      and e.academic_year_id = class_timetable_documents.academic_year_id
  )
  and (select public.current_portal_role())::text = 'student'
);

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('school-timetables', 'school-timetables', false, 15728640, array['application/pdf'])
on conflict (id) do update set
  public = excluded.public,
  file_size_limit = excluded.file_size_limit,
  allowed_mime_types = excluded.allowed_mime_types;

create policy "Administrators upload school timetables"
on storage.objects for insert to authenticated
with check (
  bucket_id = 'school-timetables'
  and (select public.current_portal_role())::text = 'admin'
);

create policy "Administrators update school timetables"
on storage.objects for update to authenticated
using (bucket_id = 'school-timetables' and (select public.current_portal_role())::text = 'admin')
with check (bucket_id = 'school-timetables' and (select public.current_portal_role())::text = 'admin');

create policy "Administrators delete school timetables"
on storage.objects for delete to authenticated
using (bucket_id = 'school-timetables' and (select public.current_portal_role())::text = 'admin');

create policy "Assigned students read school timetables"
on storage.objects for select to authenticated
using (
  bucket_id = 'school-timetables'
  and (
    (select public.current_portal_role())::text = 'admin'
    or (
      (select public.current_portal_role())::text = 'student'
      and exists (
        select 1
        from public.academic_enrolments e
        where e.student_id = (select auth.uid())
          and (storage.foldername(name))[1] = e.academic_year_id::text
          and (storage.foldername(name))[2] = e.class_id::text
      )
    )
  )
);
