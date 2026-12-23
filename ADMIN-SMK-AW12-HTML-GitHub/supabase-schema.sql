-- Jalankan di Supabase > SQL Editor > New query.
-- WAJIB: ganti onlinebelanjaok@gmail.com dengan email akun admin yang akan dibuat.
create extension if not exists pgcrypto;
create table if not exists public.news(id uuid primary key default gen_random_uuid(),title text not null,excerpt text default '',content text not null,image_url text,published boolean not null default false,created_at timestamptz not null default now());
create table if not exists public.admissions(id uuid primary key default gen_random_uuid(),name text not null,nisn text,birth_date date,gender text,origin_school text,phone text,email text,address text,created_at timestamptz not null default now());
create table if not exists public.messages(id uuid primary key default gen_random_uuid(),name text not null,email text not null,subject text,message text not null,created_at timestamptz not null default now());
create table if not exists public.facilities(id uuid primary key default gen_random_uuid(),title text not null,description text default '',image_url text,created_at timestamptz not null default now());
create table if not exists public.school_profile(id integer primary key default 1 check(id=1),school_name text not null default 'SMKS Al Washliyah 12 Sei Rampah',tagline text default '',description text default '',address text default '',phone text default '',email text default '',vision text default '',mission jsonb not null default '[]'::jsonb);
insert into public.school_profile(id) values(1) on conflict(id) do nothing;
alter table public.news enable row level security;
alter table public.admissions enable row level security;
alter table public.messages enable row level security;
alter table public.facilities enable row level security;
alter table public.school_profile enable row level security;
create policy "public reads published news" on public.news for select using(published=true);
create policy "admin manages news" on public.news for all to authenticated using((auth.jwt()->>'email')='onlinebelanjaok@gmail.com') with check((auth.jwt()->>'email')='onlinebelanjaok@gmail.com');
create policy "public reads facilities" on public.facilities for select using(true);
create policy "admin manages facilities" on public.facilities for all to authenticated using((auth.jwt()->>'email')='onlinebelanjaok@gmail.com') with check((auth.jwt()->>'email')='onlinebelanjaok@gmail.com');
create policy "public reads profile" on public.school_profile for select using(true);
create policy "admin manages profile" on public.school_profile for all to authenticated using((auth.jwt()->>'email')='onlinebelanjaok@gmail.com') with check((auth.jwt()->>'email')='onlinebelanjaok@gmail.com');
create policy "public submits admissions" on public.admissions for insert to anon,authenticated with check(true);
create policy "admin reads admissions" on public.admissions for select to authenticated using((auth.jwt()->>'email')='onlinebelanjaok@gmail.com');
create policy "admin deletes admissions" on public.admissions for delete to authenticated using((auth.jwt()->>'email')='onlinebelanjaok@gmail.com');
create policy "public submits messages" on public.messages for insert to anon,authenticated with check(true);
create policy "admin reads messages" on public.messages for select to authenticated using((auth.jwt()->>'email')='onlinebelanjaok@gmail.com');
create policy "admin deletes messages" on public.messages for delete to authenticated using((auth.jwt()->>'email')='onlinebelanjaok@gmail.com');
-- Buat bucket school-media (Public) di Storage sebelum menjalankan policy di bawah.
create policy "public reads school media" on storage.objects for select using(bucket_id='school-media');
create policy "admin uploads school media" on storage.objects for insert to authenticated with check(bucket_id='school-media' and (auth.jwt()->>'email')='onlinebelanjaok@gmail.com');
create policy "admin updates school media" on storage.objects for update to authenticated using(bucket_id='school-media' and (auth.jwt()->>'email')='onlinebelanjaok@gmail.com') with check(bucket_id='school-media' and (auth.jwt()->>'email')='onlinebelanjaok@gmail.com');
create policy "admin deletes school media" on storage.objects for delete to authenticated using(bucket_id='school-media' and (auth.jwt()->>'email')='onlinebelanjaok@gmail.com');
