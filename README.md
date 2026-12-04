# Kuis 2 MOLA — Daftar Pengguna

Aplikasi Flutter ini menyapa Fiki, menampilkan tanggal perangkat dalam bahasa Indonesia, lalu mengambil nama dan email pengguna dari JSONPlaceholder.

## Menjalankan aplikasi

Ekstrak seluruh proyek, buka folder `kuis_mola2` di VS Code atau Android Studio, lalu buka terminal di folder yang berisi `pubspec.yaml`. Gunakan Flutter 3.47.1 (Dart 3.13.1), sesuai versi proyek awal.

```bash
flutter pub get
flutter test
flutter run -d chrome
```

Untuk Android, nyalakan emulator atau sambungkan ponsel dengan USB debugging aktif. Jalankan `flutter devices`, lalu `flutter run -d ID_PERANGKAT` dengan ID yang tercantum. Aplikasi membutuhkan koneksi internet untuk mengambil daftar pengguna.

## Alur aplikasi

| Berkas | Peran |
| --- | --- |
| `lib/main.dart` | Memuat data lokal tanggal Indonesia dan menyediakan `UserProvider` untuk halaman utama. |
| `lib/models/user_model.dart` | Membaca kolom `name` dan `email` dari satu objek JSON. |
| `lib/services/user_service.dart` | Mengambil data dengan `http.get`, memeriksa respons, dan mencatat keberhasilan atau kegagalan dengan `developer.log`. |
| `lib/providers/user_provider.dart` | Mengelola status `loading`, `loaded`, dan `error` menggunakan `ChangeNotifier`. |
| `lib/views/user_list_view.dart` | Menampilkan sapaan, tanggal, dan daftar pengguna dengan `ListView.separated`. Ikon muat ulang mengambil data kembali. |
| `lib/helper.dart` | Fungsi `formatSalam` menghasilkan “Halo, Fiki” untuk input “Fiki” dan melempar `ArgumentError` jika input kosong. |
| `test/unit_test.dart` | Menguji hasil sapaan dan penanganan nama kosong. |
| `test/widget_test.dart` | Menguji tampilan sapaan, tanggal, indikator pemuatan, nama, dan email. |

Package pilihan kuis adalah **intl**. Di halaman utama, `DateFormat('EEEE, d MMMM y', 'id_ID').format(DateTime.now())` menghasilkan nama hari, tanggal, bulan, dan tahun dalam bahasa Indonesia. Untuk mengubah sapaan, ubah nilai `namaMahasiswa` di `lib/views/user_list_view.dart`.

## Pengumpulan

Tiga tangkapan layar tersedia di folder `bukti/`.

- [Tampilan aplikasi](bukti/01-tampilan-aplikasi.png) memperlihatkan sapaan, tanggal berbahasa Indonesia, dan data API. Tangkapan diambil di Chrome pada ukuran layar ponsel.
- [Struktur folder](bukti/02-struktur-folder.png) memperlihatkan pembagian kode di `lib/` dan berkas pengujian.
- [Hasil unit test](bukti/03-unit-test.png) memperlihatkan dua unit test dan satu widget test yang lulus dengan status `All tests passed!`.

Untuk membuat tautan repositori sendiri, buat repositori kosong bernama `kuis_mola2` di GitHub, lalu jalankan perintah berikut dari folder proyek. Ganti `USERNAME` dengan nama akun GitHub Anda.

```bash
git init
git add .
git commit -m "Selesaikan Kuis 2 MOLA dengan intl"
git branch -M main
git remote add origin https://github.com/USERNAME/kuis_mola2.git
git push -u origin main
```

Unggah tangkapan layar dan tautan repositori melalui [Google Form Kuis 2 Mobile Lanjut](https://docs.google.com/forms/d/e/1FAIpQLSfICDZ-pti4pPtif_XRpWzY0EdXs3d50nxicHHkWQIKu9vYIg/viewform).
