# Struktur proyek Flutter CiputraCare Doctor

Dokumen ini memetakan kode aplikasi pada `lib/`, aset, platform, dan pengujian. Aplikasi ditujukan untuk dokter melihat data IGD dan laboratorium. Layar membaca data melalui provider Riverpod dan kontrak repository; sumber bawaan adalah data contoh.

## Gambaran alur

```text
main.dart
  └─ ProviderContainer → muat sesi → CiputraCareApp
       ├─ MaterialApp.router + tema + latar aplikasi
       ├─ KunciSesi (aktivitas dan masa tidak aktif)
       └─ GoRouter
            ├─ login / PIN
            └─ AppShell (Beranda, IGD, CipCare, Lab, Profil)
                 └─ halaman fitur → FutureProvider → Repository interface
                                             ├─ Mock*Repository → assets/mock
                                             └─ Api*Repository → ApiClient → server perantara
```

`lib/main.dart` menginisialisasi locale Indonesia, memuat sesi yang tersimpan, memasang tema terang/gelap, router, pemantau notifikasi, dan gambar `background.png`. `lib/app/router.dart` mendefinisikan rute serta pengalihan sesuai status autentikasi. `lib/app/app_shell.dart` membuat navigasi bawah lima tab. Layar login dan PIN berada di luar tab; beberapa detail pasien, lab, dan notifikasi juga tampil di luar shell.

## Peta direktori

```text
lib/
├─ main.dart                 Titik masuk dan MaterialApp
├─ app/
│  ├─ router.dart            Definisi GoRouter dan pengalihan autentikasi
│  ├─ routes.dart            Konstanta dan pembentuk URL rute
│  ├─ app_shell.dart         Navigasi bawah lima tab
│  ├─ tab_page_header.dart   Header tab dengan badge notifikasi
│  └─ kunci_sesi.dart        Kunci otomatis saat tidak aktif/latar belakang
├─ core/
│  ├─ theme/                Warna, teks, jarak, ukuran, dan ThemeData
│  ├─ widgets/              Komponen UI yang digunakan ulang
│  └─ format/               Format tanggal dan nilai vital
├─ data/
│  ├─ models/               Model data dan hasil generasi Freezed/JSON
│  ├─ repositories/         Kontrak operasi data per domain
│  ├─ mock/                 Implementasi repository berbasis aset contoh
│  ├─ api/                  Klien HTTP, konfigurasi, implementasi API
│  ├─ local/                Penyimpanan aman, biometrik, layar aman, notifikasi lokal
│  └─ providers.dart        Pemilihan repository dan provider data
└─ features/
   ├─ auth/                 Login, PIN, dan state sesi
   ├─ home/                 Ringkasan beranda
   ├─ igd/                  Daftar pasien, detail, kajian, catatan, disposisi
   ├─ lab/                  Daftar lab, order saya, laporan, order, hasil, tren, PDF
   ├─ operasi/              Jadwal operasi dokter dan rinciannya
   ├─ pasien/               Semua pasien dokter (semua unit)
   ├─ notif/                Daftar dan pemantauan notifikasi
   ├─ profile/              Profil serta preferensi tema/notifikasi
   ├─ cipcare/              Halaman sementara CipCare
   └─ dev/                  Pratinjau widget saat debug
```

### `app/`: kerangka dan navigasi

Rute utama: `/beranda`, `/igd`, `/cipcare`, `/lab`, dan `/profil`. `StatefulShellRoute.indexedStack` menjaga state masing-masing tab. `AppTabBar` menampilkan ikon aktif di dalam lingkaran; CipCare menggunakan aset `logo_cipcare_bnw.png` saat aktif dan `logo_cipcare_outer.png` saat tidak aktif. Rute di luar tab: `/pasien-saya` (semua pasien dokter, dari kartu Beranda), `/operasi` dan `/operasi/:id` (jadwal operasi, dari Beranda dan Profil), `/lab/laporan/:noTrx` (laporan order dari "Order saya"). Rute `/pasien/:noReg` membuka kajian, catatan, hasil lab, dan disposisi; rute turunannya membuka bagian kajian, order, PDF, hasil hari ini, serta tren. `Routes` melakukan URL encoding untuk nomor registrasi dan transaksi yang bisa berisi `/`.

`KunciSesi` mengamati sentuhan serta siklus hidup aplikasi dan mengunci sesi setelah lima menit tidak aktif. `authRedirect` mengarahkan pengguna yang belum masuk ke login atau PIN. `TabPageHeader` memakai `PageHeader` bersama dan jumlah notifikasi belum dibaca.

### `core/`: desain bersama

`theme/app_colors.dart` menyimpan palet terang/gelap dan extension `context.warna`. `app_text.dart` mendefinisikan skala teks melalui `context.teks`; `app_spacing.dart` mendefinisikan jarak dan ukuran; `app_theme.dart` merakit `ThemeData`. Perubahan warna, font, dan ukuran umum sebaiknya dilakukan di sini agar seluruh halaman konsisten.

`widgets/` berisi header halaman/pasien, kartu dan baris daftar, chip status, tab tersegmentasi, nilai lab/vital, state kosong, serta `AsyncBody` untuk loading, error, dan refresh data. `format/` berisi format tanggal Indonesia dan tampilan nilai vital.

### `data/`: kontrak dan sumber data

`data/providers.dart` adalah titik penghubung UI dengan sumber data. Provider repository memilih `Mock*Repository` saat `USE_MOCK=true` (bawaan), atau `Api*Repository` saat `USE_MOCK=false`. Halaman memakai `FutureProvider` seperti `daftarPasienIgdProvider`, `headerPasienProvider`, `labMasukProvider`, dan `notifikasiProvider`; provider `.family` menerima identitas pasien/order. Refresh dilakukan dengan `ref.invalidate` atau `ref.refresh`.

`repositories/` mendefinisikan kontrak Auth, Beranda, IGD, Lab, Notifikasi, Operasi, dan Profil. `mock/` membaca JSON/PDF di `assets/mock/`. `api/` berisi `ApiClient` berbasis Dio dan implementasi kontrak yang sama; `ApiConfig` membaca `USE_MOCK` serta `API_BASE_URL` dari `--dart-define`. Path endpoint API saat ini masih perkiraan dan perlu dicocokkan dengan server perantara. `models/` berisi tipe data Freezed dan serialisasi JSON; file `*.freezed.dart` serta `*.g.dart` adalah hasil generator.

`local/` menangani token, hash PIN, dan preferensi melalui penyimpanan aman, autentikasi biometrik, pengamanan layar Android, serta notifikasi perangkat. Data pasien tidak menjadi penyimpanan lokal permanen. Byte PDF hanya disimpan dalam provider selama halaman PDF digunakan.

### `features/`: layar dan state per domain

| Folder | Isi utama |
|---|---|
| `auth/` | `AuthController`, login, pembuatan/pembukaan PIN, keypad, biometrik, keluar |
| `home/` | Ringkasan perhatian, jumlah pasien dan hasil lab, pintu ke jadwal operasi |
| `igd/` | Penyaringan dan kartu pasien, halaman pasien dengan tab kajian/catatan/lab/disposisi |
| `igd/kajian/` | Enam bagian kajian awal dan halaman detailnya |
| `lab/` | Lab masuk, order saya + laporan order, order, hasil pasien/hari ini, grafik tren, dan PDF |
| `operasi/` | Jadwal operasi dokter (`GET /operasi/saya`) dan rinciannya (`GET /operasi/{id}`) |
| `pasien/` | Semua kunjungan dokter yang berjalan di semua unit (`GET /pasien`), cari dan saring asal |
| `notif/` | Daftar notifikasi, status dibaca, badge, pemantauan berkala |
| `profile/` | Data dokter, preferensi notifikasi, biometrik, dan mode tema |
| `cipcare/` | Halaman sementara dengan jawaban contoh. Nanti: chatbot ke LLM lokal di PC server rumah sakit, lewat Backend (lihat `RINGKASAN.md` § 1) |
| `dev/` | Galeri komponen pada rute `/dev/widgets` saat debug |

## Aset, platform, dan pengujian

- `assets/images/`: latar dan logo aplikasi/navigasi; didaftarkan di `pubspec.yaml`.
- `assets/mock/`: data contoh fiktif dan PDF contoh. Data rekam lengkap tersedia untuk satu pasien contoh.
- `assets/design/tokens.json`: referensi token desain.
- `assets/launcher/`: sumber ikon launcher; `android/`, `ios/`, `web/`, `windows/`, `linux/`, dan `macos/` adalah proyek host tiap platform.
- `test/`: pengujian router/sesi, tema dan widget bersama, repository mock/API, serta fitur. `test/helpers.dart` menyiapkan app dan provider override untuk widget test.
- `docs/screens/`: tangkapan layar referensi; `docs/RINGKASAN.md` dan `docs/PEMETAAN-MEDINFRAS.md` menjelaskan lingkup produk dan rencana pemetaan sumber data.

## Menjalankan dan memeriksa

```bash
flutter pub get
dart run build_runner build
flutter run
flutter analyze
flutter test
```

Untuk memakai API server perantara, jalankan dengan `--dart-define=USE_MOCK=false --dart-define=API_BASE_URL=https://alamat-server/api`. Kode UI yang sama dipakai untuk mock dan API; perbedaan bentuk atau kelengkapan data tetap perlu diuji dengan respons server yang sebenarnya.
