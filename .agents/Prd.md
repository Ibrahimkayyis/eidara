# Product Requirements Document (PRD)

## 1. Document Information

| Field | Value |
|---|---|
| Product / feature name | Eidara — aplikasi mobile panduan latihan gym dan pelacak progres |
| Brand tagline | *Become who you choose to be.* |
| PRD version | 1.3 (Draft) |
| Author | Ibrahim |
| Stakeholders | Ibrahim (Developer, Product Owner, UI/UX), calon pengguna uji (minimal 5 orang, perlu dicari) |
| Status | Draft |
| Created date | 2026-12-07 |
| Last updated | 2026-12-08 |

### Change log

| Version | Date | Author | Changes |
|---|---|---|---|
| 1.0 | 2026-12-07 | Ibrahim | Draft awal, disusun dari ide produk dan hasil diskusi serta riset teknis (katalog gerakan, integrasi MuscleWiki, rencana AI, pilihan database, dan tech stack). Angka target dan beberapa aturan bisnis masih usulan dan dikumpulkan di bagian 16 (Open Questions). |
| 1.1 | 2026-12-07 | Ibrahim | Memasukkan keputusan platform, Firebase, bahasa, tema, sesi spontan, satuan, definisi rekor pribadi, serta lampiran riset dan rekomendasi nama. |
| 1.2 | 2026-12-08 | Ibrahim | Menetapkan nama dan slogan Eidara; memperjelas target pengguna (semua level, pemula sebagai target utama), proposisi nilai, template bulking/cutting untuk level pemula-menengah-mahir dan frekuensi preset 2/3/5 hari plus custom 1–7 hari, seluruh fitur P0 sebagai syarat Rilis 1, prioritas tampilan Progress, penyelesaian sesi, ekspor riwayat sejak Rilis 1, retensi data, analitik dengan persetujuan, aturan awal streak mingguan (Senin–Minggu), serta keputusan awal sinkronisasi last-write-wins. Menambahkan rekomendasi progresi beban konservatif, evaluasi alternatif katalog gerakan, dan risiko anggaran distribusi. |
| 1.3 | 2026-12-08 | Ibrahim | Memasukkan keputusan lanjutan: streak menjadi fitur utama Rilis 1 (P0); frekuensi custom 1–7 hari dengan rekomendasi otomatis; perubahan target berlaku minggu berikutnya; perlindungan streak maksimal tiga kali per bulan; sesi parsial disimpan dengan status dan catatan; serta pertanyaan apakah sesi parsial dihitung ke konsistensi tetap terbuka. |

> **Catatan metode.** Produk ini baru (greenfield): belum ada aplikasi lama, source code, maupun riset pengguna. Seluruh kebutuhan berasal dari ide produk Ibrahim dan keputusan yang diambil selama diskusi perancangan pada 7 Desember 2026. Hal yang belum pasti ditandai **[TBD]** dan dikumpulkan di bagian 16. Persona, pain point, dan prioritas adalah **hipotesis** yang belum divalidasi lewat riset pengguna. Informasi tentang layanan pihak ketiga (harga, batas gratis, ketentuan) berasal dari halaman resmi pada tanggal tersebut dan dapat berubah.

## 2. Executive Summary

**Eidara** (*Become who you choose to be.*) adalah aplikasi mobile (Android dan iOS) yang berfungsi sebagai **panduan latihan gym** sekaligus **pelacak progres**. Pengguna dapat memilih tujuan (**bulking**, **cutting**, atau **menyusun program sendiri**), mendapat program latihan yang sudah berisi gerakan, set, repetisi, dan waktu istirahat, atau membuat program custom dari katalog gerakan yang tersedia. Saat latihan, pengguna mencatat beban dan repetisi setiap set dengan bantuan timer istirahat. Aplikasi lalu menampilkan dua hal yang menjadi inti nilainya: **konsistensi** (seberapa rutin pengguna ke gym) dan **progresi beban** (kenaikan beban dari waktu ke waktu), dilengkapi streak, pengingat, dan reward/tier untuk menjaga motivasi.

Eidara melayani semua level pengguna, dengan pemula sebagai target utama. Keunggulan yang ingin ditonjolkan adalah **program latihan siap digunakan oleh pemula** serta **pencatatan latihan yang cepat dan sederhana**. Rekomendasi program tersedia untuk level pemula, menengah, dan mahir; program bulking dan cutting disusun sebagai template yang berbeda.

Setiap gerakan pada rilis awal tetap menggunakan tautan guide eksternal MuscleWiki untuk sementara. Katalog gerakan dan template program tetap dimiliki serta dikurasi oleh Eidara agar fitur inti tidak bergantung pada API vendor. Aplikasi dirancang **offline-first** karena sinyal di gym sering tidak stabil. Rilis awal **gratis** dan belum ada rencana monetisasi, sehingga biaya infrastruktur dijaga serendah mungkin.

Streak mingguan merupakan bagian dari pengalaman inti Rilis 1. Fitur berbagi hasil latihan ala Strava, tier/lencana, dan fitur AI (ringkasan progres, tanya-jawab, penggantian gerakan) direncanakan setelah fitur inti stabil.

**Rilis 1:** seluruh fitur berprioritas P0 pada PRD ini wajib masuk. Fitur P1 dan P2 tetap mengikuti tahapan rilis berikutnya, kecuali kebutuhan yang secara eksplisit dinaikkan menjadi P0 (misalnya ekspor riwayat latihan). Tidak ada fitur baru di luar daftar P0 yang boleh memperlebar Rilis 1 tanpa keputusan perubahan scope.

## 3. Problem Statement

### Current situation
Belum ada produk. Ide ini muncul dari kebutuhan akan satu aplikasi yang menggabungkan panduan program latihan dan pencatatan progres di gym. *(Hipotesis)* Banyak orang yang berlatih di gym mencatat latihan di catatan ponsel, spreadsheet, atau tidak mencatat sama sekali, dan mengikuti program dari sumber yang terpisah-pisah. Analisis aplikasi pencatat latihan yang sudah ada belum dilakukan (lihat Q-014).

### User problem
*(Hipotesis, belum divalidasi riset.)*
- Pemula tidak tahu harus berlatih apa, gerakan apa saja, berapa set dan repetisi, serta bagaimana gerakan itu dilakukan dengan benar.
- Pengguna sulit memantau apakah bebannya benar-benar naik dan apakah ia konsisten datang ke gym.
- Mencatat di tengah latihan (tangan berkeringat, istirahat singkat, sinyal lemah) merepotkan jika alurnya lambat atau butuh internet.
- Tanpa umpan balik (streak, pengingat, pencapaian), motivasi mudah turun.

### Evidence
- Belum ada riset pengguna, wawancara, atau data pemakaian. Seluruh poin di atas adalah hipotesis yang perlu divalidasi lewat uji dengan calon pengguna.
- Hasil riset teknis (7 Desember 2026) yang memengaruhi lingkup: tidak ada dataset gratis yang lengkap dengan media berlisensi jelas, dan API resmi MuscleWiki berbayar serta membatasi penyimpanan video, sehingga rilis awal memakai katalog sendiri dengan tautan keluar ke MuscleWiki.

### Impact if not solved
- Tidak ada produk, sehingga ide tidak dapat diuji ke pengguna.
- Jika arsitektur data tidak dirancang sejak awal (ID gerakan stabil, pemisahan rencana dan catatan), riwayat progres pengguna berisiko rusak saat produk berkembang.
- Jika fondasi bergantung pada layanan berbayar atau berbatas ketat, aplikasi gratis tidak dapat dipertahankan.

## 4. Goals and Success Metrics

### Goals
- **G1.** Memungkinkan pengguna mendapat program latihan yang siap dipakai (rekomendasi bulking/cutting) atau menyusun program sendiri dari katalog gerakan.
- **G2.** Mencatat latihan dengan cepat saat berada di gym: beban, repetisi, dan timer istirahat dengan sesedikit mungkin ketukan.
- **G3.** Menampilkan progres yang bermakna: konsistensi kehadiran dan kenaikan beban per gerakan.
- **G4.** Fitur inti tetap dapat dipakai tanpa internet dan data tidak hilang.
- **G5.** Menjaga motivasi lewat streak, pengingat, dan reward/tier dengan aturan yang adil.
- **G6.** Rilis gratis dengan biaya infrastruktur seminimal mungkin dan tanpa ketergantungan fondasi pada layanan berbayar.
- **G7.** Menghasilkan dokumentasi produk (PRD, tech stack, arsitektur, user flow, aturan) sebagai pegangan pengembangan.

### Non-goals
- Fitur nutrisi, diet, atau kalkulator kalori. Program bulking/cutting pada rilis ini hanya mengatur latihan (lihat Appendix E).
- Pembayaran, langganan, atau iklan pada rilis awal.
- Fitur sosial (feed, mengikuti pengguna lain, papan peringkat antar pengguna).
- Peran pelatih (trainer) atau pengguna admin pada aplikasi ini.
- Video demo gerakan di dalam aplikasi pada rilis awal (guide lewat tautan ke MuscleWiki).
- Gerakan buatan pengguna sendiri pada rilis awal (katalog hanya berisi gerakan bawaan).
- Integrasi perangkat wearable atau pelacak kebugaran.
- Koreksi form gerakan lewat kamera.
- Saran medis. Aplikasi hanya memberi panduan latihan umum.
- Aplikasi web.

### Success metrics

> Seluruh baseline belum diketahui karena produk belum ada. Seluruh target di bawah adalah **usulan** yang perlu disepakati dan disesuaikan setelah ada data awal. Keberhasilan rilis awal terutama dinilai dari apakah pengguna merasa alur utama Eidara lebih mudah digunakan dibanding aplikasi atau metode pencatatan yang biasa mereka pakai.

| Metric | Current baseline | Target | Measurement method |
|---|---:|---:|---|
| Keberhasilan tugas kunci (membuat program custom, memulai sesi, mencatat set, melihat progres) | Belum diukur | ≥ 90% | Uji kegunaan dengan minimal 5 calon pengguna |
| Fitur inti dapat dipakai tanpa internet | Belum diketahui | 100% fitur inti | Uji manual mode pesawat |
| Jumlah ketukan untuk mencatat satu set pada sesi aktif | Belum diukur | ≤ 3 ketukan | Uji manual dan uji kegunaan |
| Sesi latihan yang tersimpan utuh setelah aplikasi ditutup paksa | Belum diketahui | 100% | Uji manual |
| Crash-free sessions | Belum diukur | ≥ 99% | Crashlytics |
| Waktu mulai aplikasi (cold start) pada perangkat menengah | Belum diukur | ≤ 2 detik (usulan, daftar perangkat [TBD]) | Profiling manual |
| Pengguna yang menyelesaikan ≥ 3 sesi dalam 14 hari pertama | Belum diketahui | [TBD] | Analytics (bagian 15) |
| Keberhasilan komparatif kegunaan | Belum diukur | Minimal 4 dari 5 peserta uji menyatakan alur utama Eidara lebih mudah dipahami/digunakan dibanding aplikasi atau metode pencatatan yang biasa mereka pakai (target usulan) | Uji kegunaan komparatif dengan minimal 5 calon pengguna |
| Retensi minggu ke-4 | Belum diketahui | [TBD] | Analytics (bagian 15) |
| Pemakaian kuota layanan gratis (baca/tulis harian) | Belum diketahui | ≤ 80% dari batas gratis | Dashboard layanan backend |

## 5. Target Users

### Primary persona

| Field | Description |
|---|---|
| Persona name | Pengguna Gym — Pemula (target utama) |
| Role / segment | Orang yang baru mulai atau masih beberapa bulan berlatih di gym, ingin menaikkan massa otot (bulking) atau menurunkan lemak (cutting), dan belum punya program sendiri. |
| Goals | Mendapat program yang jelas, tahu gerakan yang harus dilakukan dan cara melakukannya, tetap konsisten ke gym, dan melihat kemajuannya. |
| Pain points | *(Hipotesis)* bingung memilih gerakan dan menyusun program, takut salah teknik, tidak tahu beban awal yang wajar, mudah kehilangan motivasi, tidak tahu apakah ada kemajuan. |
| Current behavior | *(Hipotesis)* mengikuti program dari internet atau teman, mencatat seadanya di catatan ponsel atau tidak mencatat. |
| Devices / platform | HP Android dan iOS. Dipakai di gym, sering dengan satu tangan dan sinyal tidak stabil. |

### Secondary persona

| Field | Description |
|---|---|
| Persona name | Pengguna Menengah dan Mahir |
| Role / segment | Pengguna dengan pengalaman latihan yang lebih matang, ingin memilih program sesuai level atau menyusun program sendiri dengan kontrol lebih besar. |
| Goals | Menyusun sesi dengan gerakan, set, repetisi, dan istirahat sesuai keinginan, mencatat beban dengan cepat, dan memantau progresi beban per gerakan. |
| Pain points | *(Hipotesis)* aplikasi yang lambat saat mencatat, katalog gerakan kurang lengkap, grafik progres tidak informatif. |
| Current behavior | *(Hipotesis)* memakai spreadsheet atau aplikasi pencatat lain. |
| Devices / platform | HP Android dan iOS. |

> Pelatih dan pengelola gym bukan pengguna aplikasi ini. Konten katalog dan template program dikurasi oleh Ibrahim.

## 6. User Stories and Scenarios

### User story template

> As a [user type], I want to [action], so that [benefit].

### User stories

> Prioritas adalah **usulan** dan perlu divalidasi lewat uji dengan calon pengguna.

| ID | User story | Priority | Feature |
|---|---|---|---|
| US-001 | As a pengguna, I want to mendaftar dan masuk dengan email atau akun Google (dan Apple di iOS), so that data latihan saya tersimpan dan dapat dipulihkan. | P0 | F1 |
| US-002 | As a pengguna, I want to mereset kata sandi lewat email, so that saya tetap bisa masuk jika lupa. | P1 | F1 |
| US-003 | As a pengguna baru, I want to mengisi gender, tinggi, dan berat badan (cm/kg atau ft/lbs) atau melewatinya, so that aplikasi dapat memberi estimasi yang sesuai tanpa memaksa saya. | P1 | F2 |
| US-004 | As a pengguna, I want to memilih tujuan bulking, cutting, atau program sendiri, so that aplikasi menyesuaikan program untuk saya. | P0 | F3 |
| US-005 | As a pengguna, I want to memilih hari latihan saya dalam seminggu (jumlahnya menjadi target mingguan) atau mengikuti rekomendasi, so that jadwal, pengingat, dan pelacakan konsistensi sesuai kemampuan saya. | P0 | F3 |
| US-006 | As a pengguna, I want to mencari dan menyaring gerakan berdasarkan otot, alat, dan level, so that saya menemukan gerakan yang saya butuhkan. | P0 | F4 |
| US-007 | As a pengguna, I want to membuka guide gerakan di MuscleWiki, so that saya tahu cara melakukannya dengan benar. | P0 | F4 |
| US-008 | As a pengguna, I want to menerima program bulking atau cutting lengkap dengan gerakan, set, repetisi, dan istirahat, so that saya bisa langsung berlatih. | P0 | F5 |
| US-009 | As a pengguna, I want to menyesuaikan program rekomendasi menjadi program milik saya, so that program cocok dengan kondisi saya. | P1 | F5 |
| US-010 | As a pengguna, I want to menyusun program sendiri dengan memilih gerakan untuk tiap sesi latihan, so that program sesuai keinginan saya. | P0 | F6 |
| US-011 | As a pengguna, I want to mengatur jumlah set, repetisi, dan waktu istirahat tiap gerakan, so that program sesuai rencana saya. | P0 | F6 |
| US-012 | As a pengguna, I want to mengisi beban awal tiap gerakan sendiri, so that target latihan saya sesuai kemampuan saya. | P0 | F6 |
| US-013 | As a pengguna, I want to menerima estimasi beban awal dari berat dan tinggi badan saya, so that saya punya titik mulai yang masuk akal. | P1 | F7 |
| US-014 | As a pengguna, I want to memulai sesi latihan dari program saya, so that saya mengikuti rencana hari itu. | P0 | F8 |
| US-015 | As a pengguna, I want to mencatat beban dan repetisi tiap set dengan cepat, so that catatan saya akurat tanpa mengganggu latihan. | P0 | F8 |
| US-016 | As a pengguna, I want to melanjutkan sesi yang terputus karena aplikasi tertutup, so that catatan saya tidak hilang. | P0 | F8 |
| US-017 | As a pengguna, I want to menjalankan timer istirahat setelah tiap set dan antar gerakan, so that waktu istirahat saya terjaga. | P0 | F9 |
| US-018 | As a pengguna, I want to diberi tahu saat istirahat selesai walau layar terkunci, so that saya tidak perlu menatap layar. | P1 | F9 |
| US-019 | As a pengguna, I want to melihat riwayat semua sesi latihan saya, so that saya bisa meninjau apa yang sudah dilakukan. | P0 | F10 |
| US-020 | As a pengguna, I want to melihat seberapa konsisten saya ke gym dibanding target mingguan, so that saya tahu disiplin saya. | P0 | F10 |
| US-021 | As a pengguna, I want to melihat grafik kenaikan beban per gerakan dan rekor pribadi, so that saya tahu apakah saya berkembang. | P0 | F10 |
| US-022 | As a pengguna, I want to melihat streak mingguan dan perlindungan streak di halaman Progress, so that saya dapat memantau konsistensi tanpa kehilangan motivasi saat berhalangan. | P0 | F11 |
| US-023 | As a pengguna, I want to mengatur jam dan menonaktifkan pengingat, so that notifikasi tidak mengganggu. | P1 | F11 |
| US-032 | As a pengguna, I want to menerima pengingat pada hari latihan yang saya pilih, so that saya terbantu menjaga jadwal. | P1 | F11 |
| US-024 | As a pengguna, I want to mendapat tier dan lencana sesuai konsistensi dan progres beban, so that saya termotivasi. | P2 | F12 |
| US-025 | As a pengguna, I want to membagikan ringkasan latihan sebagai gambar ke media sosial, so that saya bisa memamerkan capaian saya. | P2 | F13 |
| US-026 | As a pengguna, I want to mengganti satuan, bahasa, dan default waktu istirahat, so that aplikasi sesuai kebiasaan saya. | P1 | F14 |
| US-027 | As a pengguna, I want to menghapus akun dan seluruh data saya, so that saya mengendalikan data pribadi saya. | P0 | F14 |
| US-028 | As a pengguna di gym tanpa sinyal, I want to memakai semua fitur inti tanpa internet, so that latihan saya tidak terganggu. | P0 | F15 |
| US-029 | As a pengguna yang berganti HP, I want to masuk dan mendapatkan kembali program dan riwayat saya, so that progres saya tidak hilang. | P0 | F15 |
| US-030 | As a pengguna, I want to mencatat sesi spontan di luar program, so that latihan yang tidak terjadwal tetap tercatat. | P1 | F8 |
| US-031 | As a pengguna, I want to memilih tampilan terang, gelap, atau mengikuti sistem, so that aplikasi nyaman dipakai di berbagai pencahayaan. | P1 | F14 |

### User scenario

**Skenario A: Pemula memulai (bulking)**
1. Pengguna mengunduh aplikasi dan mendaftar dengan akun Google.
2. Pengguna mengisi berat dan tinggi badan dalam kg dan cm, lalu memilih tujuan bulking dan mengikuti rekomendasi frekuensi latihan.
3. Aplikasi menampilkan program rekomendasi per hari latihan. Pengguna membuka salah satu gerakan dan menekan "Lihat guide" untuk melihat tekniknya di MuscleWiki.
4. Pengguna menekan "Mulai latihan" pada hari yang dijadwalkan.

**Skenario B: Di gym tanpa sinyal**
1. Pengguna membuka sesi latihan hari ini tanpa internet.
2. Pengguna mengisi beban dan repetisi tiap set, lalu menekan selesai. Timer istirahat berjalan otomatis dan berbunyi saat selesai, walau layar terkunci.
3. Aplikasi ditutup tanpa sengaja. Saat dibuka lagi, sesi yang berjalan masih ada dan dapat dilanjutkan.
4. Setelah selesai, ringkasan sesi tersimpan di perangkat dan tersinkron saat internet kembali.

**Skenario C: Lifter mandiri menyusun dan memantau program**
1. Pengguna memilih "Susun sendiri", membuat tiga sesi (Push, Pull, Legs), dan menambahkan gerakan dari katalog dengan set, repetisi, dan istirahat masing-masing.
2. Pengguna mengisi beban awal manual tiap gerakan.
3. Setelah beberapa minggu, pengguna membuka Progress untuk melihat grafik kenaikan beban, rekor pribadi, dan streak konsistensinya.
4. Pengguna membagikan ringkasan sesi terbaik ke media sosial.

## 7. Scope

### In scope
- Autentikasi email dan Google (F1).
- Onboarding profil opsional dengan pilihan satuan (F2).
- Pemilihan tujuan dan jadwal latihan mingguan (F3).
- Katalog gerakan dengan pencarian, filter, dan tautan guide ke MuscleWiki (F4).
- Program rekomendasi bulking dan cutting berbasis template (F5).
- Pembuat program custom (F6) dan beban awal manual maupun estimasi (F7).
- Sesi latihan aktif dengan pencatatan set dan timer istirahat (F8, F9).
- Riwayat dan pelacakan progres: konsistensi dan progresi beban (F10).
- Streak, pengingat, dan notifikasi (F11); reward dan tier (F12).
- Berbagi hasil latihan sebagai gambar (F13).
- Pengaturan dan manajemen akun (F14).
- Offline-first dan sinkronisasi data (F15).

### Out of scope
- Nutrisi, diet, dan kalkulator kalori.
- Pembayaran, langganan, dan iklan.
- Fitur sosial dan peran pelatih atau admin.
- Video demo gerakan di dalam aplikasi, dan integrasi API berbayar MuscleWiki pada rilis awal (alasan: biaya, batasan penyimpanan media, dan rilis awal gratis).
- Gerakan buatan pengguna.
- Fitur AI pada rilis awal (lihat Future Work).
- Integrasi wearable, koreksi form lewat kamera, dan aplikasi web.
- Saran medis atau rehabilitasi cedera.

### Prioritization

| Priority | Meaning |
|---|---|
| P0 / Must | Wajib untuk rilis |
| P1 / Should | Penting, diupayakan masuk rilis |
| P2 / Could | Bisa menyusul |
| P3 / Won't | Tidak dikerjakan pada rilis ini |

> Penetapan prioritas di dokumen ini adalah usulan awal berdasarkan perkiraan nilai bagi pengguna dan kompleksitas, dan perlu divalidasi lewat uji dengan calon pengguna.

## 8. Features and Functional Requirements

### Feature 1 (F1): Autentikasi

**Description:**
Pengguna mendaftar dan masuk dengan email dan kata sandi atau dengan akun Google; di iOS tersedia juga Sign in with Apple. Sesi tersimpan di perangkat sampai pengguna keluar. Pengguna dapat mereset kata sandi lewat email.

**User problem addressed:**
Data latihan harus milik pengguna, dapat dipulihkan saat berganti perangkat, dan tidak dapat diakses orang lain.

**Priority:** P0

**Functional requirements:**

| ID | Requirement | Priority |
|---|---|---|
| FR-001 | Sistem harus menyediakan pendaftaran dan login dengan email dan kata sandi, serta tombol lihat/sembunyikan kata sandi. | Must |
| FR-002 | Sistem harus menyediakan login dengan akun Google. | Must |
| FR-003 | Sistem harus menyediakan reset kata sandi lewat email. | Should |
| FR-004 | Sistem harus menyimpan sesi di perangkat sehingga pengguna tidak perlu login berulang sampai logout. | Must |
| FR-005 | Sistem harus menyediakan logout yang mengakhiri sesi. | Must |
| FR-006 | Sistem harus menyediakan Sign in with Apple pada iOS sebagai opsi login setara selama login Google ditawarkan (Pedoman App Store 4.8, lihat Q-002). | Must |

**Acceptance criteria:**
- [ ] Email yang sudah terdaftar ditolak dengan pesan yang jelas.
- [ ] Login gagal menampilkan pesan jelas tanpa membocorkan apakah email atau kata sandi yang salah.
- [ ] Login Google pertama kali membuat akun baru dan mengarahkan ke onboarding.
- [ ] Setelah logout, halaman yang butuh login tidak dapat dibuka kembali tanpa login.

**Out of scope for this feature:**
- Login dengan nomor telepon atau SMS.
- Login dengan penyedia sosial selain Google dan Apple.

---

### Feature 2 (F2): Onboarding Profil (Opsional)

**Description:**
Saat pertama kali masuk, pengguna diminta mengisi gender, tinggi, dan berat badan dengan pilihan satuan cm/kg atau ft/lbs. Seluruh isian bersifat opsional dan layar dapat dilewati kapan saja. Data dipakai untuk estimasi beban awal (F7) dan dapat diubah kemudian di Profil.

**User problem addressed:**
Estimasi yang relevan membutuhkan data tubuh, tetapi pengguna tidak boleh dipaksa membagikannya.

**Priority:** P1

**Functional requirements:**

| ID | Requirement | Priority |
|---|---|---|
| FR-007 | Sistem harus menampilkan layar onboarding profil pada login pertama. | Should |
| FR-008 | Sistem harus menyediakan isian gender, tinggi, dan berat badan, dan semuanya opsional. | Must |
| FR-009 | Sistem harus menyediakan tombol "Lewati" yang melanjutkan ke pemilihan tujuan tanpa menyimpan data. | Must |
| FR-010 | Sistem harus menyediakan pilihan satuan (cm/kg atau ft/lbs) dan menyimpan nilai dalam satuan metrik, lalu mengonversinya saat ditampilkan. | Must |
| FR-011 | Sistem harus memungkinkan pengguna mengubah atau mengosongkan data profil di Pengaturan. | Must |

**Acceptance criteria:**
- [ ] Melewati onboarding tidak memblokir fitur apa pun selain estimasi beban awal.
- [ ] Mengganti satuan menampilkan nilai terkonversi tanpa mengubah data tersimpan secara berarti (pembulatan hanya pada tampilan).
- [ ] Nilai di luar rentang yang wajar ditolak dengan pesan yang jelas (rentang final [TBD]).
- [ ] Gender bersifat opsional dan dipakai dalam estimasi beban awal (F7). Pilihan yang tersedia: laki-laki, perempuan, dan lewati; bila tidak diisi, estimasi memakai nilai konservatif (Q-010).

**Out of scope for this feature:**
- Data kesehatan lain (riwayat cedera, penyakit, persentase lemak tubuh).
- Foto progres tubuh.

---

### Feature 3 (F3): Tujuan dan Jadwal Latihan Mingguan

**Description:**
Pengguna memilih tujuan (bulking, cutting, atau menyusun program sendiri) dan memilih hari latihan dalam seminggu atau mengikuti rekomendasi aplikasi. Jumlah hari yang dipilih menjadi target mingguan, yang menjadi dasar pelacakan konsistensi, streak, dan pengingat.

**User problem addressed:**
Program dan pelacakan konsistensi hanya bermakna bila ada tujuan dan target frekuensi yang jelas.

**Priority:** P0

**Functional requirements:**

| ID | Requirement | Priority |
|---|---|---|
| FR-012 | Sistem harus menyediakan pilihan tujuan: bulking, cutting, atau susun sendiri. | Must |
| FR-013 | Sistem harus menyediakan pilihan cepat frekuensi 2, 3, dan 5 hari per minggu, serta pilihan custom 1 sampai 7 hari per minggu dengan pemilihan hari latihan yang spesifik. | Must |
| FR-014 | Sistem harus menghasilkan rekomendasi program otomatis untuk setiap frekuensi 1 sampai 7 hari, berdasarkan tujuan dan level pengguna, serta menampilkan alasan singkat untuk rekomendasi frekuensi dan pembagian sesi. | Must |
| FR-015 | Sistem harus menyimpan target mingguan sebagai dasar pelacakan konsistensi dan streak. | Must |
| FR-016 | Sistem harus memungkinkan pengguna mengubah tujuan dan target mingguan kapan saja tanpa menghapus riwayat latihan; perubahan target dan hari latihan yang dibuat pada minggu berjalan mulai berlaku pada Senin minggu kalender berikutnya. | Must |

**Acceptance criteria:**
- [ ] Memilih bulking atau cutting mengarahkan ke program rekomendasi (F5); memilih "susun sendiri" mengarahkan ke pembuat program (F6).
- [ ] Pilihan frekuensi custom menerima nilai 1 sampai 7 hari per minggu; nilai di luar rentang ditolak dengan pesan yang jelas.
- [ ] Setiap frekuensi 1 sampai 7 menghasilkan rekomendasi program yang lengkap untuk tujuan bulking/cutting dan level pemula/menengah/mahir.
- [ ] Rekomendasi frekuensi custom dibuat oleh aturan deterministik (bukan AI) dan mengikuti aturan distribusi kelompok otot serta pemulihan yang ditetapkan di Rules.md.
- [ ] Perubahan target mingguan dan hari latihan yang dilakukan pada minggu berjalan baru berlaku mulai minggu kalender berikutnya (Senin).
- [ ] Hari yang dipilih dipakai untuk pengingat (F11) dan jadwal di Beranda; sesi yang dilakukan di hari lain tetap dihitung ke target mingguan (Q-011).

**Out of scope for this feature:**
- Penjadwalan otomatis yang menyesuaikan diri terhadap jadwal pribadi atau kalender pengguna.

---

### Feature 4 (F4): Katalog Gerakan dan Guide

**Description:**
Katalog gerakan milik sendiri yang dibundel bersama aplikasi sehingga tersedia offline. Pengguna dapat mencari, menyaring, dan melihat detail gerakan. Setiap gerakan memiliki tombol "Lihat guide" yang membuka halaman gerakan di MuscleWiki pada browser eksternal.

**User problem addressed:**
Pengguna perlu daftar gerakan yang lengkap dan terstruktur serta cara melihat teknik yang benar, tanpa membuat aplikasi bergantung pada vendor eksternal.

**Priority:** P0

**Functional requirements:**

| ID | Requirement | Priority |
|---|---|---|
| FR-017 | Sistem harus menyediakan katalog gerakan dengan data: nama, otot utama dan pendukung, alat, tipe (compound/isolation), level, dan jenis pencatatan (beban dan repetisi, berat badan dan repetisi, atau durasi). | Must |
| FR-018 | Sistem harus menyediakan pencarian berdasarkan nama dan sinonim, serta filter berdasarkan otot, alat, dan level. | Must |
| FR-019 | Sistem harus menampilkan halaman detail gerakan. | Must |
| FR-020 | Sistem harus menyediakan tombol "Lihat guide" yang membuka halaman MuscleWiki untuk gerakan tersebut pada browser eksternal. | Must |
| FR-021 | Sistem harus menampilkan pesan yang jelas bila guide tidak dapat dibuka (misalnya tidak ada internet atau tautan belum tersedia). | Must |
| FR-022 | Sistem harus menyediakan katalog tanpa internet dan dapat diperbarui lewat versi katalog baru tanpa mengubah riwayat latihan. | Must |
| FR-023 | Sistem tidak boleh menghapus gerakan yang sudah dipakai di riwayat. Gerakan yang tidak dipakai lagi hanya dinonaktifkan dari pemilihan. | Must |

**Acceptance criteria:**
- [ ] Katalog rilis awal memuat gerakan yang dipakai seluruh template program rekomendasi, ditambah gerakan umum lainnya (jumlah awal 100 sampai 150 gerakan, Q-006).
- [ ] Setiap tautan guide telah dicek manual dan dapat dibuka.
- [ ] Teks instruksi, gambar, dan video MuscleWiki tidak disalin ke katalog atau aplikasi.
- [ ] Gerakan nonaktif tetap tampil dengan benar di riwayat dan grafik progres.

**Out of scope for this feature:**
- Video atau gambar gerakan di dalam aplikasi.
- Integrasi API MuscleWiki pada rilis ini.
- Gerakan buatan pengguna.

---

### Feature 5 (F5): Program Rekomendasi (Bulking dan Cutting)

**Description:**
Untuk tujuan bulking atau cutting, aplikasi memilih program dari template yang disusun sendiri berdasarkan tujuan, frekuensi latihan, dan level pengguna (pemula, menengah, atau mahir), lengkap dengan gerakan, set, rentang repetisi, dan waktu istirahat. Template bulking dan cutting merupakan program yang berbeda. Pilihan cepat frekuensi adalah 2, 3, atau 5 hari per minggu. Pengguna juga dapat memilih frekuensi custom 1 sampai 7 hari per minggu. Sistem menghasilkan rekomendasi otomatis untuk frekuensi yang dipilih, termasuk frekuensi custom, berdasarkan tujuan dan level pengguna. Pemilihan program berbasis aturan deterministik, bukan AI; aturan pembagian sesi, kelompok otot, dan pemulihan untuk seluruh frekuensi ditetapkan di Rules.md.

**User problem addressed:**
Pemula tidak tahu harus berlatih apa. Program siap pakai menghilangkan hambatan terbesar untuk memulai.

**Priority:** P0

**Functional requirements:**

| ID | Requirement | Priority |
|---|---|---|
| FR-024 | Sistem harus memilih template program berdasarkan tujuan, jumlah hari latihan per minggu, dan level. | Must |
| FR-025 | Sistem harus menampilkan ringkasan program per hari latihan (nama sesi, gerakan, set, rentang repetisi, istirahat). | Must |
| FR-026 | Sistem harus memungkinkan pengguna memulai program tersebut langsung atau menyalinnya menjadi program milik pengguna untuk diubah. | Must |
| FR-027 | Sistem harus menampilkan disclaimer bahwa program adalah panduan umum dan bukan saran medis. | Must |
| FR-028 | Sistem harus menghasilkan rekomendasi program terpisah untuk bulking dan cutting, untuk setiap level (pemula, menengah, mahir) dan seluruh frekuensi 1 sampai 7 hari per minggu. Frekuensi 2, 3, dan 5 juga tersedia sebagai pilihan cepat. | Must |

**Acceptance criteria:**
- [ ] Setiap gerakan di template ada di katalog (F4) dan memiliki tautan guide.
- [ ] Mengubah salinan program tidak mengubah template asli.
- [ ] Setiap kombinasi tujuan (bulking/cutting), level (pemula/menengah/mahir), dan frekuensi 1 sampai 7 hari menghasilkan rekomendasi program lengkap tanpa sesi atau gerakan kosong.
- [ ] Rekomendasi untuk 7 hari latihan mengatur distribusi kelompok otot dan beban secara hati-hati agar kelompok otot yang sama tidak dibebani berat pada hari berturut-turut tanpa pemulihan yang memadai.
- [ ] Pengguna dapat menyalin program rekomendasi menjadi program milik sendiri dan mengubahnya tanpa mengubah rekomendasi asli.
- [ ] Template disusun dari riset ilmiah yang sumbernya dicatat (Appendix E) dan tidak mengklaim satu gerakan sebagai "paling optimal", karena konsensus ilmiah semacam itu tidak ada (Q-005).

**Out of scope for this feature:**
- Rekomendasi nutrisi dan kalori.
- Penyusunan program oleh AI.

---

### Feature 6 (F6): Pembuat Program Custom

**Description:**
Pengguna menyusun program sendiri: membuat satu atau lebih sesi latihan, menambah gerakan dari katalog, dan mengatur jumlah set, repetisi, beban awal, serta waktu istirahat tiap gerakan.

**User problem addressed:**
Pengguna berpengalaman ingin kontrol penuh atas program tanpa terbatas pada template.

**Priority:** P0

**Functional requirements:**

| ID | Requirement | Priority |
|---|---|---|
| FR-029 | Sistem harus memungkinkan pengguna membuat program dengan nama dan satu atau lebih sesi latihan (misalnya Push, Pull, Legs). | Must |
| FR-030 | Sistem harus memungkinkan pengguna menambah gerakan ke sesi dari katalog (F4) dengan pencarian dan filter. | Must |
| FR-031 | Sistem harus memungkinkan pengguna mengatur jumlah set dan repetisi (angka tetap atau rentang) untuk tiap gerakan. | Must |
| FR-032 | Sistem harus memungkinkan pengguna mengatur waktu istirahat antar set dan istirahat setelah gerakan, dengan nilai default dari katalog. | Must |
| FR-033 | Sistem harus memungkinkan pengguna mengisi beban awal tiap gerakan secara manual atau meminta estimasi (F7). | Must |
| FR-034 | Sistem harus memungkinkan pengguna mengubah urutan, menduplikasi, dan menghapus gerakan serta sesi. | Should |
| FR-035 | Sistem harus memungkinkan pengguna menyimpan lebih dari satu program dan memilih satu program aktif. | Should |
| FR-036 | Sistem harus memvalidasi bahwa program memiliki minimal satu sesi dan setiap sesi memiliki minimal satu gerakan sebelum dapat dimulai. | Must |

**Acceptance criteria:**
- [ ] Program dapat dibuat dan disimpan tanpa internet.
- [ ] Mengubah program tidak mengubah catatan sesi yang sudah selesai.
- [ ] Pengguna hanya dapat memilih gerakan yang ada di katalog.
- [ ] Program yang tidak valid menampilkan pesan yang menjelaskan apa yang kurang.

**Out of scope for this feature:**
- Superset, drop set, dan teknik lanjutan (ditinjau pasca rilis awal).
- Berbagi program ke pengguna lain.

---

### Feature 7 (F7): Beban Awal dan Rekomendasi

**Description:**
Untuk setiap gerakan dalam program, pengguna dapat mengisi beban awal sendiri atau memakai estimasi dari aplikasi berdasarkan berat badan dan tinggi badan bila data itu diisi. Estimasi bersifat perkiraan kasar dan selalu dapat diubah. Pengguna juga mencatat beban yang berhasil diangkat dalam sesi untuk melacak progresnya.

**User problem addressed:**
Pengguna perlu titik mulai yang masuk akal tanpa bergantung pada tebakan, namun kekuatan setiap orang berbeda dan tidak bisa ditetapkan hanya dari berat badan.

**Priority:** P1 (pengisian manual masuk F6 sebagai P0)

**Functional requirements:**

| ID | Requirement | Priority |
|---|---|---|
| FR-037 | Sistem harus menawarkan estimasi beban awal per gerakan bila berat badan pengguna tersedia, dengan memperhitungkan gender bila diisi. | Should |
| FR-038 | Sistem harus melabeli estimasi sebagai "estimasi" dan memungkinkan pengguna mengubahnya kapan saja. | Must |
| FR-039 | Sistem harus memakai nilai cadangan (misalnya batang kosong atau beban terendah) atau meminta input manual bila data tubuh (termasuk gender) tidak tersedia. | Must |
| FR-040 | Sistem harus membulatkan estimasi ke kelipatan yang lazim pada alat (misalnya 2,5 kg atau 5 lbs). | Should |
| FR-041 | Sistem harus memakai estimasi yang konservatif dan menyertakan peringatan untuk memulai dengan beban ringan dan mengutamakan teknik. | Must |
| FR-091 | Sistem harus memandu kalibrasi beban pada pertama kali sebuah gerakan dilakukan: mulai ringan, lalu menyesuaikan target berdasarkan hasil set uji (misalnya beban yang memungkinkan 8 sampai 12 repetisi dengan 2 sampai 3 repetisi tersisa). | Should |
| FR-092 | Sistem sebaiknya memberi saran kenaikan beban secara konservatif untuk sesi berikutnya bila pengguna telah menyelesaikan seluruh set kerja pada batas atas rentang repetisi dalam dua sesi berturut-turut dengan beban yang sama. Saran memakai kenaikan terkecil yang tersedia pada alat (umumnya sekitar 2–5% bila memungkinkan), tidak diterapkan otomatis, dan selalu dapat diterima, ditolak, atau diubah pengguna. | Could |

**Acceptance criteria:**
- [ ] Estimasi tidak pernah tampil tanpa label "estimasi".
- [ ] Pengguna yang melewati onboarding tetap dapat mengisi beban manual tanpa hambatan.
- [ ] Nilai dasar estimasi bersumber dari riset atau standar kekuatan terpublikasi yang dicatat sumbernya, bersifat konservatif, dan pengguna dapat selalu mengisi sendiri (Q-008).

**Catatan dan batasan:**
- Saran progresi merupakan heuristik berbasis catatan beban/repetisi, bukan penilaian teknik gerakan atau jaminan keamanan. Aplikasi tidak boleh menaikkan beban secara otomatis. Bila catatan tidak cukup untuk membuat saran yang masuk akal, aplikasi mempertahankan beban sebelumnya dan tidak memberi saran.

**Out of scope for this feature:**
- Penyesuaian otomatis beban berdasarkan performa (dibahas sebagai fitur AI di Future Work).

---

### Feature 8 (F8): Sesi Latihan Aktif

**Description:**
Pengguna memulai sesi dari hari latihan dalam program. Layar sesi menampilkan gerakan, target, dan input beban dan repetisi per set. Sesi bertahan bila aplikasi ditutup dan dapat diselesaikan tanpa internet.

**User problem addressed:**
Pencatatan harus cepat dan andal di tengah latihan, tanpa hambatan jaringan atau risiko kehilangan data.

**Priority:** P0

**Functional requirements:**

| ID | Requirement | Priority |
|---|---|---|
| FR-042 | Sistem harus memungkinkan pengguna memulai sesi dari sesi dalam program aktif. | Must |
| FR-043 | Sistem harus menampilkan gerakan sesuai urutan beserta target set, repetisi, dan beban, dengan isian awal dari target atau hasil sesi sebelumnya. | Must |
| FR-044 | Sistem harus memungkinkan pengguna mencatat beban dan repetisi (atau durasi) tiap set dan menandai set selesai. | Must |
| FR-045 | Sistem harus memungkinkan pengguna menambah atau menghapus set, melewati gerakan, dan menambah catatan sesi. | Should |
| FR-046 | Sistem harus menyimpan progres sesi secara lokal terus-menerus sehingga sesi dapat dilanjutkan setelah aplikasi ditutup atau dimatikan paksa. | Must |
| FR-047 | Sistem harus menyediakan akses cepat ke guide gerakan dari layar sesi. | Should |
| FR-048 | Sistem harus menampilkan ringkasan sesi saat selesai (durasi, total volume, rekor pribadi baru bila ada). | Must |
| FR-049 | Sesi berstatus selesai hanya jika seluruh set/gerakan terencana telah ditandai selesai dan pengguna menekan "Selesaikan Latihan". Jika pengguna mengakhiri sesi sebelum semua set/gerakan selesai, sistem harus menawarkan penyimpanan sebagai sesi parsial, bukan menandainya selesai. | Must |
| FR-093 | Sistem harus menyimpan sesi parsial dengan status yang jelas dan catatan bahwa sesi diakhiri sebelum seluruh rencana selesai; pengguna dapat menambahkan catatan alasan secara opsional. | Must |
| FR-050 | Sistem harus memungkinkan pengguna memulai sesi spontan tanpa program (memilih gerakan dari katalog dan mencatat set) yang tetap dihitung ke riwayat, konsistensi, dan progres. | Should |

**Acceptance criteria:**
- [ ] Mencatat satu set membutuhkan paling banyak 3 ketukan pada kasus umum (isian awal sudah sesuai).
- [ ] Sesi yang sedang berjalan tidak hilang setelah aplikasi dimatikan paksa lalu dibuka lagi.
- [ ] Seluruh alur sesi dapat dijalankan tanpa internet.
- [ ] Sesi yang diakhiri sebelum seluruh rencana selesai tetap disimpan di riwayat dengan status "parsial" dan catatan status; sesi tersebut tidak boleh ditampilkan sebagai sesi selesai.
- [ ] Pengguna dapat menambahkan catatan opsional pada sesi parsial.
- [ ] Kebijakan apakah sesi parsial dihitung sebagai kehadiran untuk konsistensi/streak masih menunggu keputusan Q-024. Sampai keputusan ditetapkan, implementasi tidak boleh mengasumsikan sesi parsial sebagai sesi selesai.
- [ ] Sesi spontan dapat dibuat tanpa program dan masuk ke riwayat dan progres (Q-019).
- [ ] Sesi berstatus selesai hanya setelah pengguna menekan tombol penyelesaian dan seluruh set terencana telah diselesaikan.

**Out of scope for this feature:**
- Pelacakan detak jantung dan kalori.
- Perekaman video latihan.

---

### Feature 9 (F9): Timer Istirahat

**Description:**
Pengguna dapat mengatur waktu istirahat tiap set dan tiap pergantian gerakan. Saat sesi berjalan, timer istirahat dijalankan setelah set selesai dan setelah gerakan selesai, dan memberi tanda saat waktu habis.

**User problem addressed:**
Waktu istirahat memengaruhi kualitas latihan, tetapi pengguna biasanya menghitungnya manual atau sering lupa.

**Priority:** P0

**Functional requirements:**

| ID | Requirement | Priority |
|---|---|---|
| FR-051 | Sistem harus memulai timer istirahat antar set setelah set ditandai selesai, memakai durasi yang diatur di program. | Must |
| FR-052 | Sistem harus memulai timer istirahat antar gerakan setelah gerakan terakhir selesai, memakai durasi yang diatur di program. | Must |
| FR-053 | Sistem harus menyediakan kontrol timer: tambah atau kurangi 15 detik, jeda, dan lewati. | Must |
| FR-054 | Sistem harus memberi tanda saat waktu habis berupa bunyi dan getar. | Must |
| FR-055 | Sistem harus memberi notifikasi saat waktu habis walau aplikasi berada di latar belakang atau layar terkunci. | Should |
| FR-056 | Sistem harus menyediakan opsi menjaga layar tetap menyala selama sesi. | Should |

**Acceptance criteria:**
- [ ] Timer tetap akurat walau aplikasi berpindah ke latar belakang lalu kembali.
- [ ] Bila izin notifikasi ditolak, timer tetap berfungsi di dalam aplikasi dengan bunyi dan getar, dan pengguna diberi tahu cara mengaktifkan notifikasi.
- [ ] Perubahan durasi saat sesi hanya berlaku untuk sesi itu, bukan mengubah program, kecuali pengguna memilih menyimpannya.
- [ ] Perilaku notifikasi saat layar terkunci diuji pada perangkat Android dan iOS nyata (aturan alarm dan izin berbeda antar versi OS).

**Out of scope for this feature:**
- Timer lain (HIIT, interval, stopwatch bebas).

---

### Feature 10 (F10): Riwayat dan Pelacakan Progres

**Description:**
Aplikasi menampilkan riwayat seluruh sesi dan ukuran progres utama: **kalender konsistensi**, **streak mingguan**, **grafik kenaikan beban per gerakan**, **estimated 1RM dan rekor pribadi**, serta **total volume latihan**.

**User problem addressed:**
Pengguna perlu bukti bahwa ia konsisten dan menjadi lebih kuat agar tetap termotivasi dan dapat menyesuaikan latihan.

**Priority:** P0

**Functional requirements:**

| ID | Requirement | Priority |
|---|---|---|
| FR-057 | Sistem harus menampilkan riwayat sesi dalam daftar serta kalender konsistensi, dengan detail tiap sesi. | Must |
| FR-058 | Sistem harus menampilkan konsistensi: jumlah sesi per minggu dibanding target mingguan dalam rentang waktu yang dapat dipilih. | Must |
| FR-059 | Sistem harus menampilkan grafik progresi beban per gerakan (estimasi 1RM dan beban terberat), serta total volume latihan per sesi dan rekap pada rentang waktu yang dipilih. | Must |
| FR-060 | Sistem harus menampilkan estimasi 1RM dan rekor pribadi per gerakan serta menandai rekor baru saat tercapai. | Must |
| FR-061 | Sistem harus memungkinkan pengguna memfilter progres berdasarkan gerakan dan rentang waktu. | Should |
| FR-062 | Sistem harus menampilkan empty state yang menjelaskan langkah berikutnya bila belum ada data. | Must |

**Acceptance criteria:**
- [ ] Data progres dihitung dari catatan sesi yang telah selesai dan tersedia tanpa internet.
- [ ] Gerakan yang dinonaktifkan dari katalog tetap muncul di riwayat dan grafik.
- [ ] Satuan yang ditampilkan mengikuti pengaturan pengguna tanpa mengubah data tersimpan.
- [ ] Halaman Progress menampilkan total volume untuk rentang waktu yang dipilih, selain volume per sesi.
- [ ] Rekor pribadi utama adalah estimasi 1RM dengan rumus Epley (beban × (1 + repetisi ÷ 30)) dari set kerja (bukan pemanasan) dengan repetisi 1 sampai 12, karena membuat set dengan repetisi berbeda dapat dibandingkan. Rekor pendamping: beban terberat dan volume terbesar per gerakan. Gerakan berat badan dan durasi memakai repetisi atau durasi terbanyak (Q-018).

**Out of scope for this feature:**
- Perbandingan dengan pengguna lain.
- Analisis otomatis oleh AI (lihat Future Work).

---

### Feature 11 (F11): Streak dan Pengingat

**Description:**
Streak mingguan adalah fitur utama Rilis 1. Sistem menghitung streak berdasarkan pencapaian target sesi per minggu kalender Senin–Minggu. Pengguna juga mendapat kuota perlindungan streak maksimal tiga kali dalam satu bulan untuk minggu ketika sakit atau berhalangan. Pengingat latihan dan notifikasi tetap direncanakan, tetapi bukan bagian wajib dari scope streak P0 kecuali requirement-nya dinaikkan secara terpisah.

**User problem addressed:**
Konsistensi adalah tantangan utama. Pengguna perlu melihat perkembangan kebiasaan dan memiliki mekanisme perlindungan yang terbatas ketika ada keadaan yang menghalangi latihan.

**Priority:** P0 untuk streak dan perlindungan streak Rilis 1; P1 untuk pengingat/notifikasi.

**Functional requirements:**

| ID | Requirement | Priority |
|---|---|---|
| FR-063 | Sistem harus menghitung streak berdasarkan target mingguan, bukan latihan harian. Satu minggu kalender Senin–Minggu dinyatakan terpenuhi bila jumlah sesi yang memenuhi syarat konsistensi ≥ target mingguan; streak adalah jumlah minggu terpenuhi atau terlindungi secara berturut-turut. Status sesi yang dihitung sebagai kehadiran mengikuti Q-024. | Must |
| FR-064 | Sistem harus menampilkan streak saat ini, streak terpanjang, status minggu berjalan, dan riwayat minggu yang terpenuhi/terlindungi. | Must |
| FR-094 | Sistem harus menyediakan perlindungan streak maksimal tiga kali dalam satu bulan. Penggunaan perlindungan harus ditandai terpisah dari sesi latihan yang benar-benar dilakukan; mekanisme aktivasi dan periode reset kuota ditetapkan di Rules.md (Q-025). | Must |
| FR-065 | Sistem harus mengirim pengingat latihan pada hari dan jam yang dipilih pengguna. | Should |
| FR-066 | Sistem tidak boleh mengirim pengingat pada hari yang sesi latihannya sudah memenuhi syarat selesai. | Should |
| FR-067 | Sistem harus meminta izin notifikasi dengan penjelasan manfaatnya dan menghormati penolakan pengguna. | Should |
| FR-068 | Sistem harus memungkinkan pengguna mengubah jam dan menonaktifkan pengingat. | Should |

**Acceptance criteria:**
- [ ] Streak menggunakan minggu kalender Senin sampai Minggu berdasarkan zona waktu perangkat.
- [ ] Streak bertambah ketika target jumlah sesi yang memenuhi syarat dalam satu minggu terpenuhi.
- [ ] Perubahan target dan hari latihan yang dibuat pada minggu berjalan baru berlaku mulai Senin minggu berikutnya; data minggu sebelumnya tidak dihitung ulang menggunakan target baru.
- [ ] Pengguna tidak dapat menggunakan perlindungan streak lebih dari tiga kali dalam periode satu bulan.
- [ ] Minggu yang dilindungi mempertahankan kesinambungan streak tetapi tidak membuat catatan sesi, set, volume, atau rekor latihan fiktif.
- [ ] Penggunaan perlindungan ditampilkan secara transparan di kalender konsistensi.
- [ ] Aturan periode reset kuota, aktivasi perlindungan, dan apakah satu penggunaan melindungi satu minggu yang tidak terpenuhi ditetapkan di Rules.md (Q-025).
- [ ] Pengingat dan notifikasi dapat ditolak atau dinonaktifkan tanpa menghambat pencatatan streak.

**Out of scope for this feature:**
- Notifikasi push dari server (ditinjau pasca rilis awal).

---

### Feature 12 (F12): Reward dan Tier

**Description:**
Pengguna memperoleh poin, lencana, dan tier berdasarkan tingkat konsistensi dan progres beban yang diangkat. Tier ditampilkan di profil.

**User problem addressed:**
Pencapaian jangka panjang perlu pengakuan yang terasa adil dan mendorong kebiasaan baik.

**Priority:** P2

**Functional requirements:**

| ID | Requirement | Priority |
|---|---|---|
| FR-069 | Sistem harus menetapkan tier berdasarkan konsistensi dan progres beban dengan aturan yang transparan dan dapat dijelaskan kepada pengguna. | Could |
| FR-070 | Sistem harus memberi lencana untuk milestone (misalnya sesi ke-10, streak 4 minggu, rekor pribadi pertama). | Could |
| FR-071 | Sistem harus menampilkan tier, lencana, dan syarat tier berikutnya di profil atau halaman progres. | Could |
| FR-072 | Sistem harus menghitung tier dari data yang ada sehingga dapat dihitung ulang bila aturan berubah. | Could |

**Acceptance criteria:**
- [ ] Pengguna dapat melihat alasan kenaikan atau penurunan tier.
- [ ] Reward tidak mendorong perilaku berisiko (misalnya menaikkan beban terlalu cepat); aturan progres beban tidak memberi poin tanpa batas pada kenaikan ekstrem.
- [ ] Aturan poin, tier, dan lencana ditetapkan sebelum F12 dikembangkan (Q-004); F12 berprioritas P2.

**Out of scope for this feature:**
- Papan peringkat antar pengguna.
- Reward bernilai uang atau hadiah fisik.

---

### Feature 13 (F13): Berbagi Hasil Latihan

**Description:**
Pengguna dapat membuat gambar ringkasan sesi dengan format ala Strava (nama sesi, tanggal, durasi, total volume, gerakan utama, rekor baru) dan membagikannya ke media sosial atau aplikasi lain lewat menu berbagi sistem.

**User problem addressed:**
Pengguna ingin memamerkan capaian, dan berbagi membantu penyebaran aplikasi.

**Priority:** P2

**Functional requirements:**

| ID | Requirement | Priority |
|---|---|---|
| FR-073 | Sistem harus menghasilkan gambar ringkasan dari sebuah sesi yang telah selesai. | Could |
| FR-074 | Sistem harus menyediakan beberapa template tampilan dan pilihan latar. | Could |
| FR-075 | Sistem harus membagikan gambar lewat menu berbagi sistem. | Could |
| FR-076 | Sistem tidak boleh menyertakan data pribadi sensitif (berat badan, gender) pada gambar secara default. | Must |

**Acceptance criteria:**
- [ ] Gambar dihasilkan dan dibagikan tanpa internet.
- [ ] Pengguna dapat memilih item yang tampil sebelum membagikan.
- [ ] Tampilan gambar baik pada rasio umum media sosial (usulan: story dan persegi, [TBD]).

**Out of scope for this feature:**
- Peta, GPS, dan lintasan.
- Feed sosial di dalam aplikasi.

---

### Feature 14 (F14): Pengaturan dan Akun

**Description:**
Pusat pengaturan untuk profil, satuan, bahasa, default waktu istirahat, notifikasi, informasi hukum, dan penghapusan akun beserta seluruh data.

**User problem addressed:**
Pengguna harus dapat menyesuaikan aplikasi dan mengendalikan data pribadinya.

**Priority:** P0 (penghapusan akun dan satuan); sisanya P1

**Functional requirements:**

| ID | Requirement | Priority |
|---|---|---|
| FR-077 | Sistem harus memakai satuan metrik (cm/kg) sebagai default dan memungkinkan pengguna mengganti ke ft/lbs kapan saja. | Must |
| FR-078 | Sistem harus memungkinkan pengguna memilih bahasa antarmuka: Indonesia atau Inggris (Q-009). | Must |
| FR-079 | Sistem harus memungkinkan pengguna mengatur default waktu istirahat dan notifikasi. | Should |
| FR-080 | Sistem harus memungkinkan pengguna mengedit profil (gender, tinggi, berat badan). | Must |
| FR-081 | Sistem harus menyediakan penghapusan akun dan seluruh data pengguna dengan konfirmasi, dari dalam aplikasi. | Must |
| FR-082 | Sistem harus menampilkan kebijakan privasi, syarat penggunaan, dan disclaimer kebugaran. | Must |
| FR-083 | Sistem harus menyediakan ekspor riwayat latihan sejak Rilis 1, minimal dalam format CSV yang dapat dibuka di aplikasi spreadsheet. | Must |
| FR-090 | Sistem harus menyediakan pilihan tema: ikuti sistem, terang, atau gelap (Q-015). | Should |

**Acceptance criteria:**
- [ ] Penghapusan akun menghapus data di perangkat dan di server, dan pengguna diberi tahu hasilnya.
- [ ] Perubahan satuan langsung tercermin di seluruh layar.
- [ ] Kebijakan privasi tersedia sebelum rilis dan dapat dibuka tanpa login.
- [ ] Perubahan tema dan bahasa langsung berlaku tanpa memulai ulang aplikasi.

**Out of scope for this feature:**
- Pengelolaan banyak profil dalam satu akun.

---

### Feature 15 (F15): Offline-First dan Sinkronisasi

**Description:**
Seluruh fitur inti (katalog, program, sesi, timer, riwayat, progres) dapat dipakai tanpa internet. Perubahan yang dibuat saat offline dikirim ke server saat koneksi kembali, dan data dapat dipulihkan setelah login di perangkat lain.

**User problem addressed:**
Sinyal di gym sering lemah, sementara pengguna tidak boleh kehilangan catatan latihannya.

**Priority:** P0

**Functional requirements:**

| ID | Requirement | Priority |
|---|---|---|
| FR-084 | Sistem harus mengizinkan semua fitur inti dipakai tanpa internet setelah login pertama dan pemuatan awal. | Must |
| FR-085 | Sistem harus menyimpan perubahan lokal dan mengirimnya otomatis saat koneksi kembali. | Must |
| FR-086 | Sistem harus menampilkan indikator status (offline atau sedang menyinkronkan) tanpa mengganggu pemakaian. | Should |
| FR-087 | Sistem harus memulihkan program dan riwayat pengguna setelah login di perangkat baru. | Must |
| FR-088 | Sistem harus menangani konflik perubahan lintas perangkat dengan kebijakan last-write-wins: perubahan terakhir menjadi acuan untuk entitas/data yang sama. Definisi timestamp, urutan sinkronisasi, dan granularitas konflik (misalnya per sesi atau per set) harus dirinci di Architecture.md agar perubahan pada data lain tidak ikut tertimpa. | Should |
| FR-089 | Sistem harus menyimpan sesi yang sedang berjalan secara lokal sehingga tidak bergantung pada koneksi. | Must |

**Acceptance criteria:**
- [ ] Seluruh fitur inti dapat dijalankan dalam mode pesawat.
- [ ] Tidak ada data yang hilang atau terduplikasi setelah sinkronisasi.
- [ ] Login pertama kali tetap membutuhkan internet, dan hal ini dijelaskan kepada pengguna.
- [ ] Pembaruan katalog tersedia saat online tanpa mengganggu program dan riwayat pengguna.
- [ ] Perubahan pada satu entitas tidak menghapus perubahan pada entitas lain yang tidak berkonflik.
- [ ] Bila dua perangkat mengubah entitas yang sama, kebijakan last-write-wins diterapkan secara konsisten dan dapat diuji.

**Out of scope for this feature:**
- Offline penuh untuk fitur yang hakikatnya butuh internet (login pertama, membuka guide MuscleWiki, hapus akun di server).

## 9. User Flow and UX Requirements

### Main flow
1. Pengguna membuka aplikasi, mendaftar atau login dengan email atau Google.
2. Pengguna mengisi onboarding profil (gender, tinggi, berat, satuan) atau melewatinya.
3. Pengguna memilih tujuan (bulking, cutting, atau susun sendiri) dan hari latihan dalam seminggu.
4. Bulking atau cutting: aplikasi menampilkan program rekomendasi. Susun sendiri: pengguna membuat sesi dan memilih gerakan dari katalog.
5. Pengguna menekan "Mulai latihan" pada hari latihan, mencatat beban dan repetisi tiap set, dan memakai timer istirahat.
6. Pengguna menyelesaikan sesi, melihat ringkasan, lalu memantau konsistensi, progresi beban, streak, dan tier di halaman Progress.
7. Pengguna dapat membagikan ringkasan sesi ke media sosial.

### Alternative flows
- Pengguna melewati onboarding profil: estimasi beban awal tidak tersedia dan pengguna mengisi beban manual.
- Pengguna mengganti tujuan atau target mingguan di tengah jalan tanpa kehilangan riwayat.
- Pengguna menyalin program rekomendasi menjadi program sendiri lalu mengubahnya.
- Pengguna memulai sesi tanpa internet (alur utama di gym).
- Pengguna berganti perangkat: login lalu program dan riwayat dipulihkan.

### Error flows
- Login gagal: pesan jelas dan kesempatan mencoba lagi.
- Aplikasi tertutup di tengah sesi: sesi yang berjalan ditawarkan untuk dilanjutkan saat aplikasi dibuka kembali.
- Tidak ada internet: indikator offline, fitur inti tetap berjalan; hanya login pertama dan pembukaan guide yang membutuhkan internet.
- Izin notifikasi ditolak: timer tetap berjalan di dalam aplikasi dengan bunyi dan getar, dan pengguna diberi petunjuk cara mengaktifkannya.
- Sinkronisasi gagal: data tetap aman di perangkat dan dikirim ulang otomatis; pengguna diberi tahu bila ada masalah berkelanjutan.
- Guide tidak dapat dibuka: pesan jelas dan saran mencoba lagi saat online.
- Data tidak ditemukan atau kosong: empty state dengan petunjuk langkah berikutnya.

### UI requirements
- Halaman utama: lihat Appendix A.
- Komponen penting: bottom navigation, kartu program dan sesi, daftar dan pencarian gerakan dengan filter, input angka cepat (stepper dan papan angka) untuk beban dan repetisi, kartu set, timer istirahat (layar penuh atau overlay), grafik, kalender riwayat, kartu streak dan tier, dan pratinjau gambar bagikan.
- Empty state: riwayat, progress, dan hasil pencarian kosong.
- Loading state: skeleton untuk daftar dan grafik.
- Error state: pesan ramah dan aksi coba lagi.
- Success state: konfirmasi singkat setelah menyimpan program dan menyelesaikan sesi.
- Prinsip desain (usulan):
  - Dapat dipakai dengan satu tangan; target sentuh besar pada layar sesi.
  - Input beban dan repetisi memakai isian awal yang cerdas agar cukup beberapa ketukan.
  - Kontras jelas untuk pencahayaan gym; tersedia mode terang, gelap, dan ikuti sistem (Q-015).
  - Satu sistem navigasi yang konsisten, tanpa menu yang saling menduplikasi.
  - Layar sesi aktif menampilkan hanya yang dibutuhkan saat itu: gerakan saat ini, input set, dan timer.
  - Teks mengikuti ukuran font sistem pengguna.

### Design references
- Figma: [Belum ada]
- Wireframe: [Belum ada]
- Design system: [Belum ada]
- Referensi aplikasi pencatat latihan lain: [Belum dianalisis, Q-014]

## 10. Non-Functional Requirements

| Category | Requirement | Target |
|---|---|---|
| Performance | Aplikasi mulai cepat dan layar sesi responsif; grafik dihitung dari data lokal tanpa jeda yang terasa. | Cold start ≤ 2 detik pada perangkat menengah (usulan) |
| Reliability | Sesi yang berjalan dan catatan set tidak hilang saat aplikasi ditutup paksa, baterai habis, atau koneksi terputus; sinkronisasi dapat diulang tanpa duplikasi. | 0 kehilangan data pada skenario uji |
| Security | Autentikasi lewat penyedia yang mapan; aturan akses sehingga tiap pengguna hanya dapat membaca dan menulis datanya sendiri; tidak ada kunci rahasia pada kode aplikasi. | Sesuai praktik standar, detail di Architecture.md |
| Privacy / compliance | Data profil tubuh (gender, tinggi, berat) dan riwayat latihan diperlakukan sebagai data pribadi dan opsional; persetujuan jelas; penghapusan akun dan data dari dalam aplikasi; kebijakan privasi tersedia sebelum rilis; kepatuhan UU No. 27 Tahun 2022 tentang Pelindungan Data Pribadi. Klasifikasi data tubuh dan penyusunan kebijakan privasi dikerjakan di tahap akhir pengembangan, tetapi wajib selesai sebelum rilis publik (Q-016). | Kebijakan [TBD] |
| Scalability | Pola penulisan data dibuat hemat (misalnya satu dokumen per sesi) agar tetap dalam batas layanan gratis pada jumlah pengguna awal. | Pemakaian ≤ 80% kuota gratis (usulan) |
| Accessibility | Mengikuti ukuran font sistem, kontras memadai, area sentuh minimum 48 dp, label untuk pembaca layar. | WCAG 2.1 AA sebagai acuan (usulan) |
| Compatibility | Android dan iOS dengan versi minimum yang ditetapkan kemudian; layar HP berbagai ukuran. | [TBD: versi OS dan daftar perangkat uji] |
| Localization | Antarmuka Bahasa Indonesia dan Inggris (Q-009); satuan metrik (default) dan imperial; tema terang, gelap, dan ikuti sistem; format tanggal dan waktu mengikuti perangkat. | Sesuai daftar |
| Safety / content | Disclaimer bahwa konten adalah panduan umum dan bukan saran medis; estimasi beban awal konservatif dan berlabel. | Wajib sebelum rilis |
| Cost | Rilis gratis; biaya infrastruktur dijaga mendekati nol pada tahap awal dan dapat diprediksi bila pengguna bertambah. | Rp0 pada paket gratis layanan (usulan) |

## 11. Assumptions

- **Pengguna:** pengguna awal adalah individu yang berlatih di gym, menggunakan HP Android dan iOS, dan sering berlatih di tempat dengan sinyal tidak stabil. Persona dan pain point masih hipotesis.
- **Bisnis:** rilis awal gratis dan belum ada rencana monetisasi (dikonfirmasi); tidak ada tim lain, Ibrahim mengerjakan produk, desain, dan pengembangan; nama aplikasi ditetapkan sebagai Eidara dengan slogan *Become who you choose to be.*; semua level pengguna dilayani dengan pemula sebagai target utama.
- **Nilai produk:** proposisi nilai utama adalah program latihan siap digunakan bagi pemula dan pencatatan latihan yang cepat serta sederhana.
- **Data:** tinggi/berat/gender bersifat opsional; riwayat latihan disimpan sampai pengguna menghapus akun; pengguna dapat menghapus akun sendiri dan mengekspor riwayat latihan sejak Rilis 1; analitik hanya berjalan dengan persetujuan eksplisit.
- **Teknis:** aplikasi dibangun dengan Flutter (Dart), Clean Architecture, BLoC/Cubit, auto_route, slang, get_it, flutter_screenutil, flutter_gen, dan shimmer (pilihan Ibrahim; detail di tech_stack.md). Penyimpanan data latihan lokal direkomendasikan memakai Hive CE melalui repository setelah validasi awal; `shared_preferences` hanya untuk pengaturan sederhana. Rilis pertama mencakup Android dan iOS (Q-002). Backend dan database memakai Firebase (Authentication dan Cloud Firestore) dengan persistensi offline (Q-003). Guide gerakan lewat tautan ke MuscleWiki; API berbayar MuscleWiki tidak dipakai pada rilis awal.
- **Konten:** katalog gerakan, tautan guide, dan template program dikurasi oleh Ibrahim. Teks, gambar, dan video MuscleWiki tidak disalin. Template program, rest default, dan nilai estimasi beban awal disusun dari riset ahli yang sumbernya dicatat (Appendix E, Q-005, Q-008); belum ditinjau langsung oleh pelatih berlisensi.

## 12. Dependencies

| Dependency | Type | Owner | Status | Impact if unavailable |
|---|---|---|---|---|
| Katalog gerakan dan template program | Konten | Ibrahim | Pending (perlu disusun dan dikurasi) | Program rekomendasi dan pembuat program tidak dapat berjalan. |
| MuscleWiki (halaman guide) | Pihak ketiga | MuscleWiki | Pending (ketentuan situs belum terbaca penuh, Q-007) | Tombol "Lihat guide" tidak berfungsi; aplikasi tetap dapat dipakai. |
| Backend dan database (Firebase Auth dan Firestore) | Backend | Google | Resolved (Q-003) | Login, sinkronisasi, dan pemulihan data tidak dapat dibangun. |
| Google Sign-In | Pihak ketiga | Google | Ready (perlu konfigurasi) | Login Google tidak tersedia; login email tetap ada. |
| Notifikasi lokal dan izin OS | Platform | Google dan Apple | Ready (perilaku berbeda antar versi OS) | Pengingat dan notifikasi timer tidak andal. |
| Akun pengembang toko aplikasi (Google Play dan Apple Developer Program; akun Apple juga diperlukan untuk Sign in with Apple) | Distribusi | Ibrahim | Pending (Android dan iOS; biaya dan syarat di Q-002) | Aplikasi tidak dapat dirilis, dan login Apple tidak dapat disiapkan. |
| Kebijakan privasi dan syarat penggunaan (hosting halaman) | Legal | Ibrahim | Pending | Rilis ke toko aplikasi dapat tertunda. |
| Persetujuan analitik | Privasi | Ibrahim | Pending | Firebase Analytics hanya boleh diaktifkan setelah pengguna memberikan persetujuan eksplisit; persetujuan dapat ditarik kembali. |
| Perangkat uji Android dan iOS | Infrastruktur | Ibrahim | Pending | Perilaku timer, notifikasi, dan offline tidak terverifikasi. |
| Calon pengguna uji (minimal 5) | Riset | Ibrahim | Pending | Persona dan metrik tidak tervalidasi. |
| Layanan AI (Gemini atau Claude) | Pihak ketiga | [TBD] | Deferred (pasca rilis awal, Q-012) | Fitur AI tidak tersedia; tidak memengaruhi fitur inti. |

## 13. Risks and Mitigations

| ID | Risk | Impact | Likelihood | Mitigation | Owner |
|---|---|---|---|---|---|
| R-001 | Template bulking/cutting tidak tervalidasi sehingga program kurang aman atau tidak efektif. | High | Medium | Susun dari referensi yang jelas, gunakan volume dan intensitas konservatif, sertakan disclaimer, dan tinjau sebelum rilis (Q-005). | Ibrahim |
| R-002 | Estimasi beban awal terlalu berat sehingga berisiko cedera. | High | Medium | Estimasi konservatif dan berlabel, kalibrasi di sesi pertama (FR-091), mudah diubah, nilai cadangan ringan, peringatan teknik (F7). | Ibrahim |
| R-003 | Tautan MuscleWiki berubah atau ketentuan situsnya tidak mengizinkan, sehingga guide tidak dapat dibuka. | Medium | Medium | Simpan slug sebagai field terpisah, verifikasi manual berkala, pesan fallback, konfirmasi lewat email (Q-007). | Ibrahim |
| R-004 | Kurasi katalog dan template memakan waktu besar atau tidak lengkap. | Medium | High | Mulai dari 100 sampai 150 gerakan yang dipakai template, tambah bertahap. | Ibrahim |
| R-005 | Batas layanan gratis backend terlampaui. | Medium | Medium | Satu dokumen per sesi, hindari baca berulang, pantau kuota, atur peringatan anggaran. | Ibrahim |
| R-006 | Timer dan notifikasi tidak andal saat layar terkunci atau aplikasi di latar belakang (aturan OS berbeda). | Medium | High | Uji di perangkat nyata, fallback bunyi dan getar di dalam aplikasi, petunjuk izin. | Ibrahim |
| R-007 | Kehilangan atau duplikasi data saat sesi terputus atau sinkronisasi konflik. | High | Medium | Simpan lokal terus-menerus, kebijakan konflik yang jelas, uji matikan paksa dan mode pesawat. | Ibrahim |
| R-008 | Data profil tubuh dan riwayat latihan dianggap data pribadi sensitif; risiko kebocoran atau ketidakpatuhan. | High | Medium | Semua opsional, aturan akses per pengguna, hapus akun, kebijakan privasi, kaji UU PDP (Q-016). | Ibrahim |
| R-009 | Lingkup membengkak (AI, berbagi, tier, video). | Medium | High | Prioritas P0/P1/P2 dan rilis bertahap. | Ibrahim |
| R-010 | Gamifikasi tidak adil atau mendorong perilaku berisiko (menaikkan beban terlalu cepat). | Medium | Medium | Aturan transparan, batas kenaikan yang dihitung, tinjau sebelum rilis (Q-004). | Ibrahim |
| R-011 | Persyaratan toko aplikasi (misalnya opsi login di iOS, penghapusan akun, kebijakan privasi) menunda rilis. | Medium | Medium | Sign in with Apple disiapkan untuk iOS (FR-006), fitur hapus akun dan kebijakan privasi disiapkan sebelum rilis. | Ibrahim |
| R-012 | Kapasitas satu pengembang tidak cukup untuk seluruh fitur. | Medium | High | MVP kecil, rilis bertahap, tunda fitur P2. | Ibrahim |
| R-013 | Ketergantungan pada satu vendor backend. | Medium | Low | Pisahkan lapisan data (repository dalam Clean Architecture) sehingga backend dapat diganti. | Ibrahim |
| R-014 | Akun Google Play pribadi yang dibuat setelah 13 November 2023 wajib menjalankan uji tertutup dengan minimal 12 penguji selama 14 hari berturut-turut sebelum akses produksi, sehingga rilis Android tertunda bila penguji kurang. | Medium | High | Rekrut 12 penguji atau lebih sejak awal beta (dengan cadangan), mulai uji tertutup lebih awal, dan pastikan penguji tetap bergabung selama 14 hari. | Ibrahim |
| R-015 | Anggaran awal Rp50.000 tidak cukup untuk biaya pendaftaran akun developer distribusi resmi Android dan iOS. | High | High | Tunda pembayaran akun toko sampai menjelang beta/rilis, siapkan anggaran terpisah atau tentukan urutan distribusi. Biaya resmi saat dokumen diperbarui: Google Play US$25 sekali bayar; Apple Developer Program US$99 per tahun. | Ibrahim |
| R-016 | Penggunaan last-write-wins lintas perangkat dapat menimpa perubahan sesi jika dua perangkat mengedit entitas yang sama secara bersamaan. | High | Medium | Terapkan konflik pada tingkat entitas sekecil mungkin, simpan ID stabil dan metadata versi/waktu perubahan, sediakan audit/log sinkronisasi, dan uji skenario dua perangkat. | Ibrahim |

## 14. Release Plan

**Aturan scope Rilis 1:** seluruh requirement P0 berstatus Must wajib selesai sebelum Rilis 1. Fitur P1/P2 tidak otomatis masuk hanya karena tersedia di backlog. Ekspor riwayat latihan dan streak mingguan beserta perlindungan streak menjadi P0 karena diminta sebagai bagian rilis pertama. Pengingat/notifikasi latihan tetap P1.

| Milestone | Deliverable | Owner | Target date |
|---|---|---|---|
| Discovery complete | Dokumen PRD, tech stack, arsitektur, user flow, dan aturan disusun; open questions yang berstatus P0 dijawab | Ibrahim | [TBD] |
| Rilis 0: Prototipe | Prototipe klik atau aplikasi sederhana (login, pilih tujuan, katalog contoh, sesi dengan timer) untuk diuji ke minimal 5 calon pengguna | Ibrahim | [TBD] |
| Design complete | Desain UI/UX final dan prototipe | Ibrahim | [TBD] |
| Development complete: Rilis 1 (fitur P0) | Seluruh fitur P0 pada dokumen ini, termasuk login, tujuan dan jadwal, katalog dan guide, program rekomendasi dan custom 1–7 hari, sesi latihan, timer istirahat, riwayat dan Progress, streak mingguan dan perlindungan streak, offline-first, penghapusan akun, ekspor riwayat latihan CSV, serta Sign in with Apple untuk iOS; rilis Android dan iOS | Ibrahim | [TBD] |
| Development complete: Rilis 2 (fitur P1) | Onboarding profil dan estimasi beban, pengingat/notifikasi, dan pengaturan lanjutan | Ibrahim | [TBD] |
| Development complete: Rilis 3 (fitur P2) | Reward dan tier, berbagi hasil latihan | Ibrahim | [TBD] |
| Fase AI (tahap akhir) | Fitur AI pilihan (lihat Future Work), dikerjakan di tahap akhir pengembangan setelah keputusan di Q-012 | Ibrahim | [TBD] |
| QA complete | Laporan uji (fungsional, offline, notifikasi dan timer, aksesibilitas) | Ibrahim | [TBD] |
| Release | Rilis ke toko aplikasi (beta tertutup dulu) | Ibrahim | [TBD] |

## 15. Analytics and Instrumentation

### Hypothesis
Kami percaya bahwa pencatatan latihan yang cepat dan andal secara offline, dipadukan dengan program siap pakai serta streak dan pengingat, akan membuat pengguna lebih konsisten berlatih dan terus memakai aplikasi.

### Events to track

> Alat analitik yang direncanakan adalah Firebase Analytics. Analitik hanya aktif setelah persetujuan eksplisit; pengguna dapat menarik persetujuan. Event tidak boleh memuat data pribadi (berat badan, tinggi, gender, email) maupun detail beban/repetisi atau isi catatan latihan.

| Event | Trigger | Properties | Purpose |
|---|---|---|---|
| signup_complete | Pendaftaran berhasil | metode (email/google) | Mengukur adopsi |
| onboarding_complete / onboarding_skip | Menyelesaikan atau melewati onboarding | – | Mengukur seberapa banyak pengguna mengisi profil |
| goal_select | Memilih tujuan | tujuan, hari per minggu | Memahami preferensi pengguna |
| program_start_recommended | Memulai program rekomendasi | tujuan, frekuensi | Mengukur pemakaian template |
| program_create_custom | Menyimpan program custom | jumlah sesi | Mengukur pemakaian pembuat program |
| exercise_guide_open | Menekan "Lihat guide" | id gerakan | Mengukur pemakaian guide dan gerakan yang butuh bantuan |
| workout_start | Memulai sesi | sumber (rekomendasi/custom) | Mengukur aktivitas |
| workout_complete | Menyelesaikan sesi | durasi, jumlah set | Mengukur penyelesaian sesi |
| workout_abandon | Membatalkan sesi | titik berhenti | Menemukan hambatan di alur sesi |
| rest_timer_skip | Melewati timer istirahat | jenis istirahat | Menguji kesesuaian default istirahat |
| reminder_enable | Mengaktifkan pengingat | – | Mengukur adopsi pengingat |
| streak_milestone | Mencapai milestone streak | panjang streak | Mengukur retensi |
| tier_up | Naik tier | tier baru | Mengukur efek gamifikasi |
| share_workout | Membagikan ringkasan | kanal | Mengukur penyebaran |
| offline_session | Sesi dilakukan saat offline | – | Memvalidasi kebutuhan offline |
| sync_error | Sinkronisasi gagal | jenis error | Memantau keandalan |

## 16. Open Questions

| ID | Question | Owner | Status | Decision |
|---|---|---|---|---|
| Q-001 | Apa nama aplikasi? | Ibrahim | Resolved (menunggu clearance merek) | Nama produk ditetapkan **Eidara** dengan slogan *Become who you choose to be.*; ketersediaan merek dagang, toko aplikasi, domain, dan akun media sosial tetap harus diperiksa sebelum rilis. |
| Q-002 | Apakah rilis pertama Android saja atau Android dan iOS? Apakah iOS mewajibkan opsi login tambahan, dan apa konsekuensi biaya akun pengembang? | Ibrahim | Resolved | Rilis di **Android dan iOS** (Flutter). iOS: Pedoman App Store 4.8 mengharuskan opsi login setara bila aplikasi memakai login pihak ketiga seperti Google, dan Sign in with Apple memenuhi syarat itu, sehingga disediakan (FR-006). Biaya: Apple Developer Program $99 per tahun; Google Play $25 sekali bayar. Akun Play pribadi yang dibuat setelah 13 November 2023 wajib uji tertutup 12 penguji selama 14 hari berturut-turut sebelum akses produksi (R-014). |
| Q-003 | Apakah database dan backend memakai Firebase (Authentication dan Firestore) atau Supabase? | Ibrahim | Resolved | Firebase (Authentication dan Cloud Firestore). |
| Q-004 | Apa aturan final streak, poin, tier, dan lencana, termasuk penanganan minggu yang terlewat atau sakit? | Ibrahim | Partial | Disepakati: minggu berjalan Senin–Minggu; streak bertambah bila jumlah sesi selesai mencapai target mingguan. Belum diputuskan: perlakuan sakit/libur dan kapan perubahan target mingguan berlaku. Poin, tier, dan lencana tetap ditetapkan sebelum F12 (P2) dikembangkan. |
| Q-005 | Siapa yang menyusun dan memvalidasi template bulking dan cutting, dengan referensi apa? | Ibrahim | Resolved | Template disusun dari riset ahli dan konsensus ilmiah, bukan dari preferensi pribadi; prinsip dan sumbernya dirangkum di Appendix E. Catatan: ilmu olahraga tidak punya daftar gerakan "paling optimal" yang disepakati, sehingga gerakan dipilih dengan kriteria (cakupan otot, dominasi gerakan majemuk, keamanan, kemudahan teknik, ketersediaan alat). Peninjauan langsung oleh pelatih berlisensi tidak dilakukan pada rilis awal. |
| Q-006 | Berapa jumlah dan daftar gerakan pada katalog awal, dan bagaimana pemetaan slug MuscleWiki diverifikasi? | Ibrahim | Resolved | 100 sampai 150 gerakan; setiap slug diverifikasi manual satu per satu. |
| Q-007 | Apakah ketentuan situs musclewiki.com mengizinkan tautan keluar dari aplikasi gratis, dan apakah ada sumber guide alternatif? | Ibrahim | Open | Untuk sementara tetap gunakan tautan eksternal MuscleWiki di browser, setelah ketentuan tautan diverifikasi. Jangan gunakan API MuscleWiki untuk Rilis 1: paket Basic gratis hanya untuk Playground, sedangkan akses API langsung berbayar. Alternatif data awal yang layak dievaluasi adalah free-exercise-db (800+ entri, lisensi Unlicense pada repositori), tetapi kelengkapan metadata dan hak penggunaan setiap aset gambar harus diperiksa sebelum dipakai. |
| Q-008 | Dari mana sumber nilai rasio beban awal per gerakan dan siapa yang meninjaunya? | Ibrahim | Resolved | Berdasarkan riset ahli, dengan pengguna selalu dapat mengisi sendiri. Temuan riset: tidak ada rumus rasio berat badan yang tervalidasi untuk menentukan beban awal; rekomendasi ahli (ACSM) adalah beban yang memungkinkan 8 sampai 12 repetisi untuk pemula. Karena itu estimasi dibuat konservatif, memperhitungkan gender bila diisi (Q-010), dan dipadukan kalibrasi di sesi pertama (FR-091). Sumber rasio spesifik dicatat di Rules.md. |
| Q-009 | Apakah antarmuka hanya Bahasa Indonesia atau juga Inggris? | Ibrahim | Resolved | Indonesia dan Inggris (didukung slang). |
| Q-010 | Pilihan gender pada onboarding dan apakah dipakai dalam estimasi? | Ibrahim | Resolved | Opsional dan dipakai dalam perhitungan estimasi. Bila tidak diisi, estimasi memakai nilai konservatif. |
| Q-011 | Apakah pengguna memilih hari spesifik latihan atau hanya jumlah per minggu? | Ibrahim | Resolved | Pengguna dapat memilih hari spesifik (FR-013). |
| Q-012 | Apakah fitur AI dibangun, fungsi mana yang diprioritaskan, dan memakai penyedia apa? | Ibrahim | Deferred | Dikerjakan di tahap akhir pengembangan. |
| Q-013 | Apakah aplikasi akan berbayar? | Ibrahim | Resolved | Rilis awal gratis; belum ada rencana monetisasi. |
| Q-014 | Seperti apa aplikasi pencatat latihan yang sudah ada (fitur, kelemahan, harga)? | Ibrahim | Open | Analisis mendalam belum dilakukan. Pengamatan sekilas: sudah banyak aplikasi sejenis (misalnya JEFIT dan RepCount) dengan sinkronisasi akun dan mode offline, dan nama generik berbau "Gym Tracker" sangat banyak, sehingga nama yang unik (Q-001) dan alasan memilih aplikasi ini perlu dirumuskan jelas. |
| Q-015 | Apakah ada mode gelap dan tema? | Ibrahim | Resolved | Ada: ikuti sistem, terang, dan gelap (FR-090). |
| Q-016 | Bagaimana klasifikasi data tubuh dan latihan menurut UU PDP, dan apa isi kebijakan privasi? | Ibrahim | Deferred | Dikerjakan di tahap akhir pengembangan, tetapi wajib selesai sebelum rilis publik (kebijakan privasi juga dibutuhkan saat mendaftarkan aplikasi ke toko). |
| Q-017 | Apakah satuan default mengikuti lokasi (metrik untuk Indonesia)? | Ibrahim | Resolved | Metrik sebagai default, mudah diganti (FR-077). |
| Q-018 | Apa definisi "rekor pribadi"? | Ibrahim | Resolved | Mengikuti usulan: rekor utama adalah estimasi 1RM (rumus Epley) dari set kerja dengan repetisi 1 sampai 12; rekor pendamping adalah beban terberat dan volume terbesar per gerakan (F10). |
| Q-019 | Apakah pengguna boleh mencatat sesi spontan di luar program (FR-050)? | Ibrahim | Resolved | Ya, sebagai fitur ringan (FR-050, US-030). |
| Q-020 | Berapa rentang frekuensi custom dan apakah sistem membuat template rekomendasi untuk frekuensi custom? | Ibrahim | Resolved | Pilihan cepat adalah 2, 3, dan 5 hari per minggu. Frekuensi custom minimum 1 dan maksimum 7 hari; sistem harus menghasilkan rekomendasi otomatis untuk setiap frekuensi 1–7, tujuan bulking/cutting, dan level pemula/menengah/mahir. Aturan pembagian sesi dan pemulihan ditetapkan di Rules.md. |
| Q-021 | Bagaimana menangani sesi yang diakhiri sebelum semua set/gerakan selesai atau yang memiliki set dilewati? | Ibrahim | Partial | Sesi yang diakhiri lebih awal harus tetap disimpan sebagai sesi parsial dengan penanda status dan catatan; sesi tidak boleh ditandai selesai. Pengguna belum menetapkan apakah sesi parsial dihitung sebagai kehadiran untuk target mingguan/streak (Q-024). |
| Q-022 | Bagaimana perubahan target mingguan dan minggu sakit/libur memengaruhi streak? | Ibrahim | Partial | Minggu berjalan adalah Senin–Minggu. Perubahan target/hari latihan yang dibuat dalam minggu berjalan berlaku mulai Senin minggu berikutnya. Perlindungan streak maksimal tiga kali dalam satu bulan. Periode reset dan mekanisme aktivasi/penggunaan perlindungan masih perlu dirinci di Rules.md (Q-025). |
| Q-023 | Apakah streak mingguan harus ditampilkan sejak Rilis 1? | Ibrahim | Resolved | Ya. Streak mingguan dan perlindungan streak merupakan fitur utama Rilis 1, prioritas P0; pengingat/notifikasi tetap P1. |
| Q-024 | Apakah sesi parsial dihitung sebagai kehadiran untuk konsistensi dan streak? | Ibrahim | Open | Sesi parsial harus disimpan dengan status dan catatan, tetapi belum diputuskan apakah ia memenuhi hitungan sesi mingguan. Rekomendasi sementara: jangan tandai sesi parsial sebagai sesi selesai; evaluasi apakah set yang benar-benar dilakukan tetap masuk volume/rekor tanpa otomatis memenuhi target streak. |
| Q-025 | Bagaimana kuota perlindungan streak tiga kali per bulan digunakan dan direset? | Ibrahim | Open | Batas maksimal tiga kali per bulan sudah dipilih. Belum diputuskan apakah kuota direset pada awal bulan kalender atau periode bergulir, apakah perlindungan diaktifkan manual/otomatis, dan apakah satu penggunaan melindungi satu minggu target yang terlewat. Rekomendasi: satu token melindungi satu minggu kalender yang tidak memenuhi target; catat sebagai minggu terlindungi, bukan sesi latihan. |

## 17. Future Work

- Fitur AI (tahap akhir pengembangan, Q-012) sesuai prioritas: ringkasan dan saran progres mingguan (perhitungan tetap oleh kode, AI hanya menjelaskan), tanya-jawab dan penggantian gerakan setara (hanya memilih dari katalog), pencatatan latihan lewat bahasa natural atau suara.
- Koreksi form gerakan lewat kamera (deteksi pose di perangkat), setelah fitur inti stabil.
- Video gerakan di dalam aplikasi: integrasi API MuscleWiki bila ada sumber dana, atau konten sendiri.
- Gerakan buatan pengguna, superset, dan teknik latihan lanjutan.
- Notifikasi push dari server.
- Widget layar utama, dukungan jam tangan, dan integrasi kesehatan.
- Fitur nutrisi dan kalori.
- Fitur sosial dan berbagi program antar pengguna.
- Aplikasi web.
- Peningkatan analitik penggunaan setelah rilis.

## 18. Appendix

### A. Inventaris layar (usulan)

| Layar | Lokasi / navigasi | Fitur (ID) |
|---|---|---|
| Splash dan pemuatan awal | Awal aplikasi | F1, F15 |
| Login dan daftar | Publik | F1 |
| Reset kata sandi | Dari Login | F1 |
| Onboarding profil | Setelah login pertama | F2 |
| Pilih tujuan | Setelah onboarding | F3 |
| Pilih hari latihan | Setelah tujuan | F3 |
| Beranda | Tab bawah | F3, F8, F10, F11 |
| Daftar program | Tab bawah | F5, F6 |
| Detail program dan sesi | Dari Daftar program | F5, F6 |
| Pembuat program dan sesi | Dari Daftar program | F6, F7 |
| Pilih gerakan (katalog) | Dari Pembuat program, tab Gerakan | F4 |
| Detail gerakan | Dari Katalog | F4 |
| Sesi latihan aktif | Dari Beranda atau Detail program | F8 |
| Timer istirahat | Dalam Sesi aktif | F9 |
| Ringkasan sesi | Setelah sesi selesai | F8, F10, F13 |
| Riwayat | Tab Progress | F10 |
| Detail sesi riwayat | Dari Riwayat | F10 |
| Progress (konsistensi dan grafik beban) | Tab bawah | F10 |
| Streak, tier, dan lencana | Dari Progress atau Profil | F11, F12 |
| Bagikan hasil latihan | Dari Ringkasan sesi | F13 |
| Profil | Tab bawah | F2, F14 |
| Pengaturan | Dari Profil | F14 |
| Kebijakan privasi dan syarat | Dari Pengaturan, dan publik | F14 |

### B. Ringkasan keputusan sejauh ini

| Keputusan | Status | Catatan |
|---|---|---|
| Rilis awal gratis, belum ada rencana berbayar | Resolved | Q-013. |
| Teknologi: Flutter, Clean Architecture, BLoC/Cubit, auto_route, slang, get_it, flutter_screenutil, flutter_gen, shimmer | Resolved | Pilihan Ibrahim; detail di tech_stack.md. |
| Platform: Android dan iOS (disertai Sign in with Apple di iOS) | Resolved | Q-002. |
| Backend: Firebase (Authentication dan Cloud Firestore) | Resolved | Q-003. |
| Katalog gerakan milik sendiri, 100 sampai 150 gerakan | Resolved | Q-006. |
| Guide lewat tautan eksternal MuscleWiki, tanpa API pada Rilis 1 | Proposed | Menunggu verifikasi ketentuan tautan (Q-007); alternatif katalog terbuka dievaluasi di Appendix G. |
| Template program dan estimasi beban awal dari riset ahli | Resolved | Q-005, Q-008, Appendix E. |
| Hari latihan spesifik dipilih pengguna | Resolved | Q-011; frekuensi custom 1–7 hari dan rekomendasi otomatis untuk seluruh frekuensi, Q-020. |
| Gender opsional dan dipakai dalam estimasi | Resolved | Q-010. |
| Streak mingguan dan perlindungan streak | Resolved (sebagian) | Streak menjadi P0 Rilis 1; periode reset dan mekanisme penggunaan maksimal 3 perlindungan/bulan masih di Q-025. Perubahan target berlaku minggu berikutnya. |
| Rekor pribadi: estimasi 1RM sebagai utama | Resolved | Q-018. |
| Bahasa Indonesia dan Inggris; tema ikuti sistem, terang, gelap; satuan metrik default | Resolved | Q-009, Q-015, Q-017. |
| Sesi spontan di luar program | Resolved | Q-019. |
| Fitur AI di tahap akhir pengembangan | Deferred | Q-012. |
| Kebijakan privasi dan kajian UU PDP di tahap akhir, sebelum rilis publik | Deferred | Q-016. |
| Nama aplikasi | Resolved | Eidara dengan slogan *Become who you choose to be.*; clearance merek tetap perlu dilakukan sebelum rilis. |

### C. Sumber informasi
- Ide produk dan penjelasan Ibrahim pada diskusi perancangan (7 Desember 2026).
- Halaman harga, dokumentasi, dan ketentuan API MuscleWiki; ketentuan situs musclewiki.com tidak terbaca penuh (akses otomatis diblokir).
- Repositori dan diskusi lisensi free-exercise-db dan wger.
- Halaman harga dan batas gratis Supabase dan Firebase; dokumentasi persistensi offline Firestore.
- Halaman harga dan dokumentasi Gemini API, Firebase AI Logic, dan Claude API.
- Dokumentasi Flutter dan pub.dev untuk material_ui, auto_route, slang, dan shimmer.
- Angka harga, batas gratis, dan versi package dapat berubah dan dirinci di tech_stack.md.
- Persyaratan toko aplikasi: diskusi forum Apple Developer tentang Pedoman App Store 4.8 (login pihak ketiga dan Sign in with Apple), halaman Play Console Help tentang persyaratan uji untuk akun pribadi baru, dan panduan pihak ketiga yang memuat tarif akun pengembang. Tarif dan aturan toko dapat berubah dan perlu dicek ulang saat mendaftar.
- Riset program latihan: lihat Appendix E.
- Belum ada: riset pengguna, analisis kompetitor mendalam, desain visual, dan peninjauan program oleh pelatih atau ahli berlisensi.

### D. Glosarium
- **Bulking:** fase menambah massa otot, biasanya dengan surplus kalori. Pada aplikasi ini hanya aspek latihannya.
- **Cutting:** fase menurunkan lemak tubuh sambil mempertahankan massa otot. Pada aplikasi ini hanya aspek latihannya.
- **Set:** satu rangkaian repetisi yang dilakukan tanpa jeda.
- **Repetisi (rep):** satu kali gerakan penuh dalam sebuah set.
- **Rest / istirahat:** jeda antar set atau antar gerakan.
- **Progressive overload:** peningkatan beban, repetisi, atau volume secara bertahap dari waktu ke waktu.
- **Volume:** total beban dikali repetisi dikali set dalam satu gerakan atau sesi.
- **PR (personal record) / rekor pribadi:** pencapaian terbaik pengguna pada sebuah gerakan.
- **1RM:** beban maksimum yang dapat diangkat satu kali; sering diestimasi dari beban dan repetisi.
- **Compound / isolation:** gerakan yang melibatkan banyak sendi dan otot / satu sendi dan otot tertentu.
- **Split:** pembagian otot atau gerakan ke hari latihan yang berbeda (misalnya full body, upper/lower, push/pull/legs).
- **Streak:** rangkaian periode berturut-turut yang memenuhi target latihan.
- **Tier:** tingkat pencapaian yang dihitung dari konsistensi dan progres beban.
- **MuscleWiki:** situs panduan gerakan latihan yang dipakai sebagai tujuan tautan guide.
- **Offline-first:** pendekatan di mana aplikasi bekerja penuh tanpa internet dan menyinkronkan data saat koneksi tersedia.

### E. Prinsip penyusunan program berbasis riset (acuan Q-005 dan Q-008)

Ringkasan ini adalah dasar penyusunan template program, rest default, dan estimasi beban awal. Ini bukan nasihat medis dan belum ditinjau langsung oleh pelatih berlisensi. Angka final ditetapkan di Rules.md.

| Topik | Temuan riset | Implikasi untuk aplikasi |
|---|---|---|
| Volume mingguan | Volume (jumlah set keras per kelompok otot per minggu) memiliki hubungan dosis-respons bertingkat dengan hipertrofi; meta-analisis melaporkan kenaikan massa otot yang lebih besar pada kategori 10 set atau lebih per otot per minggu dibanding kategori yang lebih rendah. Batas atas yang optimal belum jelas. | Template menargetkan sekitar 10 set keras atau lebih per kelompok otot per minggu untuk fokus hipertrofi. Pemula boleh memulai lebih rendah lalu naik bertahap. Angka final di Rules.md. |
| Frekuensi | Sintesis besar (network meta-analysis, 2023) menempatkan pelatihan multi-set dengan beban lebih tinggi dua kali seminggu sebagai peringkat teratas untuk hipertrofi, tetapi menyebut resep optimal masih diperdebatkan. ACSM (2009) menyarankan 2 sampai 3 hari per minggu untuk pemula, 3 sampai 4 untuk menengah, dan 4 sampai 5 untuk mahir. | Setiap kelompok otot dilatih sekitar dua kali seminggu bila hari tersedia. Pemilihan split mengikuti jumlah hari (misalnya full body untuk 2 sampai 3 hari, upper/lower untuk 4 hari, push/pull/legs untuk 5 sampai 6 hari). Pemilihan split adalah keputusan praktis, bukan temuan khusus. |
| Beban dan repetisi | ACSM (2009): pemula memakai beban setara 8 sampai 12 RM; untuk hipertrofi, penekanan pada zona 6 sampai 12 RM. | Rentang repetisi template mayoritas 6 sampai 12; gerakan isolasi boleh lebih tinggi sebagai praktik umum. |
| Istirahat antar set | ACSM (2009) menyarankan istirahat 1 sampai 2 menit untuk hipertrofi. Meta-analisis 2024 menemukan manfaat kecil untuk istirahat lebih dari 60 detik dan tidak menemukan perbedaan berarti saat istirahat melebihi 90 detik. | Default usulan: gerakan majemuk sekitar 120 detik, gerakan isolasi sekitar 90 detik; pengguna dapat mengubahnya. |
| Progresi beban | ACSM (2009): naikkan beban 2 sampai 10% bila pengguna mampu melakukan 1 sampai 2 repetisi melebihi target pada beban yang sama. | Dasar saran kenaikan beban (FR-092). |
| Cutting | Latihan beban membantu mempertahankan massa tanpa lemak saat defisit kalori. Tinjauan 2022 menemukan program bervolume tinggi (10 set atau lebih per otot per minggu) hampir tidak kehilangan massa tanpa lemak, dan tidak menemukan alasan kuat untuk memangkas volume saat defisit. | Template cutting mempertahankan volume dan beban, tidak memangkasnya. Perbedaan latihan bulking dan cutting secara umum kecil; perbedaan utama ada di nutrisi, yang di luar lingkup aplikasi. |
| Beban awal | Tidak ada rumus rasio berat badan yang tervalidasi sebagai acuan utama; pedoman ahli berbasis pencarian beban yang memungkinkan 8 sampai 12 repetisi dengan sisa 2 sampai 3 repetisi. | Estimasi dari berat badan dan gender hanya titik awal konservatif; kalibrasi di sesi pertama (FR-091) dan input manual selalu tersedia. |
| Pemilihan gerakan | Tidak ada konsensus tentang satu daftar gerakan "paling optimal". | Kriteria praktis: mencakup seluruh kelompok otot utama, dominasi gerakan majemuk, ketersediaan alat, keamanan, dan kemudahan teknik bagi pemula. |

**Catatan pembaruan sumber (2026-12-08):** Appendix E versi awal menggunakan ACSM Position Stand 2009. ACSM menerbitkan pembaruan position stand pada 2026. Sebelum nilai repetisi, istirahat, volume, frekuensi, dan aturan progresi dibekukan dalam `Rules.md`, lakukan peninjauan ulang terhadap pedoman 2026. Aturan progresi di FR-092 adalah heuristik produk konservatif yang disarankan untuk Eidara, bukan kutipan aturan angka wajib dari ACSM.

**Sumber:**
- Currier BS, et al. American College of Sports Medicine Position Stand. Resistance Training Prescription for Muscle Function, Hypertrophy, and Physical Performance in Healthy Adults: An Overview of Reviews. Med Sci Sports Exerc. 2026;58(4):851–872. doi:10.1249/MSS.0000000000003897.
- American College of Sports Medicine. Position stand: Progression models in resistance training for healthy adults. Med Sci Sports Exerc. 2009;41(3):687-708. doi:10.1249/MSS.0b013e3181915670 (referensi historis; telah diperbarui pada 2026).
- Schoenfeld BJ, Ogborn D, Krieger JW. Dose-response relationship between weekly resistance training volume and increases in muscle mass: a systematic review and meta-analysis. J Sports Sci. doi:10.1080/02640414.2016.1210197
- Resistance training prescription for muscle strength and hypertrophy in healthy adults: a systematic review and Bayesian network meta-analysis (2023). PMID 37414459.
- Singer A, et al. Give it a rest: a systematic review with Bayesian meta-analysis on the effect of inter-set rest interval duration on muscle hypertrophy. Front Sports Act Living. 2024;6:1429789. doi:10.3389/fspor.2024.1429789
- Roth C, Schoenfeld BJ, Behringer M. Lean mass sparing in resistance-trained athletes during caloric restriction: the role of resistance training volume. Eur J Appl Physiol. 2022;122(5):1129-1151. doi:10.1007/s00421-022-04896-5

### F. Identitas nama aplikasi (Q-001)

Nama produk ditetapkan sebagai **Eidara** dengan slogan **_Become who you choose to be._** Nama dan slogan menjadi identitas kerja/final produk untuk kebutuhan desain dan pengembangan. Sebelum publikasi, tetap lakukan pemeriksaan merek dagang di DJKI, nama aplikasi pada Google Play dan App Store, domain, serta akun media sosial. Persetujuan nama di dalam tim tidak berarti ketersediaan hukum atau digital sudah terjamin.

### G. Rekomendasi sumber panduan gerakan (pembaruan 2026-12-08)

**Keputusan sementara untuk Rilis 1:** tetap gunakan tautan eksternal MuscleWiki dari katalog Eidara, dibuka di browser. Jangan mengintegrasikan MuscleWiki API pada Rilis 1 karena paket Basic gratis hanya dapat digunakan melalui Playground dan tidak menyediakan akses langsung dari aplikasi. Paket API dengan akses langsung dimulai dari US$10/bulan, sementara anggaran operasional Eidara ditetapkan Rp50.000/bulan. Harga dan akses plan harus diperiksa ulang sebelum integrasi apa pun.

**Alternatif yang layak dievaluasi:** `free-exercise-db` menyediakan lebih dari 800 entri latihan dalam JSON, dengan nama, tingkat, alat, kelompok otot, instruksi, dan aset gambar. Repositori menerbitkan lisensi Unlicense. Namun, repositori sendiri mencatat beberapa field yang belum lengkap; sebelum aset atau instruksi digunakan di aplikasi, periksa lisensi dan asal setiap gambar serta lakukan kurasi manual. Dataset ini lebih cocok sebagai bahan awal untuk memperkaya katalog internal, bukan pengganti otomatis untuk video guide MuscleWiki.

**Rekomendasi produk:** pertahankan tautan MuscleWiki untuk sementara; siapkan fallback berupa instruksi teks singkat yang ditulis dan ditinjau sendiri oleh Eidara untuk gerakan prioritas. Jangan menyalin media MuscleWiki atau sumber lain tanpa izin yang jelas.

Sumber yang diperiksa:
- MuscleWiki API pricing: https://api.musclewiki.com/pricing
- MuscleWiki API FAQ: https://api.musclewiki.com/faq
- free-exercise-db: https://github.com/yuhonas/free-exercise-db
- free-exercise-db license: https://github.com/yuhonas/free-exercise-db/blob/main/LICENSE.md
