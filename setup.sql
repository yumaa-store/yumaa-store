-- Jalankan di Supabase > SQL Editor

create table public.akun (
  id uuid primary key default gen_random_uuid(),
  judul text not null,
  game text default '',
  harga bigint not null default 0,
  stok int not null default 1 check (stok >= 0),
  deskripsi text default '',
  gambar text[] not null default '{}',
  created_at timestamptz not null default now()
);

alter table public.akun enable row level security;

-- semua orang boleh melihat stok
create policy "publik baca" on public.akun for select using (true);
-- hanya admin (sudah login) boleh tambah/ubah/hapus
create policy "admin tulis" on public.akun for all to authenticated using (true) with check (true);

-- bucket gambar
insert into storage.buckets (id, name, public) values ('akun', 'akun', true);
create policy "publik lihat gambar" on storage.objects for select using (bucket_id = 'akun');
create policy "admin upload gambar" on storage.objects for insert to authenticated with check (bucket_id = 'akun');
create policy "admin hapus gambar" on storage.objects for delete to authenticated using (bucket_id = 'akun');
