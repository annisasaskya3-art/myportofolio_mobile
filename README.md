## MyPortfolio Mobile

Aplikasi portofolio berbasis Flutter yang dibuat untuk memenuhi Proyek Individu pada mata kuliah Pemrograman Berbasis Platform (PBP), Fakultas Ilmu Komputer Universitas Indonesia.

Aplikasi ini menampilkan identitas mahasiswa dan beberapa tombol interaktif yang merepresentasikan fitur portofolio.

### Identitas Mahasiswa

- Nama: Annisa Saskya Aulia
- NPM: 2506537915
- Kelas: PBP C

## Deskripsi Aplikasi

MyPortfolio Mobile adalah aplikasi sederhana yang dikembangkan dengan Flutter. Halaman utama menampilkan NPM, nama, dan kelas dalam bentuk kartu informasi (`InfoCard`).

Aplikasi memiliki tiga tombol aksi (`ItemCard`), masing-masing dengan ikon dan warna latar berbeda:

- **Lihat Proyek** (biru): merepresentasikan fitur melihat daftar proyek.
- **Tambah Proyek** (hijau): merepresentasikan fitur menambah proyek.
- **Logout** (merah): merepresentasikan tombol keluar.

Saat tombol ditekan, aplikasi menampilkan `SnackBar` dengan pesan "Kamu telah menekan tombol [Nama Tombol]!".

## Teknologi yang Digunakan

- Flutter
- Dart
- Material Design

## Struktur Proyek

```
myportofolio_mobile/
├── lib/
│   ├── main.dart
│   └── menu.dart
├── test/
│   └── widget_test.dart
├── pubspec.yaml
└── README.md
```

- `main.dart`: titik masuk aplikasi (`main()`) dan konfigurasi `MaterialApp`.
- `menu.dart`: halaman utama `MyHomePage`, komponen `InfoCard` dan `ItemCard`, serta model data `ItemHomepage`.
- `widget_test.dart`: widget test untuk memeriksa identitas, tiga tombol, dan SnackBar.

## Cara Menjalankan Aplikasi

Pastikan Flutter SDK sudah terpasang dan perangkat atau emulator tersedia.

1. Clone repositori ini:

   ```
   git clone https://github.com/annisasaskya3-art/myportofolio_mobile.git
   ```

2. Masuk ke direktori proyek:

   ```
   cd myportofolio_mobile
   ```

3. Unduh dependensi:

   ```
   flutter pub get
   ```

4. Jalankan aplikasi:

   ```
   flutter run
   ```

5. Periksa kode dengan analyzer (hasil yang diharapkan: No issues found):

   ```
   flutter analyze
   ```

6. (Opsional) Jalankan test:

   ```
   flutter test
   ```

---

### Tugas 7

1. **Apa yang dimaksud dengan widget tree pada Flutter dan bagaimana hubungan induk-anak (parent-child) bekerja antar-widget?**

   Di Flutter, hampir seluruh elemen antarmukanya adalah widget. Widget tree adalah susunan hierarki dari widget-widget di mana satu widget akar (root) bercabang ke widget-widget di bawahnya sampai ke widget paling ujung (leaf), seperti `Text` atau `Icon`.

   Hubungan parent-child bekerja dengan widget induk (parent) yang membungkus dan mengatur widget anak (child) lewat properti `child` atau `children`. Parent menentukan batasan ukuran (constraints) dan posisi bagi child, sedangkan child menentukan ukurannya sendiri di dalam batasan itu. Data seperti tema (`Theme`) juga mengalir turun dari parent ke seluruh keturunannya. Ketika sebuah widget dibangun ulang, widget di bawahnya ikut dibangun ulang.

   Widget tree pada aplikasi ini adalah sebagai berikut:

   ```
   MyApp
   └── MaterialApp
       └── MyHomePage
           └── Scaffold
               ├── AppBar
               │   └── Text ("MyPortfolio")
               └── SingleChildScrollView
                   └── Column
                       ├── Row
                       │   ├── InfoCard (NPM)
                       │   ├── InfoCard (Name)
                       │   └── InfoCard (Class)
                       ├── SizedBox
                       ├── Text (Selamat datang)
                       ├── SizedBox
                       └── GridView.count
                           ├── ItemCard (Lihat Proyek)
                           ├── ItemCard (Tambah Proyek)
                           └── ItemCard (Logout)
   ```

   Contoh Cara Membaca dan memahami: `Scaffold` adalah parent dari `AppBar` dan `SingleChildScrollView`. `Column` adalah parent dari `Row`, `Text`, dan `GridView`, sehingga ketiganya tersusun vertikal. Di dalam `InfoCard` dan `ItemCard` juga ada pohon kecil sendiri (`Card`/`Material` > `Padding` > `Column` > `Text`/`Icon`).

2. **Sebutkan semua widget yang kamu gunakan dalam proyek ini dan jelaskan fungsinya masing-masing!**

   Widget bawaan Flutter yang dipakai:

   - `MaterialApp`: root aplikasi bergaya Material Design; mengatur judul, tema, dan halaman awal (`home`).
   - `Scaffold`: kerangka dasar halaman (menyediakan `appBar` dan `body`).
   - `AppBar`: bilah judul di bagian atas halaman.
   - `SingleChildScrollView`: membuat konten bisa di-scroll jika melebihi tinggi layar.
   - `Column`: menyusun widget secara vertikal.
   - `Row`: menyusun tiga `InfoCard` secara horizontal.
   - `Expanded`: membagi lebar `Row` secara merata untuk setiap `InfoCard`.
   - `Card`: wadah bergaya kartu dengan bayangan (elevation) untuk `InfoCard`.
   - `Padding`: memberi jarak di bagian dalam widget.
   - `Text`: menampilkan teks (judul, identitas, nama tombol).
   - `SizedBox`: memberi jarak kosong antarwidget.
   - `GridView.count`: menyusun tombol dalam grid 3 kolom.
   - `Material`: permukaan dengan warna dan sudut membulat untuk latar `ItemCard`.
   - `InkWell`: area yang bisa ditekan dengan efek ripple dan menjalankan `onTap`.
   - `Icon`: menampilkan ikon pada tiap tombol.
   - `SnackBar`: pesan singkat di bagian bawah layar saat tombol ditekan.
   - `ScaffoldMessenger`: mengelola dan menampilkan `SnackBar` pada `Scaffold`.
   - `Theme` (lewat `Theme.of(context)`) dan `ThemeData`/`ColorScheme`: mengatur dan mengambil tema warna aplikasi.

   Class buatan sendiri:

   - `MyApp` (`StatelessWidget`): widget root yang membangun `MaterialApp`.
   - `MyHomePage` (`StatelessWidget`): halaman utama.
   - `InfoCard` (`StatelessWidget`): kartu informasi (judul dan isi).
   - `ItemCard` (`StatelessWidget`): kartu tombol aksi dengan warna, ikon, dan SnackBar.
   - `ItemHomepage`: bukan widget, melainkan model data (nama, ikon, warna) agar warna tiap tombol diatur lewat data, bukan if-else.

3. **Apa fungsi dari widget MaterialApp? Jelaskan mengapa widget ini umumnya digunakan sebagai root widget pada aplikasi Flutter!**

   `MaterialApp` adalah widget yang membungkus aplikasi dengan fondasi Material Design. Fungsinya antara lain mengatur judul aplikasi (`title`), tema global (`theme` dengan `ThemeData` dan `ColorScheme.fromSeed`), halaman awal (`home`), serta menyediakan sistem navigasi (`Navigator` dan `routes`), `ScaffoldMessenger`, `MediaQuery`, dan dukungan lokalisasi.

   Widget ini umumnya menjadi root karena semua layanan tersebut harus tersedia bagi seluruh widget di bawahnya. Contohnya, `Scaffold` dan `SnackBar` bergantung pada `Theme` dan `ScaffoldMessenger` yang disediakan `MaterialApp`, serta `Theme.of(context)` hanya bisa bekerja jika ada `Theme` di atasnya dalam widget tree. Dengan satu root yang mengatur tema dan navigasi, tampilan seluruh aplikasi menjadi konsisten.

4. **Jelaskan perbedaan antara StatelessWidget dan StatefulWidget! Kapan kita sebaiknya memilih StatelessWidget dan kapan harus menggunakan StatefulWidget?**

   `StatelessWidget` adalah widget tanpa state internal yang berubah. Tampilannya hanya ditentukan oleh data yang diterima lewat konstruktor, dan baru dibangun ulang jika parent-nya memberi data baru.

   `StatefulWidget` memiliki objek `State` terpisah yang menyimpan data yang bisa berubah selama aplikasi berjalan. Saat data berubah, kita memanggil `setState()` agar Flutter membangun ulang tampilan. State juga punya siklus hidup (`initState`, `dispose`, dan lainnya).

   Pilih `StatelessWidget` untuk tampilan yang tetap atau hanya bergantung pada data masukan, misalnya `InfoCard`, `ItemCard`, dan `MyHomePage` pada proyek ini. Pilih `StatefulWidget` jika tampilan harus berubah karena interaksi atau waktu, misalnya counter, form dengan input pengguna, checkbox, animasi, atau data yang dimuat secara asinkron.

5. **Apa itu BuildContext dan mengapa penting di Flutter? Bagaimana penggunaannya di dalam metode build?**

   `BuildContext` adalah referensi ke lokasi sebuah widget di dalam widget tree. Lewat context, sebuah widget dapat "melihat ke atas" pohon untuk mengakses data atau layanan yang disediakan widget leluhurnya, seperti `Theme`, `MediaQuery`, `Navigator`, dan `ScaffoldMessenger`. Setiap widget punya context-nya sendiri, dan Flutter menyediakannya sebagai parameter `build(BuildContext context)`.

   Pada proyek ini, context dipakai pada:

   - `Theme.of(context).colorScheme.primary` di `MyHomePage` untuk mengambil warna tema bagi `AppBar`.
   - `ScaffoldMessenger.of(context)` di `ItemCard` untuk menampilkan `SnackBar` saat tombol ditekan.

6. **Jelaskan konsep hot reload di Flutter dan apa perbedaannya dengan hot restart! Kapan kita tidak bisa hanya mengandalkan hot reload dan harus melakukan hot restart atau full restart?**

   **Hot reload** menyuntikkan kode yang baru diubah ke Dart VM yang sedang berjalan, lalu membangun ulang widget tree. State aplikasi dipertahankan, prosesnya sangat cepat (biasanya di bawah satu detik), dan cocok untuk menyesuaikan tampilan seperti warna, teks, dan layout.

   **Hot restart** memuat ulang seluruh kode dan menjalankan aplikasi dari awal, sehingga semua state kembali ke nilai awal. Lebih lambat dari hot reload, tetapi lebih cepat dari full restart.

   Hot reload saja tidak cukup, dan kita perlu hot restart, ketika:

   - Mengubah isi `main()` atau inisialisasi `State` (misalnya `initState`);
   - Mengubah variabel global atau `static` yang sudah terinisialisasi;
   - Mengubah `enum` atau mengubah tipe class (misalnya dari `StatelessWidget` ke `StatefulWidget`);
   - Tampilan tidak berubah sesuai ekspektasi karena state lama masih terbawa.

   Full restart (menghentikan aplikasi lalu melakukan `flutter run` kembali) diperlukan ketika:

   - Mengubah `pubspec.yaml` (menambah dependency atau asset);
   - Mengubah kode native (Kotlin/Java di Android, Swift/Objective-C di iOS) atau konfigurasi Gradle, `AndroidManifest.xml`, `Info.plist`;
   - Menambah plugin baru yang punya kode native.

---

## Penggunaan Artificial Intelligence (AI)

### Tools yang dipakai

- **ChatGPT**: membantu memahami instruksi tugas, mempelajari konsep dan struktur widget Flutter, serta saran implementasi kode.
- **Claude (Anthropic)**: dipakai untuk meninjau hasil akhir tugas terhadap deskripsi dan rubrik, serta membantu merapikan README.

### Bagian yang dibantu AI

1. Memahami fungsi widget dan hubungan antarwidget (ChatGPT).
2. Arahan menyesuaikan `ItemHomepage` dan `ItemCard`, termasuk warna berbeda pada tiap tombol (ChatGPT).
3. Memeriksa kelengkapan jawaban pertanyaan reflektif (ChatGPT).
4. Review akhir terhadap checklist tugas dan rubrik (Claude).

### Strategi prompting

Strategi prompting saya adalah meminta AI untuk menjelaskan secara rinci tentang pengetahuan-pengetahuan dasar tentang Flutter, Dart, dan komponen pembangun aplikasi mobile lainnya. Contoh: "Hai GPT, bisakah kamu menjelaskan hal-hal yang menjadi requirements di tugas 7 ini dan kasih aku contoh dengan case yang mirip agar aku lebih terbayang buat mengerjakan tugas 7 (sambil melampirkan requirements dari web PBP dan zip proyek)"

### Log / bukti penggunaan AI

https://chatgpt.com/share/6afb2bb5-c87c-83ec-854f-53c7f4218b61?ogimg=plain

### Keterbatasan AI dan perbaikan manual

- AI hanya membaca kode dan tidak dapat menjalankan aplikasi di perangkat saya; hasil akhir saya verifikasi sendiri dengan menjalankan `flutter analyze` dan `flutter run`.
- AI tidak dapat melihat riwayat commit Git saya, sehingga pengelolaan commit dan push saya lakukan sendiri secara bertahap.
- Jawaban awal dari AI terkadang kurang lengkap atau kurang tepat dengan pertanyaan tugas (contohnya, bagian hot restart/full restart belum memberi contoh kasus konkret, dan ada kesalahan jumlah class pada jawaban widget). Saya memeriksa dan memperbaikinya sendiri.

Seluruh hasil bantuan AI saya tinjau kembali dan sesuaikan dengan struktur serta kebutuhan proyek. Saya bertanggung jawab atas pemeriksaan, pemahaman, dan pengumpulan hasil akhir tugas ini.

### Tugas 8

1. Jelaskan perbedaan antara Navigator.push(), Navigator.pushReplacement(), dan Navigator.pop(). Metode apa yang digunakan untuk membuka formulir dari kartu aksi? Jelaskan juga bagaimana opsi Home di drawer membawa pengguna kembali ke halaman utama.

Navigator.push() biasa digunakan untuk membuka halaman baru di atas halaman yang sedang ditampilkan. Dengan code Navigation.push(), halaman sebelumnya akan tetap tersimpan di navigation stack sehingga pengguna dapat kembali ke halaman sebelumnya menggunakan tombol Back.

Navigator.pushReplacement() digunakan untuk membuka halaman baru sekaligus menggantikan halaman sebelumnya. Dengan demikian, pengguna tidak dapat kembali ke halaman yang telah digantikan menggunakan tombol Back.

Sementara itu, Navigator.pop() digunakan untuk menutup halaman yang sedang aktif dan kembali ke halaman sebelumnya.

Untuk membuka formulir dari kartu aksi, metode terbaik yang dapat digunakan adalah Navigator.push() karena formulir dibuka sebagai halaman baru tanpa menghilangkan halaman utama.

Opsi Home pada Drawer berfungsi mengarahkan pengguna kembali ke halaman utama portofolio. Navigasi dilakukan dengan membuka halaman Home sehingga pengguna dapat kembali mengakses informasi dan menu utama aplikasi.

2. Bagaimana susunan Scaffold, AppBar, dan Drawer membantu menjaga struktur halaman tetap konsisten? Berikan satu contoh penggunaan warna tema portofolio di lebih dari satu halaman.

Scaffold berfungsi sebagai kerangka utama halaman dalam Flutter. Di dalamnya terdapat beberapa komponen seperti AppBar sebagai bagian atas halaman dan Drawer sebagai menu navigasi samping.

Susunan tersebut membantu menjaga konsistensi tampilan karena setiap halaman dapat menggunakan struktur navigasi yang serupa. Pengguna juga lebih mudah memahami tata letak dan berpindah antarhalaman.

Contoh penggunaan warna tema portofolio adalah penggunaan warna biru pada widget tertentu, seperti AppBar dan tombol atau kartu aksi. Penggunaan warna yang konsisten pada beberapa halaman membuat tampilan aplikasi terlihat lebih seragam dan memiliki identitas visual.

3. Mengapa tata letak tersebut dipilih untuk formulir? Jelaskan peran widget pengatur jarak dan widget penggulir ketika ruang layar terbatas.

Tata letak formulir dipilih agar setiap komponen input tersusun secara vertikal dan mudah dibaca oleh pengguna. Susunan ini juga memudahkan pengguna mengisi formulir secara berurutan dari bagian atas hingga bawah.

Widget SizedBox digunakan untuk memberikan jarak antar-widget agar elemen formulir tidak terlihat terlalu berdekatan.

Sementara itu, widget SingleChildScrollView digunakan agar halaman dapat digulir ketika seluruh komponen formulir tidak muat dalam satu layar. Dengan demikian, pengguna tetap dapat mengakses seluruh bagian formulir meskipun menggunakan perangkat dengan ukuran layar yang terbatas.

4. Apa peran GlobalKey<FormState>, validator, dan validate() saat tombol Simpan ditekan? Berikan satu contoh nilai yang ditolak oleh validasi dan jelaskan mengapa memilih jenis input atau papan ketik saja belum cukup.

GlobalKey<FormState> digunakan untuk mengidentifikasi dan mengelola kondisi formulir sehingga validasi dapat dilakukan terhadap seluruh input yang berada di dalam widget Form.

validator merupakan fungsi yang digunakan untuk memeriksa apakah nilai yang dimasukkan pengguna sudah memenuhi ketentuan. Jika input tidak valid, fungsi tersebut akan mengembalikan pesan kesalahan.

Sementara itu, validate() digunakan ketika tombol Simpan ditekan untuk menjalankan seluruh fungsi validator pada formulir. Jika seluruh input valid, data dapat diproses lebih lanjut. Sebaliknya, jika terdapat input yang tidak valid, proses penyimpanan tidak dilanjutkan dan pesan kesalahan akan ditampilkan.

Contohnya, apabila suatu kolom wajib diisi, nilai kosong atau hanya berisi spasi akan ditolak karena tidak memenuhi ketentuan pengisian.

Pemilihan jenis input atau papan ketik saja belum cukup untuk menjamin validitas data. Misalnya, penggunaan papan ketik numerik memang memudahkan pengguna memasukkan angka, tetapi tidak menjamin bahwa nilai yang dimasukkan sudah sesuai dengan ketentuan aplikasi. Oleh karena itu, validator tetap diperlukan untuk memeriksa data sebelum disimpan.

### AI Disclosure

#### Tools yang dipakai

- **Claude (Anthropic)**: membantu mentracking progres dan memahami deskripsi tugas seperti apa saja yang perlu dilakukan dan dilanjutkan dari Tutorial 9 sebelumnya untuk memenuhi tugas 8, membantu merancang form Pengalaman, dan kerangka kode validasi.

#### Bagian yang dibantu AI

1. Membaca struktur proyek dan menemukan hal yang perlu dibereskan: file `lib/menu.dart` lama yang tidak terpakai, `widget_test.dart` yang masih menguji halaman lama, dan `project_form.dart` yang belum memakai drawer.
2. Membuat kerangka `ExperienceFormPage` (`lib/screens/experience_form.dart`), termasuk validator, date picker, dan `AlertDialog` ringkasan.
3. Menyusun widget test baru untuk kartu aksi, validasi form kosong, dan opsi drawer.

#### Strategi prompting

Saya melampirkan zip proyek dan deskripsi tugas dari web PBP, lalu meminta AI memeriksa kode saya terhadap checklist sebelum membuat kode baru. Contoh prompt: "Hai Claude, bantu aku cek code proyekku dong, tolong diperiksa bagian apa saja yang perlu disesuaikan agar sesuai dengan target tugas 8". Saya juga mengirim output terminal ke AI saat ada hasil yang tidak saya mengerti.

#### Log / bukti penggunaan AI

(https://claude.ai/share/0780732d-a7be-42d4-a2b0-db94550faf5e)

#### Keterbatasan AI dan perbaikan manual

- AI tidak bisa menjalankan Flutter, jadi kode awalnya belum teruji. Saya sendiri yang menjalankan `flutter pub get`, `flutter analyze`, `flutter test`, dan `flutter run -d chrome`.
- Kode dari AI memakai `import 'package:flutter/material.dart'`. Ternyata di versi Flutter saya import itu sudah deprecated, dan `flutter analyze` menemukan 7 isu. Saya memperbaikinya dengan menambah paket `material_ui` dan mengganti import di semua file, sampai analyzer memberikan output `No issues found!`.
- AI tidak bisa melihat tampilan aplikasi, jadi saya sendiri yang menguji alur: form dari kartu dan drawer, input kosong dan valid, tanggal selesai yang lebih awal dari tanggal mulai, dan tombol Home dari halaman form.
- AI tidak mengelola Git saya. Saya sendiri yang membuat commit bertahap dengan pesan yang jelas dan melakukan push.

Seluruh hasil bantuan AI saya tinjau, uji, dan sesuaikan dengan struktur proyek. Saya bertanggung jawab atas pemahaman dan pengumpulan hasil akhir tugas ini.

---

### Individual Assignment 9
1. Mengapa menggunakan `@JsonSerializable(fieldRename: FieldRename.snake)` dan `@JsonKey(includeToJson: false)`?

Saya menggunakan `json_serializable` supaya proses mengubah data antara JSON dan object Dart menjadi lebih praktis dan aman. Kalau menggunakan `Map<String, dynamic>` secara manual, nama key harus ditulis sendiri di setiap widget. Hal ini cukup rawan typo, misalnya menulis `categoryLabel` padahal backend membutuhkan `category_label`. Kesalahan seperti ini tidak terdeteksi oleh compiler dan baru diketahui ketika aplikasi dijalankan.

Dengan `FieldRename.snake`, perubahan nama dari camelCase ke snake_case dilakukan secara otomatis. Selain itu, tipe data setiap field juga bisa diperiksa sehingga lebih mudah menghindari kesalahan.

Sementara itu, `@JsonKey(includeToJson: false)` digunakan untuk field yang nilainya sudah diatur oleh server, seperti `id`, `category_label`, `started_at`, `ended_at`, dan `star_count`. Jadi, field tersebut tidak ikut dikirim ketika aplikasi melakukan POST ke backend. Hal ini juga sesuai dengan implementasi backend saya yang memang mengabaikan `started_at` dari klien.

Salah satu bug yang bisa dicegah adalah pada model `Experience`. Field `thumbnail` di Django boleh bernilai `null`, sehingga beberapa data bisa memiliki `"thumbnail": null`. Jika langsung dipaksakan menjadi `String`, aplikasi bisa mengalami error karena menerima nilai `null`. Dengan `@JsonKey(defaultValue: '')`, nilai tersebut otomatis diubah menjadi string kosong sehingga aplikasi tetap bisa menampilkan daftar pengalaman tanpa crash.

2. Mengapa Future untuk `FutureBuilder` dibuat di `initState()` dan mengapa `ApiClient` menggunakan `ApiException`?

Future dibuat di dalam `initState()` supaya request API tidak dilakukan berulang kali setiap halaman mengalami rebuild. Dalam Flutter, `build()` bisa dipanggil berkali-kali, misalnya ketika ada perubahan tampilan, pemanggilan `setState()`, atau perubahan dari parent widget.

Kalau Future dibuat langsung di dalam `build()`, setiap rebuild bisa memicu request HTTP baru. Akibatnya, loading bisa muncul berulang kali dan server menerima request yang sebenarnya tidak diperlukan.

Dengan menyimpan Future di `initState()`, request cukup dilakukan sekali ketika halaman pertama kali dibuat. Jika ingin mengambil data kembali, saya bisa memanggil `_reload()`, misalnya ketika pengguna melakukan pull-to-refresh atau menekan tombol Retry.

Selain itu, `ApiClient` menggunakan `ApiException` daripada mengembalikan `null` ketika terjadi kesalahan. Alasannya, setiap kegagalan API bisa memiliki penyebab yang berbeda. Misalnya, status 401 berarti autentikasi bermasalah, 403 berarti pengguna tidak memiliki izin, sedangkan 500 menunjukkan adanya masalah pada server.

Dengan `ApiException(statusCode, message)`, informasi mengenai status dan pesan error tetap bisa diteruskan ke halaman yang memanggil API. Aplikasi kemudian bisa memberikan penanganan yang sesuai, seperti menghapus sesi dan meminta pengguna login kembali ketika mendapat 401, atau menampilkan pesan error dari DRF melalui `SnackBar`.

Pada halaman daftar, error tersebut juga bisa ditangkap melalui `snapshot.hasError` di `FutureBuilder`, sehingga pengguna dapat mencoba memuat ulang data menggunakan tombol Retry.

3. Apa perbedaan `SessionAuthentication` dan `TokenAuthentication`, serta mengapa mobile menggunakan token?

`SessionAuthentication` menggunakan session yang disimpan di server. Ketika pengguna login melalui browser, browser akan menyimpan cookie `sessionid` dan mengirimkannya secara otomatis pada request berikutnya. Karena cookie dikirim otomatis, metode ini juga membutuhkan perlindungan CSRF untuk request yang mengubah data. Oleh karena itu, session lebih cocok digunakan untuk aplikasi web.

Sementara itu, `TokenAuthentication` menggunakan token yang dikirim secara eksplisit melalui header `Authorization: Token <key>`. Metode ini lebih sesuai untuk aplikasi mobile karena Flutter dapat mengirimkan token pada setiap request tanpa bergantung pada cookie browser.

Token juga bisa dicabut dengan menghapus data token pengguna di Django Admin. Setelah itu, request berikutnya akan menghasilkan status 401 dan bisa ditangani oleh aplikasi.

Pada proyek saya, aplikasi mobile `myportofolio_mobile` menggunakan token authentication, sedangkan session authentication tetap diaktifkan untuk kebutuhan web. Hal ini karena halaman web seperti login Django, admin, dan `fetch()` pada `experience.html` masih menggunakan session untuk mengenali pengguna.

Jika session tidak diaktifkan, informasi seperti `is_starred` dan `can_edit` pada halaman web bisa tidak terbaca dengan benar. Dengan mengaktifkan keduanya, satu backend dapat melayani kebutuhan autentikasi web maupun mobile. DRF akan mencoba metode autentikasi berdasarkan urutan yang sudah ditentukan di `DEFAULT_AUTHENTICATION_CLASSES`.

4. Apa peran job `build` dan `build_apk`, apa saja pemeriksaan dari `very_good_workflows`, dan mengapa `*.g.dart` dimasukkan ke `.gitignore`?

Pada GitHub Actions, job build berfungsi untuk memastikan kode Flutter saya sudah memenuhi beberapa pemeriksaan sebelum aplikasi dibangun. Job ini menggunakan reusable workflow dari VeryGoodOpenSource, yaitu flutter_package.yml@v2.

Secara umum, workflow tersebut akan mengambil kode dari repository, menyiapkan Flutter, menjalankan flutter pub get, kemudian menjalankan perintah build_runner yang sudah saya konfigurasi. Setelah itu, dilakukan beberapa pemeriksaan, yaitu format kode menggunakan dart format, analisis kode menggunakan flutter analyze, dan pengujian menggunakan flutter test beserta laporan coverage.

Jika salah satu pemeriksaan gagal, job build akan dinyatakan gagal.

Sementara itu, job build_apk bertugas menghasilkan file APK yang bisa digunakan untuk instalasi aplikasi Android. Job ini hanya dijalankan jika job build berhasil, karena menggunakan needs: build. Di dalamnya, Flutter dan dependency disiapkan kembali, kemudian build_runner dijalankan dan aplikasi dibangun menggunakan perintah flutter build apk --release. Hasil akhirnya berupa app-release.apk yang diunggah sebagai artifact bernama app-release-apk dan bisa diunduh melalui halaman GitHub Actions.

Untuk file *.g.dart, saya memasukkannya ke .gitignore karena file tersebut merupakan hasil generate otomatis dari json_serializable, bukan file yang perlu diedit secara langsung. File ini bisa dibuat kembali menggunakan build_runner berdasarkan model dan konfigurasi dependency di proyek.

Jika ikut di-commit, file tersebut berpotensi membuat perubahan Git menjadi lebih ramai dan menimbulkan konflik ketika model mengalami perubahan. Oleh karena itu, cukup file sumbernya saja yang disimpan di repository. Nantinya, GitHub Actions akan membuat ulang file *.g.dart sebelum melakukan analisis maupun build, sehingga proses CI tetap bisa berjalan dengan baik.

### AI Disclosure (Assignment 9)

#### Tools yang dipakai

- **Claude (Anthropic)**: membantu menerapkan pola Tutorial 10 pada bagian Experience dengan kasus yang mirip dari file portofolio

#### Bagian yang dibantu AI

1. Membaca kedua repositori (Django dan Flutter) dan memetakan field `Experience` di `serializers.py` ke model Dart.
2. `lib/models/experience.dart` (`@JsonSerializable`, `includeToJson: false`, default untuk `thumbnail` yang bisa `null`).
3. Metode `getExperiences()` dan `createExperience()` di `ApiClient`, serta `ApiException.displayMessage` untuk membaca pesan error DRF.
4. Pembaruan `ExperienceCard` dan `LeftDrawer`; test `MockClient` untuk `ApiClient`, test model, dan widget test.

#### Strategi prompting

Saya melampirkan zip backend Django, zip proyek Flutter, dan teks tugas dari SCELE, lalu meminta AI untuk mengecek bagian mana saja yang harus saya adjust agar sesuai dengan goals yang harus dicapai di Individual Assignment 9 ini dari proyek portofolio web dan mobile. Saya meminta AI untuk membaca kode saya terlebih dahulu sebelum menulis kode baru. Contoh prompt: "bantu aku kerjain tugas mandiri terakhir di semester inih dongggg, tolong kasih tahu aku bagian mana yang masih kurang dan kasih aku contoh kode yang casenya serusa sama bagian yang kudu aku adjust".

#### Log / bukti penggunaan AI

(https://claude.ai/share/87688e17-a872-40e3-a45a-8bd6af5be896)

#### Keterbatasan AI dan perbaikan manual

- AI tidak bisa menjalankan Flutter maupun Django di lingkungannya, jadi kode belum pernah dieksekusi oleh AI. 
- Form Assignment 8 memiliki field Institusi, Posisi, dan tanggal mulai/selesai yang tidak ada di model Django. Karena backend sengaja menetapkan `started_at` di server, field tersebut diganti dengan `title`, `category`, `description`, dan `thumbnail` agar sesuai API. 
- Commit dan push saya lakukan sendiri secara bertahap, dan status CI hijau saya verifikasi sendiri di GitHub Actions.

Seluruh hasil bantuan AI saya tinjau, uji, dan sesuaikan dengan struktur proyek. Saya bertanggung jawab atas pemahaman dan pengumpulan hasil akhir tugas ini.
