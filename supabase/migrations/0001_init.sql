-- 0001_init.sql — skema awal LemariKu (integrasi Supabase + Better Auth).
--
-- Status: KODE INTEGRASI SIAP, BELUM LIVE. Tidak ada project Supabase yang
-- terhubung ke repo ini. Jalankan hanya setelah membuat project dan
-- membaca docs/SUPABASE.md.
--
-- Prinsip:
--   1. Better Auth memiliki tabel identitasnya (user, session, account,
--      verification) dari migrasinya sendiri. File ini tidak membuat
--      tabel user kedua; tabel bisnis merujuk user.id lewat owner_id.
--   2. RLS aktif default-deny di semua tabel, policy owner-only sebagai
--      pertahanan berlapis untuk akses client dengan JWT sub = user id.
--   3. Akses utama lewat server (service role melewati RLS), jadi
--      otorisasi owner WAJIB dicek di server pada setiap query.
--   4. Bucket Storage untuk file user = privat, akses signed URL dari
--      server setelah cek otorisasi.

create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id text primary key,
  display_name text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.wardrobe_items (
  id uuid primary key default gen_random_uuid(),
  owner_id text not null,
  name text not null, category text, color text, photo_path text, times_worn int not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists wardrobe_items_owner_idx
  on public.wardrobe_items (owner_id, created_at desc);

create table if not exists public.outfits (
  id uuid primary key default gen_random_uuid(),
  owner_id text not null,
  name text not null, item_ids uuid[] not null default '{}', planned_for date,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists outfits_owner_idx
  on public.outfits (owner_id, created_at desc);

alter table public.profiles enable row level security;

create policy "profiles owner select" on public.profiles
  for select using (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner insert" on public.profiles
  for insert with check (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner update" on public.profiles
  for update using (id = (auth.jwt() ->> 'sub'))
  with check (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner delete" on public.profiles
  for delete using (id = (auth.jwt() ->> 'sub'));

alter table public.wardrobe_items enable row level security;

create policy "wardrobe_items owner select" on public.wardrobe_items
  for select using (owner_id = (auth.jwt() ->> 'sub'));
create policy "wardrobe_items owner insert" on public.wardrobe_items
  for insert with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "wardrobe_items owner update" on public.wardrobe_items
  for update using (owner_id = (auth.jwt() ->> 'sub'))
  with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "wardrobe_items owner delete" on public.wardrobe_items
  for delete using (owner_id = (auth.jwt() ->> 'sub'));

alter table public.outfits enable row level security;

create policy "outfits owner select" on public.outfits
  for select using (owner_id = (auth.jwt() ->> 'sub'));
create policy "outfits owner insert" on public.outfits
  for insert with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "outfits owner update" on public.outfits
  for update using (owner_id = (auth.jwt() ->> 'sub'))
  with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "outfits owner delete" on public.outfits
  for delete using (owner_id = (auth.jwt() ->> 'sub'));

-- Tanpa JWT ber-klaim sub yang cocok, anon key polos tidak punya akses
-- (default-deny). Tabel Better Auth jangan diekspos ke anon/authenticated;
-- aktifkan RLS tanpa policy publik di tabel-tabel itu.
