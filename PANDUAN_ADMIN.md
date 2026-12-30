# Paket admin siap pakai — Sistem Kendaraan SECOMS

Paket ini menjalankan aplikasi di satu komputer Windows untuk admin. Pegawai dari komputer lain belum dapat masuk sampai aplikasi dipasang pada server yang disetujui.

## Persiapan pertama

1. Ekstrak ZIP ke folder lokal, misalnya C:\SECOMS. Jangan jalankan database SQLite dari folder OneDrive atau folder jaringan.
2. Pastikan komputer memiliki Node.js 20 atau 22 LTS. Dependensi aplikasi sudah disertakan di paket; komputer perlu Node untuk menjalankannya.
3. Klik dua kali Loke Sistema.bat.
4. Pada pemakaian pertama, skrip membuat konfigurasi dan database lokal, lalu meminta admin membuat username, email, nama, dan password. Setelah selesai, browser membuka http://localhost:5000/login.
5. Pada pemakaian berikutnya, klik Loke Sistema.bat lagi. Jendela SECOMS Server harus tetap terbuka saat aplikasi dipakai.

## Data dan keamanan

- Paket ZIP tidak berisi database, akun, kata sandi, atau foto unggahan. Akun admin dibuat di komputer penerima.
- File .env dibuat otomatis di komputer admin. Jangan kirim atau unggah file itu.
- Database lokal berada di prisma\dev.db; data yang ditambahkan akan tersimpan di sana. Simpan backup dengan aman.
- Paket ini hanya untuk akses lokal admin. Jangan membuka port komputer admin ke internet.

## Nanti saat hosting

Hosting adalah tahap terpisah. Minta tim IT memasang aplikasi di server resmi dan mengatur akun pengguna. Data di prisma\dev.db tidak otomatis ikut ke server; sebelum pemindahan, sepakati backup dan migrasi database dengan tim IT. Panduan hosting ada di PANDUAN_HOSTING.md.

Paket menyertakan kode sumber dan dependensi untuk pemeliharaan. Jangan mengirim .env, database, atau unggahan bersama ZIP.
