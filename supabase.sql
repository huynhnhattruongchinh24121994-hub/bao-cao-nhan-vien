-- Chạy trong Supabase SQL Editor (Project > SQL Editor)
create table if not exists public.reports (
  id uuid primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  branch text,
  category text not null,
  priority text not null default 'Bình thường',
  content text,
  media_paths text[] not null default '{}',
  created_at timestamptz not null default now()
);
alter table public.reports enable row level security;
create policy "staff insert own reports" on public.reports for insert to authenticated
with check (auth.uid() = user_id);
create policy "staff read own reports and managers read all" on public.reports for select to authenticated
using (auth.uid() = user_id or (auth.jwt()->'app_metadata'->>'role') = 'manager');

insert into storage.buckets (id,name,public,file_size_limit,allowed_mime_types)
values ('reports-media','reports-media',false,15728640,
 array['image/jpeg','image/png','image/webp','image/heic','audio/webm','audio/ogg','audio/mp4','audio/mpeg','audio/wav'])
on conflict (id) do nothing;
create policy "staff upload into own folder" on storage.objects for insert to authenticated
with check (bucket_id='reports-media' and (storage.foldername(name))[1]=auth.uid()::text);
create policy "staff view own media or manager" on storage.objects for select to authenticated
using (bucket_id='reports-media' and ((storage.foldername(name))[1]=auth.uid()::text or (auth.jwt()->'app_metadata'->>'role')='manager'));
