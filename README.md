
# MyPortfolio Mobile

[![CI](https://github.com/arkadarma/myportofolio_mobile/actions/workflows/main.yaml/badge.svg?branch=tugas-9)](https://github.com/arkadarma/myportofolio_mobile/actions/workflows/main.yaml)

MyPortfolio Mobile adalah aplikasi portofolio pribadi sederhana yang dibuat menggunakan Flutter. Aplikasi ini menampilkan informasi pemilik serta tiga tombol aksi, yaitu Lihat Portofolio, Tambah Proyek, dan Logout.

Proyek ini dibuat untuk memenuhi Individual Assignment 7 mata kuliah Pemrograman Berbasis Platform (PBP) Universitas Indonesia.

**Informasi Pemilik**
- Nama: I Komang Arka Darma Laksana
- NPM: 2506656791
- Kelas: PBP D

## Fitur

Beberapa fitur yang tersedia dalam aplikasi ini:

- Menampilkan informasi NPM, nama, dan kelas menggunakan InfoCard.
- Menampilkan tiga tombol aksi menggunakan ItemCard.
- Setiap tombol memiliki ikon dan warna yang berbeda.
- Menampilkan SnackBar sesuai tombol yang ditekan.
- Menggunakan layout yang dapat digulir.

Saat ini, tombol aksi masih berupa interaksi sederhana. Fitur daftar proyek, penambahan proyek, dan autentikasi belum diimplementasikan.

## Teknologi

Proyek ini menggunakan Flutter sebagai framework dan Dart sebagai bahasa pemrograman. Selain itu, terdapat beberapa dependency pendukung seperti flutter_test untuk pengujian widget dan flutter_lints untuk membantu menjaga kualitas kode.

## Struktur Proyek tugas 7

```text
myportofolio_mobile/
├── lib/
│   ├── main.dart
│   └── menu.dart
├── test/
│   └── widget_test.dart
├── docs/
│   └── ai-usage-log.md
├── pubspec.yaml
└── README.md
```

`main.dart` digunakan sebagai titik masuk aplikasi, sedangkan `menu.dart` berisi halaman utama, model data, dan komponen antarmuka. Folder `test` berisi pengujian aplikasi dan folder `docs` menyimpan dokumentasi penggunaan AI.

## Instalasi dan Menjalankan Aplikasi

Pastikan Flutter SDK sudah terpasang dan emulator atau perangkat sudah siap digunakan.

Clone repository:

```bash
git clone <repository-url>
cd myportofolio_mobile
```

Instal dependency:

```bash
flutter pub get
```

Jalankan aplikasi:

```bash
flutter run
```

Untuk memeriksa kode dan menjalankan pengujian:

```bash
flutter analyze
flutter test
```

## Cara Kerja Aplikasi

Aplikasi dimulai dari fungsi `main()` pada `main.dart`, kemudian menjalankan `MyApp` yang menggunakan `MaterialApp`. Halaman utama ditampilkan melalui `MyHomePage`.

Di dalam halaman tersebut, `Scaffold` menjadi kerangka utama. Konten disusun menggunakan `Column`, `Row`, dan `GridView`. Komponen `InfoCard` digunakan untuk menampilkan informasi profil, sedangkan `ItemCard` digunakan untuk menampilkan tombol aksi.

Setiap tombol menggunakan model `ItemHomepage` yang menyimpan nama, ikon, dan warna. Ketika tombol ditekan, `InkWell` menjalankan callback yang menampilkan SnackBar melalui `ScaffoldMessenger`.

## Progres Pengerjaan

Proyek ini dikembangkan dengan melanjutkan struktur aplikasi Flutter dari Tutorial 08. Struktur tersebut kemudian disesuaikan untuk memenuhi kebutuhan Individual Assignment 7.

Pada tahap pengembangan, informasi profil disesuaikan dengan identitas pemilik aplikasi. Tiga tombol aksi juga dibuat dengan ikon dan warna berbeda serta dilengkapi SnackBar.

Pengujian bawaan yang sebelumnya menggunakan contoh counter kemudian diganti dengan pengujian yang sesuai dengan aplikasi portofolio.

Pada tahap akhir, README dan dokumentasi penggunaan AI ditambahkan. Penyempurnaan pada sesi 15 November 2026 dilakukan dengan bantuan Codex. Tanggal tersebut merupakan tanggal sesi finalisasi, bukan tanggal seluruh proses pengerjaan.

## Pengujian

Pemeriksaan kode dilakukan menggunakan `flutter analyze` dan menghasilkan `No issues found!`.

Pengujian menggunakan `flutter test` juga berhasil dengan dua widget test lulus. Pengujian mencakup informasi profil, warna kartu, dan interaksi tombol.

Aplikasi sudah dicoba dijalankan pada  Chrome dan tampilannya sudah seuai secara visual. 



## Penggunaan AI

Dalam pengerjaan tugas ini, saya menggunakan ChatGPT dan OpenAI Codex sebagai alat bantu.

ChatGPT membantu memahami requirement tugas, menyusun instruksi, dan meninjau dokumentasi. Sementara itu, Codex digunakan untuk memeriksa struktur proyek, membantu implementasi kode, memperbarui pengujian, dan menyusun README.

Penggunaan AI dilakukan dengan memberikan konteks repository dan requirement tugas agar hasil yang diberikan sesuai dengan kebutuhan proyek.

Namun, hasil AI tidak selalu langsung benar. AI dapat menghasilkan kode yang kurang sesuai dengan struktur proyek, melewatkan requirement, atau memberikan solusi yang belum teruji.

Salah satu contohnya adalah masalah layout yang ditemukan saat pengujian awal. Setelah diperbaiki, analyzer dan pengujian dijalankan kembali hingga berhasil.

Oleh karena itu, hasil AI tetap perlu diperiksa melalui source code dan pengujian. Pemeriksaan visual secara langsung juga masih perlu dilakukan sebelum pengumpulan.



## Pertanyaan Reflektif Tugas 7

### 1. Apa yang dimaksud dengan widget tree dan bagaimana hubungan parent-child bekerja?

Widget tree adalah struktur hierarki yang menggambarkan susunan widget dalam aplikasi Flutter. Parent merupakan widget yang menampung child, sedangkan child merupakan widget yang berada di dalam parent.

Dalam proyek ini, `MaterialApp` menampilkan `MyHomePage`, yang kemudian menggunakan `Scaffold` untuk menyusun halaman. Di dalamnya terdapat `Column`, `Row`, dan `GridView` untuk mengatur posisi komponen.

Hubungan parent-child membantu Flutter menentukan posisi, ukuran, dan susunan setiap elemen pada layar.

### 2. Sebutkan widget yang digunakan dan jelaskan fungsinya!

Beberapa widget yang digunakan dalam proyek ini antara lain:

- `MaterialApp`: mengatur konfigurasi dasar aplikasi.
- `Scaffold`: menyediakan struktur utama halaman.
- `AppBar`: menampilkan bagian atas halaman.
- `SingleChildScrollView`: memungkinkan halaman digulir.
- `Column`: menyusun widget secara vertikal.
- `Row`: menyusun widget secara horizontal.
- `Expanded`: membagi ruang yang tersedia.
- `GridView`: menyusun tombol aksi dalam bentuk grid.
- `Padding` dan `SizedBox`: mengatur jarak antarwidget.
- `Card`: menyediakan tampilan kartu.
- `Text`: menampilkan tulisan.
- `Icon`: menampilkan ikon.
- `Material`: menyediakan latar kartu.
- `InkWell`: menangani interaksi ketika kartu ditekan.
- `SnackBar`: menampilkan pesan sementara.

Selain widget bawaan, terdapat `InfoCard` dan `ItemCard` sebagai custom widget untuk menampilkan informasi profil dan tombol aksi. `ItemHomepage` merupakan model data yang menyimpan nama, ikon, dan warna tombol.

### 3. Apa fungsi MaterialApp dan mengapa digunakan sebagai root widget?

`MaterialApp` menyediakan konfigurasi dasar aplikasi dengan Material Design. Widget ini dapat mengatur tema, halaman awal, dan navigasi aplikasi.

Dalam proyek ini, `MaterialApp` digunakan di dalam `MyApp` untuk mengatur tema dan menampilkan `MyHomePage` sebagai halaman utama. Dengan demikian, widget di bawahnya dapat menggunakan konfigurasi Material yang sudah disediakan.

### 4. Apa perbedaan StatelessWidget dan StatefulWidget?

`StatelessWidget` digunakan untuk widget yang tidak memiliki state lokal yang berubah selama penggunaannya. Sementara itu, `StatefulWidget` digunakan ketika sebuah widget perlu menyimpan dan mengelola data yang dapat berubah.

Pada `StatefulWidget`, perubahan state dapat ditampilkan melalui `setState()`, yang meminta Flutter membangun ulang bagian UI terkait.

Dalam proyek ini, `MyHomePage` menggunakan `StatelessWidget` karena informasi dan susunan halaman berasal dari data yang sudah ditentukan. Interaksi tombol tetap dapat dilakukan menggunakan callback tanpa harus membuat halaman utama menjadi StatefulWidget.

### 5. Apa itu BuildContext dan mengapa penting?

`BuildContext` merupakan referensi terhadap posisi sebuah widget dalam widget tree. Context memungkinkan widget mengakses informasi atau layanan yang disediakan oleh widget di atasnya.

Dalam proyek ini, `Theme.of(context)` digunakan untuk mengambil informasi tema aplikasi. Sementara itu, `ScaffoldMessenger.of(context)` digunakan untuk mengakses layanan yang menampilkan SnackBar.

Posisi BuildContext penting agar widget dapat menemukan ancestor yang menyediakan layanan tersebut.

### 6. Apa perbedaan hot reload dan hot restart?

Hot reload memungkinkan perubahan kode Dart diterapkan tanpa menjalankan ulang seluruh aplikasi. State yang sedang digunakan umumnya tetap dipertahankan sehingga fitur ini cocok untuk melihat perubahan tampilan dengan cepat.

Hot restart menjalankan ulang aplikasi Dart dari awal sehingga state sementara akan direset. Fitur ini berguna ketika perubahan kode membutuhkan proses inisialisasi ulang.

Full restart dilakukan dengan menghentikan dan menjalankan kembali aplikasi. Biasanya diperlukan ketika terdapat perubahan konfigurasi platform, kode native, atau plugin yang tidak dapat diperbarui melalui hot reload.

Contohnya, perubahan warna kartu biasanya cukup diuji menggunakan hot reload. Namun, perubahan konfigurasi native Android atau iOS memerlukan proses build dan restart ulang.

## Rencana Pengembangan

Ke depannya, aplikasi dapat dikembangkan dengan menambahkan halaman daftar proyek, fitur tambah dan edit proyek, penyimpanan data, serta integrasi backend.

Navigasi antarhalaman dan autentikasi juga dapat ditambahkan agar setiap tombol mempunyai fungsi yang lebih lengkap.

Fitur-fitur tersebut masih berupa rencana dan belum tersedia dalam implementasi saat ini.




---

# Tugas 8 — Formulir Education dan Navigasi

Pada Tugas 8, saya menambahkan halaman formulir Education ke aplikasi portofolio. Formulir ini digunakan untuk mengisi informasi pendidikan dan menampilkan ringkasan setelah semua input berhasil divalidasi.

## Fitur yang Dibuat

- Membuat halaman Education Form menggunakan `StatefulWidget`.
- Menambahkan input nama institusi, jenjang, jurusan, tahun masuk, dan tahun lulus.
- Menambahkan validasi pada setiap input.
- Menambahkan pilihan status pendidikan masih berlangsung.
- Menambahkan penghitung karakter deskripsi maksimal 400 karakter.
- Menambahkan tombol Reset dengan konfirmasi.
- Menampilkan ringkasan data menggunakan `AlertDialog`.
- Menambahkan kartu Education pada halaman Home.
- Menambahkan menu Add Education pada Drawer.
- Menggunakan Drawer yang sama pada halaman terkait.

Data pendidikan saat ini hanya ditampilkan melalui dialog dan belum disimpan secara permanen.

## Cara Menggunakan Education Form

1. Buka formulir melalui kartu Tambah Pendidikan pada Home atau menu Add Education pada Drawer.
2. Isi informasi pendidikan yang diminta.
3. Aktifkan pilihan pendidikan masih berlangsung apabila belum lulus.
4. Isi tahun lulus apabila pendidikan sudah selesai.
5. Tekan Simpan untuk melihat ringkasan data.
6. Gunakan Reset untuk mengosongkan formulir setelah konfirmasi.

## Pertanyaan Reflektif Tugas 8

**1. Apa perbedaan Navigator.push(), Navigator.pushReplacement(), dan Navigator.pop()?**

`Navigator.push()` digunakan untuk membuka halaman baru tanpa menghapus halaman sebelumnya. `Navigator.pushReplacement()` membuka halaman baru sekaligus menggantikan halaman yang sedang aktif. Sementara itu, `Navigator.pop()` digunakan untuk menutup halaman atau dialog yang sedang terbuka.

Pada project ini, kartu Education menggunakan `Navigator.push()` untuk membuka formulir. Menu Home pada Drawer menggunakan `Navigator.pushAndRemoveUntil()` agar pengguna dapat kembali ke halaman utama tanpa menumpuk halaman sebelumnya.

**2. Bagaimana Scaffold, AppBar, dan Drawer membantu menjaga konsistensi halaman?**

`Scaffold` digunakan sebagai kerangka utama halaman, `AppBar` menampilkan bagian atas halaman, dan `Drawer` menyediakan menu navigasi. Project menggunakan komponen `LeftDrawer` yang sama pada halaman Home dan formulir. Warna indigo dari tema aplikasi juga digunakan pada beberapa halaman agar tampilannya tetap konsisten.

**3. Mengapa tata letak tersebut dipilih untuk formulir?**

Formulir menggunakan `SingleChildScrollView` agar pengguna tetap dapat mengakses seluruh input dan tombol ketika layar terbatas atau keyboard muncul.

`SafeArea` menjaga konten dari area sistem, `Padding` memberikan jarak dari tepi layar, dan `SizedBox` mengatur jarak antarinput. Dengan susunan ini, formulir lebih nyaman digunakan pada berbagai ukuran layar.

**4. Apa peran GlobalKey\<FormState>, validator, dan validate()?**

`GlobalKey<FormState>` digunakan untuk mengakses state dari widget `Form`. Setiap `validator` memeriksa nilai input dan memberikan pesan kesalahan apabila data tidak sesuai aturan.

Ketika tombol Simpan ditekan, `validate()` menjalankan seluruh validator. Contohnya, tahun masuk yang lebih besar daripada tahun lulus akan ditolak.

Keyboard numerik saja tidak cukup karena tidak memastikan angka yang dimasukkan memiliki format dan rentang yang benar. Oleh karena itu, validasi tetap diperlukan.

## Pengujian Tugas 8

Pemeriksaan :

- `flutter pub get` berhasil.
- `dart format .` berhasil.
- `flutter analyze` menghasilkan `No issues found!`.
- Seluruh 16 test berhasil dijalankan.
- Aplikasi diperiksa melalui Chrome pada ukuran normal dan 320 × 480 piksel.
- Pengujian widget mencakup validasi, navigasi, dialog, reset, dan tampilan layar kecil.


Untuk menjalankan pemeriksaan kembali:

```bash
dart format .
flutter analyze
flutter test
```

## Penggunaan AI dan Pemeriksaan Mandiri

Dalam pengerjaan Tugas 8, saya menggunakan Codex sebagai alat bantu untuk memahami instruksi tugas, memeriksa struktur project, mengembangkan formulir Education, menambahkan validasi dan navigasi, serta membantu membuat pengujian.

Hasil dari AI tetap perlu diperiksa karena AI dapat melakukan kesalahan dalam memahami struktur project atau aturan validasi. Selama proses pengerjaan, ditemukan masalah tampilan pada layar kecil dan posisi notifikasi yang menutupi bagian formulir. Perubahan untuk memperbaiki masalah tersebut dilakukan selama proses pengembangan dengan bantuan Codex.

Hal yang masih perlu saya periksa sendiri:

- [ ] Mencoba input kosong dan input yang hanya berisi spasi.
- [ ] Memeriksa validasi tahun masuk dan tahun lulus.
- [ ] Mencoba status pendidikan masih berlangsung.
- [ ] Mencoba tombol Reset dan konfirmasinya.
- [ ] Memastikan dialog menampilkan data yang benar.
- [ ] Mencoba navigasi dari Home dan Drawer.
- [ ] Memeriksa tampilan pada layar kecil atau perangkat fisik.
- [ ] Membaca kembali kode agar memahami alur program.

### Catatan Perbaikan Manual

- **Bagian yang diperiksa:** education_form.dart dan education_form_validators.dart.
- **Perubahan yang dilakukan:** Saya memeriksa kembali proses validasi formulir, terutama input kosong, spasi yang tidak diperlukan, dan urutan tahun masuk serta tahun lulus. Saya juga memastikan data dibersihkan sebelum ditampilkan pada ringkasan.
- **Alasan:** Agar data yang dimasukkan lebih konsisten dan kesalahan input dapat dicegah sebelum ditampilkan.

Setelah melakukan pemeriksaan, saya memastikan validasi berjalan sesuai aturan yang digunakan pada formulir Education.

## Rencana Pengembangan

Beberapa fitur yang masih dapat dikembangkan adalah penyimpanan data pendidikan, halaman daftar proyek, fitur edit proyek, dan autentikasi pengguna. Saat ini, data Education belum disimpan secara permanen.


---

# Tugas 9 — Flutter Backend Integration, Authentication, and CI/CD

Pada Tugas 9, aplikasi MyPortfolio Mobile dikembangkan dengan mengintegrasikan fitur Education dari Assignment 8 dengan backend Django REST Framework (DRF). Pengembangan ini melanjutkan implementasi autentikasi, integrasi backend, dan CI/CD dari Tutorial 10.

Data Education yang sebelumnya hanya ditampilkan melalui dialog sekarang dapat disimpan, ditampilkan, diperbarui, dan dihapus melalui REST API Django.

## Fitur yang Diimplementasikan

### Fitur Utama

- Model Education menggunakan JsonSerializable dan code generation.
- Menampilkan daftar Education dari backend tanpa harus login.
- Menampilkan detail setiap Education.
- Menghubungkan halaman Education dengan Home dan LeftDrawer.
- Menggunakan FutureBuilder dan RefreshIndicator.
- Menangani loading, empty, dan error state.
- Menyediakan tombol Retry ketika pengambilan data gagal.
- Menambahkan Education melalui formulir yang terintegrasi dengan backend.
- Menggunakan TokenAuthentication untuk operasi tulis.
- Menangani ApiException dan menampilkan pesan kesalahan melalui SnackBar.
- Menghapus sesi dan meminta pengguna login kembali ketika menerima HTTP 401.
- Memperbarui daftar Education setelah data berhasil disimpan.
- Menggunakan GitHub Actions untuk CI/CD dan pembuatan APK release.

### Fitur Tambahan

Selain memenuhi persyaratan minimum tugas, terdapat beberapa fitur tambahan:

- Mengedit Education menggunakan HTTP PATCH.
- Menghapus Education menggunakan HTTP DELETE.
- Menampilkan formulir edit yang sudah terisi data sebelumnya.
- Menampilkan dialog konfirmasi sebelum menghapus data.
- Menerapkan pembatasan akses berdasarkan permission pengguna.
- Menambahkan unit test untuk model Education.
- Menambahkan unit test ApiClient menggunakan MockClient.
- Menambahkan widget test untuk fitur Education.
- Menambahkan pengujian backend untuk validasi dan permission.

## Teknologi yang Digunakan

| Teknologi | Kegunaan |
|---|---|
| Flutter 3.47.9 | Framework aplikasi mobile |
| Dart 3.13.7 | Bahasa pemrograman |
| Django 5.2 | Framework backend |
| Django REST Framework | REST API dan autentikasi |
| Provider | Pengelolaan dependency dan state |
| json_annotation | Anotasi serialisasi JSON |
| json_serializable | Pembuatan kode serialisasi |
| build_runner | Menjalankan code generation |
| http | Mengirim HTTP request |
| flutter_test | Pengujian aplikasi Flutter |
| MockClient | Pengujian HTTP request tanpa server langsung |
| GitHub Actions | Otomatisasi CI/CD |

## Backend dan REST API

Repository backend Django:

https://github.com/arkadarma/myportofolio/tree/tugas-9

Backend deployment:

https://i-komang54-myportofolio.pws.cs.ui.ac.id/

Endpoint Education:

https://i-komang54-myportofolio.pws.cs.ui.ac.id/api/v1/education/

### Daftar Endpoint

| Method | Endpoint | Akses |
|---|---|---|
| GET | `/api/v1/education/` | Publik |
| GET | `/api/v1/education/<uuid>/` | Publik |
| POST | `/api/v1/education/` | Pemilik |
| PATCH | `/api/v1/education/<uuid>/` | Pemilik atau Editor |
| DELETE | `/api/v1/education/<uuid>/` | Pemilik |
| GET | `/api/v1/education/permissions/` | Pengguna terautentikasi |
| POST | `/api/v1/auth/token/` | Login |
| POST | `/api/v1/auth/logout/` | Pengguna terautentikasi |

Operasi baca dapat dilakukan tanpa login, sedangkan operasi tulis memerlukan autentikasi dan permission yang sesuai. Permission tetap diperiksa pada backend sehingga pembatasan akses tidak hanya bergantung pada antarmuka Flutter.

## Struktur Proyek

Beberapa file utama yang digunakan dalam pengembangan Tugas 9:

```text
lib/
├── main.dart
├── models/
│   ├── education.dart
│   └── education.g.dart
├── screens/
│   ├── education_list_screen.dart
│   ├── education_detail_screen.dart
│   ├── education_form.dart
│   └── menu.dart
├── services/
│   ├── api_client.dart
│   └── auth_state.dart
└── widgets/
    ├── education_fields.dart
    ├── education_summary_dialog.dart
    ├── education_write_error.dart
    └── left_drawer.dart

test/
├── education_test.dart
├── education_api_client_test.dart
├── education_widget_test.dart
└── widget_test.dart

.github/
└── workflows/
    └── main.yaml
```

File `education.g.dart` merupakan hasil code generation sehingga tidak dimasukkan ke repository GitHub.

Model digunakan untuk merepresentasikan data Education. ApiClient bertanggung jawab atas komunikasi dengan backend, sedangkan AuthState mengelola sesi autentikasi. Keduanya disediakan melalui MultiProvider agar dapat diakses oleh widget yang membutuhkan.

## Instalasi dan Menjalankan Aplikasi

### 1. Clone Repository

Pastikan Flutter SDK dan Git sudah terpasang.

```bash
git clone -b tugas-9 https://github.com/arkadarma/myportofolio_mobile.git
cd myportofolio_mobile
```

### 2. Instal Dependency

```bash
flutter pub get
```

### 3. Jalankan Code Generation

```bash
dart run build_runner build --delete-conflicting-outputs
```

Perintah tersebut menghasilkan file serialisasi JSON yang dibutuhkan oleh aplikasi.

File hasil code generation tidak disimpan di Git sehingga perlu dihasilkan kembali setelah melakukan clone repository.

### 4. Menjalankan Aplikasi dengan Backend Deployment

```bash
flutter run -d chrome --dart-define=API_BASE_URL=https://i-komang54-myportofolio.pws.cs.ui.ac.id
```

API_BASE_URL digunakan untuk menentukan alamat backend yang akan diakses oleh aplikasi tanpa perlu mengubah source code.

### 5. Menjalankan Aplikasi dengan Backend Lokal

Clone repository Django:

```bash
git clone -b tugas-9 https://github.com/arkadarma/myportofolio.git
cd myportofolio
```

Setelah environment dan dependency backend disiapkan, jalankan migrasi dan server Django:

```bash
python manage.py migrate
python manage.py runserver 127.0.0.1:8000
```

Jalankan Flutter melalui Chrome:

```bash
flutter run -d chrome --dart-define=API_BASE_URL=http://127.0.0.1:8000
```

Jika menggunakan emulator Android:

```bash
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8000
```

Alamat 10.0.2.2 digunakan oleh emulator Android untuk mengakses localhost pada komputer host.

## Cara Kerja Aplikasi

### Menampilkan Education

Pengguna dapat membuka halaman daftar Education melalui Home atau Drawer tanpa melakukan login.

Education List Screen mengambil data dari backend melalui ApiClient. FutureBuilder digunakan untuk menampilkan hasil pengambilan data sesuai dengan kondisi loading, berhasil, kosong, atau gagal.

Pengguna dapat memilih salah satu Education untuk melihat informasi secara lebih lengkap pada halaman detail.

### Menambahkan Education

Ketika pengguna ingin menambahkan Education, aplikasi memeriksa status autentikasi melalui ensureLoggedIn(context).

Jika belum login, pengguna akan diarahkan ke halaman login. Setelah berhasil login, pengguna dapat mengisi formulir Education.

Ketika tombol Save ditekan dan seluruh input valid, aplikasi mengirim HTTP POST dengan menyertakan token autentikasi.

Setelah penyimpanan berhasil, daftar Education diperbarui agar data baru langsung ditampilkan.

### Mengedit dan Menghapus Education

Pengguna dengan permission yang sesuai dapat melakukan pengeditan menggunakan HTTP PATCH.

Formulir edit menampilkan data sebelumnya sehingga pengguna tidak perlu mengisi ulang seluruh informasi.

Penghapusan dilakukan menggunakan HTTP DELETE setelah pengguna memberikan konfirmasi melalui dialog.

### Penanganan Kesalahan

ApiClient menggunakan ApiException untuk menangani respons HTTP yang tidak berhasil.

Aplikasi menampilkan pesan kesalahan melalui SnackBar. Jika menerima HTTP 401, sesi yang sudah tidak valid akan dihapus dan pengguna diminta login kembali.

HTTP 403 menunjukkan bahwa pengguna tidak memiliki permission yang diperlukan untuk melakukan operasi tersebut.

## Pengujian

Perintah yang digunakan untuk melakukan pemeriksaan dan pengujian:

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
```

Pengujian backend Django:

```bash
python manage.py test
```

### Hasil Pengujian

Berdasarkan pengujian yang dijalankan selama sesi implementasi menggunakan Codex:

| Pengujian | Hasil |
|---|---|
| Dart formatting | Lulus, 28 file diperiksa |
| Flutter analyze | No issues found |
| Flutter test | 38 lulus, 0 gagal |
| Django test | 73 lulus, 0 gagal |
| GitHub Actions build | Success |
| GitHub Actions build_apk | Success |
| APK release | Berhasil dibuat |

Sebanyak 16 pengujian Education baru ditambahkan pada Flutter dan 7 pengujian API Education baru ditambahkan pada Django.

Pengujian mencakup:

- Serialisasi dan deserialisasi Education.
- Nilai default dan field opsional.
- GET tanpa autentikasi.
- POST, PATCH, dan DELETE dengan autentikasi.
- Penggunaan Authorization header.
- Penanganan respons HTTP non-2xx.
- Penanganan HTTP 401.
- Validasi formulir.
- Loading, empty, dan error state.
- Navigasi halaman Education.
- Pembatasan akses berdasarkan permission.
- Pengujian regresi terhadap fitur sebelumnya.

### Pengujian End-to-End

Pengujian integrasi dengan backend Django lokal mencakup proses membaca, menambahkan, mengedit, dan menghapus Education.

Pengujian HTTP 401 dilakukan dengan mencabut token akun pengujian melalui Django shell. Ketika formulir dikirim menggunakan token yang sudah tidak valid, aplikasi menghapus sesi dan meminta pengguna login kembali.

Pengujian juga mencakup penolakan operasi tulis oleh pengguna yang tidak memiliki permission, pembatalan penghapusan, Retry, logout, dan RefreshIndicator.

Backend deployment berhasil diakses melalui HTTPS. Endpoint GET Education menghasilkan HTTP 200, sedangkan POST tanpa autentikasi menghasilkan HTTP 401.

Pengujian operasi tulis menggunakan akun terautentikasi dilakukan pada backend lokal. Operasi tulis menggunakan akun pada backend produksi masih perlu diverifikasi secara langsung.

## CI/CD

Proyek menggunakan GitHub Actions dengan konfigurasi workflow pada `.github/workflows/main.yaml`.

Pipeline terdiri dari dua job utama:

### build

Job build menggunakan very_good_workflows untuk:

- Menyiapkan Flutter SDK.
- Menginstal dependency.
- Menjalankan code generation.
- Memeriksa formatting.
- Menjalankan static analysis.
- Menjalankan automated testing.

### build_apk

Job build_apk dijalankan setelah job build berhasil.

Job ini menginstal dependency, menjalankan code generation kembali, membangun APK release dengan alamat backend deployment, dan mengunggah APK sebagai artefak bernama `app-release-apk`.

APK juga dapat dibuat secara lokal menggunakan:

```bash
flutter build apk --release --dart-define=API_BASE_URL=https://i-komang54-myportofolio.pws.cs.ui.ac.id
```

Hasil GitHub Actions:

https://github.com/arkadarma/myportofolio_mobile/actions/runs/46175135901

Artefak APK:

https://github.com/arkadarma/myportofolio_mobile/actions/runs/46175135901/artifacts/15275268412

### Assignment 9

**1. Mengapa kita menggunakan @JsonSerializable(fieldRename: FieldRename.snake) dan @JsonKey(includeToJson: false) alih-alih mengirim objek Map<String, dynamic> mentah langsung dari widget? Jelaskan satu bug yang dicegah atau dapat dicegah oleh pendekatan ini pada model bagianmu.**

@JsonSerializable digunakan untuk menghasilkan kode serialisasi dan deserialisasi JSON secara otomatis berdasarkan struktur model Dart.

FieldRename.snake digunakan karena penamaan atribut pada Dart umumnya menggunakan camelCase, sedangkan backend Django menggunakan snake_case.

Sebagai contoh, model Education menggunakan atribut startYear, graduationYear, dan isOngoing. Dengan FieldRename.snake, atribut tersebut secara otomatis dikonversi menjadi start_year, graduation_year, dan is_ongoing ketika dikirim ke backend.

Jika menggunakan Map<String, dynamic> secara manual, terdapat kemungkinan terjadi kesalahan penamaan key. Misalnya, widget mengirim startYear, padahal serializer Django mengharapkan start_year. Kesalahan tersebut dapat menyebabkan validasi gagal atau data tidak diproses sebagaimana mestinya.

@JsonKey(includeToJson: false) digunakan pada atribut id karena UUID Education ditentukan oleh server. ID tetap dapat dibaca dari respons backend, tetapi tidak disertakan dalam JSON ketika melakukan operasi tulis.

Penggunaan model juga membantu menjaga konsistensi tipe data. Sebagai contoh, startYear menggunakan int, graduationYear dapat bernilai null, dan isOngoing memiliki nilai default false.

Dengan demikian, widget tidak perlu menyusun JSON secara manual dan risiko kesalahan penamaan field maupun tipe data dapat dikurangi.

**2. Mengapa Future yang diteruskan ke FutureBuilder harus diinisialisasi di dalam initState() alih-alih langsung di dalam build(), dan mengapa ApiClient sebaiknya melempar ApiException daripada mengembalikan null pada respons HTTP non-2xx?**

Method build() dapat dipanggil berkali-kali oleh Flutter, misalnya ketika terjadi perubahan state, perubahan tema, atau pembangunan ulang widget.

Jika Future dibuat langsung di dalam build(), setiap proses pembangunan ulang widget berpotensi menghasilkan HTTP request baru. Hal tersebut dapat menyebabkan request yang tidak diperlukan, penggunaan jaringan yang berlebihan, dan tampilan loading yang muncul berulang kali.

Pada Education List Screen, Future diinisialisasi melalui initState() sehingga pengambilan data awal dilakukan ketika state halaman pertama kali dibuat.

Future baru hanya dibuat ketika diperlukan, seperti saat pengguna menekan Retry, melakukan refresh, atau setelah operasi tambah, edit, dan hapus berhasil.

ApiClient sebaiknya melempar ApiException karena respons HTTP yang gagal perlu dibedakan dari respons yang berhasil tetapi tidak memiliki data.

Jika ApiClient hanya mengembalikan null, aplikasi akan kesulitan membedakan apakah data memang tidak tersedia, pengguna belum terautentikasi, pengguna tidak memiliki permission, atau server mengalami masalah.

ApiException menyimpan informasi seperti status HTTP dan pesan kesalahan sehingga aplikasi dapat menentukan tindakan yang sesuai.

Sebagai contoh, HTTP 401 menyebabkan aplikasi menghapus sesi yang tidak valid dan meminta pengguna login kembali, sedangkan HTTP 403 menunjukkan bahwa pengguna tidak memiliki permission.

Pendekatan ini membuat penanganan error lebih jelas dan membantu aplikasi memberikan respons yang sesuai kepada pengguna.

**3. Bandingkan SessionAuthentication milik Django (dari Tutorial 04/07) dengan TokenAuthentication milik DRF (dari Tutorial 10). Mengapa myportfolio_mobile menggunakan TokenAuthentication sementara SessionAuthentication tetap diaktifkan pada backend Django?**

SessionAuthentication menggunakan sesi yang disimpan pada server. Setelah pengguna berhasil login, browser menyimpan session cookie yang digunakan untuk mengidentifikasi pengguna pada request berikutnya.

Mekanisme ini sesuai untuk aplikasi web Django karena browser dapat mengelola cookie secara otomatis. Untuk operasi yang mengubah data, SessionAuthentication juga berkaitan dengan perlindungan CSRF.

Sementara itu, TokenAuthentication menggunakan token yang diberikan oleh backend setelah pengguna berhasil melakukan login.

Pada setiap request yang membutuhkan autentikasi, aplikasi mengirim token melalui HTTP header:

```text
Authorization: Token <key>
```

MyPortfolio Mobile menggunakan TokenAuthentication karena Flutter berkomunikasi dengan backend sebagai aplikasi client melalui REST API.

Token disimpan dan dikelola melalui AuthState selama sesi aplikasi. ApiClient menggunakan token tersebut untuk melakukan operasi seperti POST, PATCH, dan DELETE Education.

SessionAuthentication tetap diaktifkan pada backend karena proyek Django juga memiliki antarmuka web yang menggunakan mekanisme autentikasi berbasis sesi.

Dengan mempertahankan kedua metode autentikasi, backend dapat melayani aplikasi web Django dan aplikasi mobile Flutter sesuai dengan kebutuhan masing-masing.

Meskipun metode autentikasinya berbeda, permission pada backend tetap menentukan operasi apa saja yang dapat dilakukan oleh pengguna. Token juga harus dikirim melalui koneksi HTTPS pada lingkungan produksi agar tidak mudah disadap.

**4. Jelaskan peran job build (very_good_workflows) dan build_apk dalam pipeline .github/workflows/main.yaml milikmu (termasuk pemeriksaan apa saja yang dijalankan very_good_workflows di balik layar). Mengapa berkas *.g.dart dimasukkan ke .gitignore meskipun CI membutuhkannya untuk menganalisis dan membangun aplikasi?**

Job build menggunakan reusable workflow dari very_good_workflows untuk melakukan pemeriksaan kualitas kode secara otomatis.

Pada konfigurasi proyek ini, workflow menyiapkan Flutter SDK, menginstal dependency, menjalankan perintah setup untuk code generation, memeriksa formatting, menjalankan static analysis, dan menjalankan automated testing.

Pemeriksaan formatting memastikan kode mengikuti standar format Dart. Static analysis digunakan untuk mendeteksi masalah kode dan pelanggaran aturan lint. Automated testing digunakan untuk memeriksa apakah fitur aplikasi berjalan sesuai perilaku yang diharapkan.

Job build_apk bergantung pada keberhasilan job build. Dengan demikian, APK release hanya dibuat setelah pemeriksaan kode dan pengujian berhasil.

Pada job build_apk, dependency dan file hasil code generation disiapkan kembali karena job tersebut berjalan pada runner tersendiri.

Setelah itu, Flutter membangun APK release menggunakan konfigurasi API_BASE_URL yang mengarah ke backend deployment. APK diunggah sebagai artefak app-release-apk sehingga dapat diunduh melalui GitHub Actions.

File *.g.dart dimasukkan ke .gitignore karena merupakan file yang dihasilkan secara otomatis oleh build_runner, bukan source code yang ditulis secara langsung.

Menyimpan file hasil code generation di Git dapat menyebabkan perubahan yang tidak diperlukan, konflik ketika melakukan merge, dan ketidaksesuaian antara model dengan kode hasil generasi.

Walaupun tidak disimpan di repository, file tersebut tetap diperlukan oleh aplikasi karena berisi implementasi fungsi serialisasi dan deserialisasi.

Oleh karena itu, workflow menjalankan build_runner sebelum proses analisis, pengujian, dan pembuatan APK.

File hasil generasi juga dikecualikan melalui analysis_options.yaml agar pemeriksaan lint difokuskan pada source code yang ditulis dan dipelihara oleh pengembang.

Dengan pendekatan tersebut, repository tetap bersih dan proses build dapat direproduksi pada lingkungan lokal maupun GitHub Actions.

## Penggunaan AI dan Pemeriksaan Mandiri

Dalam pengerjaan Assignment 9, saya menggunakan ChatGPT sebagai alat bantu pengembangan.

ChatGPT digunakan untuk membantu memahami instruksi tugas, menganalisis rubrik penilaian, dan membantu menyusun dokumentasi README.

Strategi prompting yang digunakan adalah memberikan PDF tugas, konteks repository, commit awal Tutorial 10, checklist persyaratan, serta target berdasarkan rubrik penilaian.

Saya juga memberikan batasan agar Chatgpt tidak langsung kasih tau jawabannya tapi menuntun saya agar saya juga bisa mengerti.

Penggunaan AI tidak selalu menghasilkan implementasi yang langsung benar. Oleh karena itu, proses implementasi disertai pengujian dan perbaikan secara bertahap.

### Kendala dan Perbaikan

Beberapa masalah yang ditemukan selama pengembangan dengan bantuan Codex:

| Kendala | Perbaikan |
|---|---|
| Callback setState mengembalikan Future | Memisahkan operasi asynchronous dari pembaruan state agar callback setState tetap sinkron |
| Informasi detail kurang terbaca oleh pembaca layar | Memperbaiki komponen tampilan dan aksesibilitas |
| Build Gradle terkendala lokasi file pada iCloud | Menggunakan salinan build yang terisolasi |
| Flag build_runner lama tidak lagi diperlukan pada versi yang digunakan | Memastikan code generation tetap menghasilkan file yang diperlukan |
| Push workflow terkendala scope token Git | Menggunakan konektor GitHub yang telah terotorisasi |

Permasalahan tersebut menunjukkan bahwa AI tetap dapat menghasilkan kode yang memiliki kesalahan atau mengalami kendala akibat perbedaan lingkungan pengembangan.

Hasil AI perlu diperiksa melalui source code, automated testing, static analysis, dan pengujian langsung terhadap aplikasi. Keberhasilan sebuah perintah atau pengujian juga tidak secara otomatis membuktikan bahwa seluruh perilaku aplikasi sudah benar pada setiap lingkungan.

### Pemeriksaan Mandiri

Beberapa hal yang perlu saya verifikasi secara langsung sebelum pengumpulan:

- [ ] Menjalankan aplikasi dengan backend deployment.
- [ ] Memeriksa daftar dan detail Education tanpa login.
- [ ] Mencoba login menggunakan akun sendiri.
- [ ] Mencoba menambahkan Education.
- [ ] Mencoba mengedit Education.
- [ ] Mencoba menghapus Education.
- [ ] Memeriksa logout dan pembatasan akses.
- [ ] Membaca kembali source code dan memahami alur implementasi.
- [ ] Memastikan GitHub Actions berhasil pada commit terakhir.

AI digunakan sebagai alat bantu pengembangan. Pemahaman terhadap kode, pemeriksaan akhir, dan tanggung jawab atas hasil pengumpulan tetap menjadi tanggung jawab saya.

## Rencana Pengembangan

Beberapa fitur yang dapat dikembangkan pada masa mendatang:

- Menambahkan integrasi backend untuk bagian portofolio lainnya.
- Menambahkan fitur pencarian dan filter Education.
- Meningkatkan tampilan antarmuka aplikasi.
- Memperluas cakupan integration test.
- Mengembangkan mekanisme penyimpanan sesi autentikasi yang aman.