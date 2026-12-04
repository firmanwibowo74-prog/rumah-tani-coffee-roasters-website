-- Rumah Tani Coffee Roasters: Supabase setup
-- Jalankan seluruh SQL ini di Supabase > SQL Editor > New query.
create table if not exists public.products (
  id text primary key,
  name text not null,
  category text[] not null default '{}',
  description text default '',
  origin text default '',
  process text default '',
  variety text default '',
  notes text default '',
  prices jsonb not null default '{"200":"","500":"","1000":""}'::jsonb,
  image text default '',
  featured boolean not null default false,
  updated_at timestamptz not null default now()
);

create table if not exists public.site_settings (
  id integer primary key default 1 check (id = 1),
  whatsapp text default '628117675171',
  address text default '',
  instagram text default 'https://www.instagram.com/rumahtanicoffee/',
  tiktok text default 'https://www.tiktok.com/@rumahtanicoffee',
  marketplace_name text default '',
  marketplace_url text default '',
  catalog_pdf_url text default '',
  updated_at timestamptz not null default now()
);

alter table public.products enable row level security;
alter table public.site_settings enable row level security;

-- Semua orang boleh membaca katalog dan pengaturan publik.
drop policy if exists "Public can read products" on public.products;
create policy "Public can read products" on public.products for select using (true);
drop policy if exists "Public can read site settings" on public.site_settings;
create policy "Public can read site settings" on public.site_settings for select using (true);

-- Hanya pengguna yang sudah login boleh mengubah konten.
drop policy if exists "Authenticated can manage products" on public.products;
create policy "Authenticated can manage products" on public.products
for all to authenticated using (true) with check (true);
drop policy if exists "Authenticated can manage settings" on public.site_settings;
create policy "Authenticated can manage settings" on public.site_settings
for all to authenticated using (true) with check (true);

insert into public.site_settings (id, whatsapp)
values (1, '628117675171')
on conflict (id) do nothing;

-- Buat Storage bucket bernama "rumah-tani-media" melalui Storage dashboard,
-- set bucket Public. Tambahkan policy upload untuk authenticated users:
-- Storage > Policies > New policy:
-- INSERT, UPDATE, DELETE pada bucket rumah-tani-media untuk authenticated.
