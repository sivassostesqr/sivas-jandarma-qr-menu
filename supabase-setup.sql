create extension if not exists pgcrypto;
create table if not exists public.categories(id uuid primary key default gen_random_uuid(),name text not null unique,sort_order int not null default 0);
create table if not exists public.admin_users(user_id uuid primary key references auth.users(id) on delete cascade);
create table if not exists public.menu_items(id uuid primary key default gen_random_uuid(),category_id uuid not null references public.categories(id),name text not null,description text not null default '',price numeric(10,2) not null check(price>=0),image_url text,is_available boolean not null default true,sort_order int not null default 0);
alter table public.categories enable row level security; alter table public.admin_users enable row level security; alter table public.menu_items enable row level security;
create policy "public categories read" on public.categories for select using(true);
create policy "admin categories manage" on public.categories for all to authenticated using(exists(select 1 from public.admin_users a where a.user_id=auth.uid())) with check(exists(select 1 from public.admin_users a where a.user_id=auth.uid()));
create policy "public available menu read" on public.menu_items for select using(is_available=true);
create policy "admin menu manage" on public.menu_items for all to authenticated using(exists(select 1 from public.admin_users a where a.user_id=auth.uid())) with check(exists(select 1 from public.admin_users a where a.user_id=auth.uid()));
create policy "admin reads own row" on public.admin_users for select to authenticated using(user_id=auth.uid());
insert into public.categories(name,sort_order) values('Çorbalar',1),('Ana Yemekler',2),('Yan Ürünler',3),('Salatalar',4),('Tatlılar',5),('İçecekler',6) on conflict(name) do nothing;
insert into storage.buckets(id,name,public,file_size_limit,allowed_mime_types) values('menu-photos','menu-photos',true,5242880,array['image/jpeg','image/png','image/webp']) on conflict(id) do nothing;
create policy "public photo read" on storage.objects for select using(bucket_id='menu-photos');
create policy "admin photo upload" on storage.objects for insert to authenticated with check(bucket_id='menu-photos' and exists(select 1 from public.admin_users a where a.user_id=auth.uid()));
create policy "admin photo update" on storage.objects for update to authenticated using(bucket_id='menu-photos' and exists(select 1 from public.admin_users a where a.user_id=auth.uid())) with check(bucket_id='menu-photos' and exists(select 1 from public.admin_users a where a.user_id=auth.uid()));
create policy "admin photo delete" on storage.objects for delete to authenticated using(bucket_id='menu-photos' and exists(select 1 from public.admin_users a where a.user_id=auth.uid()));
-- Supabase Authentication > Users ile yönetici hesabı oluşturduktan sonra UID'sini aşağıdaki komutta kullanın:
-- insert into public.admin_users(user_id) values ('YONETICI_UID');