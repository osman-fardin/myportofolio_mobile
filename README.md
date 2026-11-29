# My Portfolio Mobile

[![CI](https://github.com/osman-fardin/myportofolio_mobile/actions/workflows/main.yaml/badge.svg?branch=main)](https://github.com/osman-fardin/myportofolio_mobile/actions/workflows/main.yaml)

Aplikasi portofolio berbasis Flutter untuk pengembangan antarmuka mobile pada
mata kuliah Pemrograman Berbasis Platform. Proyek ini dikembangkan terpisah dari
[backend Django](https://github.com/osman-fardin/myportofolio).

## Identity

- **Name:** Muhammad Osman Fardin
- **NPM:** 2506541723
- **Class:** PBP D

## Features

- Kartu informasi pemilik portofolio dan pesan sambutan.
- Lima kartu aksi: Lihat Proyek, Tambah Proyek, Lihat Pengalaman, Tambah Pengalaman, dan Logout.
- Feedback SnackBar dan warna aksi mengikuti palet navy, cloud, cloudSoft, walnut, dan copper.
- Tampilan mengikuti web: latar paper, Space Grotesk, header bergaris, dan panel About.
- Foto, tekstur latar, serta font tersedia sebagai aset lokal.
- Layout yang dapat digulir, dukungan teks diperbesar, dan aktivasi menu melalui keyboard.
- Drawer bersama untuk Home, daftar Project/Experience, kedua formulir, dan login/logout.
- Form proyek dengan validasi, dialog ringkasan, dan reset setelah konfirmasi.
- Form Experience dengan enam field, pemilih tanggal/jam, guard token, POST API,
  serta konfirmasi server dan akses kembali ke daftar.
- Reset draft Experience dengan konfirmasi; pembatalan mempertahankan isian.
- Daftar/detail proyek publik dari API Django, refresh, empty/error state, dan retry.
- Daftar/detail Experience publik, refresh/retry/empty state, dan metadata serializer.
- Login token di memori, logout dengan pencabutan token, guard kedua form,
  serta POST proyek dengan konfirmasi hanya setelah respons 201.

## Technology

- Flutter 3.47.6
- Dart 3.13.5
- Material Design
- Material UI (`material_ui`), pustaka komponen Material yang terpisah dari SDK.

## Local Setup

Clone repositori dan masuk ke direktori proyek:

```bash
git clone https://github.com/osman-fardin/myportofolio_mobile.git
cd myportofolio_mobile
```

Pastikan Flutter SDK dan Google Chrome tersedia. Periksa lingkungan pengembangan:

```bash
flutter doctor
```

Dari direktori proyek, pasang dependency dan jalankan aplikasi:

```bash
flutter pub get
dart run build_runner build
flutter run -d chrome --web-port=8774 --dart-define=API_BASE_URL=http://localhost:8000
```

## Project Structure

- `lib/main.dart`: titik masuk, pemilihan tema, dan pendaftaran lisensi font.
- `lib/config.dart`: API_BASE_URL; emulator debug memakai 10.0.2.2:8000,
  release memakai HTTPS kecuali di-override dengan --dart-define.
- `lib/models/`: model JSON Project dan Experience sesuai serializer backend.
- `lib/services/`: ApiClient HTTP dan AuthState token di memori.
- `lib/screens/project_list_screen.dart`, `project_detail_screen.dart`: data publik.
- `lib/screens/login_screen.dart`: form login dan feedback autentikasi.
- `lib/widgets/auth_guard.dart`: guard login dan logout.
- `lib/screens/menu.dart`: halaman utama dan InfoCard.
- `lib/screens/project_form.dart`: formulir proyek dan POST bertoken ke backend.
- `lib/screens/experience_form.dart`: formulir pengalaman dan POST bertoken.
- `lib/screens/experience_list_screen.dart`, `experience_detail_screen.dart`: daftar/detail publik.
- `lib/forms/experience_validation.dart`: aturan validasi input Experience.
- `lib/widgets/date_time_form_field.dart`: field tanggal/jam yang mengikuti siklus Form.
- `lib/widgets/project_card.dart`: model ItemHomepage dan widget ItemCard.
- `lib/widgets/left_drawer.dart`: drawer bersama dan pemilihan halaman tujuan.
- `lib/theme/portfolio_theme.dart`: warna dan konfigurasi tema bersama.
- `lib/widgets/portfolio_sections.dart`: bagian intro, About, dan footer.
- `assets/`: font beserta lisensi dan gambar dari web portofolio.
- `test/`: pengujian widget.
- `pubspec.yaml`: konfigurasi proyek dan dependency.
- `pubspec.lock`: versi dependency yang digunakan.
- `android/`, `ios/`, `web/`, `linux/`, `macos/`, `windows/`: konfigurasi platform.

## Testing

```bash
flutter analyze
flutter test
dart format --output=none --set-exit-if-changed lib test
```

Verifikasi Assignment 9: **116 test Flutter lulus** (32 test baru untuk
model/client Experience, daftar/detail, guard, POST dan refresh). Analyze dan
format bersih. Backend tetap 278 test lulus tanpa perubahan kode. Pengujian
menggunakan MockClient dan fixture; verifikasi browser/build dijelaskan pada
bagian integrasi dan catatan akhir tugas.

Verifikasi Tutorial 10: 84 test lulus dengan coverage, analisis statis dan format
bersih. Test memakai MockClient agar hasil tidak bergantung server live.
Test mencakup isi kartu, layout dan teks 200%, pesan aksi, tap berulang,
keyboard, warna unik, serta kontras teks/ikon pada warna terang dan gelap.
Test juga memeriksa perubahan susunan kartu dan keterjangkauan About/footer.
Sebelas test form Project mencakup input wajib, batas panjang, URL, urutan tampilan,
jenis bebas, ringkasan, reset, pembatalan dialog, dan layar 320 px/teks 200%.
Delapan test navigasi memeriksa Back dari kartu, pergantian halaman melalui drawer,
pilihan halaman aktif tanpa kehilangan draft, riwayat campuran, serta drawer
pada layar 320 px/teks 200%. Test keyboard memperhitungkan tombol drawer baru.
Test validasi Experience memeriksa teks wajib, batas judul 255 karakter Unicode,
enam kategori backend, thumbnail opsional/HTTP(S)/maksimal 200 karakter, serta
urutan tanggal dan jam termasuk perbandingan offset zona waktu.
Empat belas widget test Experience memeriksa validasi form, seluruh nilai dialog,
pembatalan picker, revalidasi waktu selesai, penghapusan waktu akhir, draft,
layar 320 px/teks 200%, serta tinggi layar yang berkurang karena keyboard.
Reset diuji pada jalur batal/setuju, termasuk seluruh teks, kategori, waktu,
error validasi, dan submit sesudah reset.
Pada checkpoint Tugas 7, interaksi dan tampilan Chrome diperiksa pada lebar
320, 390, 768, dan 1280 px. Build web saat itu berhasil menggunakan
`flutter build web --no-web-resources-cdn`;
font, gambar, dan renderer pada build yang diperiksa termuat dari server lokal.
Build web Tutorial 09 juga berhasil. Chrome diperiksa untuk drawer/form pada
390 px, dialog pada 320/390 px, serta Home/form dan browser Back pada 1280 px.
Pengisian dengan keyboard, dropdown jenis bebas, ringkasan, dan reset setelah
OK dicoba; console yang diperiksa mencatat nol error/warning. Font, renderer,
dan gambar pada sesi ini termuat lokal. Pada checkpoint Tutorial 09 tersebut,
build native belum diverifikasi.

Build web Tugas 8 berhasil dengan perintah yang sama. Chrome diperiksa pada
lebar 320, 390, dan 1280 px untuk navigasi kartu/drawer/Home, browser Back,
input invalid lalu diperbaiki, dialog ringkasan, picker tanggal/jam, serta
reset batal/setuju. Screenshot ditinjau setelah layout selesai diperbarui.
Console mencatat nol error/warning; 15 request bundle/aset lokal berhasil.
Pada checkpoint Tugas 8 tersebut belum ada build atau pengujian platform native.

## Development Progress

Proyek telah diinisialisasi pada commit `3d432c5`. Halaman utama dipisahkan ke
menu.dart sebagai StatelessWidget, dengan tema Material 3.
Halaman menampilkan tiga InfoCard (NPM, Name, Class) dengan identitas Muhammad
Osman Fardin, NPM 2506541723, kelas PBP D. Intro dan About memakai isi profil
serta gaya web yang sama. Grid aksi menjadi satu kolom pada layar sempit atau
teks besar, dua kolom pada lebar menengah, dan empat pada layar lebar. Setiap aksi menampilkan pesan
melalui SnackBar. Kartu Tambah Proyek dan Tambah Pengalaman membuka form masing-masing;
drawer menghubungkan halaman utama, daftar, dan kedua form. Lihat Proyek mengambil
data publik dari Django; Logout mencabut token dan membersihkan sesi lokal.
Project dan Experience sudah memakai API. Form Experience Tugas 8
dikembangkan menjadi pengiriman terautentikasi pada Assignment 9. Build iOS/desktop belum diverifikasi.

### Weekly Progress

| Tahap | Progres |
| --- | --- |
| Tutorial 08, 11 November 2026 | Halaman utama, identitas, tiga kartu aksi, SnackBar, dan widget test; PR #1 merged pada checkpoint `e642989`. |
| Tugas 7, 14–15 November 2026 | Warna kartu pada `050626a`, adaptasi UI web pada `9bf2248`, 15 widget test, serta enam refleksi pada README ini. |
| Tutorial 09, 17 November 2026 | Material UI pada `c882558`, pemisahan screen/widget pada `07e3c0c`, form pada `d8ad32c`, serta drawer/navigasi dengan total 31 test. |
| Assignment 9, 29 November 2026 | Integrasi Experience GET/POST, model JSON bertipe, daftar/detail publik, guard dan refresh sesudah simpan, unit/widget test, badge dan refleksi. |
| Tutorial 10, 24 November 2026 | Model/API client, daftar/detail publik, token session, guard dan POST Project, serta workflow CI/APK. Verifikasi lokal tidak membuktikan Actions/deploy sudah berjalan. |
| Tugas 8, 22 November 2026 | Validasi pada `c8a3dcf`, form Experience/picker/dialog, kartu keempat, drawer bersama dan reset dengan konfirmasi; total 64 test. |

Warna disimpan pada model ItemHomepage dan diterapkan langsung oleh ItemCard.
Palet navy `#23354D`, cloud `#526F7A`, walnut `#51372A`, dan copper `#B6643D` berasal dari
[stylesheet web portofolio](https://github.com/osman-fardin/myportofolio/blob/main/static/css/style.css).
Teks/ikon hitam atau putih dipilih berdasarkan rasio kontras terhadap warna
kartu. Test memeriksa rasio label minimal 4.5:1; ini tidak menyatakan seluruh
aplikasi sudah memenuhi semua kriteria aksesibilitas.

Font Space Grotesk disertakan bersama SIL Open Font License 1.1. Gambar dan
teks profil mengikuti repo web yang sama; sumber aset dicatat pada
[Visual Assets](assets/README.md). Tutorial 09 memakai `material_ui` sesuai
[panduan migrasi resmi Flutter](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui).
Impor aplikasi dan test memakai pustaka yang sama agar tipe komponen dan tema
konsisten. Flutter SDK tetap 3.47.6.

## Project Form

Form mengikuti field `Project` pada backend portofolio. Sejak Tutorial 10,
Simpan proyek mengirim POST bertoken ke /api/v1/projects/. Server tetap
memutuskan permission: hanya superuser/pemilik dapat membuat Project.

| Field | Aturan input |
| --- | --- |
| `title` | Nama proyek wajib, maksimal 200 karakter. |
| `project_type` | Pilihan jenis proyek; Lainnya membuka teks bebas wajib, maksimal 100 karakter. |
| `role` | Peran wajib, maksimal 100 karakter. |
| `description` | Deskripsi wajib. |
| `technologies` | Teknologi wajib, satu teknologi per baris. |
| `live_url` | URL proyek wajib, HTTP(S), maksimal 200 karakter. |
| `source_url` | URL source code opsional, HTTP(S), maksimal 200 karakter. |
| `thumbnail_path` | Path thumbnail opsional, maksimal 255 karakter. |
| `display_order` | Bilangan bulat 0–32767, nilai awal 0. |

Pilihan dropdown adalah bantuan input untuk `project_type` yang berupa teks
bebas, bukan enum baru pada backend. Validasi lokal ini tidak menggantikan
validasi backend yang tetap menjadi sumber keputusan. Isian dirapikan dengan trim;
field wajib menolak input yang hanya berisi spasi. Tombol Simpan proyek
menjalankan `FormState.validate()` dan `save()` sebelum POST. Dialog sukses
hanya dibuka setelah server memberi 201; ringkasan memakai nilai dari respons.
Menekan OK mereset seluruh input dan pilihan. Menutup dialog dengan Back atau
klik di luar dialog mempertahankan draft. Pola Form/GlobalKey mengacu pada
[panduan validasi Flutter](https://docs.flutter.dev/cookbook/forms/validation).

## Experience Form

Aturan input Experience dipisahkan dari widget. Form mengacu pada model backend:
`title`, `description`, `category`, `thumbnail`, `started_at`, dan `ended_at`.
Kategori mengikuti enam pilihan backend dengan nilai awal `full-time`.
Judul dan deskripsi wajib berisi teks; judul dibatasi 255 karakter. Thumbnail
opsional diperiksa sebagai URL HTTP(S), maksimal 200 karakter. Waktu mulai
wajib, sedangkan waktu selesai boleh kosong untuk pengalaman yang masih
berlangsung. Waktu selesai yang lebih awal ditolak; waktu yang sama diterima.

ExperienceFormPage memakai StatefulWidget, Form, dan GlobalKey<FormState>.
Simpan memvalidasi seluruh field sebelum mengirim POST bertoken ke API.
Dialog konfirmasi hanya muncul setelah respons 201 dan memakai nilai dari server.
OK atau pembatalan dialog mempertahankan draft untuk dikoreksi. Picker tanggal
diikuti picker jam; membatalkan salah satunya tidak mengubah nilai lama. Nilai
awal mulai mengikuti waktu sekarang, dan waktu selesai dapat dihapus kembali
menjadi Masih berlangsung. Perubahan mulai memvalidasi ulang waktu selesai.
Tanggal/jam ditampilkan dalam zona waktu perangkat, dengan ketelitian menit.
Reset formulir meminta konfirmasi. Batal mempertahankan draft; Reset membersihkan
teks/error, mengembalikan kategori ke Full-Time, waktu mulai ke nilai awal saat
halaman dibuka, dan waktu selesai menjadi kosong. Fitur ini hanya mengubah draft.

Komponen DateTimeFormField menggabungkan hasil [showDatePicker](https://pub.dev/documentation/material_ui/latest/material_ui/showDatePicker.html)
dan [showTimePicker](https://pub.dev/documentation/material_ui/latest/material_ui/showTimePicker.html)
sebelum memperbarui nilai FormField. Timestamp dikirim sebagai ISO 8601 UTC;
respons dikonversi ke zona perangkat saat ditampilkan. Validasi lokal tidak
menggantikan pembersihan teks, validasi, dan permission backend.

## Navigation

Drawer yang sama tersedia di Home, form Project, dan form Experience.
Memilih halaman aktif cukup menutup drawer,
sehingga draft tidak hilang. Berpindah ke tujuan lain menutup drawer dan
memakai `pushReplacement`; kartu Tambah Proyek menampilkan SnackBar lalu
memakai `push`, begitu pula kartu Tambah Pengalaman. Kedua form menyediakan
tombol Back saat dibuka dari kartu, serta drawer untuk kembali ke Home.

| Alur | Hasil riwayat |
| --- | --- |
| Home → form melalui kartu | Form ditumpuk di atas Home; Back kembali ke Home yang sama. |
| Home ↔ form melalui drawer dari root | Route teratas diganti; pergantian berulang tidak menambah tumpukan. |
| Home → form lewat kartu → Home lewat drawer | Form diganti Home baru; Home sebelumnya tetap di bawah dan dapat dijangkau dengan Back. |

`pushReplacement` mengganti satu route teratas, bukan membersihkan seluruh
riwayat. Rujukan: [navigasi dan Back](https://docs.flutter.dev/cookbook/navigation/navigation-basics)
serta [pushReplacement](https://api.flutter.dev/flutter/widgets/Navigator/pushReplacement.html).

## Tutorial 10: Backend Integration

Backend memakai repo Django yang sama. Sebelum menjalankannya, pasang requirement
baru dan jalankan migrasi bawaan authtoken dari environment Django:

```bash
cd ../myportofolio
source env/bin/activate
python -m pip install -r requirements.txt
python manage.py migrate
python manage.py runserver
```

| Endpoint | Pemakaian Flutter |
| --- | --- |
| GET /api/v1/projects/ | Publik; FutureBuilder dengan Future dibuat di initState, pull-to-refresh dan retry. |
| POST /api/v1/auth/token/ | Username/password ditukar menjadi token; token hanya disimpan di memori. |
| POST /api/v1/projects/ | Authorization: Token; hanya pemilik/superuser boleh membuat proyek. |
| POST /api/v1/auth/logout/ | Mencabut token saat ini; sesi lokal tetap dibersihkan jika server gagal. |

Form Project dijaga pada kartu, drawer, dan halaman itu sendiri. Login gagal
tetap di layar login; batal tidak membuka form. HTTP 401 menghapus sesi dan
meminta login ulang. HTTP 403 menampilkan penolakan izin tanpa menganggap akun
sebagai pemilik. Draft tetap tersedia setelah login ulang; POST tidak otomatis
diulang agar tidak membuat duplikat. Saat POST berjalan, input/tombol dinonaktifkan.
Pesan error tidak menampilkan body HTML/stack trace dari server.

Model JSON mengikuti field serializer milik proyek ini, bukan contoh
tech_stack/project_url pada PDF. id/star_count/is_starred dibaca tetapi tidak
dikirim pada POST. thumbnail_path relatif diarahkan ke /static/ backend;
gambar kosong tidak ditampilkan dan gambar gagal diberi fallback. Flutter Web
memakai WebHtmlElementStrategy.prefer untuk menampilkan gambar publik lintas
origin. Ini mengatasi gambar static Django development yang tidak memiliki
header CORS untuk canvas, tanpa memperluas CORS backend di luar API.
Pada checkpoint Tutorial 10, Experience masih memakai form lokal Tugas 8.
Integrasi Experience ditambahkan pada Assignment 9. Empat role backend dan kebijakan Projects tetap dipertahankan.

Token di memori hilang ketika aplikasi direstart/halaman direload. Tidak ada
token, password, atau database yang disertakan ke repo. Generated *.g.dart
di-ignore dan dibuat kembali setelah pub get. Generator versi saat ini tidak
memerlukan --delete-conflicting-outputs yang dicontohkan PDF.

## Assignment 9: Experience Integration

Bagian ini memakai endpoint Experience dari [repo backend Django](https://github.com/osman-fardin/myportofolio),
bukan membuat model baru. GET `/api/v1/experiences/` bersifat publik; POST
memerlukan `Authorization: Token <key>`. Login tidak mengubah permission:
Guest/Reader membaca, Editor dapat memperbarui sesuai permission backend,
sedangkan pembuatan/penghapusan tetap milik owner/superuser.

Experience memakai enam field input: title, description, category, thumbnail,
started_at, dan ended_at. ID serta metadata description_points/category_label/
is_ongoing/star_count/is_starred hanya dibaca. Thumbnail dan waktu selesai
boleh null. List memuat Future sekali pada initState, menyediakan refresh,
error/retry, dan empty state. Detail menampilkan seluruh field serializer.

Guard melindungi kartu, drawer, direct route dan pengiriman form. HTTP 401
menghapus sesi dan meminta login ulang sambil mempertahankan draft; POST tidak
diulang otomatis. HTTP 403 menampilkan penolakan izin dan mempertahankan sesi.
Selama POST, input/tombol dinonaktifkan. Konfirmasi memakai respons 201, lalu
**Lihat daftar** kembali dan memuat ulang daftar agar entri baru langsung muncul.
OK mempertahankan draft seperti perilaku form sebelumnya. Reset tetap lokal.

Backend lokal (jalankan dari repo Django):

```bash
source env/bin/activate
python -m pip install -r requirements.txt
python manage.py migrate
python manage.py runserver
```

Flutter (terminal terpisah):

```bash
flutter pub get
dart run build_runner build
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000
```

URL backend rilis yang dikonfigurasi: [PWS](https://muhammad-osman-myportofolio.pws.cs.ui.ac.id).
URL API untuk verifikasi: [Experience](https://muhammad-osman-myportofolio.pws.cs.ui.ac.id/api/v1/experiences/).
**Setelah deployment backend oleh pemilik pada 29 November 2026, API publik
sudah aktif.** GET Experience dan Projects merespons 200; daftar pada PWS
masih kosong saat diperiksa. Endpoint token merespons 400 untuk body kosong
dengan field username/password wajib, sedangkan logout tanpa autentikasi
ditolak dengan 401. Preflight untuk origin http://localhost:8774 juga diizinkan.
Pemeriksaan ini belum membuktikan login dan POST dengan akun pemilik di PWS;
alur tersebut masih perlu diverifikasi menggunakan akun pemilik/superuser.
Untuk localhost, pastikan backend berada pada port 8000;
emulator Android debug memakai 10.0.2.2:8000. URL perangkat fisik harus dapat
dijangkau perangkat, dan build release memerlukan HTTPS.

## CI and Android Artifact

.github/workflows/main.yaml memanggil very_good_workflows v2 untuk setup
generator, format, analyze dan test/coverage. Flutter dipatok 3.47.6 agar sesuai
environment lokal. Job build_apk memakai needs: build, Java 17, generator yang
sama, lalu mengunggah APK sebagai artifact app-release-apk. API_BASE_URL dapat
diatur melalui repository variable; default rilis memakai HTTPS backend PWS.
HTTP lokal hanya diaktifkan pada manifest debug Android.

```bash
dart run build_runner build
flutter test --coverage
flutter build web --no-web-resources-cdn --dart-define=API_BASE_URL=http://localhost:8000
flutter build apk --release
```

Workflow berjalan pada PR dan push ke main. Hasil Actions untuk setiap
checkpoint harus diperiksa secara terpisah dari verifikasi lokal. Deployment
backend sudah diperbarui oleh pemilik; verifikasi operasi tulis memakai akun
pemilik di PWS tetap terpisah dari hasil build. APK memakai signing debug bawaan proyek
untuk latihan, bukan konfigurasi publikasi Play Store.

Verifikasi akhir Tutorial 10: 278 test backend dan 84 test Flutter lulus;
analyze, format, build web, serta build APK release lokal berhasil. APK berukuran
sekitar 54,1 MB. Chrome diperiksa pada lebar 320, 390, dan 1280 piksel untuk
guard, login, POST 201, logout, daftar/detail, dan gambar publik. Setelah
perbaikan gambar lintas origin, sesi browser terakhir mencatat nol error/warning.
QA memakai salinan database dan akun sementara yang kemudian dibersihkan.
Build Android sudah diverifikasi, tetapi APK belum dijalankan pada perangkat;
iOS/macOS belum diverifikasi. Pada audit 29 November, Actions Tutorial 10
[run 45414250559](https://github.com/osman-fardin/myportofolio_mobile/actions/runs/45414250559)
terverifikasi sukses dan artifact app-release-apk tersedia.

Actions Assignment 9 pada
[run 46242197884](https://github.com/osman-fardin/myportofolio_mobile/actions/runs/46242197884)
terverifikasi sukses dengan artifact app-release-apk tersedia. Empat commit
fitur/dokumentasi digabung melalui
[PR #6](https://github.com/osman-fardin/myportofolio_mobile/pull/6) pada 29 November 2026.


Verifikasi lokal Assignment 9 pada 29 November: 116 test Flutter lulus,
analyze/format bersih, build web JavaScript serta APK release sekitar 54,3 MB
berhasil. Chrome pada 320/390/1280 px memeriksa daftar/detail publik, guard,
login, POST 201 dan hasil baru langsung pada daftar, token dicabut→401,
login ulang dengan draft tetap utuh tanpa POST otomatis, serta logout.
HTTP 401 sengaja muncul pada uji revokasi; sesi baca akhir mencatat nol
error/warning. Tidak ada klaim APK sudah dijalankan di perangkat Android
atau pengujian iOS/macOS. QA memakai database/akun sementara, lalu browser,
server, database dan kredensial QA dibersihkan; database asli tidak berisi
entri QA. Badge mengikuti status branch main; bukti Actions Assignment 9
di atas mengacu pada run PR yang memeriksa commit tugas tersebut.

Rujukan: [DRF TokenAuthentication](https://www.django-rest-framework.org/api-guide/authentication/#tokenauthentication),
[django-cors-headers](https://github.com/adamchainz/django-cors-headers),
[Very Good Workflows](https://github.com/VeryGoodOpenSource/very_good_workflows),
[Image.network](https://api.flutter.dev/flutter/widgets/Image/Image.network.html).

## Pertanyaan Reflektif

### Tugas 7

Jawaban ini merujuk pada checkpoint Tugas 7 (`de6f8b3`). Perubahan sesudahnya
dicatat pada Development Progress dan Project Form.

1. **Widget tree dan hubungan parent–child**

   Widget tree adalah susunan hierarkis widget yang mendeskripsikan antarmuka.
   Sebuah parent menyusun child melalui properti seperti `child`, `children`,
   atau `home`. Widget kecil dapat digabungkan menjadi komponen dan halaman.
   Contoh sebagian pohon aplikasi ini:

   ```text
   MyApp
   └── MaterialApp
       └── MyHomePage
           └── Scaffold
               ├── AppBar
               └── LayoutBuilder
                   └── SingleChildScrollView
                       └── Center → ConstrainedBox → Padding → Column
                           ├── _ProfileCards → InfoCard
                           ├── PortfolioIntro
                           ├── GridView → ItemCard
                           ├── PortfolioAbout
                           └── PortfolioFooter
   ```

   Pada layout, parent memberikan batas ukuran kepada child. Child menentukan
   ukuran dalam batas tersebut, lalu parent menentukan posisinya. Karena itu,
   lebar kartu dipengaruhi ruang dari parent, bukan hanya ukuran layar perangkat.
   `LayoutBuilder` saya gunakan untuk memilih susunan kartu berdasarkan ruang
   yang tersedia. Rujukan: [arsitektur widget](https://docs.flutter.dev/resources/architectural-overview)
   dan [aturan constraints](https://docs.flutter.dev/ui/layout/constraints).

2. **Widget yang digunakan dan fungsinya**

   Berikut widget yang ditulis langsung dalam kode aplikasi, dikelompokkan
   berdasarkan tanggung jawabnya. Widget internal yang dibuat otomatis oleh
   framework tidak dihitung sebagai komponen buatan proyek.

   | Widget buatan proyek | Fungsi |
   | --- | --- |
   | `MyApp` | Mengatur MaterialApp, tema, dan halaman awal. |
   | `MyHomePage` | Menyusun halaman utama portofolio. |
   | `_ProfileCards` | Mengatur posisi tiga kartu identitas sesuai ruang dan skala teks. |
   | `InfoCard` | Menampilkan pasangan judul dan isi informasi. |
   | `ItemCard` | Menampilkan ikon/nama aksi dan menangani penekanan kartu. |
   | `PortfolioIntro` | Menampilkan sapaan, ringkasan profil, dan tekstur latar. |
   | `PortfolioAbout` | Menampilkan foto, bio, serta program studi pada panel navy. |
   | `PortfolioFooter` | Menampilkan identitas pemilik dan institusi di bagian bawah. |

   | Widget Flutter | Fungsi dalam proyek |
   | --- | --- |
   | `MaterialApp` | Menyediakan konfigurasi aplikasi Material dan halaman awal. |
   | `Scaffold` | Menyediakan kerangka halaman untuk AppBar, body, dan SnackBar. |
   | `AppBar` | Menampilkan nama pemilik pada header. |
   | `Text` | Menampilkan identitas, judul, bio, label, dan pesan. |
   | `Icon` | Menampilkan ikon aksi serta penanda arah pada kartu horizontal. |
   | `Row` | Menyusun widget secara horizontal. |
   | `Column` | Menyusun widget secara vertikal. |
   | `Expanded` | Membagikan ruang tersisa pada anak Row. |
   | `Center` | Memusatkan child dalam ruang yang tersedia. |
   | `ConstrainedBox` | Membatasi lebar konten agar tetap nyaman pada layar lebar. |
   | `SizedBox` | Memberikan ukuran atau jarak antarbagian. |
   | `Padding` | Memberikan ruang di sekeliling child. |
   | `LayoutBuilder` | Membaca constraints parent untuk memilih susunan responsif. |
   | `SingleChildScrollView` | Membuat seluruh isi halaman dapat digulir. |
   | `GridView.count` | Menata kartu aksi dalam satu atau tiga kolom. |
   | `Card` | Menjadi permukaan kartu identitas dengan garis tepi. |
   | `Material` | Menjadi permukaan berwarna tempat efek tinta InkWell digambar. |
   | `InkWell` | Menangani tap, fokus keyboard, dan efek sentuhan kartu aksi. |
   | `SnackBar` | Menampilkan umpan balik setelah aksi ditekan. |
   | `Semantics` | Menandai peran tombol dan heading untuk teknologi bantu. |
   | `ClipRRect` | Memotong foto dan panel mengikuti sudut membulat. |
   | `Stack` | Menumpuk gambar latar dan konten di atasnya. |
   | `Positioned.fill` | Membuat gambar latar memenuhi area Stack. |
   | `Opacity` | Mengurangi intensitas gambar latar. |
   | `Image.asset` | Memuat foto dan tekstur dari aset lokal. |
   | `ColoredBox` | Memberikan warna dasar navy pada panel About. |
   | `Container` | Menggabungkan ukuran, padding, dan dekorasi bingkai foto. |
   | `AspectRatio` | Menjaga rasio tampilan foto 4:5. |
   | `DecoratedBox` | Menggambar garis pembatas footer. |

   Selain itu, `Theme` dan `MediaQuery` diakses melalui `Theme.of(context)` dan
   `MediaQuery.textScalerOf(context)` untuk membaca tema serta skala teks.
   `ScaffoldMessenger` diakses melalui `.of(context)` untuk mengelola SnackBar;
   widget pendukung ini disediakan oleh framework pada pohon aplikasi.

   `ItemHomepage` adalah model data Dart. `ThemeData`, `ColorScheme`,
   `TextStyle`, dan `EdgeInsets` adalah objek konfigurasi, bukan widget.
   `LicenseRegistry` juga bukan widget; fungsinya mendaftarkan lisensi font.
   Rujukan umum: [katalog widget Flutter](https://docs.flutter.dev/ui/widgets).

3. **Fungsi MaterialApp**

   `MaterialApp` menyediakan konfigurasi dan dukungan yang umum dibutuhkan
   aplikasi Material, seperti tema, halaman awal, navigasi, serta lokalisasi.
   Dengan konfigurasi di bagian atas pohon, widget turunannya dapat membaca
   tema yang sama melalui context. Dalam proyek ini, `MyApp` mengembalikan
   `MaterialApp` dengan `theme: PortfolioTheme.light` dan
   `home: const MyHomePage()`.

   MaterialApp lazim dipakai dekat root agar konfigurasi tersebut berlaku
   untuk seluruh halaman dan komponen Material. Contohnya, `ItemCard` dapat
   menemukan ScaffoldMessenger untuk menampilkan SnackBar. Menempatkan setiap
   kartu dalam MaterialApp tersendiri akan memecah konfigurasi aplikasi tanpa
   kebutuhan. Rujukan: [MaterialApp](https://api.flutter.dev/flutter/material/MaterialApp-class.html).

4. **StatelessWidget dan StatefulWidget**

   `StatelessWidget` cocok ketika tampilan ditentukan oleh konfigurasi dan
   context, tanpa state lokal yang perlu diubah. StatelessWidget tetap dapat
   dibangun ulang ketika konfigurasi atau dependensinya berubah. Contohnya,
   `MyHomePage` tetap stateless walaupun susunan kartu menyesuaikan ruang layar
   dan skala teks.

   `StatefulWidget` digunakan ketika komponen perlu memiliki state yang berubah
   selama digunakan, misalnya penghitung atau pilihan filter. Objek widget-nya
   tetap immutable; data yang berubah dikelola dalam objek `State`. Pemanggilan
   `setState()` memberitahukan framework bahwa tampilan perlu dibangun ulang.

   Halaman menu saya tidak lagi memiliki counter. Penekanan kartu cukup meminta
   ScaffoldMessenger menampilkan SnackBar. State untuk efek InkWell, scroll,
   dan SnackBar dikelola oleh komponen framework sehingga tidak memerlukan
   objek State baru pada MyHomePage. Rujukan:
   [StatelessWidget](https://api.flutter.dev/flutter/widgets/StatelessWidget-class.html)
   dan [StatefulWidget](https://api.flutter.dev/flutter/widgets/StatefulWidget-class.html).

5. **BuildContext**

   `BuildContext` merupakan referensi ke lokasi widget dalam pohon. Context
   penting karena pencarian dependensi mengikuti lokasi tersebut, misalnya
   `Theme.of(context)` mencari Theme terdekat di antara ancestor widget.
   Context yang diterima `build()` adalah lokasi widget yang sedang dibangun,
   bukan otomatis lokasi semua child yang akan dikembalikan oleh build.

   Dalam proyek ini, context digunakan untuk membaca tipografi dari Theme,
   skala teks dari MediaQuery, dan ScaffoldMessenger pada callback ItemCard.
   ItemCard berada di dalam pohon halaman sehingga dapat menemukan pengelola
   SnackBar di atasnya. Jika suatu pencarian membutuhkan ancestor yang baru
   dibuat di dalam build yang sama, diperlukan context dari child di bawah
   ancestor tersebut. Context juga tidak perlu disimpan sebagai data profil.
   Rujukan: [BuildContext](https://api.flutter.dev/flutter/widgets/BuildContext-class.html).

6. **Hot reload, hot restart, dan full restart**

   Pada sesi debug, **hot reload** (`r`) memasukkan perubahan Dart dan membangun
   ulang widget sambil mempertahankan state. `main()` dan `initState()` tidak
   dijalankan ulang. Ini cocok untuk perubahan tampilan pada build.
   **Hot restart** (`R`) memulai ulang aplikasi Flutter dan state-nya, sehingga
   kode inisialisasi dijalankan kembali.

   Hot reload tidak cukup untuk perubahan yang memerlukan inisialisasi ulang,
   seperti initializer global/static atau kode baru di main. Contohnya,
   pendaftaran lisensi pada `main()` perlu restart agar dijalankan kembali.
   Perubahan struktur tertentu, seperti parameter generic atau pergantian
   enum menjadi class, juga tidak didukung hot reload.

   **Full restart** menghentikan lalu menjalankan aplikasi kembali. Ini
   diperlukan untuk perubahan kode native seperti Kotlin/Java/Swift/Objective-C.
   Untuk font/aset tugas ini, saya memverifikasi bundle melalui build web baru.
   Build release tidak memakai hot reload; perubahan perlu dibuild kembali.
   Jika hot reload ditolak karena kesalahan kompilasi, kode perlu diperbaiki
   terlebih dahulu. Rujukan: [hot reload Flutter](https://docs.flutter.dev/tools/hot-reload).

### Tugas 8

1. **Navigasi kartu, drawer, dan kembali**

   `Navigator.push()` menambahkan route ke atas stack, sedangkan
   `pushReplacement()` mengganti route paling atas. `pop()` menghapus route
   teratas, misalnya untuk kembali dari form atau menutup dialog. Kartu
   Tambah Pengalaman memakai `push()` dengan MaterialPageRoute, sehingga
   tombol Back kembali ke instance Home sebelumnya.

   Drawer dipakai bersama pada Home, Project, dan Experience. Opsi Home
   menutup drawer lalu memakai `pushReplacement()` untuk menampilkan
   MyHomePage. Alur ini juga dapat dipakai di Chrome. Memilih tujuan yang
   sedang aktif hanya menutup drawer agar draft tidak hilang.
   `pushReplacement()` tetap menyisakan route di bawahnya; contoh alur
   campuran dijelaskan pada bagian Navigation. Rujukan:
   [navigasi Flutter](https://docs.flutter.dev/cookbook/navigation/navigation-basics).

2. **Struktur halaman dan tema bersama**

   `Scaffold` menyediakan kerangka halaman, `AppBar` memberi judul dan akses
   navigasi, sedangkan `LeftDrawer` menyediakan tujuan yang sama di setiap
   halaman. Form Experience memakai komponen drawer yang sama dengan Home
   dan form Project. Penambahan tujuan dilakukan pada satu komponen bersama.

   Semua halaman menerima PortfolioTheme.light dari MaterialApp. Contohnya,
   latar paper `#F7F4F0` dipakai pada Home, Project, dan Experience. Permukaan
   input tetap putih, teks memakai warna ink/walnut, dan tombol Simpan
   Experience serta header drawer memakai navy `#23354D`. Ini menjaga
   hubungan visual dengan portofolio web tanpa menyalin warna pada setiap
   widget secara terpisah.

3. **Alasan pemilihan layout formulir**

   Form memakai Column satu arah karena judul, deskripsi, kategori, URL, dan
   waktu lebih mudah diisi berurutan. ConstrainedBox membatasi lebar konten
   menjadi 720 piksel pada layar lebar. Padding memberi ruang dari tepi
   layar, sedangkan SizedBox memisahkan field dan tombol agar tidak rapat.

   SingleChildScrollView membuat semua input, Simpan, dan Reset formulir
   dapat dijangkau ketika layar sempit atau keyboard muncul. Scaffold tetap
   menyesuaikan body terhadap keyboard. Tombol pada field tanggal memakai
   Wrap agar dapat turun baris, dan isi dialog juga dapat digulir ketika
   deskripsi panjang. Test memeriksa layar 320 piksel dengan teks 200% serta
   layar 390 piksel dengan viewInsets keyboard 300 piksel.

4. **Validasi saat Simpan dan keterbatasan jenis input**

   GlobalKey<FormState> dibuat sekali dalam State agar tombol Simpan dapat
   mengakses form yang sama. `validate()` menjalankan validator setiap
   field. Validator mengembalikan pesan saat input salah dan `null` saat
   valid. Hanya jika semua lolos, form menjalankan `save()`/onSaved lalu
   menampilkan snapshot seluruh isian dalam AlertDialog.

   Contoh nilai yang ditolak adalah judul yang hanya berisi spasi, judul
   melebihi 255 karakter, thumbnail `javascript:alert(1)`, serta waktu selesai
   09.29 ketika mulai 09.30 pada tanggal yang sama. TextInputType.url hanya
   membantu susunan keyboard; pengguna tetap bisa menempelkan teks yang
   salah. Picker tanggal/jam juga tidak menjamin urutan dua field benar.
   Karena itu ExperienceValidation memeriksa isi dan hubungan nilainya.

   DateTimeFormField baru mengubah nilai setelah kedua picker dikonfirmasi.
   Saat mulai berubah, validator akhir dijalankan ulang. Waktu akhir kosong
   tetap valid karena berarti masih berlangsung. Rujukan:
   [form dan validasi](https://docs.flutter.dev/cookbook/forms/validation),
   [perubahan nilai FormField](https://api.flutter.dev/flutter/widgets/FormFieldState/didChange.html).

### Assignment 9

1. **Model JSON dan metadata server**

   `@JsonSerializable(fieldRename: FieldRename.snake)` memetakan `startedAt`
   menjadi `started_at` dan menghasilkan `fromJson`/`toJson` pada satu model.
   Widget menangani input/tampilan, sementara kontrak JSON berada pada
   `Experience`. `@JsonKey(includeToJson: false)` mengecualikan ID dan metadata
   yang dikelola server. Ini mengurangi risiko Map mentah dengan nama field
   salah atau payload yang membawa data read-only. Contoh bug yang dapat
   dicegah adalah mengirim `startedAt` sehingga backend mengabaikannya dan
   memakai default waktu sekarang. Unit test memeriksa key payload, ID/star
   tidak dikirim, nilai nullable, serta offset waktu yang dinormalisasi ke UTC.
   Code generation membantu pemetaan; validasi serializer tetap diperlukan.
   Rujukan: [json_serializable](https://pub.dev/packages/json_serializable).

2. **FutureBuilder dan kegagalan HTTP**

   `ExperienceListScreen` memperoleh Future pada `initState()`, sehingga
   rebuild tampilan tidak membuat GET baru. Refresh secara eksplisit mengganti
   Future melalui `setState`. Jika GET dibuat di `build()`, rebuild dapat
   mengulangi request, loading, dan trafik tanpa tindakan pengguna. Widget
   test memeriksa hitungan request saat pemuatan dan refresh.

   `ApiException` mempertahankan informasi status serta pesan yang dapat
   ditampilkan tanpa membocorkan body HTML. Nilai null tidak membedakan data
   kosong, kegagalan jaringan, token tidak valid, dan penolakan izin.
   `FutureBuilder` menangani error/retry; form memakai status 401 untuk login
   ulang dan 403 untuk pesan permission. Tidak ada dialog sukses sebelum 201.
   Rujukan: [FutureBuilder](https://api.flutter.dev/flutter/widgets/FutureBuilder-class.html).

3. **SessionAuthentication dan TokenAuthentication**

   Autentikasi sesi memakai cookie session Django dan pemeriksaan CSRF untuk
   request tulis. Ini tetap diperlukan untuk alur web/browser lama yang telah
   memakai sesi. Flutter memakai token yang diperoleh dari endpoint login
   lalu dikirim pada header `Authorization: Token ...`, sehingga tidak perlu
   mengelola cookie sesi web untuk operasi API.

   Backend mendukung keduanya tanpa mengganti permission Experience. Pada
   proyek ini token invalid mendapat 401 tanpa fallback ke cookie pengguna
   lain; request tanpa header tetap menjaga perilaku anonymous 403 lama.
   Token disimpan hanya di memori dan dibersihkan saat logout, restart/reload,
   atau 401. HTTPS tetap diperlukan untuk melindungi kredensial/token selama
   transmisi; login bukan bukti izin create untuk Reader/Editor.
   Rujukan: [DRF authentication](https://www.django-rest-framework.org/api-guide/authentication/).

4. **Pipeline build dan berkas generated**

   Job `build` memanggil reusable workflow `very_good_workflows` v2. Workflow
   memasang Flutter yang dipatok, mengambil dependency, menjalankan setup
   generator, memeriksa format dan analisis statis, lalu menjalankan test
   beserta coverage. `min_coverage: 0` tidak memberi ambang cakupan tambahan;
   keberhasilan job tetap memerlukan test lulus. MultiProvider tetap
   menyediakan ApiClient dan AuthState untuk pemisahan layanan dari UI.

   Job `build_apk` memakai `needs: build`, sehingga hanya berjalan setelah
   verifikasi sebelumnya sukses. Job ini memasang Java/Flutter, menjalankan
   pub get dan generator pada runner terpisah, membangun APK release dengan
   API_BASE_URL, lalu mengunggah artifact `app-release-apk`.

   `*.g.dart` adalah hasil yang dapat dihasilkan kembali dari model/anotasi.
   Mengabaikannya mengurangi diff serta konflik generated, tetapi mewajibkan
   generator pada setiap fresh clone dan job CI yang membutuhkannya. File
   tersebut diabaikan oleh analisis langsung, bukan berarti boleh tidak ada
   ketika library model dikompilasi. Perintah versi proyek adalah
   `dart run build_runner build`; flag lama pada contoh materi tidak diperlukan.
   Rujukan: [workflow yang digunakan](https://github.com/VeryGoodOpenSource/very_good_workflows/blob/v2/.github/workflows/flutter_package.yml).

## AI Disclosure

Saya menggunakan OpenAI Codex untuk penjelasan konsep, penyiapan proyek,
penyuntingan kode dan dokumentasi, serta pengujian aplikasi. Bantuan dokumentasi
juga mencakup penyusunan dan pemeriksaan jawaban refleksi terhadap kode aktual
serta dokumentasi resmi Flutter. Strategi yang saya gunakan adalah meminta
penjelasan memakai contoh proyek, membatasi perubahan per checkpoint, lalu
memeriksa hasil sebelum commit. Ringkasan topiknya ada pada
[AI prompt log](docs/ai-prompt-log.md).

Hasil AI tetap perlu diperiksa. Contohnya, draf test About sempat menambahkan
handle semantics ekstra yang cleanup-nya tidak sesuai urutan pemeriksaan
framework. Test dikoreksi dengan memakai semantics bawaan testWidgets, lalu
seluruh 15 test lulus. Saya juga mengarahkan pemilihan warna dan desain kembali
ke stylesheet web sendiri saat usulan awal belum sesuai gaya portofolio.
Koreksi tersebut menunjukkan bahwa penjelasan atau kode AI perlu dicocokkan
dengan perilaku nyata, sumber proyek, dan pilihan desain saya. Test serta
pemeriksaan Chrome membantu verifikasi lokal, bukan menjamin seluruh platform
sudah diuji atau tugas sudah dikumpulkan. Commit, push, merge, dan pengumpulan
saya jalankan sendiri.

Pada Tugas 8, Codex juga membantu memetakan model Experience, menulis validator,
form/picker, navigasi, reset dengan konfirmasi, test, serta draf refleksi.
Saya membatasi pekerjaan per perilaku sebelum meminta penyelesaian seluruh
checkpoint. Test picker memakai dialog tanggal dan jam asli, bukan sekadar
mengubah state dari test. Ini membantu memeriksa pembatalan dan revalidasi
waktu akhir yang tidak cukup dibuktikan oleh unit test validator saja.

Salah satu asumsi test awal perlu dikoreksi: sesudah menggulir drawer dengan
teks besar, posisi widget harus selesai diperbarui sebelum tap. Perbaikannya
ada pada sinkronisasi test, bukan menyembunyikan kegagalan tap. Validasi lokal
juga hanya memeriksa input yang direncanakan untuk form; ia tidak menggantikan
pembersihan HTML, permission, validasi server, atau pengujian platform native.

Pada Assignment 9, bantuan Codex mencakup penjelasan kontrak JSON Experience,
penyuntingan model/client, layar daftar/detail, guard dan pengiriman form,
pengujian, serta dokumentasi/refleksi. Prompt log menyajikan ringkasan konsep;
cakupan pekerjaan dicatat pada disclosure ini.

Pemeriksaan menemukan dialog sukses melampaui tinggi layar 320 piksel dengan
teks 200%; dialog diperbaiki agar judul dan kontennya dapat digulir. Assertion
test awal juga sempat memilih AbsorbPointer milik Navigator, bukan formulir.
Test diperbaiki untuk memeriksa tombol nonaktif dan callback submit yang sudah
terantre; ini menunjukkan bahwa pemilihan widget pada test juga perlu ditinjau.
Koreksi tersebut dilakukan dalam sesi bantuan dan tidak diklaim sebagai
perbaikan manual terpisah. Verifikasi lokal, hasil Actions, dan pemeriksaan
API PWS dicatat terpisah. Respons publik 200 tidak membuktikan login/POST
dengan akun pemilik di deployment sudah berhasil; pengujian tersebut tetap
memerlukan akun yang berwenang.
