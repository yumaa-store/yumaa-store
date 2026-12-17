# Yumaa Store

## Coba dulu
Buka `index.html` (atau upload ke GitHub Pages). Sebelum Supabase diisi, web jalan di mode contoh: data tersimpan di browser saja. PIN contoh: 135812.

## Sambungkan Supabase
1. Buat project di supabase.com, buka SQL Editor, jalankan isi `setup.sql`.
2. Authentication > Users > Add user: isi email dan password = PIN admin (6 angka, misalnya 135812). Centang auto-confirm.
3. Authentication > Sign In / Providers: matikan "Allow new users to sign up".
4. Settings > API: salin Project URL dan anon public key.
5. Buka `index.html`, isi `CONFIG` (SUPABASE_URL, SUPABASE_ANON_KEY, ADMIN_EMAIL).

PIN tidak ditulis di kode; PIN itu adalah password akun admin Supabase, jadi orang yang membuka source code tetap tidak bisa mengubah stok.

## Upload ke GitHub Pages
Upload semua isi folder ini ke repository, lalu Settings > Pages > Deploy from branch > main / root.

## Masuk admin
Ketuk foto profil 12 kali (jeda antar ketukan maksimal 2,5 detik), masukkan PIN.
