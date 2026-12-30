# Panduan Hosting Web dari Windows

Paket ini menjalankan aplikasi dalam Linux containers melalui Docker Desktop. Docker Desktop untuk Windows menyediakan Docker Compose dan dapat memakai backend WSL 2; lihat [panduan instalasi Docker Desktop untuk Windows](https://docs.docker.com/desktop/setup/install/windows-install/) dan [dokumentasi backend WSL 2](https://docs.docker.com/desktop/features/wsl/).

## Yang perlu disiapkan

- Windows 10/11 yang memenuhi persyaratan Docker Desktop, dengan virtualisasi aktif.
- Docker Desktop sudah terpasang dan berjalan dengan backend WSL 2.
- Domain dengan DNS `A` record yang menunjuk ke IP publik jaringan/komputer hosting.
- Koneksi yang mengizinkan trafik masuk TCP port `80` dan `443`.

## Jalankan dari PowerShell

1. Buka Docker Desktop dan tunggu sampai statusnya berjalan. Atur agar Docker Desktop mulai saat Windows login dan cegah komputer masuk sleep selama dipakai hosting.
2. Buka PowerShell di folder proyek, lalu buat konfigurasi hosting:

   ```powershell
   Copy-Item .env.hosting.example .env.hosting
   notepad .env.hosting
   ```

3. Isi domain, email admin, dan nama admin. Masukkan password admin unik minimal 16 karakter. Buat JWT secret acak dengan Node.js:

   ```powershell
   node -e "console.log(require('node:crypto').randomBytes(32).toString('hex'))"
   ```

   Tempel hasilnya ke `JWT_SECRET`. Jangan bagikan atau commit file `.env.hosting`.

4. Pastikan DNS domain mengarah ke IP publik komputer/jaringan. Jika komputer berada di belakang router, atur port forwarding TCP `80` dan `443` ke komputer Windows, lalu izinkan port itu di Windows Firewall.
5. Jalankan aplikasi:

   ```powershell
   docker compose --env-file .env.hosting up -d --build
   ```

6. Setelah DNS aktif dan HTTPS siap, buka `https://DOMAIN-ANDA` di browser.

Container akan menyinkronkan skema database dan membuat akun admin awal saat pertama kali berjalan. Restart berikutnya tidak mengganti akun yang sudah ada.

## Melihat log dan memperbarui aplikasi

Lihat log:

```powershell
docker compose --env-file .env.hosting logs -f app caddy
```

Setelah kode aplikasi diperbarui, bangun dan jalankan ulang:

```powershell
docker compose --env-file .env.hosting up -d --build
```

Database, foto unggahan, dan sertifikat HTTPS disimpan di Docker volumes sehingga tidak hilang saat container dibangun ulang. Buat backup berkala.

## Akses publik dan batasan

- Agar bisa dibuka dari internet, komputer harus menyala, Docker Desktop harus berjalan, DNS/domain harus mengarah ke IP publik, dan jaringan harus meneruskan port `80`/`443` ke komputer tersebut.
- Jika internet rumah/kantor memakai CGNAT atau memblokir koneksi masuk, domain tidak dapat menjangkau komputer secara langsung. Gunakan VPS atau layanan tunnel yang mendukung domain.
- Setup ini menggunakan satu instance aplikasi dengan SQLite pada volume persisten. Jangan menjalankan beberapa instance aplikasi yang berbagi file SQLite.
- Notifikasi keputusan tersedia di dalam aplikasi, bukan melalui email/SMS.
