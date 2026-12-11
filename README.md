# CiputraCare Doctor

Aplikasi mobile (Flutter, Android & iOS) untuk dokter Ciputra Hospital Surabaya **melihat** data pasien dari EMR
Medinfras. **Read-only**: tidak ada tambah/ubah/hapus/simpan/kirim ke Medinfras.

Tahap 1: pasien **IGD** (kajian awal, catatan perkembangan/CPPT, disposisi) dan **hasil laboratorium**.
Aturan proyek: [`CLAUDE.md`](CLAUDE.md) · lingkup & layar: [`docs/RINGKASAN.md`](docs/RINGKASAN.md).

## Menjalankan

```
flutter pub get
dart run build_runner build      # model freezed/json
flutter run
```

Sekarang aplikasi memakai **data contoh fiktif** (`assets/mock/*.json`).

- Masuk: kode dokter `D0412`, kata sandi apa saja (tidak kosong).
- "Ingat perangkat" aktif → buat PIN 6 digit (disimpan lokal, di-hash) → berikutnya buka dengan PIN/biometrik.
- Rekam lengkap hanya ada untuk **Pasien Dummy 2** (Bed 2); pasien lain menampilkan "Data pasien belum tersedia".
- Pratinjau widget bersama (mode debug): rute `/dev/widgets`.
- Tampilan aplikasi selalu menggunakan tema terang.
- PDF hasil lab: Detail order → **PDF** (order selesai). Data contoh memakai satu PDF fiktif untuk semua order.

Opsi build (`--dart-define`):

| Opsi | Bawaan | Arti |
|---|---|---|
| `USE_MOCK=false` | `true` | Pakai `Api*Repository` (server perantara) alih-alih data contoh |
| `API_BASE_URL=https://…` | kosong | Alamat backend `ciputracare_backend_php`, tanpa `/api` kecuali backend dipasang di subfolder itu (lokal di emulator Android: `http://10.0.2.2:5081`); endpoint ada di `lib/data/api/api_config.dart` |
| `LAYAR_AMAN=false` | `true` | **Hanya debug:** matikan `FLAG_SECURE` supaya bisa screenshot untuk mencocokkan desain. Diabaikan di build release |

Ikon aplikasi: `dart run flutter_launcher_icons` (sumber `assets/launcher/app_icon.png`, sementara dari logo 256 px).

Warna & huruf dibaca dari tema: `context.warna.ink`, `context.teks.caption`. Palet terang & gelap ada di
`lib/core/theme/app_colors.dart`; arti warna sama di kedua mode (merah kritis, kuning perhatian, hijau selesai).

## Cek kualitas

```
flutter analyze
flutter test
```

## Struktur

```
lib/
  main.dart               muat sesi tersimpan → MaterialApp.router (+ KunciSesi)
  app/                    router (go_router, penjaga sesi), tab bar, kunci sesi 5 menit, FLAG_SECURE
  core/theme/             warna, huruf, jarak (AppColors, AppText, AppSpacing, AppSize) — jangan hardcode
  core/widgets/           widget bersama (PageHeader, PatientHeader, LabValueRow, AsyncBody, …) + test
  core/format/            tanggal Indonesia, arah nilai vital
  data/models/            model freezed (bentuk mengikuti assets/mock)
  data/repositories/      interface per domain (hanya baca)
  data/mock/              implementasi Mock* yang membaca assets/mock
  data/local/             secure storage (token, PIN hash, preferensi), biometrik, layar aman
  features/               auth, home, kajian (daftar IGD, pasien, kajian, catatan, disposisi + data pulang), lab (+ order saya),
                          operasi, pasien (semua pasien dokter), notif, profile
```

Semua layar membaca data lewat **repository interface + provider Riverpod** (`lib/data/providers.dart`).
Untuk sumber data asli cukup menambah `Api*Repository` dan mengganti provider; tampilan tidak berubah.

## Keamanan

- Token & PIN (hash + salt) di Keychain/Keystore; **Keluar** menghapus semua data lokal dan cache.
- Sesi terkunci setelah 5 menit tanpa sentuhan / di latar belakang → PIN/biometrik di atas layar terakhir.
- Android: `FLAG_SECURE` selama dokter masuk (blokir screenshot & pratinjau recent apps). Pengecualian: mode mock punya saklar Profil → Keamanan → "Izinkan screenshot" (bawaan mati) untuk bahan mockup; dengan `USE_MOCK=false` saklar tidak ada dan blokir selalu menyala.
- Yang disimpan lokal hanya: token, PIN hash, preferensi, status "sudah dibaca" notifikasi.

## Sumber data Medinfras (rencana)

- API resmi Medinfras (HMAC-SHA256) baru mencakup pasien, jadwal, appointment, registrasi — belum EMR.
- Database **test** `MS_CHSBY_TEST` punya view yang dibutuhkan (mis. `vConsultVisitEmergency`, `vChiefComplaint`,
  `vPatientVisitNote` untuk CPPT, `vTestOrderHd`, `vLaboratoryResultDt`).
- Rencana: **server perantara** di jaringan RS (hanya GET, akun SQL read-only, log audit akses pasien).
  Aplikasi **tidak pernah** terhubung langsung ke SQL Server atau menyimpan kredensial Medinfras.

## Belum dikerjakan

- Uji dengan data nyata: `Api*Repository` (`lib/data/api/`) sudah sesuai backend `ciputracare_backend_php`, tetapi belum
  diuji ke database Medinfras uji (lihat `CHECKPOINT_BACKEND_PHP.md` di folder induk).
- Notifikasi push (FCM/APNs). Sekarang: notifikasi lokal (lab kritis, pasien IGD baru) dengan teks umum tanpa
  nama pasien, hanya selama aplikasi berjalan (muat ulang tiap 2 menit).
- Application ID resmi (masih `com.example.ciputracare_doctor`) dan ikon 1024×1024 resmi.
- Padanan `FLAG_SECURE` di iOS.
