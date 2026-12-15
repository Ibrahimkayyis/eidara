# User Flow: Eidara

> **Become who you choose to be.**

Dokumen ini mendeskripsikan alur interaksi pengguna di aplikasi mobile Eidara, mulai dari membuka aplikasi, membuat akun, menyiapkan program latihan, mencatat sesi, memantau progres, hingga mengelola akun dan data. Dokumen ini menjadi penghubung antara kebutuhan produk di PRD dan perilaku layar yang akan dirancang serta diimplementasikan.

---

## 1. Informasi Dokumen

| Field | Value |
|---|---|
| Produk | Eidara — aplikasi panduan latihan gym dan pelacak progres |
| Dokumen | `Userflow.md` |
| Versi | 0.1 (Draft) |
| Tanggal | 2026-12-10 |
| Status | Draft untuk ditinjau |
| Pemilik | Ibrahim |
| Dokumen terkait | `PRD_Eidara_v1.3.md`, `Tech_Stack_Eidara_v1.3.md`, `Architecture.md`, `Rules.md` (belum disusun) |
| Platform | Android dan iOS |
| Bahasa antarmuka | Bahasa Indonesia dan Inggris |

### 1.1 Riwayat perubahan

| Versi | Tanggal | Perubahan |
|---|---|---|
| 0.1 | 2026-12-10 | Draf awal berdasarkan PRD v1.3, Tech Stack v1.3, Architecture.md, dan riset praktik dokumentasi user flow. |

### 1.2 Tujuan dokumen

Dokumen ini menjawab:

1. Dari mana pengguna memulai suatu tugas?
2. Layar dan tindakan apa yang dilalui pengguna?
3. Bagaimana sistem merespons setiap tindakan?
4. Keputusan apa yang membuat alur bercabang?
5. Apa yang terjadi ketika validasi gagal, internet tidak tersedia, atau operasi tidak berhasil?
6. Bagaimana alur layar berhubungan dengan fitur dan requirement di PRD?

Dokumen ini **bukan** pengganti PRD, Architecture, Rules, atau desain UI. PRD menentukan kebutuhan dan prioritas produk; Architecture menentukan struktur dan komunikasi komponen; Rules menentukan rumus serta kebijakan bisnis yang terperinci; desain UI menentukan tata letak dan tampilan visual.

### 1.3 Prinsip dokumentasi

- **Goal-oriented:** setiap flow memiliki satu tujuan pengguna yang jelas.
- **Screen-based:** flow menunjukkan perpindahan layar, tindakan pengguna, dan respons sistem.
- **User action dan system response dibedakan:** pengguna melakukan tindakan; aplikasi memvalidasi, menyimpan, menghitung, atau menampilkan hasil.
- **Happy path dan alternate path:** jalur normal tidak menghilangkan jalur alternatif maupun kondisi gagal.
- **Tidak mengarang keputusan:** hal yang belum ditetapkan di PRD/Architecture ditandai `[TBD]` atau `[Keputusan sementara]`.
- **Satu sumber aturan:** flow menjelaskan kapan aturan dijalankan; rumus dan nilai pastinya berada di `Rules.md`.
- **Offline-first:** untuk fitur inti, alur lokal tetap berjalan tanpa menunggu sinkronisasi cloud.

---

## 2. Konvensi dan Notasi

### 2.1 Notasi diagram

Diagram menggunakan Mermaid `flowchart`. Bentuk node mengikuti makna flowchart yang umum: terminator untuk awal/akhir, persegi panjang untuk tindakan/proses, belah ketupat untuk keputusan, dan jajar genjang untuk input/output. Panah menunjukkan arah alur; label pada panah menunjukkan hasil keputusan.

| Bentuk Mermaid | Makna | Penggunaan di dokumen |
|---|---|---|
| `([Label])` | Start / End | Awal atau hasil akhir satu flow |
| `[Label]` | Process / Action | Layar, tindakan, atau proses sistem |
| `{Pertanyaan?}` | Decision | Percabangan berdasarkan kondisi |
| `[/Label/]` | Input / Output | Data yang dimasukkan atau hasil yang ditampilkan |
| `[(Label)]` | Data store | Penyimpanan lokal atau cloud |
| `[[Label]]` | Sub-process | Flow lain yang dirujuk dari diagram |
| `-->` | Flowline | Urutan perpindahan |
| `-.->` | Optional / asynchronous path | Proses opsional atau asinkron, misalnya sinkronisasi |

Label panah pada decision harus menjelaskan kondisi, misalnya `Ya`, `Tidak`, `Berhasil`, atau `Gagal`. Setiap diagram harus memiliki titik awal yang dapat dikenali dan akhir atau rujukan ke flow lain.

### 2.2 Status keputusan

| Penanda | Arti |
|---|---|
| **Diputuskan** | Sudah didukung oleh keputusan di PRD atau jawaban pemilik produk. |
| **Usulan flow** | Rancangan interaksi yang disarankan agar kebutuhan dapat diwujudkan; perlu dikonfirmasi melalui desain/prototipe. |
| **[TBD]** | Belum ada keputusan yang cukup untuk menetapkan perilaku final. |
| **P0 / Rilis 1** | Bagian dari rilis pertama menurut prioritas produk saat ini. |
| **P1** | Direncanakan setelah fitur P0 stabil; bukan penghalang alur inti Rilis 1 kecuali PRD mengubah prioritasnya. |
| **P2** | Fitur lanjutan yang tidak wajib untuk Rilis 1. |

### 2.3 Istilah penting

| Istilah | Definisi di Userflow |
|---|---|
| Program rekomendasi | Program dari template Eidara berdasarkan tujuan, level, dan frekuensi latihan. |
| Program custom | Program yang disusun dan diatur sendiri oleh pengguna. |
| Sesi latihan | Satu pelaksanaan latihan pada tanggal/waktu tertentu, baik dari program maupun spontan. |
| Set selesai | Set yang sudah dicatat dan ditandai selesai oleh pengguna. |
| Sesi completed | Sesi dengan seluruh set/gerakan terencana selesai dan pengguna menekan tombol `Selesaikan Latihan`. |
| Sesi partial | Sesi yang disimpan ketika pengguna mengakhirinya sebelum seluruh rencana selesai. |
| Target mingguan | Jumlah sesi yang perlu dicapai dalam minggu kalender Senin–Minggu. |
| Minggu protected | Minggu yang kesinambungan streak-nya dipertahankan melalui perlindungan streak; bukan sesi latihan. |
| Local-first | Data latihan terlebih dahulu disimpan dan dibaca dari Hive CE; Firestore menangani salinan cloud dan sinkronisasi. |

---

## 3. Aktor, Tujuan, dan Batas Produk

### 3.1 Aktor

| Aktor | Deskripsi | Hak/kegiatan utama |
|---|---|---|
| Pengguna terdaftar | Pengguna yang sudah memiliki akun Eidara | Mengatur program, mencatat latihan, melihat progres, mengelola data |
| Pengguna baru | Orang yang belum memiliki akun atau belum menyelesaikan setup awal | Daftar/login, onboarding opsional, memilih tujuan dan jadwal |
| Sistem Eidara | Aplikasi Flutter dan domain services | Validasi input, membuat rekomendasi, menyimpan data lokal, menghitung progres/streak, menampilkan status |
| Firebase | Layanan autentikasi dan penyimpanan cloud | Autentikasi, menerima/mengirim data sinkronisasi, pemulihan lintas perangkat |
| Browser eksternal | Aplikasi browser di perangkat | Membuka halaman panduan gerakan pihak ketiga, bila tersedia dan online |

Tidak ada aktor admin, pelatih, atau pengelola gym dalam ruang lingkup Rilis 1.

### 3.2 Tujuan utama pengguna

1. Mendapatkan program latihan yang dapat langsung diikuti.
2. Menyusun program sendiri bila tidak ingin memakai rekomendasi.
3. Mencatat beban, repetisi, durasi, dan set dengan cepat ketika berada di gym.
4. Melanjutkan sesi jika aplikasi tertutup atau koneksi terputus.
5. Melihat bukti perkembangan melalui kalender konsistensi, streak, progres beban, estimated 1RM/PR, dan volume.
6. Menjaga data serta mengendalikan akun dan preferensi pribadi.

### 3.3 Batas alur Rilis 1

| Fitur | Prioritas / status |
|---|---|
| Autentikasi email, Google, Apple di iOS | P0 |
| Onboarding profil opsional | P1 |
| Pilih tujuan dan target/frekuensi 1–7 hari | P0 |
| Katalog gerakan dan tautan guide | P0; penggunaan tautan MuscleWiki masih menunggu verifikasi ketentuan |
| Program rekomendasi bulking/cutting berdasarkan level dan frekuensi 1–7 hari | P0 |
| Program custom | P0 |
| Sesi aktif, set, status completed/partial, penyimpanan lokal | P0 |
| Timer istirahat | P0 |
| Riwayat dan Progress | P0 |
| Streak mingguan dan perlindungan streak | P0; beberapa aturan aktivasi/reset masih TBD |
| Pengingat/notifikasi latihan | P1 |
| Reward/tier/lencana | P2 |
| Berbagi ringkasan sebagai gambar | P2 |
| AI | Fase lanjutan, bukan jalur keputusan Rilis 1 |

---

## 4. Model Navigasi dan Inventaris Layar

### 4.1 Model navigasi global

Setelah autentikasi dan setup awal, pengguna masuk ke area utama yang menggunakan navigasi bawah. Susunan tab berikut merupakan **usulan berdasarkan inventaris layar PRD**, dan nama serta urutan final perlu dikonfirmasi pada tahap UI/UX.

| Tab / area | Tujuan | Layar utama |
|---|---|---|
| Beranda | Titik masuk harian dan akses cepat ke sesi | Home, sesi hari ini, lanjutkan sesi aktif |
| Program | Mengelola program rekomendasi dan custom | Daftar program, detail program, pembuat program |
| Gerakan | Menjelajahi katalog latihan | Katalog, filter/pencarian, detail gerakan |
| Progress | Melihat riwayat dan perkembangan | Riwayat, detail sesi, grafik, kalender konsistensi, streak |
| Profil | Mengelola identitas dan preferensi | Profil, pengaturan, akun, ekspor, kebijakan |

**Catatan:** PRD menyebut Beranda, Program, Progress, dan Profil sebagai tab bawah serta Katalog/Gerakan sebagai akses katalog. Penempatan tab Gerakan sebagai tab bawah adalah usulan navigasi untuk mempermudah akses katalog dan harus dipastikan dalam desain final.

### 4.2 Inventaris layar

ID layar digunakan sebagai referensi lintas diagram. Nama final boleh disesuaikan ketika desain UI/UX dibuat, tetapi satu ID sebaiknya tetap menunjuk pada satu tujuan layar.

| ID | Nama layar | Entry point | Aksi/keluaran utama | Fitur PRD |
|---|---|---|---|---|
| SCR-001 | Splash / App Bootstrap | Membuka aplikasi | Memeriksa inisialisasi, sesi login, dan data lokal | F1, F15 |
| SCR-002 | Login | Pengguna belum login | Login email, Google, Apple; menuju daftar/reset | F1 |
| SCR-003 | Daftar Akun | Dari Login | Membuat akun email dan kata sandi | F1 |
| SCR-004 | Reset Password | Dari Login | Mengirim email reset password | F1 |
| SCR-005 | Onboarding Profil | Login pertama | Mengisi atau melewati data profil | F2 |
| SCR-006 | Pilih Tujuan | Setelah onboarding | Bulking, Cutting, atau Susun Sendiri | F3 |
| SCR-007 | Pilih Level | Setup rekomendasi | Pemula, Menengah, Mahir | F5; cara penentuan level perlu dipastikan |
| SCR-008 | Pilih Frekuensi/Hari | Setelah tujuan dan level | Pilih cepat 2/3/5 atau custom 1–7 hari; tentukan hari | F3, F5 |
| SCR-009 | Hasil Rekomendasi Program | Setup bulking/cutting | Meninjau program; mulai atau salin untuk diedit | F5 |
| SCR-010 | Beranda | Navigasi utama | Ringkasan, jadwal, mulai/lanjut sesi | F3, F8, F10, F11 |
| SCR-011 | Daftar Program | Tab Program | Melihat program rekomendasi dan milik pengguna | F5, F6 |
| SCR-012 | Detail Program | Daftar Program | Melihat sesi, gerakan, set, repetisi, istirahat | F5, F6 |
| SCR-013 | Pembuat Program | Daftar Program | Membuat/mengubah program dan sesi | F6, F7 |
| SCR-014 | Pilih Gerakan | Pembuat Program / katalog | Cari, filter, pilih gerakan | F4, F6 |
| SCR-015 | Detail Gerakan | Katalog / sesi aktif | Melihat informasi dan membuka guide | F4, F8 |
| SCR-016 | Sesi Aktif | Beranda / Detail Program / Spontan | Mencatat set, menandai selesai, mengatur timer | F8, F9 |
| SCR-017 | Dialog Akhiri Sesi | Sesi Aktif | Memilih selesai penuh atau simpan parsial | F8 |
| SCR-018 | Ringkasan Sesi | Setelah sesi disimpan | Melihat durasi, volume, PR, status sesi | F8, F10 |
| SCR-019 | Riwayat | Tab Progress | Daftar sesi completed dan partial | F10 |
| SCR-020 | Detail Riwayat Sesi | Dari Riwayat | Melihat detail set/catatan dan status sesi | F10 |
| SCR-021 | Progress | Tab Progress | Grafik beban/1RM, volume, kalender, streak | F10, F11 |
| SCR-022 | Kalender Konsistensi / Streak | Progress | Status minggu, streak saat ini/terpanjang, proteksi | F10, F11 |
| SCR-023 | Profil | Tab Profil | Profil dan pintasan pengaturan | F2, F14 |
| SCR-024 | Pengaturan | Dari Profil | Bahasa, tema, satuan, timer, notifikasi | F14, F11 |
| SCR-025 | Ekspor Data | Pengaturan | Membuat dan membagikan CSV riwayat | F14 |
| SCR-026 | Konfirmasi Hapus Akun | Pengaturan | Konfirmasi dan autentikasi ulang bila diperlukan | F14 |
| SCR-027 | Persetujuan Analytics | Setup / Pengaturan | Memberi atau menarik persetujuan analitik | NFR privasi, F14 |
| SCR-028 | Pratinjau Bagikan Latihan | Ringkasan sesi | Memilih konten dan template gambar | F13, P2 |
| SCR-029 | Dialog Perlindungan Streak | Kalender/Streak | Memakai kuota perlindungan | F11; aturan Q-025 TBD |

---

## 5. Peta Alur Utama Aplikasi

Diagram ini menggambarkan jalur besar pengguna dari instalasi/pembukaan pertama sampai menggunakan fitur inti. Detail tiap proses dijelaskan pada flow berikutnya.

```mermaid
flowchart TD
    A([Buka Eidara]) --> B[Bootstrap dan cek sesi login]
    B --> C{Sudah login?}
    C -->|Belum| D[Login atau daftar]
    D --> E{Autentikasi berhasil?}
    E -->|Tidak| D
    E -->|Ya| F{Setup awal selesai?}
    C -->|Ya| F
    F -->|Belum| G[Onboarding profil opsional]
    G --> H[Pilih tujuan latihan]
    H --> I{Tujuan?}
    I -->|Bulking atau Cutting| J[Pilih level dan frekuensi]
    J --> K[Hasil rekomendasi program]
    K --> L{Mulai atau salin/edit?}
    L -->|Mulai| M[Beranda]
    L -->|Salin/edit| N[Pembuat program]
    N --> M
    I -->|Susun Sendiri| N
    F -->|Sudah| M
    M --> O{Tugas pengguna?}
    O -->|Mulai latihan| P[Sesi aktif]
    O -->|Kelola program| Q[Daftar/detail program]
    O -->|Cari gerakan| R[Katalog gerakan]
    O -->|Lihat progres| S[Progress dan streak]
    O -->|Profil/pengaturan| T[Profil dan pengaturan]
    P --> U[Simpan sesi dan tampilkan ringkasan]
    U --> S
```

**Catatan:** metode penentuan level pengguna (SCR-007), kapan target awal mulai berlaku, dan penempatan tab Gerakan harus diputuskan dalam desain/Rules. Flow ini menunjukkan struktur tugas, bukan spesifikasi visual final.

---

## 6. Detail User Flow

### UF-01 — Membuka aplikasi dan memulihkan sesi login

**Tujuan:** pengguna dapat masuk ke area aplikasi yang tepat tanpa perlu login berulang kali.

| Atribut | Keterangan |
|---|---|
| Aktor | Pengguna baru atau pengguna terdaftar |
| Entry point | Membuka aplikasi |
| Prasyarat | Aplikasi terpasang; untuk login pertama diperlukan internet |
| Hasil sukses | Pengguna diarahkan ke setup awal atau Beranda |
| Requirement | FR-001 sampai FR-006, FR-084, FR-087 |

```mermaid
flowchart TD
    A([Buka aplikasi]) --> B[Inisialisasi Firebase, Hive CE, preferensi, dan router]
    B --> C{Bootstrap berhasil?}
    C -->|Tidak| D[Tampilkan error bootstrap dan aksi coba lagi]
    D --> B
    C -->|Ya| E{Sesi Firebase masih valid?}
    E -->|Tidak| F[Login]
    E -->|Ya| G[Muat namespace data lokal sesuai UID]
    G --> H{Setup awal sudah lengkap?}
    H -->|Tidak| I[Lanjutkan setup awal]
    H -->|Ya| J[Beranda]
    F --> K{Login berhasil?}
    K -->|Tidak| F
    K -->|Ya| L[Inisialisasi atau buka data lokal pengguna]
    L --> M{Profil/setup sudah tersedia?}
    M -->|Belum| I
    M -->|Sudah| J
```

**Alur utama:**

1. Pengguna membuka Eidara.
2. Aplikasi menginisialisasi Firebase, Hive CE, preferensi perangkat, dependency injection, dan router.
3. Aplikasi memeriksa status autentikasi Firebase.
4. Jika sesi masih valid, aplikasi membuka data lokal yang terisolasi untuk UID tersebut.
5. Jika setup awal sudah lengkap, pengguna diarahkan ke Beranda; jika belum, pengguna melanjutkan setup.
6. Jika belum login, pengguna diarahkan ke Login.

**Alternate/error flow:**

- Jika bootstrap gagal, tampilkan pesan dan tombol coba lagi. Jangan menganggap data lokal gagal hanya karena Firestore tidak dapat dijangkau.
- Login pertama tanpa internet tidak dapat membuat sesi autentikasi; tampilkan penjelasan bahwa koneksi dibutuhkan untuk login pertama.
- Jika pengguna logout lalu akun lain login pada perangkat yang sama, data/namespace akun sebelumnya tidak boleh muncul di akun baru.
- Jika pengguna sudah login dan Firestore offline, data lokal yang tersedia tetap dapat dibuka; tampilkan status offline/pending sync jika ada.

**Keputusan/validasi:** cara menangani pengguna yang sudah login tetapi data lokal belum pernah dimuat pada perangkat baru harus mengikuti alur sinkronisasi UF-12.

---

### UF-02 — Daftar, login, dan reset password

**Tujuan:** pengguna membuat akun atau masuk menggunakan metode yang tersedia.

| Atribut | Keterangan |
|---|---|
| Aktor | Pengguna baru / terdaftar |
| Entry point | SCR-002 Login |
| Hasil sukses | Akun terautentikasi; lanjut ke setup atau Beranda |
| Requirement | FR-001 sampai FR-006 |

```mermaid
flowchart TD
    A([Login]) --> B{Pilih metode?}
    B -->|Email| C[Masukkan email dan kata sandi]
    B -->|Google| D[Mulai Google Sign-In]
    B -->|Apple, iOS| E[Mulai Sign in with Apple]
    B -->|Belum punya akun| F[Daftar Akun]
    B -->|Lupa kata sandi| G[Reset Password]
    F --> H[Masukkan email dan kata sandi]
    H --> I[Validasi dan buat akun]
    C --> J[Autentikasi Firebase]
    D --> J
    E --> J
    I --> K{Pendaftaran berhasil?}
    K -->|Tidak| F
    K -->|Ya| L[Setup awal]
    J --> M{Autentikasi berhasil?}
    M -->|Tidak| N[Tampilkan pesan aman dan coba lagi]
    N --> A
    M -->|Ya| O{Akun baru atau setup belum selesai?}
    O -->|Ya| L
    O -->|Tidak| P[Beranda]
    G --> Q[Masukkan email]
    Q --> R[Kirim email reset]
    R --> S{Permintaan diterima?}
    S -->|Ya| T[Konfirmasi email reset dikirim]
    S -->|Tidak| U[Tampilkan error dan coba lagi]
    T --> A
    U --> G
```

**Aturan alur:**

- Email dan kata sandi digunakan untuk daftar/login.
- Google tersedia di Android dan iOS.
- Sign in with Apple tersedia pada iOS selama login Google ditawarkan.
- Pesan login gagal tidak boleh membocorkan apakah email terdaftar atau kata sandi yang salah.
- Reset password mengirim instruksi melalui email. Pengguna kembali ke Login setelah melihat konfirmasi.
- Akun baru atau akun yang belum menyelesaikan setup diarahkan ke UF-03.

**Alternate/error flow:**

- Email sudah terdaftar: tampilkan pesan yang jelas dan arahkan pengguna login.
- Email/kata sandi tidak valid: tampilkan validasi tanpa menghapus input yang aman dipertahankan.
- Google/Apple dibatalkan pengguna: kembali ke Login tanpa membuat akun baru.
- Provider login gagal atau koneksi terputus: tampilkan pesan dan opsi mencoba kembali.
- Reset password diminta untuk email yang tidak dapat diproses: tampilkan pesan generik yang tidak mengungkap status akun.

---

### UF-03 — Onboarding profil opsional

**Tujuan:** pengguna mengisi data profil yang dapat membantu estimasi beban awal, tanpa diwajibkan membagikan data tubuh.

| Atribut | Keterangan |
|---|---|
| Aktor | Pengguna baru |
| Entry point | Setelah autentikasi pertama |
| Hasil sukses | Profil tersimpan atau dilewati; lanjut memilih tujuan |
| Requirement | FR-007 sampai FR-011 |

```mermaid
flowchart TD
    A([Onboarding profil]) --> B{Ingin mengisi profil?}
    B -->|Lewati| C[Lewati tanpa menyimpan isian]
    B -->|Isi| D[Pilih satuan tampilan]
    D --> E[Masukkan gender, tinggi, dan berat secara opsional]
    E --> F{Input valid?}
    F -->|Tidak| G[Tampilkan validasi per field]
    G --> E
    F -->|Ya| H[Simpan profil]
    C --> I[Pilih tujuan]
    H --> I
```

**Aturan alur:**

- Gender, tinggi, dan berat bersifat opsional.
- Satuan tampilan dapat berupa cm/kg atau ft/lbs; nilai kanonis disimpan dalam metrik.
- Pengguna dapat melewati onboarding dan tetap memakai fitur inti. Estimasi beban awal tidak diberikan bila input yang dibutuhkan tidak tersedia; pengguna dapat mengisi beban manual.
- Data profil dapat diedit atau dikosongkan kemudian melalui Profil/Pengaturan.

**Alternate/error flow:**

- Nilai di luar rentang valid: tampilkan pesan pada field terkait dan minta koreksi. Rentang final masih perlu ditetapkan di `Rules.md`.
- Pengguna mengubah satuan: konversi hanya untuk tampilan; nilai kanonis tidak berubah secara bermakna.
- Gagal menyimpan lokal: jangan lanjut seolah-olah data tersimpan; beri opsi coba lagi atau lewati.

---

### UF-04 — Memilih tujuan, level, dan frekuensi latihan

**Tujuan:** pengguna menetapkan arah program dan target latihan mingguan.

| Atribut | Keterangan |
|---|---|
| Aktor | Pengguna baru atau pengguna yang mengubah setup |
| Entry point | Setelah onboarding, atau dari pengaturan tujuan/program |
| Hasil sukses | Tujuan dan target mingguan tersimpan; lanjut ke rekomendasi atau pembuat program |
| Requirement | FR-012 sampai FR-016, FR-024, FR-028 |

```mermaid
flowchart TD
    A([Pilih tujuan]) --> B{Tujuan latihan?}
    B -->|Bulking| C[Pilih level pengguna]
    B -->|Cutting| C
    B -->|Susun Sendiri| D[Pilih target dan hari latihan]
    C --> E[Pilih frekuensi latihan]
    E --> F{Pilihan frekuensi?}
    F -->|2, 3, atau 5 hari| G[Pilih hari latihan untuk frekuensi]
    F -->|Custom| H[Masukkan frekuensi 1 sampai 7]
    H --> I{Nilai 1 sampai 7?}
    I -->|Tidak| H
    I -->|Ya| J[Pilih hari latihan spesifik]
    G --> K[Validasi hari dan target mingguan]
    J --> K
    D --> K
    K --> L{Data valid?}
    L -->|Tidak| M[Tampilkan validasi]
    M --> K
    L -->|Ya| N[Simpan target dan jadwal]
    N --> O{Tujuan?}
    O -->|Bulking/Cutting| P[Generate rekomendasi otomatis]
    O -->|Susun Sendiri| Q[Pembuat Program]
```

**Aturan alur:**

- Tujuan: Bulking, Cutting, atau Susun Sendiri.
- Program bulking dan cutting terpisah.
- Pilihan cepat: 2, 3, dan 5 hari per minggu.
- Pilihan custom: 1 sampai 7 hari per minggu; pengguna menentukan hari latihan spesifik.
- Sistem harus menyediakan rekomendasi otomatis untuk setiap kombinasi tujuan bulking/cutting, level pemula/menengah/mahir, dan frekuensi 1–7 hari.
- Rekomendasi dibangkitkan oleh aturan deterministik, bukan AI.
- Perubahan target dan hari latihan yang dibuat pada minggu berjalan mulai berlaku pada Senin minggu kalender berikutnya.
- Sesi yang dilakukan pada hari lain tetap dapat dihitung terhadap target mingguan, sesuai aturan kelayakan sesi.

**Keputusan/validasi yang belum selesai:**

1. **Pemilihan level:** PRD membutuhkan level pemula/menengah/mahir, tetapi belum menetapkan apakah level dipilih sendiri, ditentukan melalui pertanyaan onboarding, atau disimpulkan dari pengalaman pengguna. Penempatan dan mekanisme SCR-007 perlu diputuskan.
2. **Target pertama:** aturan perubahan target berlaku pada Senin minggu berikutnya. Waktu mulai berlaku untuk target pertama saat onboarding belum didefinisikan terpisah; tetapkan di `Rules.md`.
3. **Hari latihan untuk 1–7 hari:** pemilihan 7 hari harus tetap ditangani program dengan distribusi kelompok otot dan pemulihan yang layak. Aturan rinci berada di `Rules.md`.
4. Untuk tujuan Susun Sendiri, pilihan frekuensi dan target mingguan tetap diperlukan sebagai dasar konsistensi. Rekomendasi gerakan tidak otomatis dibuat melalui alur ini.

---

### UF-05 — Melihat dan memulai program rekomendasi

**Tujuan:** pengguna mendapatkan program sesuai tujuan, level, dan frekuensi, lalu memulai atau menyalinnya untuk disesuaikan.

| Atribut | Keterangan |
|---|---|
| Aktor | Pengguna yang memilih Bulking atau Cutting |
| Entry point | Setelah UF-04 |
| Hasil sukses | Program aktif tersedia dan dapat dimulai |
| Requirement | FR-024 sampai FR-028 |

```mermaid
flowchart TD
    A([Tujuan Bulking/Cutting tersimpan]) --> B[Ambil tujuan, level, dan frekuensi]
    B --> C[Generate program dari template/aturan]
    C --> D{Program lengkap dan valid?}
    D -->|Tidak| E[Tampilkan error rekomendasi dan jangan aktifkan program]
    D -->|Ya| F[Tampilkan ringkasan program]
    F --> G{Tindakan pengguna?}
    G -->|Mulai program| H[Tetapkan program sebagai program aktif]
    G -->|Salin dan ubah| I[Buat salinan program pengguna]
    I --> J[Pembuat Program]
    J --> K[Simpan program hasil edit]
    K --> H
    H --> L[Beranda / Detail Program]
```

**Aturan alur:**

- Sistem memilih template berdasarkan tujuan, level, dan jumlah hari.
- Setiap sesi menampilkan nama sesi, gerakan, set, rentang repetisi, dan waktu istirahat.
- Program bulking dan cutting memiliki template berbeda.
- Pengguna boleh langsung memulai atau menyalin program menjadi program milik sendiri untuk diedit.
- Perubahan pada salinan tidak boleh mengubah template rekomendasi asli.
- Sistem menampilkan disclaimer bahwa program adalah panduan umum dan bukan saran medis.
- Setiap rekomendasi harus merujuk ke gerakan yang tersedia di katalog.

**Alternate/error flow:**

- Program/template tidak ditemukan atau tidak lengkap: tampilkan error, jangan membuat program kosong/parsial tanpa penjelasan.
- Salah satu gerakan sudah dinonaktifkan: template aktif yang baru tidak boleh merujuk gerakan yang tidak dapat dipilih; catatan historis tetap mempertahankan gerakan lama.
- Pengguna kembali mengubah tujuan/frekuensi/level: generate rekomendasi baru tanpa menghapus riwayat sesi yang sudah ada.

---

### UF-06 — Membuat atau mengubah program custom

**Tujuan:** pengguna menyusun program latihan sesuai preferensinya.

| Atribut | Keterangan |
|---|---|
| Aktor | Semua pengguna; khususnya lifter mandiri |
| Entry point | Pilih Susun Sendiri, tab Program, atau Salin dan Ubah program rekomendasi |
| Hasil sukses | Program valid tersimpan secara lokal dan tersedia untuk dipilih sebagai program aktif |
| Requirement | FR-029 sampai FR-036 |

```mermaid
flowchart TD
    A([Daftar Program]) --> B[Pilih Buat Program]
    B --> C[Masukkan nama program]
    C --> D[Buat sesi latihan]
    D --> E[Pilih gerakan dari katalog]
    E --> F[Atur set, repetisi, beban awal, dan istirahat]
    F --> G{Tambah gerakan lain?}
    G -->|Ya| E
    G -->|Tidak| H{Tambah sesi lain?}
    H -->|Ya| D
    H -->|Tidak| I[Validasi program]
    I --> J{Ada minimal satu sesi dan satu gerakan per sesi?}
    J -->|Tidak| K[Tampilkan bagian yang belum lengkap]
    K --> D
    J -->|Ya| L[Simpan program lokal]
    L --> M[Pilih sebagai program aktif?]
    M -->|Ya| N[Tetapkan program aktif]
    M -->|Tidak| O[Kembali ke Daftar Program]
    N --> O
```

**Aturan alur:**

- Program memiliki nama dan minimal satu sesi.
- Setiap sesi harus memiliki minimal satu gerakan sebelum program dapat dimulai.
- Gerakan hanya dapat dipilih dari katalog bawaan Eidara.
- Setiap gerakan dapat memiliki set, rentang/angka repetisi, beban awal, dan waktu istirahat.
- Beban awal dapat diisi manual; estimasi hanya ditawarkan jika data pendukung tersedia dan tetap diberi label estimasi.
- Pengguna dapat menyimpan lebih dari satu program dan memilih satu program aktif. Kemampuan menyimpan banyak program saat ini tercatat sebagai Should di PRD; flow produk mengasumsikannya sebagai kapabilitas yang direncanakan, tetapi prioritas akhir perlu dijaga konsisten.
- Penyimpanan program harus bekerja tanpa internet.
- Mengedit program tidak mengubah catatan latihan yang sudah selesai.

**Alternate/error flow:**

- Pengguna mencoba menyimpan program kosong: validasi nama, sesi, dan gerakan yang kurang.
- Katalog tidak tersedia: jangan membiarkan program baru mereferensikan ID gerakan yang tidak dikenal.
- Pengguna membatalkan pembuatan: konfirmasi bila ada perubahan yang belum disimpan; perilaku autosave draft perlu ditentukan pada desain.

---

### UF-07 — Menjelajahi katalog dan membuka panduan gerakan

**Tujuan:** pengguna menemukan gerakan dan memahami informasi dasarnya.

| Atribut | Keterangan |
|---|---|
| Aktor | Semua pengguna |
| Entry point | Tab Gerakan, Pembuat Program, atau Sesi Aktif |
| Hasil sukses | Detail gerakan tampil; pengguna dapat memilihnya atau membuka guide eksternal |
| Requirement | FR-017 sampai FR-023, FR-047 |

```mermaid
flowchart TD
    A([Katalog Gerakan]) --> B[Masukkan kata kunci atau pilih filter]
    B --> C[Tampilkan hasil pencarian]
    C --> D{Ada hasil?}
    D -->|Tidak| E[Empty state dan hapus/ubah filter]
    E --> B
    D -->|Ya| F[Pilih gerakan]
    F --> G[Detail Gerakan]
    G --> H{Tindakan pengguna?}
    H -->|Pilih gerakan| I[Kembalikan gerakan ke Pembuat Program/Sesi]
    H -->|Lihat guide| J{Internet dan tautan tersedia?}
    J -->|Ya| K[Buka browser eksternal]
    J -->|Tidak| L[Tampilkan pesan guide tidak tersedia/offline]
    L --> G
    K --> M[Pengguna kembali ke Eidara]
    M --> G
```

**Aturan alur:**

- Pencarian mendukung nama dan sinonim.
- Filter berdasarkan otot, alat, dan level.
- Detail gerakan menampilkan atribut katalog: otot utama/pendukung, alat, tipe, level, dan jenis pencatatan.
- Katalog dibundel dengan aplikasi sehingga pencarian dan detail dasar tersedia offline.
- Guide saat ini direncanakan melalui tautan eksternal MuscleWiki. API berbayar MuscleWiki tidak digunakan pada Rilis 1.
- Jangan menyalin teks, gambar, atau video milik MuscleWiki ke katalog tanpa hak penggunaan yang jelas.
- Gerakan yang sudah dipakai dalam riwayat tidak boleh dihapus permanen; gerakan lama dapat dinonaktifkan dari pemilihan baru.

**Alternate/error flow:**

- Tidak ada hasil pencarian: tampilkan empty state dan opsi menghapus filter.
- Tidak ada internet: detail lokal tetap tampil, tetapi tombol guide menjelaskan bahwa koneksi dibutuhkan.
- URL/slug tidak valid atau halaman eksternal tidak dapat dibuka: tampilkan fallback dan jangan membuat aplikasi crash.
- Ketentuan penggunaan tautan MuscleWiki masih perlu diverifikasi (PRD Q-007). Alternatif konten/katalog perlu dievaluasi sebelum implementasi final.

---

### UF-08 — Memulai dan menjalankan sesi latihan terprogram

**Tujuan:** pengguna mencatat latihan secepat mungkin tanpa kehilangan data.

| Atribut | Keterangan |
|---|---|
| Aktor | Pengguna dengan program aktif |
| Entry point | Beranda, jadwal hari ini, atau Detail Program |
| Hasil sukses | Sesi tersimpan sebagai completed atau partial |
| Requirement | FR-042 sampai FR-050, FR-051 sampai FR-056, FR-084, FR-089, FR-093 |

```mermaid
flowchart TD
    A([Pilih Mulai Latihan]) --> B[Ambil program dan sesi terpilih]
    B --> C[Buat sessionId dan sesi berstatus inProgress]
    C --> D[Simpan sesi ke Hive CE]
    D --> E{Penulisan lokal berhasil?}
    E -->|Tidak| F[Tampilkan error kritis dan coba lagi]
    F --> D
    E -->|Ya| G[Tampilkan Sesi Aktif]
    G --> H[Pilih gerakan saat ini]
    H --> I[Isi beban/repetisi atau durasi]
    I --> J[Tandai set selesai]
    J --> K[Simpan perubahan set ke Hive CE]
    K --> L{Masih ada set/gerakan?}
    L -->|Ya| M{Perlu istirahat?}
    M -->|Ya| N[Jalankan Timer Istirahat]
    N --> H
    M -->|Tidak| H
    L -->|Tidak| O[Pengguna menekan Selesaikan Latihan]
    O --> P[Validasi semua set/gerakan terencana selesai]
    P --> Q{Semua selesai?}
    Q -->|Ya| R[Simpan status completed]
    Q -->|Tidak| S[Tawarkan Simpan sebagai Parsial]
    S --> T[Catatan alasan opsional]
    T --> U[Simpan status partial]
    R --> V[Hitung ringkasan dan data progres]
    U --> V
    V --> W[Tampilkan Ringkasan Sesi]
```

**Alur utama:**

1. Pengguna memulai sesi dari program aktif atau sesi pada hari latihan.
2. Aplikasi membuat `sessionId` stabil dan record `inProgress`.
3. Aplikasi menyimpan record awal ke Hive CE sebelum menampilkan sesi sebagai berhasil dimulai.
4. Layar Sesi Aktif menampilkan gerakan, target set/repetisi, dan input beban/repetisi/durasi sesuai jenis pencatatan gerakan.
5. Input awal dapat diisi dari target program atau hasil sesi sebelumnya.
6. Pengguna memasukkan data lalu menekan `Selesaikan Set`.
7. Aplikasi menunggu penulisan lokal berhasil sebelum memperlihatkan set sebagai tersimpan/selesai.
8. Jika masih ada set atau gerakan, pengguna melanjutkan; timer istirahat dijalankan sesuai aturan setelah set atau gerakan selesai.
9. Setelah semua rencana selesai, pengguna menekan `Selesaikan Latihan`.
10. Sistem memvalidasi bahwa semua set dan gerakan terencana sudah selesai.
11. Jika valid, sistem menyimpan status `completed`, menghitung ringkasan, dan membuka Ringkasan Sesi.

**Aturan sesi:**

- Tombol `Selesaikan Set` menandai set sebagai selesai; mengisi angka saja tidak otomatis menyelesaikan set.
- Pengguna dapat menambah/menghapus set, melewati gerakan, dan menulis catatan bila fitur kontrol tersebut tersedia pada desain final.
- Perubahan data sesi disimpan lokal secara berkelanjutan.
- Sesi selesai hanya jika seluruh set/gerakan terencana selesai dan pengguna menekan `Selesaikan Latihan`.
- Jika pengguna mengakhiri sesi sebelum seluruh rencana selesai, aplikasi menawarkan penyimpanan sebagai `partial`, bukan `completed`.
- Sesi partial menyimpan status yang jelas dan catatan bahwa sesi diakhiri sebelum seluruh rencana selesai; alasan tambahan bersifat opsional.
- Sesi yang sedang berjalan dapat dipulihkan setelah aplikasi ditutup atau dihentikan paksa.
- Semua alur pencatatan inti berjalan tanpa internet.

**Alternate/error flow:**

- Hive CE gagal menyimpan: jangan menampilkan set sebagai tersimpan; tahan proses berikutnya dan beri opsi mencoba lagi.
- Pengguna menutup aplikasi saat sesi berjalan: saat aplikasi dibuka kembali, tawarkan `Lanjutkan Sesi` atau tindakan aman yang sesuai; jangan otomatis mengubah status menjadi completed.
- Pengguna kehilangan koneksi: teruskan sesi dari data lokal; sinkronisasi ditunda.
- Pengguna melewati gerakan: set/gerakan tersebut tetap belum selesai. Jika sesi diakhiri, sistem mengarahkan ke alur penyimpanan partial.
- Pengguna keluar dari layar sesi: sesi tetap `inProgress` dan bisa dilanjutkan; konfirmasi keluar dapat digunakan bila membantu menghindari kehilangan konteks.
- Status apakah sesi partial memenuhi hitungan konsistensi/streak masih terbuka pada PRD Q-024. Jangan mengasumsikan partial sebagai completed.

---

### UF-09 — Sesi spontan tanpa program

**Tujuan:** pengguna dapat mencatat latihan yang tidak berasal dari program terjadwal.

| Atribut | Keterangan |
|---|---|
| Aktor | Pengguna terdaftar |
| Entry point | Beranda atau akses cepat Sesi Spontan |
| Hasil sukses | Sesi masuk ke riwayat dan perhitungan progres sesuai aturan kelayakan |
| Requirement | FR-050, FR-044, FR-046, FR-048, FR-084 |

```mermaid
flowchart TD
    A([Pilih Sesi Spontan]) --> B[Buat sesi tanpa program]
    B --> C[Simpan record inProgress lokal]
    C --> D[Pilih gerakan dari katalog]
    D --> E[Atur set, repetisi, beban/durasi, dan istirahat]
    E --> F{Tambah gerakan lain?}
    F -->|Ya| D
    F -->|Tidak| G[Masuk ke Sesi Aktif]
    G --> H[Catat dan selesaikan set]
    H --> I{Akhiri sesi?}
    I -->|Belum| H
    I -->|Ya| J{Semua gerakan/set yang dibuat selesai?}
    J -->|Ya| K[Simpan completed]
    J -->|Tidak| L[Simpan partial dengan catatan]
    K --> M[Ringkasan Sesi]
    L --> M
```

**Aturan alur:**

- Sesi spontan tidak membutuhkan program aktif.
- Gerakan dipilih dari katalog bawaan.
- Pengguna mengatur detail set dan istirahat sesuai gerakan.
- Sesi disimpan dengan ID stabil dan mengikuti siklus hidup `inProgress`, `completed`, atau `partial`.
- Sesi spontan masuk riwayat dan data progres. Kelayakan untuk target mingguan/streak mengikuti definisi sesi yang disahkan di `Rules.md`.

---

### UF-10 — Timer istirahat

**Tujuan:** membantu pengguna mengelola jeda antar-set dan antar-gerakan tanpa menghitung waktu secara manual.

| Atribut | Keterangan |
|---|---|
| Aktor | Pengguna dalam Sesi Aktif |
| Entry point | Setelah set/gerakan ditandai selesai |
| Hasil sukses | Timer berakhir atau dilewati; pengguna kembali ke sesi aktif |
| Requirement | FR-051 sampai FR-056 |

```mermaid
flowchart TD
    A([Set/gerakan selesai]) --> B[Ambil durasi istirahat dari program]
    B --> C[Simpan restEndsAtUtc dan jadwalkan notifikasi bila diizinkan]
    C --> D[Tampilkan timer]
    D --> E{Aksi pengguna atau waktu habis?}
    E -->|Tambah/kurangi 15 detik| F[Perbarui waktu akhir]
    F --> D
    E -->|Jeda| G[Simpan remainingSecondsAtPause]
    G --> H{Lanjutkan?}
    H -->|Ya| I[Hitung restEndsAtUtc baru]
    I --> D
    H -->|Tidak, lewati| J[Batalkan notifikasi timer]
    E -->|Lewati| J
    E -->|Waktu habis| K[Bunyikan audio dan getar; notifikasi bila tersedia]
    K --> L[Kembali ke Sesi Aktif]
    J --> L
```

**Aturan alur:**

- Timer antar-set dimulai setelah set ditandai selesai.
- Timer antar-gerakan dimulai setelah gerakan terakhir selesai.
- Pengguna dapat menambah/mengurangi 15 detik, jeda, dan lewati.
- Durasi timer berasal dari program; perubahan saat sesi hanya berlaku untuk sesi saat ini kecuali pengguna memilih menyimpannya ke program.
- Waktu akhir disimpan sebagai timestamp (`restEndsAtUtc`), bukan mengandalkan penghitung UI.
- Saat aplikasi kembali dari background, sisa waktu dihitung ulang dari timestamp.
- Bila izin notifikasi ditolak, timer tetap berjalan di aplikasi saat aktif; bunyi/getar dalam aplikasi menjadi fallback.

**Alternate/error flow:**

- Izin notifikasi ditolak: jangan memblokir sesi atau timer; jelaskan fallback.
- Aplikasi masuk background/layar terkunci: jadwalkan notifikasi lokal jika izin/platform mendukung; akurasi tetap dihitung dari timestamp.
- Pengguna pause/skip/sesi selesai: batalkan atau perbarui notifikasi yang sudah dijadwalkan agar tidak muncul terlambat.

---

### UF-11 — Melihat riwayat dan Progress

**Tujuan:** pengguna melihat perkembangan latihan berdasarkan catatan nyata.

| Atribut | Keterangan |
|---|---|
| Aktor | Pengguna terdaftar |
| Entry point | Tab Progress |
| Hasil sukses | Riwayat dan metrik progres tampil dari data lokal |
| Requirement | FR-057 sampai FR-062, FR-060, FR-064 |

```mermaid
flowchart TD
    A([Buka Progress]) --> B[Baca workout records lokal]
    B --> C{Ada data latihan?}
    C -->|Tidak| D[Empty state dan ajakan mulai latihan]
    D --> E[Mulai sesi / lihat program]
    C -->|Ya| F[Hitung metrik progres]
    F --> G[Tampilkan kalender konsistensi dan streak]
    F --> H[Tampilkan grafik beban dan estimated 1RM]
    F --> I[Tampilkan total volume]
    G --> J{Pilih detail?}
    H --> J
    I --> J
    J -->|Pilih tanggal/sesi| K[Detail Riwayat Sesi]
    J -->|Filter gerakan/periode| L[Perbarui grafik]
    J -->|Tidak| M[Tetap di Progress]
    K --> M
    L --> M
```

**Konten utama Progress:**

1. Kalender konsistensi.
2. Streak mingguan saat ini dan terpanjang.
3. Grafik kenaikan beban per gerakan.
4. Estimated 1RM dan rekor pribadi.
5. Total volume latihan per sesi dan agregat rentang waktu.

**Aturan perhitungan yang sudah tercatat di PRD/Architecture:**

- Data progres tersedia offline dan dihitung dari workout records lokal.
- Estimated 1RM utama memakai rumus Epley: `beban × (1 + repetisi / 30)`, dari set kerja 1–12 repetisi; set pemanasan tidak digunakan untuk PR utama.
- Rekor pendamping mencakup beban terberat dan volume terbesar per gerakan.
- Gerakan berat badan/durasi menggunakan metrik repetisi atau durasi yang sesuai.
- Nama gerakan historis tetap tampil meskipun gerakan katalog dinonaktifkan.
- Satuan tampilan mengikuti preferensi pengguna; nilai kanonis tetap metrik.

**Status partial:** sesi partial harus terlihat di Riwayat dengan label yang jelas. Apakah set dari sesi partial ikut volume/PR dan apakah sesi partial memenuhi target mingguan/streak masih perlu dirinci di `Rules.md` (PRD Q-024 dan aturan data turunan terkait). Sampai keputusan tersebut disahkan, UI tidak boleh menampilkan partial sebagai sesi completed.

**Empty/error state:**

- Belum ada sesi: tampilkan empty state dengan pintasan ke Program atau Mulai Sesi Spontan.
- Filter menghasilkan nol data: tampilkan empty state filter dan opsi hapus filter.
- Perhitungan/indeks lokal gagal: tampilkan pesan dan opsi membangun ulang/memuat ulang; jangan menghapus workout record sumber.

---

### UF-12 — Streak mingguan dan perlindungan streak

**Tujuan:** pengguna memahami konsistensi mingguan dan dapat mempertahankan streak ketika berhalangan, sesuai kuota perlindungan.

| Atribut | Keterangan |
|---|---|
| Aktor | Pengguna terdaftar |
| Entry point | Progress atau Kalender Konsistensi/Streak |
| Hasil sukses | Status minggu, streak, dan penggunaan perlindungan ditampilkan |
| Requirement | FR-013, FR-015, FR-016, FR-063, FR-064, FR-094 |

```mermaid
flowchart TD
    A([Buka Kalender Konsistensi]) --> B[Ambil target efektif minggu dan sesi yang memenuhi syarat]
    B --> C[Hitung minggu Senin sampai Minggu]
    C --> D{Jumlah sesi memenuhi target?}
    D -->|Ya| E[Tandai minggu Completed]
    D -->|Tidak| F{Perlindungan tersedia dan aturan penggunaan terpenuhi?}
    F -->|Ya| G[Tampilkan opsi perlindungan sesuai Rules]
    F -->|Tidak| H[Tandai minggu Missed]
    G --> I{Pengguna mengonfirmasi perlindungan?}
    I -->|Ya| J[Catat minggu Protected dan kurangi kuota]
    I -->|Tidak| H
    E --> K[Hitung streak berturut-turut]
    J --> K
    H --> L[Streak terputus sesuai aturan]
    K --> M[Tampilkan streak saat ini/terpanjang dan kalender]
    L --> M
```

**Aturan yang telah diputuskan:**

- Minggu kalender berjalan Senin sampai Minggu berdasarkan zona waktu perangkat.
- Target minggu berjalan adalah target yang efektif untuk minggu tersebut.
- Target/hari latihan yang diubah di tengah minggu berlaku mulai Senin minggu berikutnya.
- Jika jumlah sesi yang memenuhi syarat mencapai target minggu, minggu ditandai `Completed` dan streak bertambah jika minggu sebelumnya juga beruntun.
- Streak dan perlindungan streak merupakan fitur utama Rilis 1 (P0).
- Kuota perlindungan streak maksimal tiga kali per bulan.
- Minggu `Protected` mempertahankan kesinambungan streak, tetapi tidak membuat sesi, set, volume, atau rekor latihan fiktif.

**Belum diputuskan — jangan diasumsikan dalam implementasi:**

- Apakah sesi `partial` dihitung sebagai kehadiran untuk memenuhi target mingguan (PRD Q-024).
- Apakah kuota perlindungan direset pada awal bulan kalender atau memakai periode bergulir (PRD Q-025).
- Apakah perlindungan dipilih manual oleh pengguna atau diaktifkan otomatis.
- Apakah satu penggunaan perlindungan melindungi satu minggu kalender yang tidak memenuhi target.
- Apakah perlindungan dapat diaktifkan sebelum minggu berakhir atau hanya setelah minggu dinyatakan gagal.

Diagram di atas menggambarkan **usulan interaksi**, bukan keputusan final untuk pertanyaan Q-025. Cabang proteksi baru boleh diimplementasikan setelah mekanismenya disahkan dalam `Rules.md`.

---

### UF-13 — Mengubah tujuan, level, frekuensi, atau program

**Tujuan:** pengguna menyesuaikan rencana latihan tanpa menghapus riwayat yang sudah ada.

| Atribut | Keterangan |
|---|---|
| Aktor | Pengguna terdaftar |
| Entry point | Beranda, Program, atau Pengaturan Tujuan |
| Hasil sukses | Rencana baru disimpan; riwayat lama tetap dipertahankan |
| Requirement | FR-016, FR-026, FR-035, FR-088 |

```mermaid
flowchart TD
    A([Pilih Ubah Rencana]) --> B[Ubah tujuan, level, frekuensi, hari, atau program]
    B --> C[Validasi pilihan dan program]
    C --> D{Valid?}
    D -->|Tidak| E[Tampilkan validasi]
    E --> B
    D -->|Ya| F{Mengubah target/hari mingguan?}
    F -->|Ya| G[Simpan perubahan dengan effectiveFromWeek pada Senin berikutnya]
    F -->|Tidak| H[Simpan perubahan program sesuai aturan]
    G --> I[Tampilkan ringkasan perubahan dan tanggal berlaku]
    H --> I
    I --> J[Riwayat sesi sebelumnya tetap dipertahankan]
    J --> K[Beranda / Program]
```

**Aturan alur:**

- Pengguna dapat mengubah tujuan/target kapan saja tanpa menghapus riwayat latihan.
- Perubahan jumlah target dan hari latihan mulai berlaku pada Senin minggu berikutnya.
- Program rekomendasi yang baru tidak menulis ulang template lama dan tidak mengubah sesi yang telah dicatat.
- Program yang sedang dipakai dalam sesi aktif tidak boleh berubah di tengah sesi secara diam-diam. Perilaku jika pengguna mengubah program saat ada sesi aktif perlu ditentukan di Rules/UX: rekomendasi awal adalah meminta pengguna menyelesaikan atau menyimpan sesi terlebih dahulu.

---

### UF-14 — Pengingat latihan dan notifikasi

**Tujuan:** pengguna mengatur pengingat latihan tanpa menjadikan notifikasi sebagai syarat penggunaan fitur inti.

| Atribut | Keterangan |
|---|---|
| Aktor | Pengguna terdaftar |
| Entry point | Pengaturan atau onboarding fitur pengingat |
| Prioritas | P1 |
| Requirement | FR-065 sampai FR-068 |

```mermaid
flowchart TD
    A([Pengaturan Pengingat]) --> B{Pengingat diaktifkan?}
    B -->|Tidak| C[Matikan jadwal notifikasi]
    B -->|Ya| D[Pilih hari dan jam]
    D --> E[Meminta izin notifikasi bila belum diizinkan]
    E --> F{Izin diberikan?}
    F -->|Ya| G[Jadwalkan notifikasi lokal]
    F -->|Tidak| H[Simpan preferensi dan jelaskan notifikasi tidak aktif]
    G --> I[Perbarui jadwal ketika preferensi berubah]
    H --> J[Pengingat tetap nonaktif]
    C --> K[Selesai]
    I --> K
    J --> K
```

**Aturan alur:**

- Pengingat adalah P1 dan tidak memengaruhi streak P0.
- Pengguna dapat memilih hari/jam dan mematikan pengingat.
- Jangan mengirim pengingat pada hari ketika sesi yang memenuhi syarat sudah diselesaikan.
- Izin ditolak tidak boleh menghambat sesi, penyimpanan latihan, timer di dalam aplikasi, atau kalkulasi streak.
- Pengingat menggunakan notifikasi lokal; push notification server ditunda.

---

### UF-15 — Profil dan pengaturan aplikasi

**Tujuan:** pengguna mengelola data profil dan preferensi perangkat.

| Atribut | Keterangan |
|---|---|
| Aktor | Pengguna terdaftar |
| Entry point | Tab Profil |
| Hasil sukses | Profil/preferensi berubah dan berlaku di aplikasi |
| Requirement | FR-077 sampai FR-080, FR-090 |

```mermaid
flowchart TD
    A([Buka Profil]) --> B[Profil dan Pengaturan]
    B --> C{Yang ingin diubah?}
    C -->|Data tubuh| D[Edit gender, tinggi, berat]
    C -->|Satuan| E[Pilih metrik atau imperial]
    C -->|Bahasa| F[Pilih Indonesia atau Inggris]
    C -->|Tema| G[Pilih sistem, terang, atau gelap]
    C -->|Timer/pengingat| H[Pengaturan waktu istirahat dan notifikasi]
    C -->|Privasi/akun| I[Ekspor atau hapus akun]
    D --> J[Validasi dan simpan]
    E --> J
    F --> J
    G --> J
    H --> J
    I --> K[Flow ekspor/penghapusan]
    J --> L[Kembali ke Profil atau layar sebelumnya]
    K --> L
```

**Aturan alur:**

- Data tubuh tetap opsional dan dapat dikosongkan.
- Nilai kanonis disimpan metrik; preferensi hanya mengatur format tampilan/input.
- Bahasa tersedia dalam Indonesia dan Inggris.
- Tema tersedia dalam mode sistem, terang, dan gelap.
- Preferensi perangkat sederhana disimpan secara lokal.
- Perubahan tema dan bahasa berlaku tanpa restart sesuai PRD.

---

### UF-16 — Mengekspor riwayat latihan (CSV)

**Tujuan:** pengguna mengambil salinan riwayat latihan yang dapat dibuka di aplikasi spreadsheet.

| Atribut | Keterangan |
|---|---|
| Aktor | Pengguna terdaftar |
| Entry point | Profil → Pengaturan → Ekspor Data |
| Prioritas | P0 / Rilis 1 |
| Requirement | FR-083 |

```mermaid
flowchart TD
    A([Pilih Ekspor Data]) --> B[Ambil riwayat dari repository lokal]
    B --> C{Ada data?}
    C -->|Tidak| D[Tampilkan empty state]
    C -->|Ya| E[Susun file CSV]
    E --> F{Pembuatan file berhasil?}
    F -->|Tidak| G[Tampilkan error dan coba lagi]
    G --> E
    F -->|Ya| H[Buka system share sheet atau simpan file]
    H --> I{Pengguna memilih tujuan?}
    I -->|Ya| J[Bagikan/simpan CSV]
    I -->|Tidak| K[Batalkan tanpa mengubah data]
    J --> L([Selesai])
    K --> L
    D --> L
```

**Aturan alur:**

- Ekspor berjalan dari data lokal, sehingga dapat dilakukan offline.
- Record yang belum tersinkron tetap masuk ke ekspor; status pending dapat disertakan bila relevan.
- File dibuat di lokasi sementara lalu dibagikan melalui system share sheet.
- Ekspor tidak menghapus atau mengubah riwayat sumber.
- Daftar kolom, format tanggal, format satuan, delimiter, dan penanganan sesi partial harus ditentukan di `Rules.md`/spesifikasi ekspor.

---

### UF-17 — Menghapus akun dan seluruh data

**Tujuan:** pengguna menghapus akun dan data terkait sesuai hak kendali data pribadi.

| Atribut | Keterangan |
|---|---|
| Aktor | Pengguna terdaftar |
| Entry point | Profil → Pengaturan → Hapus Akun |
| Requirement | FR-081, FR-082 |
| Prasyarat | Koneksi internet diperlukan untuk penghapusan cloud; autentikasi ulang dapat diperlukan |

```mermaid
flowchart TD
    A([Pilih Hapus Akun]) --> B[Tampilkan dampak penghapusan]
    B --> C{Pengguna mengonfirmasi?}
    C -->|Tidak| D[Kembali ke Pengaturan]
    C -->|Ya| E{Koneksi tersedia?}
    E -->|Tidak| F[Tampilkan bahwa penghapusan cloud perlu internet]
    F --> D
    E -->|Ya| G[Autentikasi ulang bila diperlukan]
    G --> H{Autentikasi ulang berhasil?}
    H -->|Tidak| I[Tampilkan error dan opsi coba lagi]
    I --> D
    H -->|Ya| J[Hapus data cloud pengguna secara menyeluruh]
    J --> K{Semua data cloud terhapus/terkonfirmasi?}
    K -->|Tidak| L[Tandai deletion pending dan tawarkan retry]
    K -->|Ya| M[Hapus namespace lokal pengguna]
    M --> N[Keluar dari akun dan kembali ke Login]
```

**Aturan alur:**

- Penghapusan memerlukan konfirmasi eksplisit.
- Penghapusan cloud memerlukan koneksi internet; akun dan data lokal tidak boleh dihapus secara prematur sebelum strategi penghapusan cloud aman dijalankan.
- Jika proses terputus, tampilkan status belum selesai dan sediakan retry.
- Jangan menyatakan berhasil sampai seluruh data cloud dan lokal yang diwajibkan sudah ditangani.
- Firestore tidak menghapus subcollection secara otomatis ketika dokumen induk dihapus. Mekanisme penghapusan menyeluruh perlu ditetapkan di Architecture/implementasi sebelum rilis.

---

### UF-18 — Membagikan ringkasan latihan (P2)

**Tujuan:** pengguna membuat gambar ringkasan sesi untuk dibagikan ke aplikasi lain.

| Atribut | Keterangan |
|---|---|
| Aktor | Pengguna |
| Entry point | Ringkasan Sesi |
| Prioritas | P2; bukan syarat Rilis 1 |
| Requirement | FR-073 sampai FR-076 |

```mermaid
flowchart TD
    A([Pilih Bagikan]) --> B[Pratinjau ringkasan]
    B --> C[Pilih template dan item yang ingin ditampilkan]
    C --> D[Pastikan data sensitif tidak disertakan secara default]
    D --> E[Render gambar lokal]
    E --> F{Render berhasil?}
    F -->|Tidak| G[Tampilkan error dan coba lagi]
    G --> E
    F -->|Ya| H[Buka system share sheet]
    H --> I{Pengguna memilih aplikasi tujuan?}
    I -->|Ya| J[Bagikan gambar]
    I -->|Tidak| K[Batalkan]
    J --> L([Selesai])
    K --> L
```

**Aturan alur:**

- Gambar dibuat secara lokal dan tidak membutuhkan internet.
- Berat badan dan gender tidak disertakan secara default.
- Pengguna dapat memilih item yang muncul.
- Template/aspek rasio final ditetapkan pada tahap desain P2.

---

### UF-19 — Persetujuan analitik

**Tujuan:** pengguna mengendalikan apakah data penggunaan non-personal dikirim untuk analitik produk.

| Atribut | Keterangan |
|---|---|
| Aktor | Pengguna |
| Entry point | Setup awal atau Pengaturan Privasi |
| Status | Analytics hanya berjalan setelah persetujuan eksplisit |
| Requirement | PRD bagian 15 dan NFR Privacy |

```mermaid
flowchart TD
    A([Tampilkan pilihan analytics]) --> B{Setuju analytics?}
    B -->|Ya| C[Simpan consent dan aktifkan pengiriman event yang diizinkan]
    B -->|Tidak| D[Simpan pilihan tidak setuju]
    C --> E[Pengguna dapat menarik persetujuan di Pengaturan]
    D --> E
    E --> F{Persetujuan masih aktif?}
    F -->|Ya| G[Kirim event yang diizinkan]
    F -->|Tidak| H[Hentikan pengiriman event]
```

**Aturan alur:**

- Persetujuan harus eksplisit; analytics bukan syarat fitur inti.
- Pengguna dapat menarik persetujuan.
- Jangan mengirim email, gender, tinggi, berat badan, beban, repetisi, catatan sesi, atau isi profil ke event analytics.
- Jika belum ada consent, Firebase Analytics tidak diaktifkan untuk mengirim event pengguna.

---

## 7. Alur Offline dan Sinkronisasi (System-Supported Flow)

Bagian ini melengkapi user flow karena status jaringan memengaruhi pengalaman pengguna, terutama ketika sedang latihan. Ini bukan layar mandiri; ini perilaku sistem di balik flow UF-08 sampai UF-17.

### 7.1 Prinsip interaksi

- Hive CE menjadi sumber data lokal utama untuk program, sesi aktif, riwayat, dan set.
- Operasi tulis lokal harus selesai terlebih dahulu sebelum UI menyatakan data tersimpan.
- Firestore menjadi salinan cloud untuk sinkronisasi dan pemulihan lintas perangkat.
- Gagal sinkronisasi tidak boleh membatalkan data yang sudah tersimpan lokal.
- Status sync yang terlihat bagi pengguna dapat berupa `Tersimpan di perangkat`, `Menunggu sinkronisasi`, `Sedang menyinkronkan`, `Tersinkron`, atau `Perlu dicoba lagi`.
- Status sinkronisasi tidak boleh dicampur dengan status sesi (`inProgress`, `completed`, `partial`).

### 7.2 Flow local-to-cloud

```mermaid
flowchart TD
    A([Pengguna mengubah data latihan]) --> B[Repository menyimpan ke Hive CE]
    B --> C{Write lokal berhasil?}
    C -->|Tidak| D[Tampilkan Local Storage Error]
    C -->|Ya| E[Tampilkan data tersimpan di perangkat]
    E --> F[Tandai pendingSync dan masukkan ke outbox]
    F --> G{Koneksi tersedia?}
    G -->|Tidak| H[Tetap pending; lanjutkan penggunaan offline]
    G -->|Ya| I[Sync Coordinator mengirim record ke Firestore]
    I --> J{Server mengonfirmasi?}
    J -->|Tidak| K[Simpan error/retry; data lokal tetap aman]
    K --> H
    J -->|Ya| L[Tandai synced dan keluarkan operasi dari outbox]
    L --> M([Selesai])
```

### 7.3 Flow cloud-to-local dan perangkat baru

```mermaid
flowchart TD
    A([Login di perangkat baru]) --> B[Pastikan UID terautentikasi]
    B --> C[Buka namespace lokal UID]
    C --> D[Ambil data cloud pengguna]
    D --> E{Data berhasil diambil?}
    E -->|Tidak| F[Tampilkan offline/error dan coba lagi]
    F --> D
    E -->|Ya| G[Map DTO ke Entity dan validasi versi schema]
    G --> H[Tulis ke Hive CE]
    H --> I[Hitung ulang indeks/progress turunan bila perlu]
    I --> J[Beranda dan riwayat tersedia]
```

**Catatan:** bila data lokal sudah ada dan memiliki perubahan pending, merge harus mengikuti unit konflik dan last-write-wins dalam Architecture. Jangan menimpa semua data lokal hanya karena perangkat berhasil login.

### 7.4 Konflik dua perangkat

```mermaid
flowchart TD
    A([Perangkat A dan B mengedit data]) --> B[Kedua perangkat menyimpan perubahan lokal]
    B --> C[Kedua perangkat sinkron ke record cloud yang sama]
    C --> D[Sync Coordinator membandingkan metadata versi/waktu]
    D --> E{Record yang sama?}
    E -->|Tidak| F[Simpan kedua perubahan pada record masing-masing]
    E -->|Ya| G[Terapkan last-write-wins pada unit konflik]
    G --> H[Perbarui perangkat dengan versi pemenang]
    F --> I([Sinkronisasi selesai])
    H --> I
```

**Batasan last-write-wins:** untuk MVP, satu sesi beserta daftar gerakan dan set merupakan satu aggregate/unit konflik dalam rancangan Architecture. Jika dua perangkat offline mengubah sesi yang sama, satu versi aggregate dapat menggantikan versi lain. Pengguna harus memahami bahwa LWW bukan merge otomatis per set. Ini merupakan trade-off teknis yang perlu diuji; Architecture menetapkan timestamp dan tie-breaker deterministik.

### 7.5 Status yang ditampilkan

| Kondisi | Perilaku UI |
|---|---|
| Lokal berhasil, cloud belum dikirim | Data tampil normal; indikator `Menunggu sinkronisasi` |
| Sedang upload/download | Indikator kecil `Menyinkronkan`; aksi latihan tetap dapat digunakan bila tidak konflik |
| Sinkronisasi gagal | Data tetap tersedia; tampilkan status retry tanpa meminta pengguna menginput ulang |
| Lokal gagal menyimpan | Error kritis; jangan menampilkan aksi sebagai sukses |
| Login pertama offline | Jelaskan internet diperlukan untuk autentikasi pertama |
| Guide eksternal offline | Katalog/detail lokal tetap tersedia; guide tidak dapat dibuka |

---

## 8. State, Validasi, dan Respons UI Lintas Flow

Setiap layar perlu mendefinisikan state berikut bila relevan.

| State | Kapan digunakan | Respons UI yang diharapkan |
|---|---|---|
| Initial | Data belum dimuat | Tampilan awal yang tidak menyesatkan |
| Loading | Membaca atau menghitung data | Skeleton/indikator; hindari layar kosong tanpa konteks |
| Ready | Data siap | Tampilkan konten dan aksi utama |
| Empty | Belum ada data atau hasil | Penjelasan dan CTA yang sesuai |
| Validation error | Input tidak valid | Tampilkan kesalahan dekat field/area terkait |
| Local save error | Hive gagal menyimpan | Jangan konfirmasi keberhasilan; opsi retry |
| Offline | Tidak ada koneksi | Fitur lokal tetap berjalan; jelaskan fungsi yang membutuhkan jaringan |
| Pending sync | Data lokal belum terkirim | Konten tetap tersedia dan dapat digunakan |
| Sync error | Upload/download gagal | Informasi non-blocking dan retry otomatis/manual sesuai desain |
| Success | Operasi lokal berhasil | Konfirmasi ringkas; jangan menunggu cloud bila local save sudah selesai |
| Destructive confirmation | Logout/hapus akun | Jelaskan dampak dan minta konfirmasi |

### 8.1 Prinsip validasi

- Validasi input angka dilakukan sebelum disimpan: repetisi, beban, durasi, jumlah set, frekuensi, tinggi, dan berat harus dalam rentang yang ditetapkan `Rules.md`.
- Validasi program memastikan minimal satu sesi dan minimal satu gerakan per sesi.
- Validasi rekomendasi memastikan seluruh ID gerakan tersedia pada katalog.
- Validasi sesi membedakan data input, set selesai, dan status sesi.
- Aksi destruktif memerlukan konfirmasi eksplisit.
- Aksi penyimpanan lokal harus menunggu hasil write dan menangani error.

### 8.2 Prinsip aksesibilitas dan penggunaan di gym

- Aksi utama di Sesi Aktif dapat dijangkau dengan satu tangan.
- Area sentuh cukup besar dan tidak bergantung hanya pada warna.
- Input beban/repetisi harus meminimalkan ketukan melalui nilai awal dari program/riwayat.
- Teks mengikuti ukuran font sistem; layout tidak boleh rusak pada font besar.
- Kontras harus cukup untuk kondisi pencahayaan gym.
- Status set selesai, sesi partial, offline, dan sync harus dibedakan dengan label/ikon/teks.
- Timer harus tetap mudah dipahami saat layar aktif maupun ketika pengguna kembali dari background.

---

## 9. Event Analytics yang Berhubungan dengan Flow

Event berikut mengacu pada daftar analytics PRD. Event hanya dikirim jika pengguna memberikan persetujuan eksplisit.

| Event | Flow pemicu | Tujuan pengukuran |
|---|---|---|
| `signup_complete` | UF-02 | Metode pendaftaran |
| `onboarding_complete` / `onboarding_skip` | UF-03 | Penyelesaian onboarding profil |
| `goal_select` | UF-04 | Pilihan tujuan |
| `program_start_recommended` | UF-05 | Pemakaian program rekomendasi |
| `program_create_custom` | UF-06 | Pemakaian program custom |
| `exercise_guide_open` | UF-07 / UF-08 | Penggunaan guide |
| `workout_start` | UF-08 / UF-09 | Sesi dimulai dan sumber sesi |
| `workout_complete` | UF-08 / UF-09 | Sesi completed |
| `workout_abandon` | UF-08 / UF-09 | Titik sesi ditinggalkan; perlu definisi agar partial tidak tercampur abandon |
| `rest_timer_skip` | UF-10 | Penggunaan kontrol timer |
| `reminder_enable` | UF-14 | Adopsi pengingat |
| `streak_milestone` | UF-12 | Pencapaian milestone streak |
| `tier_up` | Future/P2 | Kenaikan tier |
| `share_workout` | UF-18 | Penggunaan berbagi ringkasan |
| `offline_session` | UF-08 / UF-09 / UF-12 | Pemakaian fitur saat offline |
| `sync_error` | UF-01 / UF-08 / UF-17 / UF-20 | Keandalan sinkronisasi |

Event analytics tidak boleh memuat email, gender, tinggi, berat badan, beban, repetisi, catatan sesi, atau isi profil. Definisi event `workout_abandon` harus dibedakan dari penyimpanan `partial` agar metrik tidak salah menilai sesi yang memang sengaja diakhiri lebih awal.

---

## 10. Pemetaan User Flow ke Requirement PRD

| Flow ID | Tujuan | Fitur PRD | Requirement utama |
|---|---|---|---|
| UF-01 | Buka aplikasi dan pulihkan sesi | F1, F15 | FR-004, FR-084, FR-087, FR-089 |
| UF-02 | Daftar, login, reset password | F1 | FR-001 sampai FR-006 |
| UF-03 | Onboarding profil opsional | F2 | FR-007 sampai FR-011 |
| UF-04 | Tujuan, level, frekuensi, hari | F3 | FR-012 sampai FR-016 |
| UF-05 | Rekomendasi program | F5 | FR-024 sampai FR-028 |
| UF-06 | Program custom | F6, F7 | FR-029 sampai FR-040 |
| UF-07 | Katalog dan guide | F4 | FR-017 sampai FR-023 |
| UF-08 | Sesi latihan terprogram | F8, F9 | FR-042 sampai FR-056, FR-093 |
| UF-09 | Sesi spontan | F8 | FR-050 |
| UF-10 | Timer istirahat | F9 | FR-051 sampai FR-056 |
| UF-11 | Riwayat dan Progress | F10, F11 | FR-057 sampai FR-064 |
| UF-12 | Streak dan perlindungan | F11 | FR-063, FR-064, FR-094 |
| UF-13 | Mengubah rencana | F3, F5, F6 | FR-016, FR-026, FR-035 |
| UF-14 | Pengingat latihan | F11 | FR-065 sampai FR-068 |
| UF-15 | Profil dan pengaturan | F2, F14 | FR-077 sampai FR-080, FR-090 |
| UF-16 | Ekspor CSV | F14 | FR-083 |
| UF-17 | Hapus akun | F14 | FR-081, FR-082 |
| UF-18 | Berbagi gambar | F13 | FR-073 sampai FR-076 |
| UF-19 | Persetujuan analytics | PRD bagian 15 / NFR | Consent dan pembatasan event |
| System Sync | Sinkronisasi data | F15 | FR-084 sampai FR-089 |

---

## 11. Skenario Pengujian Berbasis User Flow

Flow dianggap cukup jelas untuk dibawa ke desain dan implementasi bila skenario berikut dapat diuji dan menghasilkan perilaku yang konsisten.

| ID | Skenario | Hasil yang diharapkan |
|---|---|---|
| UAT-001 | Pengguna baru mendaftar via email | Akun dibuat dan pengguna masuk ke setup awal |
| UAT-002 | Pengguna login via Google | Login berhasil; akun baru diarahkan setup, akun lama ke Beranda |
| UAT-003 | Pengguna login Apple di iOS | Login berhasil dan sesi tersimpan |
| UAT-004 | Pengguna melewati onboarding profil | Setup berlanjut; input beban manual tetap tersedia |
| UAT-005 | Pengguna memilih bulking, level pemula, 2 hari | Rekomendasi yang sesuai ditampilkan |
| UAT-006 | Pengguna memilih cutting, level menengah, 4 hari custom | Sistem menghasilkan rekomendasi valid untuk kombinasi tersebut |
| UAT-007 | Pengguna memilih custom 1 hari atau 7 hari | Sistem menerima rentang dan memberikan rekomendasi/distribusi yang valid |
| UAT-008 | Pengguna menyalin program rekomendasi lalu mengubahnya | Template asli tidak berubah |
| UAT-009 | Pengguna menyimpan program kosong | Sistem menolak dan menjelaskan bagian yang kurang |
| UAT-010 | Pengguna mencari gerakan dengan filter yang menghasilkan nol | Empty state dan opsi menghapus filter tampil |
| UAT-011 | Pengguna membuka guide tanpa internet | Detail lokal tetap tampil; guide menjelaskan kebutuhan internet |
| UAT-012 | Pengguna memulai sesi dalam mode pesawat | Sesi tersimpan lokal dan dapat dilanjutkan |
| UAT-013 | Pengguna menandai set selesai | Set tersimpan setelah local write berhasil |
| UAT-014 | Aplikasi force-close di tengah sesi | Sesi `inProgress` dan catatan set dipulihkan |
| UAT-015 | Pengguna menyelesaikan semua set dan menekan Selesaikan Latihan | Sesi berstatus `completed` dan ringkasan tampil |
| UAT-016 | Pengguna mengakhiri sesi sebelum semua set selesai | Aplikasi menawarkan simpan `partial`, bukan completed |
| UAT-017 | Pengguna memulai sesi spontan | Sesi tanpa program tersimpan ke riwayat |
| UAT-018 | Timer dijeda, aplikasi masuk background, lalu dibuka | Sisa waktu sesuai timestamp terakhir |
| UAT-019 | Izin notifikasi ditolak | Timer di dalam aplikasi tetap berjalan |
| UAT-020 | Pengguna melihat Progress tanpa internet | Data yang tersedia lokal tetap tampil |
| UAT-021 | Pengguna mengubah target di tengah minggu | Target baru berlaku Senin minggu berikutnya |
| UAT-022 | Pengguna memakai perlindungan streak | Hanya sesuai kuota dan aturan yang telah disahkan; minggu protected tidak membuat sesi palsu |
| UAT-023 | Dua perangkat mengubah record sesi berbeda | Perubahan kedua record tetap ada setelah sinkronisasi |
| UAT-024 | Dua perangkat mengubah record sesi yang sama | Kebijakan last-write-wins diterapkan pada unit konflik yang disetujui |
| UAT-025 | Ekspor CSV saat beberapa data pending sync | Ekspor tetap mencakup data lokal yang relevan |
| UAT-026 | Pengguna membatalkan ekspor melalui share sheet | Data tidak berubah dan aplikasi kembali ke layar sebelumnya |
| UAT-027 | Pengguna menghapus akun saat offline | Aplikasi menjelaskan bahwa penghapusan cloud memerlukan internet dan tidak mengklaim sukses |
| UAT-028 | Penghapusan akun terputus di tengah proses | Status deletion pending dan opsi retry ditampilkan |
| UAT-029 | Pengguna menarik consent analytics | Pengiriman event analytics dihentikan |
| UAT-030 | Pengguna logout lalu akun lain login | Data lokal UID sebelumnya tidak terlihat pada akun baru |

---

## 12. Keputusan Terbuka dan Ketergantungan ke Rules.md

Hal berikut tidak boleh diputuskan hanya dari diagram. Nilai dan perilaku final harus masuk ke `Rules.md` dan bila mengubah kebutuhan produk, perbarui PRD.

| ID | Topik | Status saat Userflow dibuat | Dampak pada flow | Tindakan sebelum implementasi final |
|---|---|---|---|---|
| Q-007 | Ketentuan tautan eksternal MuscleWiki dan alternatif guide | Open | UF-07, UF-08 | Verifikasi izin tautan dan evaluasi katalog/guide alternatif |
| Q-021 / Q-024 | Sesi partial dan kelayakan hitungan konsistensi/streak | Partial/Open | UF-08, UF-09, UF-11, UF-12 | Tetapkan apakah partial dapat dihitung sebagai kehadiran; jangan samakan dengan completed |
| Q-022 / Q-025 | Aktivasi dan reset kuota perlindungan streak | Partial/Open | UF-12 | Tetapkan reset kalender/rolling, manual/otomatis, batas waktu aktivasi, dan satu penggunaan melindungi berapa minggu |
| PRD level selection | Bagaimana level pemula/menengah/mahir ditentukan | Belum dijabarkan cukup | UF-04, UF-05 | Tentukan self-assessment, pertanyaan onboarding, atau cara lain |
| Target awal | Kapan target minggu pertama berlaku | Belum dijabarkan | UF-04, UF-12 | Bedakan target pertama dari perubahan target yang berlaku Senin berikutnya |
| Navigasi tab | Apakah Gerakan menjadi tab bawah atau hanya pintasan | Usulan flow | 4.1, SCR-014 | Validasi dengan wireframe/prototipe |
| Active session + edit program | Apa yang terjadi bila program diubah saat sesi aktif | Belum dijabarkan | UF-08, UF-13 | Tentukan apakah perubahan ditunda hingga sesi berakhir |
| Ekspor CSV | Kolom, delimiter, tanggal, satuan, dan partial | Belum dijabarkan | UF-16 | Tetapkan kontrak ekspor di Rules.md |
| Penghapusan cloud | Cara menghapus seluruh subcollection Firestore | Open di Architecture | UF-17 | Tentukan proses tepercaya/penghapusan berhalaman dan status retry |
| Analytics `workout_abandon` | Definisi abandon dibanding partial | Belum dijabarkan | UF-08, UF-09, UF-19 | Definisikan event agar tidak salah menghitung sesi partial |

---

## 13. Panduan Perubahan Dokumen

Perubahan flow harus diselaraskan dengan dokumen lain agar tidak terjadi perbedaan perilaku antara UI, aturan bisnis, dan implementasi.

| Jenis perubahan | Dokumen yang harus diperiksa |
|---|---|
| Tujuan pengguna, fitur, scope, prioritas, acceptance criteria | `PRD_Eidara_v1.3.md` |
| Perpindahan layar, entry point, exit point, alternate/error flow | `Userflow.md` dan desain UI/UX |
| Perhitungan 1RM, volume, streak, perlindungan, progresi beban, validasi nilai | `Rules.md` |
| Repository, Hive CE, Firestore, outbox, conflict resolution, guard, DI | `Architecture.md` |
| Package, SDK, konfigurasi, batas layanan, build dan CI/CD | `Tech_Stack_Eidara_v1.3.md` |

Sebelum sebuah flow dianggap final:

1. Tujuan pengguna dan entry point harus jelas.
2. Setiap decision memiliki cabang yang berlabel.
3. Setiap proses penting memiliki hasil sukses dan jalur gagal.
4. State kosong, loading, offline, error, dan pending sync telah dipertimbangkan.
5. Flow merujuk pada layar dan requirement yang benar.
6. Perilaku yang masih TBD telah dipisahkan dari keputusan final.
7. Flow diuji melalui prototipe atau skenario UAT sebelum dianggap tervalidasi.

---

## 14. Referensi

### Dokumen proyek

- `PRD_Eidara_v1.3.md` — kebutuhan, user stories, prioritas fitur, acceptance criteria, dan keputusan produk.
- `Tech_Stack_Eidara_v1.3.md` — pilihan framework, package, Firebase, Hive CE, dan batasan teknis.
- `Architecture.md` — prinsip arsitektur, struktur folder, data model lokal/cloud, timer, sinkronisasi, dan keamanan.

### Referensi praktik UX dan diagram

- Nielsen Norman Group, [User Journeys vs. User Flows](https://www.nngroup.com/articles/user-journeys-vs-user-flows/) — perbedaan cakupan user journey dan user flow, serta contoh artefak flow.
- Nielsen Norman Group, [UX Deliverables: Glossary](https://www.nngroup.com/articles/ux-deliverables-glossary/) — user flow sebagai urutan langkah tipikal/ideal untuk menyelesaikan tugas dalam produk.
- Cornell University, [Flowcharting Guidelines](https://hr.cornell.edu/sites/default/files/2023-01/flowcharting_guidelines.pdf) — simbol umum untuk action, decision, start/end, dan arah alur.
- Mermaid, [Flowchart Syntax](https://mermaid.js.org/syntax/flowchart.html) — sintaks diagram yang digunakan dalam dokumen ini.

---

## 15. Catatan Status

Dokumen ini adalah **draf user flow fungsional**, bukan hasil validasi usability. Alur diambil dari PRD v1.3 dan Architecture.md yang tersedia pada 2026-12-10. Rekomendasi interaksi yang belum diputuskan ditandai sebagai usulan atau TBD. Setelah flow disetujui, dokumen perlu diperbarui berdasarkan wireframe/prototipe dan hasil pengujian dengan calon pengguna.
