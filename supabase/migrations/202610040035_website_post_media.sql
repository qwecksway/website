alter table public.website_posts
  add column if not exists media_path text check (media_path is null or length(media_path) <= 600),
  add column if not exists media_type text check (media_type is null or media_type in ('image', 'video')),
  add column if not exists media_alt text check (media_alt is null or length(media_alt) <= 180);

alter table public.website_posts
  drop constraint if exists website_posts_media_pair_check;
alter table public.website_posts
  add constraint website_posts_media_pair_check check (
    (media_path is null and media_type is null)
    or (media_path is not null and media_type is not null)
  );

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'school-content-media',
  'school-content-media',
  true,
  52428800,
  array[
    'image/jpeg',
    'image/png',
    'image/webp',
    'video/mp4',
    'video/webm'
  ]
)
on conflict (id) do update set
  public = excluded.public,
  file_size_limit = excluded.file_size_limit,
  allowed_mime_types = excluded.allowed_mime_types;

create policy "Administrators upload website post media"
on storage.objects for insert to authenticated
with check (
  bucket_id = 'school-content-media'
  and (select public.current_portal_role())::text = 'admin'
);

create policy "Administrators update website post media"
on storage.objects for update to authenticated
using (
  bucket_id = 'school-content-media'
  and (select public.current_portal_role())::text = 'admin'
)
with check (
  bucket_id = 'school-content-media'
  and (select public.current_portal_role())::text = 'admin'
);

create policy "Administrators delete website post media"
on storage.objects for delete to authenticated
using (
  bucket_id = 'school-content-media'
  and (select public.current_portal_role())::text = 'admin'
);

create policy "Public reads website post media"
on storage.objects for select to public
using (bucket_id = 'school-content-media');
