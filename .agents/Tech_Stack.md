# Tech Stack: Eidara

> *Become who you choose to be.*

## 1. Informasi Dokumen

| Field | Value |
|---|---|
| Produk | Eidara (aplikasi mobile panduan latihan gym dan pelacak progres) |
| Dokumen | Tech_Stack_Eidara.md |
| Versi | 1.3 (Draft) |
| Penulis | Ibrahim |
| Status | Draft |
| Tanggal dibuat | 2026-12-08 |
| Terakhir diperbarui | 2026-12-08 |
| Dokumen terkait | PRD_Eidara_v1.3.md, Architecture.md, Userflow.md, Rules.md (belum disusun) |

### Riwayat perubahan

| Versi | Tanggal | Perubahan |
|---|---|---|
| 1.0 | 2026-12-08 | Draf awal. |
| 1.1 | 2026-12-08 | Memasukkan keputusan package, Application ID, target SDK, Flutter/FVM, dan risiko build iOS dari Windows. |
| 1.2 | 2026-12-08 | Memasukkan keputusan repositori GitHub publik, pipeline CI setelah struktur stabil, rekomendasi GitHub Actions sebagai CI/build iOS utama, kesiapan meminjam Mac dan iPhone untuk uji nyata, anggaran awal dan operasional Rp50.000, analitik dengan persetujuan eksplisit, serta rekomendasi Drift untuk data sesi aktif terstruktur (menunggu validasi implementasi). Menetapkan `material_ui` secara bersyarat setelah validasi awal. |
| 1.3 | 2026-12-08 | Mengubah rekomendasi penyimpanan lokal dari Drift ke Hive Community Edition (Hive CE) berdasarkan familiaritas pengembang dan kecocokan kebutuhan MVP; memperbarui package, generator, strategi penyimpanan agregat sesi, persyaratan persistensi/flush, query Progress, serta risiko NoSQL dan konflik lintas perangkat. |

### Catatan metode dan versi

- Dokumen ini mencatat **teknologi yang dipilih, alasannya, dan hal yang perlu diwaspadai**. Struktur kode dan alur data dibahas di Architecture.md.
- Versi package **tidak dikunci di sini**. Versi cepat berubah, jadi pasang dengan `flutter pub add`, lalu kunci hasilnya lewat `pubspec.lock` yang di-commit. Angka versi dalam dokumen ini hanya menunjukkan **generasi (major)** yang saya baca dari sumber resmi pada 2026-12-08.
- Tanda **[Verifikasi]** berarti belum diperiksa ke sumber resmi dan harus dicek saat setup proyek. Tanda **[TBD]** berarti keputusan belum diambil (keputusan yang sudah dan belum diambil ada di bagian 15).
- Label status: **Dipilih** (keputusan Ibrahim), **Direkomendasikan** (usulan di dokumen ini), **Opsional** (boleh ditambahkan bila perlu), **Ditunda** (bukan untuk rilis awal).

## 2. Ringkasan Keputusan

| Area | Pilihan | Status |
|---|---|---|
| Framework | Flutter 3.50 (Dart 3.14) via FVM | Dipilih |
| Platform rilis | Android dan iOS | Dipilih (PRD Q-002) |
| Arsitektur | Clean Architecture, feature-first | Dipilih |
| State management | flutter_bloc (**Cubit-only**) | Dipilih (selaras `Rules.md`) |
| Routing | auto_route | Dipilih |
| Lokalisasi | slang (Indonesia dan Inggris) | Dipilih |
| Dependency injection | get_it dan injectable | Dipilih |
| Model data | freezed dan json_serializable | Dipilih |
| Penanganan error | Sealed class `Result` buatan sendiri | Dipilih |
| Lint | very_good_analysis | Dipilih |
| Application ID dan Bundle ID | `com.ibrahimkayyis.eidara` (prod), `.dev` untuk dev | Dipilih |
| Ukuran UI responsif | flutter_screenutil | Dipilih |
| Generasi aset dan warna | flutter_gen | Dipilih |
| Loading skeleton | shimmer | Dipilih |
| Komponen UI | `material_ui` | Dipilih bersyarat: lanjut bila validasi awal berhasil |
| Backend dan database | Firebase (Authentication, Cloud Firestore) | Dipilih (PRD Q-003) |
| Login | Email, Google, dan Apple (iOS) | Dipilih (PRD FR-001, FR-002, FR-006) |
| Katalog gerakan | File JSON berversi di dalam aplikasi | Dipilih |
| Data latihan lokal (program, sesi aktif, riwayat, set) | Hive Community Edition (Hive CE) | Dipilih secara provisional; validasi persistensi dan query wajib |
| Notifikasi dan timer | Notifikasi lokal terjadwal | Direkomendasikan |
| Crash reporting | Firebase Crashlytics | Direkomendasikan |
| Analitik | Firebase Analytics, opt-in setelah persetujuan eksplisit | Dipilih dengan syarat privasi dan consent siap |
| Fitur AI | Firebase AI Logic (Gemini) | Ditunda (tahap akhir, PRD Q-012) |

## 3. Prinsip Pemilihan Teknologi

1. **Gratis dan dapat diprediksi.** Rilis awal gratis tanpa pemasukan, jadi layanan berbayar tidak boleh menjadi fondasi (PRD G6).
2. **Offline-first.** Fitur inti harus berjalan tanpa internet. Pilihan teknologi diuji terhadap skenario "di gym tanpa sinyal" (PRD F15).
3. **Generator kode dikendalikan.** Karena `injectable`, `freezed`, dan Hive CE adapter dipilih, proyek memakai generator di bawah `build_runner`: `auto_route_generator`, `injectable_generator`, `freezed`, `json_serializable`, `flutter_gen_runner`, dan `hive_ce_generator`. Setiap generator menambah waktu build dan risiko konflik versi, jadi jangan menambah generator lain tanpa alasan kuat. `slang` dijalankan lewat CLI-nya sendiri.
4. **Lapisan data dapat diganti.** Firebase hanya diakses lewat repository di lapisan data (Clean Architecture), sehingga backend bisa diganti tanpa menulis ulang fitur.
5. **Satu cara untuk satu hal.** Satu sistem state, satu sistem routing, satu sistem DI, satu sumber string.
6. **Ikuti versi stabil terbaru dan jauhi tutorial lama.** Beberapa ekosistem berubah besar pada 2026 (lihat bagian 8).

## 4. Platform dan Toolchain

| Item | Keputusan | Catatan |
|---|---|---|
| Flutter SDK | **Flutter 3.50 (stable, Dart 3.14)** via FVM | Saat ini terpasang **3.35.4 (Dart 3.9.2)** dan harus di-upgrade. Rilis FlutterFire terbaru dan shimmer 4.0.0 menuntut Flutter ≥ 3.44 (Dart ^3.12), dan `material_ui` membutuhkan Flutter ≥ 3.47. Rilis 3.50 (11 November 2026) juga menandai library Material dan Cupertino bawaan sebagai deprecated secara resmi. |
| Penguncian versi Flutter | **FVM** (versi 3.2.1 sudah terpasang) | Dipilih. Versi dikunci per proyek lewat `.fvmrc`, sehingga upgrade ke 3.50 tidak menimpa instalasi global dan proyek lain yang masih memakai 3.35.4 tidak terpengaruh. [Verifikasi sintaks perintah FVM 3.2.1] |
| Android minSdk | **24** | Android BoM 35 pada Firebase mensyaratkan minSdk 24. |
| Android targetSdk | **36** | Google Play mewajibkan aplikasi baru menargetkan Android 16 (API 36) sejak 31 Agustus 2026. Pastikan template Flutter 3.50 sudah menargetkan nilai ini di berkas Gradle Android. [Verifikasi] |
| iOS deployment target | **15.0** | Minimum Firebase Apple SDK 13, yang dipakai FlutterFire BoM 5.x. |
| Xcode dan paket iOS | Xcode ≥ **26.2**; Swift Package Manager | Firebase Apple SDK 13 tidak lagi didistribusikan lewat CocoaPods, hanya lewat Swift Package Manager, dan paketnya tidak ter-resolve di Xcode sebelum 26.2. Pastikan dukungan Swift Package Manager aktif di proyek Flutter. [Verifikasi saat setup] |
| Sistem operasi pengembangan | Windows | Build iOS melalui GitHub Actions macOS runner; peminjaman Mac dan iPhone dilakukan saat uji nyata/signing diperlukan. Tidak ada iOS Simulator di Windows. |
| Monorepo (Melos) | Tidak dipakai | Hanya satu aplikasi; Melos tidak memberi manfaat saat ini. |
| CLI | Flutter, Firebase CLI, FlutterFire CLI | FlutterFire CLI membuat konfigurasi Firebase per platform dan per flavor. |
| Flavor | `dev` dan `prod` | Direkomendasikan: dua project Firebase terpisah agar data uji tidak tercampur dengan data nyata. |
| Identitas aplikasi | Prod: `com.ibrahimkayyis.eidara`; dev: `com.ibrahimkayyis.eidara.dev` | Android Application ID dan iOS Bundle ID memakai pola yang sama. Application ID tidak dapat diubah setelah dipublikasikan. Ketersediaan dikonfirmasi saat mendaftar di Play Console dan App Store Connect. |
| Kontrol versi | Git + GitHub (repositori publik) | `pubspec.lock` di-commit; berkas rahasia (keystore, sertifikat Apple, file konfigurasi privat, token) tidak di-commit dan disimpan sebagai GitHub Actions Secrets/vars sesuai kebutuhan. |

## 5. Stack Aplikasi (Sisi Flutter)

| Area | Pilihan | Status | Catatan |
|---|---|---|---|
| Arsitektur | Clean Architecture, feature-first (`data`, `domain`, `presentation` per fitur) | Dipilih | Struktur folder dan aliran dependensi dijelaskan di Architecture.md. |
| State management | `flutter_bloc` (seri 9.x) dan `bloc` | Dipilih | **Cubit-only** untuk seluruh state management fitur sesuai `Rules.md` (tidak membuat class `Bloc` berbasis event). |
| Routing | `auto_route` (seri 11.x) | Dipilih | Membutuhkan generator kode (`auto_route_generator`). Rute dipakai bersama guard untuk login dan sesi. |
| Lokalisasi | `slang` dan `slang_flutter` (seri 4.x) | Dipilih | Pakai generator bawaan lewat perintah `dart run slang`, **tanpa build_runner**. Bahasa: Indonesia dan Inggris (PRD FR-078). |
| Dependency injection | `get_it` dan `injectable` | Dipilih | `injectable` mendaftarkan dependensi lewat anotasi dan dijalankan lewat `build_runner`. Opsi `lean_builder` bersifat eksperimental dan tidak diaktifkan. |
| Model data | `freezed` dan `json_serializable` | Dipilih | Model tak berubah dengan `copyWith` dan serialisasi ke dokumen Firestore; model yang disimpan di Hive CE memerlukan adapter yang dihasilkan `hive_ce_generator`. |
| Ukuran UI | `flutter_screenutil` | Dipilih | Perlu diuji terhadap ukuran font sistem yang besar (PRD NFR aksesibilitas); lihat bagian 8. [Verifikasi] |
| Aset dan warna | `flutter_gen` (`flutter_gen_runner`) | Dipilih | Menghasilkan akses aman untuk aset dan warna. Konfigurasi di `pubspec.yaml`. [Verifikasi] |
| Loading skeleton | `shimmer` (4.0.0) | Dipilih | Versi 4.0.0 memakai `material_ui` dan membutuhkan Flutter ≥ 3.44. |
| Komponen UI | `material_ui` (seri 1.x) | Dipilih bersyarat | Gunakan setelah walking skeleton membuktikan kompatibilitas widget, lokalisasi, aksesibilitas, dan package terkait. |
| Tema | Material 3 dengan mode ikuti sistem, terang, dan gelap | Direkomendasikan | Pengaturan tema disimpan lokal (PRD FR-090). |
| Penanganan error | Sealed class `Result` buatan sendiri | Dipilih | `fpdart` tidak dipakai. |

## 6. Backend dan Data

### 6.1 Layanan Firebase

| Layanan | Paket Flutter | Status | Catatan |
|---|---|---|---|
| Inisialisasi | `firebase_core` | Dipilih | Dikonfigurasi lewat FlutterFire CLI per flavor. |
| Authentication | `firebase_auth` | Dipilih | Email dan kata sandi (termasuk reset lewat email), Google, dan Apple. Verifikasi telepon (SMS) tidak dipakai karena berbayar per SMS. |
| Database | `cloud_firestore` | Dipilih | Persistensi offline aktif secara default di Android dan iOS. Tulisan offline dikirim saat koneksi kembali. |
| Keamanan klien | `firebase_app_check` | Direkomendasikan | Melindungi backend dari klien yang bukan aplikasi kita. Penegakan (enforcement) diaktifkan menjelang rilis publik. |
| Crash reporting | `firebase_crashlytics` | Direkomendasikan | Target crash-free sessions ≥ 99% (PRD bagian 4). |
| Analitik | `firebase_analytics` | Dipilih bersyarat | Hanya diaktifkan setelah consent eksplisit, dapat dinonaktifkan kembali, dan tidak mengirim profil tubuh, email, atau isi detail latihan sebagai parameter event. |
| Konfigurasi jarak jauh | `firebase_remote_config` | Opsional | Salah satu kandidat untuk memberi tahu versi katalog baru (lihat 6.3). |
| Push notification | `firebase_messaging` | Ditunda | Pengingat memakai notifikasi lokal; push dari server baru dibutuhkan pasca rilis awal. |
| AI | `firebase_ai` | Ditunda | Tahap akhir pengembangan (PRD Q-012). Gemini Developer API tersedia di paket Spark. |

### 6.2 Paket gratis (Spark) dan batasnya

| Batas | Nilai | Dampak desain |
|---|---|---|
| Penyimpanan Firestore | 1 GiB | Cukup untuk data teks latihan. |
| Tulis per hari | 20 ribu | **Satu sesi latihan disimpan sebagai satu dokumen**, ditulis saat sesi selesai atau pada titik penyimpanan tertentu; bukan satu tulisan per set. |
| Baca per hari | 50 ribu | Hindari membaca seluruh riwayat berulang; hitung statistik dari dokumen yang sudah ada di cache. |
| Pause proyek | Tidak ada mekanisme pause pada Spark | Berbeda dengan beberapa layanan lain; ini salah satu alasan memilih Firebase (PRD Q-003). |

Pantau kuota di konsol Firebase dan atur peringatan anggaran sebelum memakai paket berbayar (Blaze).

### 6.3 Penyimpanan data

| Data | Lokasi | Alasan |
|---|---|---|
| Katalog gerakan dan template program | **File JSON berversi** di dalam aplikasi (aset) | Tersedia offline, tanpa biaya baca, dan ID gerakan stabil (PRD F4). Pada MVP katalog hanya diperbarui lewat rilis aplikasi, dengan field versi katalog agar siap dikembangkan (TQ-007). |
| Salinan cloud program, riwayat sesi, profil, dan data akun | Cloud Firestore | Sinkronisasi lintas perangkat dan pemulihan setelah login di perangkat baru. Firestore bukan satu-satunya penyimpanan lokal untuk alur sesi aktif. |
| Pengaturan perangkat (tema, bahasa, satuan, pengingat) | `shared_preferences` | Data key-value ringan; bukan tempat menyimpan sesi latihan aktif atau catatan set yang terstruktur. |
| Data latihan lokal (program, sesi aktif, riwayat, set) | **Hive CE** (`hive_ce` + `hive_ce_flutter`) melalui repository | Key-value/document-style NoSQL yang sudah familiar bagi pengembang. Simpan model terstruktur dengan stable ID dan adapter; data Progress dihitung dari catatan lokal. Firestore menjadi salinan cloud. Perlu indeks/lookup tambahan untuk query berdasarkan gerakan dan waktu. |

**Keputusan arsitektur yang direkomendasikan:** gunakan **Hive CE** sebagai primary local store untuk data latihan (program, sesi aktif, riwayat, dan set), karena pengembang sudah familiar dengan Hive dan kebutuhan MVP dapat ditangani dengan model/key-value storage. Gunakan `hive_ce`, `hive_ce_flutter`, dan adapter yang dihasilkan `hive_ce_generator`; jangan memakai package legacy `hive` v2.2.3. Firestore menjadi salinan cloud untuk sinkronisasi dan pemulihan lintas perangkat. `shared_preferences` hanya untuk pengaturan key-value sederhana.

Simpan satu sesi latihan sebagai satu aggregate/record dengan stable `sessionId`, termasuk gerakan, set, status sesi, catatan, `updatedAt`, `deviceId`, dan status sinkronisasi. Setiap perubahan set memperbarui record sesi secara lokal dan menunggu Future write selesai; jalankan `flush()` pada checkpoint penting (misalnya sebelum menutup sesi/meninggalkan alur) dan uji force-close. Hindari ketergantungan pada transaksi atomik lintas beberapa box. Progress dihitung dari record sesi lokal; bila perlu, buat indeks/cache turunan per `exerciseId` atau tanggal yang dapat dibangun ulang dari record sumber.

Firestore sync harus idempotent memakai ID stabil. Tandai record `pendingSync`, kirim ke dokumen Firestore, lalu tandai `synced`; jika aplikasi mati setelah upload tetapi sebelum status lokal diperbarui, upload ulang dengan ID yang sama tidak boleh membuat duplikasi. Terapkan last-write-wins pada tingkat record yang disepakati, dengan metadata waktu/revisi dan uji konflik. Dua perangkat yang mengedit record sesi yang sama dapat saling menimpa; pecah entitas menjadi record lebih kecil bila kebutuhan merge berbeda per set menjadi penting. Detail repository, retry, tombstone, schema/type-adapter migration, dan resolusi konflik wajib dijabarkan di Architecture.md.

**Trade-off Hive CE vs Drift:** Hive CE lebih sederhana dan selaras dengan pengalaman pengembang, tetapi tidak menyediakan model relasional SQL, JOIN, atau query agregasi seperti Drift. Jika riwayat, filter, dan statistik berkembang sampai memerlukan query relasional kompleks atau transaksi multi-entitas, evaluasi migrasi ke Drift/SQLite.

### 6.4 Keamanan data

- **Security Rules** ditulis sejak awal: pengguna hanya boleh membaca dan menulis dokumen miliknya sendiri; katalog tidak ada di server sehingga tidak perlu aturan baca publik.
- Uji aturan dengan **Firebase Emulator Suite** sebelum rilis.
- Tidak ada kunci rahasia atau token layanan di kode aplikasi. Konfigurasi Firebase pada klien bukan rahasia, tetapi akses dibatasi oleh Security Rules dan App Check.
- Pilih lokasi (region) database di Asia Tenggara saat membuat project. Lokasi biasanya **tidak dapat diubah** setelah dipilih.

## 7. Daftar Package

Status mengikuti legenda di bagian 1. Kolom "Terverifikasi" menyatakan apakah generasi (major) package sudah saya cek ke sumber resmi pada 2026-12-08.

### 7.1 Inti aplikasi

| Package | Fungsi | Status | Terverifikasi |
|---|---|---|---|
| `flutter_bloc`, `bloc` | State management (**Cubit-only**) | Dipilih | Ya, seri 9.x |
| `uuid` | Pembuatan stable ID saat offline (`ADR-006`) | Dipilih | [Verifikasi] |
| `equatable` | Perbandingan nilai untuk state dan entity | Direkomendasikan | [Verifikasi] |
| `get_it` | Service locator dan dependency injection | Dipilih | [Verifikasi versi] |
| `injectable` dan `injectable_generator` | Registrasi get_it otomatis lewat anotasi | Dipilih | Ya, `injectable` 2.x dan generator 3.x (`build_runner` sebagai jalur default) |
| `auto_route` dan `auto_route_generator` | Routing | Dipilih | Ya, seri 11.x |
| `slang` dan `slang_flutter` | Lokalisasi | Dipilih | Ya, seri 4.x |
| `intl` | Format tanggal dan angka | Direkomendasikan | [Verifikasi] |
| `freezed`, `freezed_annotation`, `json_serializable`, `json_annotation` | Model data tak berubah dan serialisasi | Dipilih | [Verifikasi] |
| `fpdart` | Tipe `Either` untuk penanganan error | Tidak dipakai | – |

### 7.2 Antarmuka dan aset

| Package | Fungsi | Status | Terverifikasi |
|---|---|---|---|
| `material_ui` | Komponen Material (pengganti `flutter/material.dart`) | Dipilih bersyarat setelah validasi walking skeleton | Ya, seri 1.x; uji integrasi wajib |
| `flutter_screenutil` | Ukuran UI responsif | Dipilih | [Verifikasi] |
| `flutter_gen_runner` | Generasi akses aset dan warna | Dipilih | [Verifikasi] |
| `shimmer` | Loading skeleton | Dipilih | Ya, 4.0.0 |
| `flutter_svg` | Aset SVG | Direkomendasikan | [Verifikasi] |
| `fl_chart` | Grafik progres | Direkomendasikan | [Verifikasi] |

### 7.3 Firebase dan login

| Package | Fungsi | Status | Terverifikasi |
|---|---|---|---|
| `firebase_core`, `firebase_auth`, `cloud_firestore` | Inisialisasi, login, database | Dipilih | Ya, generasi BoM 5.x |
| `firebase_app_check`, `firebase_crashlytics` | Perlindungan klien dan laporan crash | Direkomendasikan | Ya, generasi BoM 5.x |
| `firebase_analytics` | Analitik dengan persetujuan eksplisit | Dipilih bersyarat | Ya, generasi BoM 5.x |
| `firebase_remote_config` | Konfigurasi jarak jauh | Opsional | Ya, generasi BoM 5.x |
| `firebase_ai` | Fitur AI (tahap akhir) | Ditunda | Ya, generasi BoM 5.x |
| `google_sign_in` | Login Google | Dipilih | [Verifikasi: API berubah antar major] |
| `sign_in_with_apple` | Login Apple di iOS | Dipilih | [Verifikasi] |

### 7.4 Perangkat dan platform

| Package | Fungsi | Status | Terverifikasi |
|---|---|---|---|
| `flutter_local_notifications` | Notifikasi lokal untuk pengingat dan timer | Direkomendasikan | [Verifikasi] |
| `timezone` dan `flutter_timezone` | Penjadwalan notifikasi sesuai zona waktu perangkat | Direkomendasikan | [Verifikasi] |
| `permission_handler` | Izin notifikasi dan izin terkait | Direkomendasikan | [Verifikasi] |
| `wakelock_plus` | Layar tetap menyala selama sesi (PRD FR-056) | Direkomendasikan | [Verifikasi] |
| `audioplayers` | Bunyi saat istirahat selesai | Direkomendasikan | [Verifikasi] |
| `url_launcher` | Membuka guide MuscleWiki di browser eksternal | Direkomendasikan | [Verifikasi] |
| `share_plus` dan `path_provider` | Berbagi gambar ringkasan latihan (PRD F13) | Direkomendasikan | [Verifikasi] |
| `shared_preferences` | Pengaturan perangkat sederhana | Dipilih | [Verifikasi] |
| `hive_ce` dan `hive_ce_flutter` | Penyimpanan lokal program, sesi aktif, riwayat, dan set dalam box/record terstruktur | Dipilih secara provisional; wajib diuji untuk persistensi, adapter, dan query Progress | Versi yang diperiksa 2026-12-08: `hive_ce` 2.24.0 dan `hive_ce_flutter` 2.6.0 |
| `package_info_plus` | Versi aplikasi untuk halaman tentang | Opsional | [Verifikasi] |

### 7.5 Pengembangan dan pengujian

| Package | Fungsi | Status | Terverifikasi |
|---|---|---|---|
| `build_runner` | Menjalankan generator kode | Direkomendasikan | [Verifikasi] |
| `hive_ce_generator` | Generator TypeAdapter untuk model yang disimpan Hive CE (mendukung Freezed) | Direkomendasikan; wajib uji bersama generator lain | Versi yang diperiksa 2026-12-08: 1.12.1 |
| `bloc_test`, `mocktail` | Pengujian Bloc dan mock | Direkomendasikan | [Verifikasi] |
| `very_good_analysis` | Aturan lint | Dipilih | [Verifikasi] |
| `fake_cloud_firestore` | Pengujian unit tanpa Firestore asli | Opsional | [Verifikasi] |

**Catatan berbagi gambar:** gambar ringkasan dirender dari widget memakai `RepaintBoundary` lalu dikonversi ke berkas sementara dan dibagikan lewat `share_plus`. Tidak diperlukan package khusus screenshot.

## 8. Kompatibilitas dan Risiko Teknis

| ID | Risiko atau catatan | Dampak | Mitigasi |
|---|---|---|---|
| TR-001 | **`material_ui` menggantikan `flutter/material.dart`.** Mulai Flutter 3.47, library Material dan Cupertino dipisah menjadi package `material_ui` dan `cupertino_ui`, dan library bawaan framework dijadwalkan deprecation. Tutorial lama memakai `package:flutter/material.dart`. | Medium | Tetap gunakan `material_ui` hanya bila walking skeleton menunjukkan seluruh widget, lokalisasi, aksesibilitas, `shimmer`, dan package terkait berjalan baik. Bila validasi gagal, jangan memaksakan package; evaluasi fallback yang kompatibel dengan SDK yang dipilih. |
| TR-002 | **Generasi FlutterFire BoM 5.x membawa perubahan besar** (Oktober 2026): `firebase_core` 5, `firebase_auth` 7, `cloud_firestore` 7, `firebase_ai` 5. Rilis terbaru menuntut Flutter ≥ 3.44 dan Dart ^3.12, dan Android minSdk 24. | Tinggi | Pasang semua paket `firebase_*` dari generasi yang sama (lewat FlutterFire CLI). Abaikan contoh kode dari versi lama (v4 dan v6) karena API dapat berbeda. |
| TR-003 | **Generator kode dan konflik versi.** Dengan `injectable`, `freezed`, dan Hive CE dipilih, proyek memakai enam generator di bawah `build_runner` (`auto_route_generator`, `injectable_generator`, `freezed`, `json_serializable`, `flutter_gen_runner`, `hive_ce_generator`), dan semuanya bergantung pada versi `analyzer`. `injectable_generator` 3.x mendukung analyzer 10 sampai 14 dan menyediakan `lean_builder` sebagai opsi eksperimental; `auto_route_generator` juga menambah dukungan `lean_builder` (eksperimental). Konflik "version solving failed" sering terjadi bila versi `analyzer` tidak sejalan. | Medium | Tambahkan package **satu per satu** dengan `flutter pub add` dan jalankan build setelah tiap penambahan. Jangan menyalin versi dari tutorial. Pakai jalur `build_runner` yang stabil dan **jangan aktifkan `lean_builder`** (menambah sistem build kedua). Batasi tiap generator ke direktori yang perlu lewat `build.yaml`. |
| TR-004 | **`flutter_screenutil` dan ukuran font sistem.** PRD mewajibkan teks mengikuti ukuran font sistem pengguna (aksesibilitas). Penskalaan berbasis lebar layar dapat berinteraksi dengan penskalaan font sistem. Kompatibilitas dengan `material_ui` juga belum diverifikasi. | Medium | Uji dengan skala font sistem besar pada perangkat nyata sejak layar pertama. Terapkan `.w`, `.h`, dan `.r` untuk ukuran tata letak dan batasi penggunaan `.sp` pada teks. [Verifikasi] |
| TR-005 | **`shimmer` 4.0.0** memakai `material_ui` dan menuntut Flutter ≥ 3.44. | Rendah | Pastikan versi Flutter memenuhi syarat sebelum menambahkan package ini. |
| TR-006 | **Timer istirahat dan notifikasi saat layar terkunci.** Timer di latar belakang tidak dapat diandalkan. Android 12 ke atas membatasi alarm tepat waktu dan Android 13 ke atas membutuhkan izin notifikasi; iOS membatasi jumlah notifikasi lokal terjadwal. | Tinggi | Saat timer dimulai, simpan **waktu selesai (timestamp)** dan jadwalkan satu notifikasi lokal pada waktu itu. Saat aplikasi kembali aktif, hitung sisa waktu dari timestamp, bukan dari penghitung yang berjalan. Uji di perangkat Android dan iOS nyata. [Verifikasi izin alarm tepat waktu di versi Android terbaru] |
| TR-007 | **`google_sign_in` dan Sign in with Apple** memerlukan konfigurasi platform (SHA, URL scheme, capability) dan akun Apple Developer. API `google_sign_in` pernah berubah antar generasi. | Medium | Ikuti dokumentasi resmi versi yang terpasang. Siapkan akun pengembang sejak awal (PRD R-011, R-014). |
| TR-008 | **Cache offline Firestore** membersihkan dokumen lama yang tidak terpakai setelah melewati ambang bawaan (sekitar 100 MB). | Rendah | Aman karena data tetap ada di server; hitung statistik dari data yang tersedia di cache dan muat ulang bila perlu. |
| TR-009 | **Kuota gratis Firestore** (20 ribu tulis dan 50 ribu baca per hari) bisa terlampaui bila pola penulisan boros. | Medium | Satu dokumen per sesi, hindari tulisan per set, pantau kuota di konsol, dan atur peringatan anggaran. |
| TR-010 | **Lisensi dan ketentuan layanan pihak ketiga** (MuscleWiki, penyedia AI) dapat berubah. | Medium | Tautan guide disimpan sebagai field terpisah (`musclewikiSlug`) sehingga mudah diganti; fitur AI ditunda dan diatur lewat lapisan yang bisa diganti penyedianya. |
| TR-011 | **Upgrade dari Flutter 3.35.4 ke 3.50** melewati beberapa generasi. Perubahan relevan dari catatan rilis: migrasi UIScene lifecycle untuk iOS (sejak 3.38), migrasi ke built-in Kotlin Gradle plugin, dan pemisahan `material_ui` (3.50 menandai library bawaan deprecated). | Medium | Upgrade lewat FVM per proyek sebelum membuat proyek Eidara. Karena proyek baru dibuat dengan 3.50, tidak ada kode lama yang perlu dimigrasi; periksa apakah template sudah memakai `material_ui`, dan bila belum, migrasikan dengan `dart fix`. |
| TR-012 | **Pengembangan di Windows, rilis di iOS.** Build iOS membutuhkan macOS dan Xcode; Windows tidak menyediakan iOS Simulator. Uji Sign in with Apple, notifikasi, timer, dan alur signing tetap perlu diuji pada iPhone/Mac yang tersedia. | Tinggi | Gunakan GitHub Actions macOS sebagai jalur build utama karena repositori publik; pinjam Mac dan iPhone saat perlu debugging signing atau uji perangkat nyata. Simpan sertifikat dan profil provisioning sebagai secrets, bukan di repository. Pastikan versi runner/Xcode memenuhi kebutuhan Firebase Apple SDK yang benar-benar dipakai. |
| TR-017 | **Hive CE adalah NoSQL key-value, bukan database relasional.** Query Progress lintas gerakan/tanggal dan perubahan model memerlukan strategi indeks, agregat, dan migrasi adapter yang disiplin. Dokumentasi menyebut write dapat hilang bila proses dihentikan sebelum Future write selesai. | Medium–High | Gunakan stable ID, model aggregate sesi, generated adapters, dan versi schema; `await` setiap write penting dan `flush()` pada checkpoint. Buat indeks/cache turunan yang dapat dibangun ulang. Uji force-close, migrasi, volume data realistis, dan konflik sinkronisasi. Bila kebutuhan query/transaksi melampaui desain ini, evaluasi Drift/SQLite. |

## 9. Setup Proyek dan Validasi Awal

### 9.1 Urutan setup

Urutan ini adalah panduan, bukan skrip final. Jalankan satu langkah, pastikan proyek masih berjalan, lalu lanjut. Di proyek ini awali perintah dengan `fvm` (misalnya `fvm flutter pub add ...`) agar versi Flutter yang dipakai sesuai `.fvmrc`.

```bash
# 0. Siapkan Flutter 3.50 lewat FVM (tidak menimpa instalasi global)
fvm install stable
mkdir eidara && cd eidara
fvm use stable --force        # membuat .fvmrc  [Verifikasi sintaks FVM 3.2.1]

# 1. Buat proyek (menghasilkan ID com.ibrahimkayyis.eidara)
fvm flutter create --org com.ibrahimkayyis --platforms android,ios --project-name eidara .

# 2. Hubungkan Firebase (ulangi per flavor: dev dan prod)
dart pub global activate flutterfire_cli
flutterfire configure

# 3. Pasang package inti (satu kelompok per langkah; bila gagal, pasang satu per satu)
fvm flutter pub add flutter_bloc bloc equatable get_it injectable auto_route slang slang_flutter intl
fvm flutter pub add freezed_annotation json_annotation
fvm flutter pub add flutter_screenutil shimmer material_ui flutter_svg fl_chart
fvm flutter pub add firebase_core firebase_auth cloud_firestore firebase_app_check firebase_crashlytics
fvm flutter pub add google_sign_in sign_in_with_apple
fvm flutter pub add flutter_local_notifications timezone flutter_timezone permission_handler
fvm flutter pub add wakelock_plus audioplayers url_launcher share_plus path_provider shared_preferences
fvm flutter pub add hive_ce hive_ce_flutter

# 4. Pasang dependensi pengembangan (generator dan pengujian)
fvm flutter pub add --dev build_runner auto_route_generator injectable_generator
fvm flutter pub add --dev freezed json_serializable flutter_gen_runner hive_ce_generator
fvm flutter pub add --dev bloc_test mocktail very_good_analysis

# 5. Jalankan generator
fvm dart run slang
fvm dart run build_runner build --delete-conflicting-outputs
```

Catatan:
- `slang` dijalankan lewat CLI sendiri (`dart run slang`), tidak lewat `build_runner`.
- Generator di bawah `build_runner` berjumlah enam, termasuk `hive_ce_generator` (lihat TR-003). `lean_builder` tidak diaktifkan.
- `firebase_analytics` tidak dipasang karena ditunda (PRD Q-016). `fpdart` tidak dipakai.
- Setelah semua terpasang dan berjalan di Android, commit `pubspec.lock`. Build iOS dijalankan lewat CI macOS (TR-012), bukan secara lokal.
- Gunakan Hive CE (`hive_ce`), bukan package legacy `hive` secara langsung. Verifikasi versi kompatibel dengan Flutter/Dart proyek melalui `flutter pub add`; angka versi di tabel hanya snapshot saat dokumen diperbarui.

### 9.2 Validasi awal (walking skeleton)

Sebelum membangun fitur, buat satu kerangka tipis yang menguji bahwa seluruh stack bekerja bersama. Ini menemukan konflik versi dan masalah platform paling awal, saat biayanya masih murah.

| Langkah | Yang diuji | Lulus bila |
|---|---|---|
| 1 | Proyek berjalan di Android dan iOS dengan `material_ui`, `flutter_screenutil`, dan `shimmer` | Satu layar tampil benar, termasuk saat ukuran font sistem dibesarkan |
| 2 | Generator: `slang`, `flutter_gen_runner`, `auto_route_generator` | Seluruh berkas hasil generate terbentuk tanpa konflik versi |
| 3 | Routing dengan `auto_route` dan guard login | Pengguna yang belum login diarahkan ke layar login |
| 4 | Login email, Google, dan Apple (iOS) | Ketiganya berhasil di perangkat nyata, dan logout berfungsi |
| 5 | Firestore dengan cache offline | Dokumen yang ditulis dalam mode pesawat muncul di server setelah koneksi kembali |
| 6 | Aturan keamanan | Pengguna A tidak dapat membaca dokumen pengguna B (diuji di Emulator Suite) |
| 7 | Timer dan notifikasi lokal | Notifikasi berbunyi saat waktu habis dengan layar terkunci, di Android dan iOS nyata |
| 8 | Bahasa dan tema | Mengganti bahasa (Indonesia dan Inggris) dan tema (terang, gelap, sistem) langsung berlaku |
| 9 | Crashlytics | Satu crash uji muncul di konsol |
| 10 | Build iOS lewat GitHub Actions macOS runner dan uji pada iPhone pinjaman | Build berhasil, aplikasi terbuka di iPhone nyata, dan login Apple berhasil |
| 11 | Hive CE: buka/tulis/baca ulang model sesi dan jalankan adapter generation bersama Freezed | Record sesi dan set tetap utuh setelah aplikasi ditutup paksa, dibuka ulang, dan perubahan schema diuji; tidak ada adapter/type ID yang bentrok |

Kerangka ini boleh dibuang setelah lulus; yang disimpan adalah pelajarannya (versi yang bekerja dan konfigurasi platform).

## 10. Konfigurasi Proyek

| Item | Catatan |
|---|---|
| Flavor | Dua titik masuk (`main_dev.dart`, `main_prod.dart`) dan dua berkas konfigurasi Firebase hasil FlutterFire CLI. Pengaturan Android dan iOS menyesuaikan nama dan ID per flavor. |
| `analysis_options.yaml` | Menyertakan aturan `very_good_analysis` (atau `flutter_lints`). Berkas hasil generate dikecualikan dari analisis. |
| `pubspec.yaml` | Bagian `flutter_gen` (aset dan warna) dan daftar aset (katalog JSON, gambar, bunyi). |
| `slang.yaml` | Menentukan lokasi berkas terjemahan dan keluaran; bahasa dasar Indonesia, bahasa kedua Inggris. |
| `build.yaml` | Membatasi generator hanya pada direktori yang perlu agar build lebih cepat. |
| Konfigurasi rahasia | Tidak ada rahasia di repositori. Berkas keystore dan sertifikat Apple disimpan di luar repositori. |
| `.gitignore` | Berkas hasil generate (`*.g.dart`, `*.freezed.dart`, `*.gr.dart`, `strings.g.dart`, `*.gen.dart`) **di-commit ke Git** agar clone dan CI langsung berjalan tanpa wajib `build_runner` terlebih dahulu. |

## 11. Pengujian dan Kualitas

| Jenis | Cakupan | Alat |
|---|---|---|
| Unit test | Use case, mapper, perhitungan statistik (estimasi 1RM, streak, konsistensi), dan estimasi beban awal | `flutter_test`, `mocktail` |
| Bloc test | Alur sesi aktif, timer istirahat, dan pengelolaan program | `bloc_test`, `mocktail` |
| Widget test | Layar kunci: sesi aktif, pembuat program, dan progress | `flutter_test` |
| Integration test | Alur utama: login, mulai sesi, catat set, selesai | `integration_test` |
| Uji aturan keamanan | Security Rules Firestore | Firebase Emulator Suite |
| Uji manual perangkat | Mode pesawat, matikan paksa saat sesi berjalan, layar terkunci saat timer, ukuran font besar, tema gelap | Perangkat Android dan iOS nyata |

Daftar perangkat uji dan versi OS ditentukan di Rules.md atau rencana QA. Tambahkan skenario wajib untuk Hive CE: force-close pada setiap tahap pencatatan set, reboot perangkat, write/flush, migrasi TypeAdapter/schema, dua perangkat mengubah record yang sama, sinkronisasi ulang setelah offline, dan verifikasi tidak ada record terduplikasi. Uji juga apakah query Progress dengan data riwayat realistis tetap responsif.

## 12. Build dan Distribusi

| Item | Keputusan | Catatan |
|---|---|---|
| Android | Android App Bundle di Google Play dengan Play App Signing | Akun pribadi baru wajib uji tertutup dengan 12 penguji selama 14 hari sebelum rilis produksi (PRD R-014). |
| iOS | GitHub Actions dengan macOS runner, lalu TestFlight dan App Store | Jalur utama yang direkomendasikan karena repositori publik dapat menggunakan standard GitHub-hosted runners tanpa biaya runner tambahan. Tetap membutuhkan Apple Developer Program untuk distribusi/TestFlight, signing, capability Sign in with Apple, dan versi Xcode yang sesuai. Pinjam Mac/iPhone bila perlu untuk uji nyata atau pemecahan masalah signing. |
| CI (analisis, test, dan build iOS) | GitHub Actions | Pipeline analisis/test dipasang setelah struktur proyek dan generator stabil; build iOS macOS runner diuji pada tahap walking skeleton. Untuk repositori publik, standard GitHub-hosted runners gratis dan unlimited menurut dokumentasi GitHub. |
| Rilis awal | Beta tertutup, lalu rilis publik | Sesuai PRD bagian 14; biaya akun developer perlu dianggarkan terpisah. |
| Kebijakan privasi | Halaman publik yang dapat dibuka tanpa login | Diperlukan saat mendaftarkan aplikasi ke toko. Pengerjaannya di tahap akhir pengembangan, wajib selesai sebelum rilis publik (PRD Q-016). |

## 13. Biaya

| Komponen | Biaya | Catatan |
|---|---|---|
| Firebase paket Spark | Tanpa biaya dalam kuota Spark | Dengan batas pada bagian 6.2. Pindah ke Blaze hanya bila diperlukan, dengan peringatan anggaran dan persetujuan Ibrahim. |
| Apple Developer Program | $99 per tahun | Wajib untuk rilis iOS dan Sign in with Apple. |
| Google Play Console | $25 sekali bayar | Wajib untuk rilis Android. |
| CI macOS untuk build iOS | GitHub Actions standard macOS runner | Direkomendasikan sebagai jalur utama karena repositori publik dapat memakai standard GitHub-hosted runners tanpa biaya runner tambahan. Pastikan runner/Xcode yang dipilih kompatibel dengan Firebase Apple SDK dan toolchain proyek. |
| iPhone untuk uji nyata | Meminjam saat dibutuhkan | Dibutuhkan untuk uji iOS sebelum TestFlight/rilis (TQ-016). |
| Hosting kebijakan privasi | [TBD] | Cukup halaman statis; pilih opsi gratis. [Verifikasi] |
| AI (nanti) | Berbayar per token pada tier berbayar | Gemini lewat Firebase AI Logic punya tier gratis untuk prototipe, tetapi pada tier gratis data dipakai Google untuk meningkatkan produk mereka; Claude Haiku 5.5 berbayar. Cek ulang harga saat tahap AI dimulai. |

Tarif dan batas dapat berubah. Cek ulang saat mendaftar atau saat tahap AI dimulai.

### Batas anggaran Eidara (keputusan Ibrahim, 2026-12-08)

| Area | Batas yang ditetapkan | Implikasi |
|---|---:|---|
| Anggaran awal (akun developer, perangkat, setup) | Rp50.000 | Tidak cukup untuk membayar kedua akun store; biaya akun harus ditunda atau disiapkan terpisah. |
| Operasional bulanan | Rp50.000 | Hindari layanan langganan pihak ketiga untuk fondasi MVP. |
| Batas backend bulanan | Rp50.000 | Utamakan Firebase Spark; perpindahan ke Blaze harus disertai estimasi biaya, alert, dan persetujuan Ibrahim. |
| Kenaikan biaya saat pengguna bertambah | Belum disetujui | Jangan mengaktifkan biaya berulang tanpa evaluasi dan persetujuan terlebih dahulu. |

**Catatan distribusi:** dokumentasi resmi saat pembaruan ini menunjukkan biaya Google Play full distribution US$25 sekali bayar dan Apple Developer Program US$99 per tahun. Jadi angka anggaran awal Rp50.000 bukan anggaran yang cukup untuk memublikasikan Eidara secara resmi di kedua toko. Pengembangan lokal, build uji, dan CI dapat dimulai lebih dahulu; biaya store perlu direncanakan terpisah sebelum publikasi.

## 14. Ditunda ke Fase Lanjut

- **Fitur AI** (Firebase AI Logic dengan Gemini, atau penyedia lain lewat backend) pada tahap akhir pengembangan (PRD Q-012), lewat satu lapisan layanan yang bisa diganti penyedianya, dengan batas pemakaian harian per pengguna.
- **Push notification dari server** (`firebase_messaging`).
- **Integrasi API MuscleWiki** untuk video di dalam aplikasi, bila ada sumber dana dan setelah ketentuan penggunaannya jelas (PRD Q-007).
- **Mekanisme pembaruan katalog tanpa rilis ulang** (TQ-007).
- **Penegakan App Check** secara penuh dan pemantauan penyalahgunaan.
- **Otomatisasi rilis** (Fastlane atau layanan CI/CD lain).

## 15. Keputusan

| ID | Pertanyaan | Status | Keputusan |
|---|---|---|---|
| TQ-001 | Versi Flutter yang dipakai dan apakah memakai FVM? | Resolved | Memakai FVM (3.2.1 sudah terpasang). Flutter di mesin saat ini 3.35.4 (Dart 3.9.2) dan **harus di-upgrade** ke stable terbaru (3.50.x, Dart 3.14) untuk proyek ini, per proyek lewat FVM tanpa menimpa instalasi global. |
| TQ-002 | iOS deployment target dan Android target SDK? | Resolved | Mengikuti rekomendasi: Android minSdk 24 dan targetSdk 36 (persyaratan Google Play untuk aplikasi baru sejak 31 Agustus 2026); iOS deployment target 15.0 (minimum Firebase Apple SDK 13). |
| TQ-003 | Application ID dan Bundle ID? | Resolved | Prod: `com.ibrahimkayyis.eidara`; dev: `com.ibrahimkayyis.eidara.dev`. Ketersediaan dikonfirmasi saat mendaftar di Play Console dan App Store Connect. |
| TQ-004 | Memakai `injectable` atau mendaftarkan get_it secara manual? | Resolved | Memakai `injectable` bersama `get_it`, dijalankan lewat `build_runner`. |
| TQ-005 | Memakai `freezed` dan `json_serializable` atau mapper manual? | Resolved | Memakai `freezed` dan `json_serializable`. |
| TQ-006 | Penanganan error: sealed `Result` atau `fpdart`? | Resolved | Sealed `Result` buatan sendiri (Dart 3); `fpdart` tidak dipakai. |
| TQ-007 | Cara memperbarui katalog tanpa rilis ulang? | Resolved | MVP: hanya lewat rilis aplikasi, dengan field versi katalog agar siap dikembangkan (misalnya lewat Remote Config). |
| TQ-008 | Apakah Firebase Analytics dipakai di rilis awal dan bagaimana persetujuannya? | Resolved (bersyarat) | Digunakan hanya setelah consent eksplisit, consent dapat ditarik, dan event tidak memuat profil tubuh, email, atau detail beban/repetisi. |
| TQ-009 | Penyimpanan lokal untuk data latihan? | Resolved (provisional, validasi wajib) | Hive CE dipilih karena familiar bagi pengembang dan sesuai untuk penyimpanan key-value/document-style pada MVP. `shared_preferences` hanya untuk pengaturan ringan; Drift tetap menjadi opsi migrasi jika query relasional/aggregasi menjadi kompleks. |
| TQ-010 | Kapan CI (GitHub Actions) dipasang? | Resolved | CI analisis dan test dipasang setelah struktur proyek dan generator stabil. **Catatan:** pipeline build iOS di CI macOS dibutuhkan lebih awal karena pengembangan di Windows (TR-012, bagian 9.2). |
| TQ-011 | Set lint: `very_good_analysis` atau `flutter_lints`? | Resolved | `very_good_analysis`. |
| TQ-012 | Lokasi (region) Firestore? | Resolved | Wilayah Asia Tenggara terdekat; lokasi spesifik dipilih saat membuat database dan tidak dapat diubah setelahnya. |
| TQ-013 | Nama dan jumlah project Firebase? | Resolved | Dua project: dev dan prod. |
| TQ-014 | Kapan App Check ditegakkan? | Resolved | Menjelang rilis publik. |
| TQ-015 | Apakah `flutter_screenutil` dan `flutter_gen_runner` kompatibel penuh dengan Flutter dan `material_ui` terbaru? | Resolved (dicek saat setup) | Dianggap kompatibel; diperiksa pada validasi awal (bagian 9.2, langkah 1 dan 2). |
| TQ-016 | Bagaimana menguji iOS di perangkat nyata (iPhone dan akses Mac pinjaman atau sewa) mengingat pengembangan di Windows? | Resolved | Ibrahim dapat meminjam Mac dan perangkat saat dibutuhkan. GitHub Actions macOS menjadi jalur build; uji nyata dilakukan pada iPhone pinjaman atau perangkat yang tersedia sebelum TestFlight/rilis. |
| TQ-017 | Repositori publik atau privat? | Resolved | Repositori GitHub **publik**. Gunakan standard GitHub-hosted runners untuk CI dan build iOS; pastikan secret, signing certificate, keystore, dan konfigurasi privat tidak pernah dimasukkan ke repo. |
| TQ-018 | Di mana menyimpan sesi latihan aktif dan set yang sedang dicatat? | Resolved (provisional, validasi wajib) | Simpan sesi aktif dan set sebagai aggregate record di Hive CE, gunakan stable session ID, `await` write penting, dan `flush()` pada checkpoint. Uji force-close, reboot, adapter migration, dan pembacaan ulang sebelum implementasi fitur inti dikunci. |
| TQ-019 | Bagaimana Firebase Analytics diaktifkan? | Resolved | Firebase Analytics dapat digunakan hanya setelah persetujuan eksplisit pengguna, dengan opsi menarik persetujuan. Jangan kirim data profil tubuh, email, atau detail beban/repetisi sebagai parameter event. |
| TQ-020 | Bagaimana batas biaya dan distribusi resmi? | Partial | Batas operasional dan backend yang diinginkan Rp50.000/bulan; anggaran awal Rp50.000. Firebase Spark dan GitHub Actions untuk repo publik diprioritaskan. Biaya akun store resmi melampaui anggaran awal sehingga dana/pembayaran harus direncanakan sebelum rilis publik: Google Play US$25 sekali bayar dan Apple Developer Program US$99/tahun. Kenaikan biaya backend harus disetujui sebelum berpindah ke layanan berbayar. |
| TQ-021 | Apakah Hive CE cocok menggantikan Drift untuk local store Eidara? | Resolved (provisional, validasi wajib) | Ya, Hive CE dipilih karena Ibrahim lebih familiar dan model penyimpanan MVP dapat dibuat sebagai aggregate/key-value records. Trade-off: tidak ada SQL JOIN dan query agregasi relasional seperti Drift; Progress perlu dihitung dari record lokal dan indeks turunan. Pilihan dapat dievaluasi ulang jika uji volume/query menunjukkan masalah. |

## 16. Lampiran

### A. Sumber verifikasi (dibaca 2026-12-08)

- Catatan rilis FlutterFire (Firebase SDK for Flutter): generasi BoM 5.x dan persyaratan versi Flutter dan Dart; perubahan minSdk Android.
- Dokumentasi setup Firebase untuk Flutter.
- pub.dev: `flutter_bloc`, `injectable`, `injectable_generator`, `auto_route`, `slang`, `shimmer`.
- Dokumentasi Flutter (halaman "What's new"): rilis 3.47 dan 3.50, deprecation library Material dan Cupertino bawaan.
- Kebijakan Google Play tentang target API level (aplikasi baru wajib menargetkan Android 16 / API 36 sejak 31 Agustus 2026).
- Catatan rilis Firebase Apple SDK 13 (iOS 15.0, Xcode ≥ 26.2, Swift Package Manager saja).
- Panduan pihak ketiga tentang build iOS tanpa Mac dan harga CI macOS (Codemagic dan GitHub Actions). Sumbernya blog dan panduan vendor, jadi angkanya perlu dicek ulang.
- Dokumentasi Flutter tentang pemisahan `material_ui` dan `cupertino_ui`.
- Halaman harga dan batas gratis Firebase; dokumentasi persistensi offline Firestore.
- Dokumentasi GitHub Actions: standard GitHub-hosted runner untuk repositori publik tidak dikenakan biaya runner standar: https://docs.github.com/en/actions/how-tos/write-workflows/choose-where-workflows-run/choose-the-runner-for-a-job
- Biaya akun developer: Apple Developer Program dan Google Play Console (tautan resmi dicatat dalam PRD/riset distribusi).
- Diskusi perancangan sebelumnya: pilihan database, rencana AI, persyaratan toko aplikasi (lihat PRD, Appendix C).
- Pub.dev `hive_ce` 2.24.0, `hive_ce_flutter` 2.6.0, `hive_ce_generator` 1.12.1, serta dokumentasi Drift; snapshot diperiksa 2026-12-08. `hive` legacy 2.2.3 terakhir dirilis sekitar empat tahun sebelum tanggal pemeriksaan.

### B. Generasi versi yang terbaca

| Package | Generasi atau versi yang terbaca | Catatan |
|---|---|---|
| `flutter_bloc` | 9.x (9.1.1) | Dianalisis pub.dev dengan Flutter 3.41 dan Dart 3.11 |
| `auto_route` | 11.x (11.1.0) | Menambah dukungan analyzer 8 |
| `slang` | 4.x | Generator bawaan (`dart run slang`) direkomendasikan |
| `shimmer` | 4.0.0 | Memakai `material_ui`; Flutter ≥ 3.44 |
| `material_ui` | 1.x | Flutter ≥ 3.47 |
| `injectable` / `injectable_generator` | 2.x / 3.x (3.1.0) | Generator: analyzer >=10 <14; `lean_builder` hanya opsi eksperimental, `build_runner` tetap jalur default |
| `firebase_core` | 5.x (5.2.0) | BoM 5.x; Dart ^3.12, Flutter ≥ 3.44 |
| `firebase_auth` | 7.x (7.1.0) | BoM 5.x |
| `cloud_firestore` | 7.x (7.2.0) | BoM 5.x; Android minSdk 24 |
| `firebase_ai` | 5.x (5.2.0) | BoM 5.x |
| `firebase_analytics` | 13.x (13.1.0) | BoM 5.x |
| `firebase_app_check` | 0.5.x (0.5.2) | BoM 5.x |
| Flutter SDK | 3.50.x (3.50.1), Dart 3.14 | Rilis stable 11 November 2026; patch 3.50.1 pada 20 November 2026 |
| Firebase Apple SDK | 13.x | iOS 15.0, Xcode ≥ 26.2, hanya Swift Package Manager |
| Google Play target API | 36 (Android 16) | Wajib untuk aplikasi baru sejak 31 Agustus 2026 |

Angka tepat dapat sudah berubah saat kamu membaca ini. Gunakan `flutter pub add` untuk versi terbaru yang kompatibel.

### C. Glosarium

- **BoM (Bill of Materials):** kumpulan versi plugin Firebase yang diuji bersama.
- **Walking skeleton:** kerangka aplikasi sangat tipis yang menguji seluruh stack dari ujung ke ujung.
- **Flavor:** varian build (misalnya `dev` dan `prod`) dengan konfigurasi berbeda.
- **Security Rules:** aturan akses data di Firestore yang dijalankan di server.
- **App Check:** layanan yang memastikan permintaan ke backend berasal dari aplikasi asli.
- **Service locator:** pola pengambilan dependensi dari satu registri pusat (`get_it`).
- **Hive CE:** kelanjutan komunitas dari Hive v2, database NoSQL key-value untuk Dart/Flutter.
- **TypeAdapter:** komponen yang mengubah model Dart ke/dari format penyimpanan Hive CE.
- **Aggregate record:** satu objek penyimpanan yang memuat satu unit konsistensi, misalnya satu sesi latihan beserta gerakan dan set-setnya.

## 17. Catatan keputusan yang belum final

1. **Hive CE:** dipilih secara provisional menggantikan Drift karena Ibrahim lebih familiar dengan Hive. Sebelum dipakai sebagai fondasi data latihan, walking skeleton wajib menguji persistensi, write/flush, TypeAdapter generation, migrasi schema, query Progress, dan pemulihan setelah force-close. Package yang dimaksud adalah `hive_ce`, bukan package legacy `hive` v2.2.3.
2. **Trade-off Hive CE:** penyimpanan bersifat key-value/NoSQL dan tidak memiliki query SQL/JOIN. Simpan model sesi sebagai aggregate, gunakan stable ID dan indeks turunan yang dapat dibangun ulang. Jika kebutuhan relasional/aggregasi menjadi kompleks, bandingkan ulang dengan Drift/SQLite.
3. **Last-write-wins:** kebijakan ini tetap berisiko menimpa perubahan pada record sesi yang sama jika dua perangkat mengeditnya bersamaan. Tetapkan granularitas record dan metadata revision/updatedAt di Architecture.md; uji konflik sebelum rilis.
4. **`material_ui`:** dipertahankan hanya bila validasi awal pada Flutter 3.50, lokalisasi, aksesibilitas, dan package UI terkait berhasil.
5. **Biaya:** batas Rp50.000/bulan adalah batas yang diinginkan, bukan jaminan Firebase selalu gratis pada skala berapa pun. Pantau pemakaian dan jangan mengaktifkan layanan berbayar tanpa persetujuan.
6. **GitHub publik:** jangan commit keystore, sertifikat Apple, file credential, API key privat, atau data pengguna. Semua secret build harus disimpan di GitHub Actions Secrets atau mekanisme secret manager yang setara.
