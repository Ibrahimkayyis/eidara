# Rules & Best Practices: Pengembangan Aplikasi Eidara

> **Status:** Draft v0.1  
> **Produk:** Eidara — *Become who you choose to be.*  
> **Acuan:** `PRD_Eidara_v1.3.md`, `Tech_Stack_Eidara_v1.3.md`, `Architecture.md`, `Userflow.md`  
> **Referensi adaptasi:** `Rules.md` proyek ERP PakD Mobile.

Dokumen ini adalah pedoman wajib bagi developer dan AI coding agent ketika membuat, mengubah, merefaktor, menguji, atau memperbaiki Eidara.

- **PRD** menetapkan kebutuhan dan ruang lingkup produk.
- **Userflow** menjelaskan perjalanan pengguna dan respons antarmuka.
- **Architecture** menetapkan struktur teknis dan batas dependensi.
- **Rules** menetapkan aturan implementasi dan perilaku bisnis yang wajib dipatuhi.

Jika dokumen bertentangan, jangan memilih berdasarkan asumsi. Catat konflik dan minta keputusan pemilik produk sebelum mengubah perilaku terkait.

## 1. Prinsip Dasar dan Status Keputusan

1. Product-first: implementasi harus memenuhi requirement dan acceptance criteria PRD.
2. Domain-first: business rule berada di Domain Layer, bukan widget, Cubit, mapper, atau Firebase.
3. Feature-first: kode dikelompokkan berdasarkan fitur, lalu layer `data`, `domain`, dan `presentation`.
4. Local-first: operasi latihan inti harus tetap berjalan tanpa internet.
5. No silent data loss: kegagalan penyimpanan, migrasi, ekspor, sinkronisasi, dan penghapusan harus terdeteksi.
6. **Cubit-only:** seluruh state management fitur menggunakan Cubit. Jangan membuat class `Bloc` berbasis event tanpa persetujuan pemilik proyek dan pembaruan Architecture.
7. One way to do one thing: satu sistem routing, DI, lokalisasi, dan state management.
8. Jangan mengubah rekomendasi sementara menjadi aturan final tanpa persetujuan.
9. Setiap fitur harus dapat ditelusuri ke PRD, Userflow, Architecture, dan Rules.

Gunakan label keputusan berikut:

| Label | Makna |
|---|---|
| **Decided** | Sudah diputuskan; wajib diimplementasikan |
| **Proposed** | Rekomendasi; belum final |
| **TBD** | Belum diputuskan; jangan diasumsikan |
| **Validation Required** | Harus dibuktikan melalui eksperimen teknis |
| **Deferred** | Sengaja ditunda ke fase berikutnya |

## 2. Alur Pembuatan Fitur (Feature Workflow)

Setiap fitur dikembangkan dari bagian dalam arsitektur ke bagian luar sesuai Dependency Rule.

```mermaid
flowchart TD
    subgraph D["FASE 1 — DOMAIN"]
      A["Entity / Value Object"] --> B["Repository Contract"] --> C["Use Case dan Business Rule"]
    end
    subgraph DA["FASE 2 — DATA"]
      E["Local Model / Remote DTO"] --> F["Mapper"] --> G["DataSource"] --> H["Repository Implementation"]
    end
    subgraph DI["FASE 3 — DEPENDENCY INJECTION"]
      I["Registrasi dependency modul"]
    end
    subgraph P["FASE 4 — PRESENTATION"]
      J["Immutable State"] --> K["Cubit"] --> L["Screen dan Widgets"]
    end
    C --> E
    H --> I --> J
```

Urutan wajib:
1. Identifikasi requirement PRD, flow Userflow, acceptance criteria, dan business rule.
2. Buat Domain Entity/value object sebagai Dart murni.
3. Definisikan Repository Contract di Domain.
4. Buat Use Case spesifik, misalnya `StartWorkout`, `CompleteSet`, atau `CalculateWeeklyStreak`.
5. Buat Local Model Hive CE dan/atau Remote DTO Firestore.
6. Buat mapper antara model/DTO dan Domain Entity.
7. Buat datasource lokal/cloud.
8. Implementasikan Repository dengan strategi local-first.
9. Daftarkan dependency pada injection modul dan konfigurasi sentral.
10. Definisikan state immutable.
11. Buat Cubit yang hanya memanggil Use Case.
12. Buat screen/widget, route, validasi presentasi, serta state loading/empty/error.
13. Tambahkan teks ke Slang Indonesia dan Inggris.
14. Tambahkan test yang relevan.
15. Jalankan formatter, generator yang diperlukan, analyzer, dan test.
16. Perbarui dokumentasi jika perilaku atau keputusan berubah.

### 2.1 Batas dependensi

| Layer | Boleh mengimpor | Dilarang mengimpor |
|---|---|---|
| `domain` | Dart SDK, entity, value object, kontrak repository, use case | Flutter, Hive CE, Firebase, GetIt, Data, Presentation |
| `data` | Domain, Hive CE, Firebase SDK, DTO, mapper, datasource | Presentation |
| `presentation` | Domain, `flutter_bloc` untuk Cubit, shared widgets, router, localization, generated assets | Hive, Firestore, datasource, model penyimpanan |
| `core` | Infrastruktur lintas fitur | Aturan bisnis khusus fitur |
| `shared` | Komponen lintas fitur yang kecil dan stabil | Implementasi spesifik modul fitur |

Larangan mutlak:
- Tidak boleh memanggil `Hive.box(...)` atau `FirebaseFirestore.instance` dari Screen, Widget, atau Cubit.
- Tidak boleh melakukan query Hive/Firestore dari Domain.
- Repository interface berada di Domain; implementasinya di Data.
- Mapper berada di Data.
- Domain Entity tidak boleh memiliki anotasi Hive, JSON, atau Firebase.
- Widget tidak boleh mengambil dependency langsung melalui `sl<T>()`; gunakan injection/provider.

## 3. Mocking dan Pengembangan UI

Eidara memakai katalog/template JSON lokal, Hive CE, dan Firestore. Data dummy tidak boleh ditanam langsung di UI.

1. Domain Entity, Repository Contract, dan Use Case tetap dibuat sebelum integrasi data selesai.
2. Gunakan fixture JSON yang memiliki struktur dan ID sama dengan data produksi.
3. Untuk cloud, gunakan fake/mock datasource atau repository pada test/development environment.
4. Alur data harus tetap resmi: `Fixture/Fake DataSource → Mapper → Repository → Use Case → Cubit → UI`.
5. Dilarang menaruh list dummy di Screen, Widget, atau state produksi.
6. `Future.delayed` buatan hanya untuk fake datasource/demo, bukan untuk menyamarkan performa aplikasi.
7. Fixture tidak boleh masuk build production.
8. Saat datasource nyata tersedia, UI dan Domain tidak perlu ditulis ulang hanya untuk mengganti sumber data.

## 4. Teks, Lokalisasi, Satuan, dan Waktu

### 4.1 Lokalisasi
1. Bahasa Rilis 1: Indonesia dan Inggris.
2. Dilarang hardcode string UI: label, judul, hint, tooltip, dialog, snackbar, empty/error state, dan accessibility label.
3. Semua string didaftarkan pada file Slang yang menjadi sumber proyek.
4. Jalankan `dart run slang` setelah perubahan kamus.
5. Gunakan accessor type-safe hasil generator.
6. Gunakan placeholder untuk nilai dinamis; jangan merangkai potongan kata yang urutannya berbeda antarbahasa.
7. Format tanggal/angka mengikuti locale dan preferensi pengguna.

### 4.2 Satuan latihan
1. Default adalah metrik; imperial dapat dipilih pengguna bila tersedia.
2. Simpan nilai kanonis secara konsisten; preferensi hanya memengaruhi input/display.
3. Konversi dilakukan melalui utility/domain service teruji, bukan tersebar di widget.
4. Pembulatan untuk tampilan tidak boleh mengubah nilai yang disimpan.
5. Tampilkan satuan eksplisit: `kg`, `lb`, `cm`, `in`, detik, dan sebagainya.
6. Jangan mencampur beban, repetisi, durasi, jarak, dan volume dalam model.

### 4.3 Waktu
1. Simpan timestamp sebagai UTC/instant yang tidak ambigu.
2. Tampilan mengikuti zona waktu lokal pengguna.
3. Minggu konsistensi adalah Senin–Minggu pada zona waktu kalender pengguna.
4. Perhitungan minggu harus menggunakan satu fungsi/domain service bersama.
5. Timer menggunakan timestamp `restEndsAt`, bukan hanya counter UI.
6. Saat aplikasi kembali dari background, hitung sisa timer dari timestamp.
7. Uji perubahan zona waktu agar sesi tidak berpindah minggu atau terhitung ganda.

## 5. UI, Theme, dan Reusable Components

### 5.1 Theme dan aset
1. Gunakan token warna, typography, spacing, radius, dan elevation dari Theme/AppTheme.
2. Dilarang menulis raw hex color berulang di widget.
3. Gunakan style semantik yang tersedia sebelum membuat style baru.
4. Status `success`, `warning`, `error`, `completed`, `partial`, `protected`, dan `pending sync` tidak boleh dibedakan melalui warna saja; sertakan label/icon.
5. Gunakan font dan aset hasil generator FlutterGen sesuai konfigurasi proyek.
6. Dilarang menulis path aset mentah berulang di widget.
7. Aset gerakan harus memiliki sumber dan lisensi yang jelas. Jangan menyalin gambar/video pihak ketiga tanpa hak penggunaan.
8. Aset dekoratif harus memiliki fallback dan tidak boleh menghambat pencatatan latihan.

### 5.2 Shared widgets
1. Periksa `lib/src/shared/widgets/` sebelum membuat komponen umum.
2. Widget yang hanya digunakan satu fitur berada di modul fitur.
3. Widget lintas fitur dengan API stabil dapat berada di `shared/widgets/`.
4. Jangan membuat abstraksi reusable terlalu dini hanya karena dua widget terlihat mirip.
5. Standardisasi tombol, text field, card, confirmation dialog, snackbar/banner, empty/error state, dan loading skeleton.
6. Gunakan skeleton/shimmer untuk loading konten yang memiliki bentuk tetap.
7. Untuk operasi singkat seperti menyimpan set, gunakan feedback ringkas yang proporsional; jangan menutupi layar tanpa alasan.

### 5.3 Stateless dan Stateful
1. Utamakan `StatelessWidget`.
2. `StatefulWidget` boleh dipakai untuk lifecycle UI lokal: controller text/focus/scroll/animation/ticker.
3. Semua controller wajib di-`dispose()`.
4. Dilarang menggunakan `setState()` untuk business state, workout data, streak, atau progress.
5. Business state berasal dari Cubit/use case/repository.
6. Gunakan `BlocSelector`, `context.select`, atau builder pada subtree terkecil. Widget `flutter_bloc` tersebut boleh mengamati Cubit; ini bukan izin membuat class Bloc.
7. Gunakan `const` untuk widget/nilai statis bila memungkinkan.

### 5.4 Input sesi latihan
1. Input beban/repetisi harus nyaman digunakan satu tangan di gym.
2. Jangan menghapus nilai input akibat rebuild.
3. Tombol `Selesaikan Set` harus mencegah double tap.
4. Input terisi tidak otomatis berarti set selesai.
5. Set hanya ditampilkan tersimpan setelah write lokal berhasil.
6. Validasi harus spesifik dan tidak menghapus nilai valid yang telah dimasukkan.
7. Uji keyboard, focus, dan scroll pada perangkat nyata.

## 6. State Management dengan Cubit

1. **Cubit adalah satu-satunya pola state management fitur.** Jangan membuat `class ...Bloc extends Bloc<...>` atau event class.
2. Setiap Cubit menangani satu konteks layar/fitur yang jelas.
3. Cubit memanggil Use Case, bukan datasource atau repository implementation.
4. Perhitungan volume, validasi lifecycle sesi, rekomendasi program, progressive overload, dan streak berada di Domain.
5. State harus immutable, memakai Freezed atau sealed state sesuai pola proyek.
6. Hindari kombinasi boolean yang dapat menghasilkan state tidak valid; gunakan state eksplisit.
7. Bedakan loading, data/success, empty, failure, dan submitting sesuai kebutuhan.
8. Jangan mengubah error menjadi list kosong tanpa membedakan kegagalan dari data kosong yang valid.
9. Jangan menjalankan Use Case dari `build()` atau getter yang dipanggil berulang.
10. Cubit screen-scoped umumnya factory dan ditutup oleh provider.
11. Cubit global hanya singleton jika lifecycle aplikasi memang membutuhkannya dan alasannya didokumentasikan.
12. Hive CE tetap sumber data lokal; state Cubit bukan satu-satunya penyimpanan sesi.

## 7. Dependency Injection

1. Gunakan satu `GetIt` dan `injectable` sesuai Architecture.
2. Setiap modul memiliki file injection sendiri dan didaftarkan melalui konfigurasi sentral.
3. Firebase, Hive CE, TypeAdapter, box, dan service infrastruktur harus siap sebelum dependency digunakan.
4. Scope rekomendasi:
   - DataSource dan Repository: `lazySingleton`.
   - Use Case: `factory` kecuali ada alasan stateless yang terdokumentasi untuk scope lain.
   - Cubit layar: `factory`.
   - Infrastruktur global: singleton.
5. Jangan mendaftarkan Cubit layar sebagai singleton.
6. Jangan mengambil dependency langsung dari widget menggunakan `sl<T>()`.
7. Jangan menambah sistem DI kedua.
8. Jalankan generator setelah perubahan anotasi dan commit hasil generated sesuai kebijakan proyek.

## 8. Penyimpanan Lokal Hive CE

Hive CE adalah primary local store data latihan. `shared_preferences` hanya untuk pengaturan key-value ringan.

### 8.1 Data
Hive CE menyimpan program pengguna/custom, sesi aktif, riwayat completed/partial, gerakan dan set sesi, serta metadata sinkronisasi. Katalog gerakan dan template bawaan Rilis 1 menggunakan file JSON berversi sesuai Architecture.

### 8.2 Persistensi
1. Setiap record pengguna memiliki stable ID.
2. Satu sesi disimpan sebagai aggregate yang memuat gerakan dan set terkait.
3. Setiap perubahan penting pada sesi aktif ditulis ke Hive CE dan Future write harus di-`await`.
4. UI tidak menyatakan sukses sebelum write lokal berhasil.
5. Gunakan `flush()` pada checkpoint penting sesuai hasil validasi package.
6. Jangan mengandalkan transaksi atomik lintas banyak box.
7. Jangan menyimpan sesi aktif/set/riwayat terstruktur di `shared_preferences`.
8. Box/namespace akun harus terisolasi.
9. Logout/pergantian akun tidak boleh menampilkan data akun sebelumnya.
10. Cache/index Progress harus dapat dibangun ulang dari workout records sumber.
11. Jangan menghapus record sumber untuk memperbaiki cache rusak.
12. Perubahan schema memiliki migrasi dan fixture test versi sebelumnya.
13. TypeId Hive CE harus unik, stabil, dan tidak digunakan ulang.
14. Field baru harus memiliki default/nullability/migrasi aman.
15. Jika box atau migrasi gagal, tampilkan recovery/error state; jangan berpura-pura data tersedia.

### 8.3 Penghapusan
1. Record yang perlu dihapus di cloud memakai tombstone/soft-delete sampai operasi cloud terkonfirmasi.
2. Jangan menghapus data lokal pending-sync sebelum operasi relevan terkonfirmasi.
3. Ekspor membaca sumber lokal dan tidak boleh diam-diam menghilangkan sesi partial.
4. Cache boleh dibangun ulang; workout record sumber tidak boleh terhapus otomatis.

## 9. Sinkronisasi Firestore

Firestore adalah cloud copy untuk sinkronisasi lintas perangkat dan pemulihan, bukan pengganti penyimpanan lokal sesi aktif.

1. Operasi inti harus berhasil secara lokal tanpa internet.
2. Record cloud memakai stable ID dan status sync seperti `pendingSync`/`synced`.
3. Gunakan ID dokumen stabil agar retry idempotent.
4. Upload dilakukan Sync Coordinator/Repository, bukan Screen/Cubit.
5. Setelah upload terkonfirmasi, perbarui status lokal.
6. Retry setelah aplikasi mati tidak boleh membuat dokumen duplikat.
7. Kegagalan jaringan mempertahankan data lokal dan menunda retry.
8. Gunakan retry/backoff; hindari retry loop tanpa jeda.
9. Jangan mengirim katalog/template statis ke Firestore tanpa requirement baru.
10. Hive CE tetap local source of truth.

### 9.1 Konflik dan LWW
1. Kebijakan record yang sama adalah **last-write-wins (LWW)** sesuai keputusan Architecture.
2. Tentukan unit konflik dengan jelas; jangan menimpa seluruh data pengguna tanpa batas.
3. Simpan metadata versi seperti `updatedAt`, `deviceId`, dan revision.
4. Jangan mengandalkan jam perangkat mentah tanpa mitigasi clock skew.
5. Tie-breaker harus deterministik dan didokumentasikan.
6. Perubahan pada record lain yang tidak konflik tidak boleh ikut tertimpa.
7. Uji dua perangkat yang mengedit record sama saat online/offline.
8. Jika merge per set diperlukan, evaluasi pemecahan record sebelum mengubah strategi.
9. Jangan menyatakan sync berhasil sebelum cloud dan status lokal konsisten.

### 9.2 Keamanan
1. Data cloud terikat pada UID Firebase Auth.
2. Firestore Security Rules hanya mengizinkan pengguna membaca/menulis datanya sendiri.
3. Jangan mempercayai UID dari input UI.
4. Firebase client config bukan pengganti Security Rules.
5. Service account key/private key/token/password/signing key dilarang masuk Git.
6. Uji Security Rules dengan Firebase Emulator Suite.
7. Saat akun berganti, hentikan listener dan sync task akun lama sebelum membuka namespace baru.

## 10. Aturan Program Latihan

### 10.1 Tujuan dan level
1. Tujuan Rilis 1 adalah bulking dan cutting. Dalam Eidara, keduanya mengubah rekomendasi latihan; jangan mengklaim menyediakan program nutrisi lengkap.
2. Level yang didukung: pemula, menengah, dan mahir.
3. Pemula adalah target utama, tetapi rekomendasi harus tersedia untuk ketiga level.
4. Level tidak boleh ditebak hanya dari usia, berat badan, atau gender.
5. Kriteria klasifikasi level masih TBD. Jangan mengklaim klasifikasi otomatis tervalidasi sebelum definisinya disetujui.

### 10.2 Frekuensi dan rekomendasi
1. Pilihan cepat: 2, 3, dan 5 hari/minggu.
2. Frekuensi custom: minimum 1 dan maksimum 7 hari/minggu.
3. Sistem harus menyediakan rekomendasi untuk setiap frekuensi 1–7, kombinasi bulking/cutting, dan level pemula/menengah/mahir.
4. Rekomendasi mempertimbangkan pembagian otot, volume mingguan, intensitas, dan pemulihan; bukan membagi gerakan secara merata.
5. Program 7 hari tidak boleh mengasumsikan tujuh hari latihan berat tanpa pemulihan.
6. Pengguna boleh mengedit program rekomendasi.
7. Perubahan program tidak boleh menulis ulang workout history atau sesi yang sudah dimulai.
8. Perubahan target/jadwal mingguan berlaku Senin minggu berikutnya.
9. Jika kombinasi belum memiliki template tervalidasi, tampilkan fallback yang jelas; jangan membuat program kosong/acak.

### 10.3 Program custom dan katalog
1. Program custom mengikuti validasi gerakan, set, target rep/durasi, hari, dan istirahat.
2. Program custom tidak boleh mengubah katalog sumber.
3. ID gerakan stabil dan tidak boleh diganti setelah digunakan dalam riwayat.
4. Gerakan historis tetap tampil meskipun dinonaktifkan untuk pemilihan baru.
5. Panduan eksternal hanya dibuka melalui URL yang diverifikasi dan sesuai ketentuan penggunaannya.
6. Jangan menyalin konten pihak ketiga tanpa lisensi.
7. Gagal membuka guide tidak boleh menghambat katalog atau sesi latihan.

## 11. Lifecycle Sesi dan Pencatatan Set

Status sesi:

| Status | Arti |
|---|---|
| `inProgress` | Sesi dimulai dan dapat dilanjutkan |
| `completed` | Semua set/gerakan terencana selesai dan pengguna mengonfirmasi Selesaikan Latihan |
| `partial` | Sesi diakhiri sebelum seluruh rencana selesai; disimpan dengan status dan catatan |

1. Sesi memiliki stable `sessionId`.
2. Buat record `inProgress` dan simpan lokal sebelum UI menyatakan sesi dimulai.
3. Sesi `inProgress` dapat dipulihkan setelah force-close/restart.
4. Mengisi beban/repetisi tidak otomatis menyelesaikan set.
5. Set selesai hanya setelah pengguna menekan `Selesaikan Set` dan write lokal berhasil.
6. Sesi `completed` hanya jika semua set/gerakan terencana selesai dan pengguna menekan `Selesaikan Latihan`.
7. Sesi yang diakhiri lebih awal disimpan sebagai `partial` dengan catatan/status; jangan tandai completed.
8. Jangan mengubah partial menjadi completed otomatis karena aplikasi ditutup atau timer habis.
9. Sesi spontan tanpa program diperbolehkan dan mengikuti lifecycle yang sama.
10. Kegagalan menyimpan tidak boleh ditampilkan sebagai sukses.
11. Tombol finish/set mencegah double-submit dan operasi harus aman diulang.
12. Set mengikuti jenis pencatatan gerakan: beban/repetisi, berat badan/repetisi, durasi, atau tipe lain yang didefinisikan katalog.
13. Set pemanasan harus dibedakan dari set kerja bila digunakan.
14. Set dilewati/gagal tidak boleh ditandai sebagai set kerja selesai.
15. Prefill dari sesi sebelumnya boleh digunakan, tetapi nilai tetap dapat diubah pengguna.
16. Perubahan satu set tidak boleh mengubah set lain.
17. Koreksi set yang sudah selesai harus melalui alur edit eksplisit dan memperbarui metrik/sync.

### 11.1 Timer
1. Timer memakai durasi program/gerakan.
2. Simpan `restEndsAt`; jangan menjadikan countdown UI sebagai sumber waktu tunggal.
3. Hitung ulang sisa waktu ketika aplikasi aktif kembali.
4. Pause/resume/skip/penambahan waktu/penyelesaian sesi harus memperbarui notifikasi terkait.
5. Izin notifikasi ditolak tidak boleh memblokir timer atau workout.
6. Timer adalah alat bantu, bukan syarat penyelesaian set/sesi.

## 12. Progress, Volume, dan Personal Record

1. Progress dihitung dari workout records lokal agar tersedia offline.
2. Kalender/streak mengikuti Bagian 13.
3. Total volume beban dihitung konsisten dari beban × repetisi × set kerja yang memenuhi kriteria.
4. Jangan masukkan set yang belum selesai atau pemanasan ke volume kerja tanpa aturan eksplisit.
5. Estimated 1RM utama mengikuti Epley: `beban × (1 + repetisi / 30)`.
6. Estimated 1RM utama hanya memakai set kerja 1–12 repetisi sesuai PRD.
7. Rekor pendamping dapat mencakup beban terberat dan volume terbesar per gerakan.
8. Gerakan berat badan/durasi memakai metrik yang sesuai; jangan memaksakan 1RM jika tidak relevan.
9. Metrik harus dapat ditelusuri ke sesi/set sumber.
10. Koreksi/penghapusan record harus menghitung ulang data turunan.
11. Jangan membuat data latihan sintetis untuk mengisi grafik.
12. Perlakuan volume/PR dari sesi partial masih TBD; jangan menganggap partial sebagai completed atau kehadiran streak sebelum Q-024 diputuskan.

## 13. Konsistensi dan Streak Mingguan

Streak adalah fitur utama Rilis 1 (P0).

### 13.1 Kalender
1. Minggu berjalan Senin–Minggu.
2. Target mingguan mengikuti frekuensi efektif pengguna (1–7 sesi).
3. Minggu `completed` bila jumlah sesi yang memenuhi syarat mencapai/melebihi target.
4. Perubahan target/jadwal minggu berjalan berlaku mulai Senin minggu berikutnya.
5. Minggu lampau tidak dihitung ulang memakai target baru.
6. Simpan snapshot/riwayat target efektif agar evaluasi minggu lampau stabil.
7. Streak saat ini menghitung minggu `completed` atau `protected` berturut-turut sesuai aturan periode.
8. Tampilkan streak saat ini/terpanjang, status minggu berjalan, dan riwayat status minggu.

### 13.2 Perlindungan
1. Maksimal **tiga perlindungan streak dalam satu bulan**.
2. Minggu `protected` mempertahankan kesinambungan streak, tetapi tidak membuat sesi/set/volume/PR fiktif.
3. Penggunaan perlindungan dicatat sebagai record terpisah dari workout session.
4. Kalender membedakan `completed`, `protected`, dan `missed`.
5. Perlindungan tidak menambah hitungan sesi atau Progress latihan.
6. Kuota tidak boleh digunakan melebihi batas yang berlaku.

### 13.3 TBD
Hal berikut belum diputuskan:
- Apakah sesi `partial` dihitung sebagai kehadiran streak (PRD Q-024).
- Reset kuota pada awal bulan kalender atau rolling period (Q-025).
- Aktivasi manual atau otomatis.
- Satu perlindungan mencakup satu minggu atau lebih.
- Kapan perlindungan boleh digunakan.

Sebelum keputusan tersebut disahkan, pisahkan mekanisme streak dari UI dan jangan hardcode asumsi pada Cubit.

## 14. Progressive Overload

1. Rekomendasi overload bersifat saran, bukan perintah otomatis.
2. Jangan menaikkan target beban tanpa persetujuan pengguna.
3. Dasarkan saran pada riwayat gerakan yang sama dan set yang sebanding.
4. Jangan memberi saran dari data yang tidak lengkap, salah satuan, atau belum tersimpan.
5. Pertimbangkan beban, repetisi, set kerja, dan konsistensi performa.
6. Jangan menyarankan kenaikan jika target program belum tercapai atau performa menurun.
7. Jelaskan alasan rekomendasi dan izinkan pengguna menerima/menolak/mengubahnya.
8. Hindari klaim hasil fisik atau medis.
9. Ambang final masih **Proposed/TBD** dan harus diuji/disetujui sebelum produksi.
10. Jangan memberi diagnosis cedera atau menyuruh pengguna berlatih menembus rasa sakit.

## 15. Akun, Privasi, dan Data

1. Tinggi/berat badan opsional.
2. Pengguna dapat memulai penghapusan akun sendiri.
3. Penghapusan mencakup Firebase Auth, Firestore, data lokal akun, dan data turunan yang relevan sesuai kebijakan retensi.
4. Proses harus idempotent dan memiliki status; jangan menyatakan selesai jika ada bagian gagal.
5. Kegagalan parsial harus dapat di-retry dan tidak boleh disamarkan sebagai sukses.
6. Ekspor CSV tersedia pada Rilis 1.
7. Ekspor harus menyertakan riwayat relevan termasuk partial, dan menjelaskan bila ada data pending sync.
8. Jangan sertakan token, credential, atau metadata internal yang tidak dibutuhkan.
9. Firebase Analytics hanya aktif setelah persetujuan eksplisit.
10. Penolakan analytics tidak boleh menghambat fitur inti atau memicu permintaan berulang yang memaksa.
11. Jangan kirim catatan pribadi/data tubuh/detail latihan yang dapat mengidentifikasi pengguna ke analytics tanpa dasar dan persetujuan yang jelas.
12. Log tidak boleh memuat password, token, secret, atau data pribadi yang tidak diperlukan.
13. Crash reporting harus menyamarkan data sensitif dan tidak mengirim isi catatan workout.
14. Kebijakan privasi dan kajian perlindungan data wajib selesai sebelum rilis publik.

## 16. Error Handling dan Feedback

1. Bedakan validation, local storage, auth, network, sync conflict, permission, dan unexpected error.
2. Pesan pengguna harus menjelaskan masalah dan tindakan yang bisa dilakukan; jangan tampilkan stack trace.
3. Stack trace hanya untuk log pengembangan/crash reporting yang aman.
4. Kegagalan internet bukan kegagalan penyimpanan lokal jika Hive CE berhasil.
5. Kegagalan Hive CE adalah kegagalan kritis operasi tulis latihan; jangan tampilkan sukses palsu.
6. Kegagalan Firestore setelah write lokal harus menandai pending sync, bukan meminta input ulang.
7. Jangan menangkap exception lalu mengabaikannya.
8. Jangan mengubah semua error menjadi list kosong.
9. Retry hanya tersedia untuk operasi yang aman diulang.
10. Operasi tulis mencegah double-submit dan dibuat idempotent bila memungkinkan.

## 17. Performa, Aksesibilitas, dan Responsivitas

1. Jangan mengunci layout pada satu resolusi fisik.
2. Gunakan `flutter_screenutil` sesuai konvensi proyek tanpa mengabaikan system text scaling.
3. Uji font sistem besar dan perangkat kecil/besar.
4. Gunakan list builder/virtualization untuk katalog dan riwayat panjang.
5. Hindari menghitung seluruh histori/grafik pada setiap rebuild; gunakan use case, cache turunan, dan selector.
6. Operasi berat tidak boleh memblokir UI thread.
7. Kontrol harus memiliki semantic label dan touch target layak.
8. Status tidak boleh hanya dibedakan dengan warna.
9. Animasi tidak boleh memperlambat input set.
10. Kecepatan pencatatan saat sesi aktif lebih penting daripada dekorasi visual.

## 18. Testing dan Quality Gate

### 18.1 Unit tests
- Business rule dan validator Domain.
- Volume dan estimated 1RM.
- Matriks rekomendasi program (tujuan × level × frekuensi).
- Lifecycle workout (`inProgress`, `completed`, `partial`).
- Kalender mingguan, streak, dan perlindungan.
- Progressive overload setelah aturan final disetujui.
- Mapper dan Hive schema migration.

### 18.2 Repository/data tests
- Read/write Hive CE.
- Force-close/reopen recovery.
- Pending sync, retry, idempotent upload.
- LWW pada record sama.
- Isolasi antar akun.
- Tombstone/penghapusan.
- CSV termasuk sesi partial.

### 18.3 Cubit/widget/integration tests
- Loading/data/empty/error state.
- Validasi input dan double tap.
- UI sukses hanya setelah write lokal berhasil.
- Indonesia/Inggris.
- Offline workout dan force-close.
- Dua perangkat mengubah record sama.
- Perubahan target di tengah minggu.
- Kalender Senin–Minggu dan perlindungan streak.
- Logout/login akun berbeda.
- Ekspor saat pending sync.
- Penghapusan akun ketika offline/proses terputus.
- Timer foreground/background/layar terkunci.

### 18.4 Quality gate
Jalankan perintah sesuai kebutuhan perubahan:

```bash
dart format .
dart run build_runner build --delete-conflicting-outputs
dart run slang
flutter analyze
flutter test
```

- Jalankan generator hanya bila file/konfigurasi relevan berubah.
- Tidak boleh ada analyzer error.
- Warning harus diperbaiki atau diberi alasan dan disetujui; jangan mematikan lint global.
- Semua test relevan harus lulus.
- Jangan mengklaim test/build berhasil bila belum dijalankan.
- Test Firebase gunakan Emulator Suite/test project, bukan data produksi.

## 19. Git, Commit, dan Repositori Publik

Eidara menggunakan GitHub public repository. Satu commit harus mewakili satu perubahan logis yang utuh.

### 19.1 Conventional Commits

Format:

```text
<type>(<scope>): <subject>

<body opsional>

<footer opsional>
```

Tipe yang digunakan:

| Type | Kegunaan |
|---|---|
| `feat` | Fitur baru |
| `fix` | Perbaikan bug |
| `refactor` | Refactor tanpa perubahan perilaku yang disengaja |
| `docs` | Dokumentasi |
| `style` | Formatting tanpa perubahan logika |
| `perf` | Optimasi performa |
| `test` | Penambahan/perbaikan test |
| `build` | Dependency/build system |
| `ci` | Pipeline CI |
| `chore` | Pemeliharaan tooling |
| `revert` | Membatalkan commit |

Scope yang disarankan: `auth`, `onboarding`, `catalog`, `programs`, `workout`, `timer`, `progress`, `streak`, `profile`, `sync`, `core`, `ui`, `docs`.

Subject harus spesifik, imperatif, dan tanpa titik di akhir. Contoh:

```text
feat(workout): tambah penyimpanan sesi lokal
fix(streak): cegah hitungan minggu ganda
test(progress): tambah test perhitungan estimated 1rm
docs(rules): perjelas aturan sesi parsial
```

### 19.2 Branch workflow
1. Jangan mengerjakan fitur langsung di `main`.
2. Buat branch `feature/<nama>` atau `fix/<nama>` dari `main` terbaru.
3. Jalankan formatter, analyzer, dan test di branch fitur.
4. Push branch fitur untuk backup/review.
5. Merge ke `main` setelah pemeriksaan lulus.
6. `main` harus stabil; hindari force push pada branch bersama.

```bash
git checkout main
git pull origin main
git checkout -b feature/workout-session
```

### 19.3 Keamanan public repository

Dilarang meng-commit:
- Firebase service account JSON/private key.
- Keystore, signing key, provisioning profile, password.
- Token, credential, secret CI, dan `.env` berisi secret.
- Database lokal pengguna, workout history pribadi, backup perangkat, dan log sensitif.

Ketentuan:
1. Periksa `.gitignore`, `git status`, dan `git diff --staged` sebelum commit.
2. Simpan secret CI di GitHub Actions Secrets/Variables.
3. Firebase client config bukan pengganti Security Rules.
4. Jika secret terlanjur ter-commit, segera revoke/rotate; menghapusnya di commit berikutnya tidak cukup.

## 20. Aturan untuk AI Coding Agent

1. Baca dokumen relevan sebelum mengubah fitur.
2. Ikuti struktur folder dan pola Cubit.
3. Jangan mengganti package, arsitektur, state management, atau storage tanpa persetujuan.
4. Jangan membuat class Bloc/event-based; gunakan Cubit.
5. Jangan mengarang API, method package, versi dependency, atau perilaku platform.
6. Jangan mengubah exercise ID, format data tersimpan, atau Hive TypeId tanpa migrasi.
7. Jangan mengubah aturan berstatus TBD/Proposed menjadi final.
8. Jangan menaruh business logic di widget/Cubit.
9. Jangan menaruh dummy data di UI.
10. Jangan menghapus test atau mematikan lint demi membuat pipeline lulus.
11. Jika requirement ambigu/bertentangan, tanyakan sebelum perubahan berisiko.
12. Laporkan file yang diubah, keputusan, test yang benar-benar dijalankan, hasil, dan hal yang belum diverifikasi.

## 21. Checklist Sebelum Fitur Selesai

### Product
- [ ] Requirement dan acceptance criteria PRD terpenuhi.
- [ ] Userflow utama, alternatif, dan error flow ditangani.
- [ ] Tidak ada TBD yang diam-diam diasumsikan.

### Architecture dan data
- [ ] Domain tetap Dart murni.
- [ ] Hive/Firestore hanya diakses melalui DataSource/Repository.
- [ ] Cubit hanya memanggil Use Case.
- [ ] Stable ID, metadata sync, dan migrasi tersedia bila diperlukan.
- [ ] Offline dan retry diuji.

### UI
- [ ] Tidak ada hardcoded UI string.
- [ ] Indonesia dan Inggris tersedia.
- [ ] Theme token/shared widgets digunakan.
- [ ] Loading, empty, error, success tersedia.
- [ ] Layout dan accessibility diuji.

### Business rules
- [ ] Status sesi benar.
- [ ] Set hanya selesai setelah aksi konfirmasi dan local write berhasil.
- [ ] Progress berasal dari data sumber.
- [ ] Streak mengikuti kalender Senin–Minggu dan target efektif.
- [ ] Perlindungan tidak membuat data latihan fiktif.
- [ ] Rekomendasi program/overload mengikuti aturan yang disetujui.

### Quality
- [ ] Test relevan lulus.
- [ ] Analyzer tidak memiliki error.
- [ ] Generator/formatter dijalankan bila perlu.
- [ ] Tidak ada secret/data pribadi di Git.
- [ ] Dokumentasi terkait diperbarui.

## 22. Adaptasi dari Rules.md ERP PakD

Rules ERP PakD digunakan sebagai pola tata kelola engineering, bukan disalin mentah.

| Bagian referensi ERP PakD | Adaptasi untuk Eidara |
|---|---|
| Feature workflow Domain → Data → DI → Presentation | Dipertahankan; disesuaikan dengan Hive CE, Firestore, dan Cubit |
| Mocking workflow | Dipertahankan; fixture katalog dan fake datasource menggantikan API ERP |
| Anti-hardcoded string/lokalisasi | Dipertahankan; memakai Slang Indonesia/Inggris |
| Theme, font, aset | Dipertahankan secara prinsip; memakai design token dan FlutterGen Eidara |
| GetIt/DI | Dipertahankan; scope mengikuti lifecycle Cubit |
| Shared widgets | Dipertahankan; widget workout khusus tetap di modul fitur |
| Stateless vs Stateful | Dipertahankan; business state wajib melalui Cubit |
| Engineering best practices | Dirombak untuk offline-first, workout, timer, privasi, dan sync |
| Git/Conventional Commits/branch | Dipertahankan; ditambah pengamanan repositori publik |
| Aturan uang/finansial | Dihapus karena tidak relevan |
| GPS/kamera absensi | Dihapus karena tidak relevan |
| POS/tablet dual-panel | Dihapus; diganti responsivitas aplikasi workout |
| Dio/API ERP | Diganti Hive CE local-first dan Firestore sync |

Aturan yang sengaja tidak disalin:
- Larangan semua spinner secara mutlak: Eidara memakai skeleton untuk loading konten, tetapi feedback singkat untuk operasi set tetap boleh.
- `Either<Failure, T>`/`guard<T>()` khusus stack lama: Eidara mengikuti `Result<T>`/`AppFailure` yang ditetapkan Architecture.
- Cubit singleton untuk cart/shift/session ERP: Cubit screen-scoped Eidara umumnya factory.
- Waktu server untuk absensi: aturan waktu workout mengikuti UTC, zona waktu kalender, dan timestamp timer.
- Aturan POS, kasir, pembayaran, stok, kamera, dan GPS.

## 23. Keputusan Terbuka

| ID | Topik | Status | Catatan |
|---|---|---|---|
| RULE-001 | Sesi partial dihitung untuk streak? | **TBD** | PRD Q-024 |
| RULE-002 | Reset kuota tiga perlindungan | **TBD** | Kalender atau rolling month; Q-025 |
| RULE-003 | Aktivasi perlindungan | **TBD** | Manual atau otomatis |
| RULE-004 | Satu perlindungan mencakup berapa minggu | **TBD** | Rekomendasi awal: satu minggu |
| RULE-005 | Kriteria level pemula/menengah/mahir | **TBD** | Perlu sebelum generator final |
| RULE-006 | Algoritma program 1–7 hari | **Validation Required** | Review programming dan recovery |
| RULE-007 | Ambang progressive overload | **Proposed** | Harus diuji/disetujui |
| RULE-008 | Granularitas LWW dan clock skew | **Validation Required** | Uji dua perangkat/offline |
| RULE-009 | Migrasi dan performa Hive CE | **Validation Required** | Walking skeleton wajib |
| RULE-010 | Privasi dan retensi data | **Deferred** | Wajib sebelum rilis publik |
| RULE-011 | Set partial untuk volume/PR | **TBD** | Pisahkan dari keputusan streak |
| RULE-012 | Perubahan program saat sesi aktif | **TBD** | Jangan mengubah sesi diam-diam |

## 24. Riwayat Perubahan

| Versi | Tanggal | Perubahan |
|---|---|---|
| 0.1 | 2026-12-10 | Draft awal Rules Eidara; adaptasi pedoman ERP PakD untuk Cubit-only, Hive CE, Firestore, offline-first, workout lifecycle, Progress, streak, privasi, testing, dan Git workflow. |
