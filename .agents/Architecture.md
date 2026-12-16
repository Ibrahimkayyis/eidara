# Architecture: Eidara (Panduan Latihan Gym & Pelacak Progres)

Dokumen ini menjelaskan arsitektur aplikasi mobile Eidara, struktur folder, aliran dependensi, penyimpanan lokal, sinkronisasi, state management, dan konvensi kode. Cakupan produk dan perilaku pengguna ditetapkan di `PRD_Eidara_v1.3.md`; pilihan teknologi dan versi package dirangkum di `Tech_Stack_Eidara_v1.3.md`.

> **Status dokumen: Draft.** Rancangan mengikuti PRD v1.3 dan Tech Stack v1.3 per 8 Desember 2026. Detail yang masih terbuka di PRD/Tech Stack ditandai **[TBD]** atau **[Validasi wajib]**. Contoh kode bersifat pola implementasi, bukan source code final sebelum package dipasang dan diuji pada versi Flutter proyek.

## 1. Prinsip

1. **Dependency rule:** dependensi hanya mengarah ke dalam. `presentation` bergantung pada `domain`; `data` bergantung pada `domain`; `domain` tidak bergantung pada Flutter, Hive CE, Firebase, atau `get_it`.
2. **Domain adalah Dart murni:** entitas, use case, aturan rekomendasi program, perhitungan progres, dan aturan streak dapat diuji tanpa widget, emulator, atau koneksi internet.
3. **Feature-first:** kode dikelompokkan per fitur di dalam `lib/src/modules/`, lalu per layer (`data`, `domain`, `presentation`). Komponen yang benar-benar lintas fitur ditempatkan di `core/` atau `shared/`.
4. **Local-first:** Hive CE adalah penyimpanan utama lokal untuk data latihan. Operasi inti harus berhasil disimpan secara lokal sebelum aplikasi mencoba sinkronisasi cloud.
5. **Cloud sebagai salinan tersinkron:** Cloud Firestore menyimpan salinan data pengguna untuk sinkronisasi lintas perangkat dan pemulihan setelah login di perangkat lain. UI dan domain tidak mengakses Firestore secara langsung.
6. **Satu pintu akses data:** semua akses Hive CE dan Firestore melewati `DataSource` dan `Repository`. Cubit hanya memanggil use case.
7. **ID stabil dan operasi aman diulang:** setiap program, sesi, target mingguan, dan catatan perlindungan memiliki ID stabil. Sinkronisasi memakai ID dokumen yang sama agar retry tidak membuat duplikasi.
8. **Konflik diselesaikan secara eksplisit:** untuk record yang sama digunakan kebijakan last-write-wins sesuai PRD FR-088. Perubahan pada record yang tidak berkonflik tidak boleh ikut tertimpa. Batas granularitas konflik dan masalah perbedaan jam perangkat diuji sebelum rilis.
9. **Sesi memiliki status yang tegas:** sesi hanya `completed` setelah seluruh set/gerakan terencana selesai dan pengguna menekan tombol penyelesaian. Sesi yang dihentikan lebih awal disimpan sebagai `partial` beserta catatan; tidak boleh diam-diam dianggap selesai.
10. **Waktu tidak bergantung pada tick UI:** timer istirahat menyimpan waktu berakhir (`restEndsAtUtc`) atau sisa waktu ketika dijeda. UI menghitung ulang sisa waktu dari timestamp ketika aplikasi kembali aktif.
11. **Snapshot menjaga riwayat:** catatan sesi menyimpan `exerciseId` stabil dan snapshot nama/atribut gerakan yang relevan agar riwayat tetap terbaca walaupun katalog berubah atau gerakan dinonaktifkan.
12. **Gagal dengan jelas:** setiap layar menangani status memuat, kosong, galat, dan—untuk operasi data—status lokal, menunggu sinkronisasi, tersinkron, atau sinkronisasi gagal.
13. **Pemisahan model dan Mapper:** model penyimpanan Hive/DTO Firestore menangani serialisasi; mapper mengubah model tersebut menjadi entitas domain murni dan sebaliknya.
14. **Tidak ada AI di jalur keputusan MVP:** rekomendasi program dan progressive overload berjalan dengan aturan deterministik di domain. AI ditunda ke fase lanjutan.

## 2. Tech Stack

Versi package dipin saat inisialisasi proyek setelah diperiksa kompatibilitasnya dengan Flutter 3.50/Dart 3.14. Rincian versi dan status verifikasi mengikuti `Tech_Stack_Eidara_v1.3.md`.

### 2.1 Stack utama (sudah diputuskan)

| Area | Teknologi | Peran |
|---|---|---|
| Framework | Flutter 3.50 dan Dart 3.14 via FVM | UI dan logika aplikasi Android/iOS |
| Arsitektur | Clean Architecture (Feature-First) | Pemisahan `presentation`, `domain`, dan `data` |
| State management | `flutter_bloc` (**Cubit-only**) | State per layar dan alur fitur (tanpa class `Bloc` berbasis event; selaras `Rules.md`) |
| Service locator | `get_it` + `injectable` | Injeksi dependensi |
| Routing | `auto_route` | Navigasi dan auth guard |
| Lokalisasi | `slang`, `slang_flutter` | Bahasa Indonesia dan Inggris |
| Model | `freezed`, `freezed_annotation`, `json_serializable`, `json_annotation` | Model immutable dan serialisasi DTO |
| Penyimpanan lokal data latihan | `hive_ce`, `hive_ce_flutter` | Program pengguna, sesi aktif, riwayat, dan set |
| Generator adapter Hive | `hive_ce_generator` | TypeAdapter untuk model yang disimpan di Hive CE |
| Backend | Firebase Authentication dan Cloud Firestore | Autentikasi, salinan cloud, sinkronisasi, pemulihan data |
| Aset dan warna | `flutter_gen` / `flutter_gen_runner` | Akses aset dan warna bertipe aman |
| Ukuran UI responsif | `flutter_screenutil` | Adaptasi ukuran tata letak |
| Komponen UI | `material_ui` | Komponen Material; dipakai setelah walking skeleton lulus validasi |
| Loading skeleton | `shimmer` | Placeholder pemuatan |
| Preferensi ringan | `shared_preferences` | Tema, bahasa, satuan, dan preferensi perangkat sederhana |
| Penanganan error | Sealed class `Result<T>` buatan sendiri | Hasil operasi tanpa `fpdart` |
| Lint | `very_good_analysis` | Konsistensi dan kualitas kode |

### 2.2 Paket pendukung (dipilih atau direkomendasikan)

| Kebutuhan | Paket | Catatan |
|---|---|---|
| Login Google dan Apple | `google_sign_in`, `sign_in_with_apple` | Konfigurasi platform mengikuti Firebase Auth |
| Notifikasi lokal | `flutter_local_notifications`, `timezone`, `flutter_timezone` | Timer istirahat dan pengingat latihan; perilaku diuji di perangkat nyata |
| Izin platform | `permission_handler` | Izin notifikasi dan izin terkait |
| Layar tetap aktif | `wakelock_plus` | Opsional selama sesi latihan |
| Bunyi timer | `audioplayers` | Bunyi saat timer selesai |
| Guide eksternal | `url_launcher` | Membuka halaman gerakan di browser eksternal |
| Ekspor dan berbagi | `share_plus`, `path_provider` | CSV ekspor riwayat; berbagi gambar pada fase P2 |
| Grafik progres | `fl_chart` | Grafik beban, estimated 1RM, dan volume |
| Aset vektor | `flutter_svg` | Bila aset SVG digunakan |
| Crash reporting | `firebase_crashlytics` | Direkomendasikan; jangan kirim data pribadi atau detail latihan ke log |
| Analitik | `firebase_analytics` | Hanya setelah persetujuan eksplisit; dapat dinonaktifkan kembali |
| Uji Bloc | `bloc_test`, `mocktail` | Unit test dan mock |
| Uji Firestore | `fake_cloud_firestore` (opsional), Firebase Emulator Suite | Uji repository dan Security Rules |
| ID stabil | `uuid` | Dipilih (`ADR-006`) untuk membuat ID stabil saat offline tanpa meminta ID dari server |

**Tidak digunakan sebagai fondasi MVP:** Dio/REST client untuk data aplikasi (Firebase SDK digunakan langsung melalui datasource), `fpdart`, Cloud Messaging/push notification server, Firebase AI, dan Drift. Drift tetap menjadi alternatif evaluasi bila kebutuhan query/aggregasi Hive CE terlalu kompleks.

## 3. Struktur Folder

Struktur berikut adalah target awal. Folder dibuat bertahap saat fitur dikerjakan; tidak wajib membuat semua file kosong sejak hari pertama.

```text
eidara/
├── assets/
│   ├── catalog/
│   │   └── exercises.v1.json             # katalog gerakan berversi, ID gerakan stabil
│   ├── programs/
│   │   └── recommended_programs.v1.json  # template rekomendasi berversi
│   ├── colors/                           # sumber warna untuk flutter_gen
│   ├── fonts/                            # font brand bila sudah ditetapkan
│   ├── icons/
│   └── images/
│
├── config/
│   ├── dev.json                          # konfigurasi flavor dev
│   └── prod.json                         # konfigurasi flavor prod
│
├── lib/
│   ├── main_dev.dart                     # entry point flavor dev
│   ├── main_prod.dart                    # entry point flavor prod
│   ├── bootstrap.dart                    # init Firebase, Hive, DI, observer, notifikasi
│   ├── app.dart                          # MaterialApp.router, tema, ScreenUtil, slang
│   │
│   ├── gen/                              # hasil generate flutter_gen
│   │   ├── assets.gen.dart
│   │   └── colors.gen.dart
│   │
│   └── src/
│       ├── core/
│       │   ├── config/
│       │   │   ├── app_flavor.dart       # dev/prod
│       │   │   └── app_constants.dart
│       │   ├── di/
│       │   │   ├── injection.dart        # GetIt dan configureDependencies()
│       │   │   └── core_module.dart      # registrasi Firebase, Hive, router, service
│       │   ├── error/
│       │   │   ├── app_failure.dart     # jenis kegagalan aplikasi
│       │   │   ├── exceptions.dart      # exception dari data/platform
│       │   │   └── error_mapper.dart     # exception -> AppFailure
│       │   ├── result/
│       │   │   └── result.dart          # sealed Result<T>, Success, Error
│       │   ├── router/
│       │   │   ├── app_router.dart
│       │   │   ├── app_router.gr.dart    # hasil generate auto_route
│       │   │   └── guards/
│       │   │       └── auth_guard.dart
│       │   ├── l10n/
│       │   │   ├── id.i18n.json         # bahasa dasar
│       │   │   ├── en.i18n.json
│       │   │   └── strings.g.dart       # hasil generate slang
│       │   ├── storage/
│       │   │   ├── hive/
│       │   │   │   ├── hive_initializer.dart
│       │   │   │   ├── hive_box_names.dart
│       │   │   │   ├── adapters/        # TypeAdapter hasil generate
│       │   │   │   └── migration/       # migrasi schema/adapter
│       │   │   └── preferences/
│       │   │       └── preferences_service.dart
│       │   ├── firebase/
│       │   │   ├── firebase_initializer.dart
│       │   │   └── firestore_paths.dart
│       │   ├── sync/
│       │   │   ├── sync_coordinator.dart
│       │   │   ├── sync_outbox.dart
│       │   │   ├── sync_metadata.dart
│       │   │   ├── sync_handler.dart
│       │   │   └── conflict_resolver.dart
│       │   ├── notifications/
│       │   │   ├── local_notification_service.dart
│       │   │   └── notification_scheduler.dart
│       │   ├── theme/
│       │   │   ├── app_theme.dart
│       │   │   ├── app_colors.dart
│       │   │   └── app_text_styles.dart
│       │   ├── usecase/
│       │   │   └── usecase.dart
│       │   └── utils/
│       │       ├── date_time_utils.dart
│       │       ├── unit_converter.dart
│       │       └── debouncer.dart
│       │
│       ├── shared/
│       │   ├── domain/
│       │   │   └── value_objects/       # ID, unit, date-range, measurement yang dipakai lintas fitur
│       │   ├── widgets/                 # widget UI lintas fitur
│       │   ├── cubits/                  # state global yang benar-benar lintas layar
│       │   └── extensions/
│       │
│       └── modules/
│           ├── auth/                    # email, Google, Apple, sesi login
│           ├── onboarding/              # profil awal opsional
│           ├── training_setup/          # tujuan, level, frekuensi, hari latihan
│           ├── exercise_catalog/        # katalog JSON, filter, detail, guide
│           ├── programs/                # rekomendasi dan program custom
│           ├── workout/                 # sesi aktif, set, status sesi
│           ├── rest_timer/              # timer istirahat
│           ├── progress/                # riwayat, kalender, grafik, PR, volume
│           ├── streak/                  # streak mingguan dan perlindungan
│           ├── reminders/               # pengingat lokal (P1)
│           └── account/                 # profil, pengaturan, ekspor, hapus akun
│
├── test/                                # cermin struktur lib/
│   ├── src/
│   │   ├── core/
│   │   └── modules/<fitur>/
│   │       ├── data/
│   │       ├── domain/
│   │       └── presentation/
│   └── helpers/                         # fake, fixture JSON, adapter test, mock
│
├── .fvmrc
├── analysis_options.yaml
├── build.yaml
├── slang.yaml
├── pubspec.yaml
└── pubspec.lock
```

Catatan:
- `programs/` menampung rekomendasi program dan pembuat program custom agar alur program tidak terpecah tanpa kebutuhan.
- `workout/` menangani lifecycle sesi dan pencatatan set. Timer boleh memiliki modul sendiri karena scheduler/notifikasi dan lifecycle timer dapat diuji terpisah.
- `progress/` dan `streak/` membaca data melalui kontrak repository/use case; keduanya tidak mengakses box Hive atau Firestore secara langsung.
- `core/sync/` mengatur orkestrasi sinkronisasi, bukan menjadi tempat aturan domain program atau streak.
- File JSON katalog/template adalah aset aplikasi dan tersedia offline. Pembaruan katalog MVP dilakukan melalui rilis aplikasi; ID gerakan tidak boleh berubah untuk gerakan yang sudah dipakai di riwayat.

## 4. Aturan Dependensi

```text
presentation  ─────►  domain  ◄─────  data
(screens, Bloc)       (entities,       (datasources,
                      use cases,       models, mappers,
                      repository       repository impl)
                      interfaces)

core/ dan shared/ menyediakan layanan lintas fitur sesuai batasan layer.
Domain hanya boleh memakai Dart SDK, value object domain bersama, dan kontrak error/result yang murni Dart.
```

| Layer | Boleh mengimpor | Tidak boleh mengimpor |
|---|---|---|
| `domain` | Dart SDK, `shared/domain`, kontrak `core/result` dan `core/error` yang murni Dart | Flutter, `hive_ce`, Firebase, `get_it`, `data`, `presentation` |
| `data` | `domain`, Hive CE, Firebase SDK, `core/*`, model dan mapper | `presentation` |
| `presentation` | `domain`, `flutter_bloc`, `shared/widgets`, `core/router`, `core/l10n`, `gen/*` | `data`, Hive CE, Firestore, datasource, model penyimpanan |
| `core` | Integrasi teknis dan abstraksi lintas fitur | Aturan bisnis khusus satu fitur |
| `shared` | Komponen lintas fitur yang kecil dan stabil | Ketergantungan pada modul fitur tertentu |
| `modules/a` | `core`, `shared`, kontrak domain bersama yang memang stabil | Mengimpor implementasi `modules/b`; komunikasi melalui use case/kontrak bersama atau navigasi |

Aturan tambahan:
- Tidak boleh ada akses `FirebaseFirestore.instance` atau `Hive.box(...)` dari widget, Cubit, atau Bloc.
- Tidak boleh ada query Firestore/Hive di `domain`.
- Repository interface didefinisikan di `domain/repositories/`; implementasinya di `data/repositories/`.
- Mapper berada di `data/mappers/`. Entitas domain tidak boleh memuat anotasi Hive, JSON, atau Firebase.
- Ketergantungan `shared/domain` dibatasi pada value object yang dipakai lebih dari satu fitur; jangan menjadikan `shared` sebagai tempat menaruh semua kode.

## 5. Template Satu Fitur

Setiap fitur di dalam `lib/src/modules/<feature_name>/` mengikuti pola berikut:

```text
modules/workout/
├── workout_injection.dart
├── data/
│   ├── datasources/
│   │   ├── workout_local_datasource.dart       # Hive CE
│   │   └── workout_remote_datasource.dart      # Firestore
│   ├── models/
│   │   ├── workout_local_model.dart            # model penyimpanan Hive CE
│   │   └── workout_remote_dto.dart              # DTO Firestore JSON
│   ├── mappers/
│   │   └── workout_mapper.dart                  # model/DTO <-> domain Entity
│   └── repositories/
│       └── workout_repository_impl.dart
├── domain/
│   ├── entities/
│   │   ├── workout_session.dart
│   │   ├── exercise_log.dart
│   │   └── set_log.dart
│   ├── repositories/
│   │   └── workout_repository.dart
│   └── usecases/
│       ├── start_workout.dart
│       ├── save_set.dart
│       ├── finish_workout.dart
│       ├── save_partial_workout.dart
│       ├── get_active_workout.dart
│       └── get_workout_history.dart
└── presentation/
    ├── cubit/
    │   ├── workout_cubit.dart
    │   └── workout_state.dart
    ├── screens/
    │   └── active_workout_screen.dart
    └── widgets/
        ├── exercise_log_card.dart
        └── set_input_row.dart
```

Modul lain menggunakan pola serupa sesuai kebutuhannya. Fitur sederhana seperti pengaturan boleh memakai Cubit dan jumlah file lebih sedikit, tetapi batas data/domain/presentation tetap dipertahankan.

### 5.1 Peran Model dan Mapper

Eidara memiliki dua tujuan serialisasi berbeda: penyimpanan lokal Hive CE dan dokumen cloud Firestore. Keduanya tidak boleh menjadi bentuk entitas domain.

1. **Domain Entity (`domain/entities/`):** representasi aturan bisnis murni. Contoh: `WorkoutSession`, `TrainingProgram`, `WeeklyTarget`, `StreakSummary`, `ExerciseDefinition`.
2. **Local Model (`data/models/`):** bentuk yang kompatibel dengan Hive CE, memiliki TypeAdapter dan `schemaVersion`. Contoh: `WorkoutLocalModel` dan `ProgramLocalModel`.
3. **Remote DTO (`data/models/`):** bentuk dokumen Firestore, menangani serialisasi `Timestamp`, field cloud, dan metadata sinkronisasi. Contoh: `WorkoutRemoteDto`.
4. **Mapper (`data/mappers/`):** mengonversi Local Model atau Remote DTO ke Entity, dan Entity ke bentuk penyimpanan yang sesuai. Konversi waktu, satuan, enum, serta field opsional dilakukan di sini.
5. **Repository Impl (`data/repositories/`):** mengatur strategi local-first dan memanggil datasource yang tepat. Repository tidak mengembalikan Hive object atau DTO kepada domain/presentation.

Contoh alur mapper:

```dart
// data/mappers/workout_mapper.dart
extension WorkoutLocalMapper on WorkoutLocalModel {
  WorkoutSession toEntity() {
    return WorkoutSession(
      id: id,
      status: WorkoutStatus.fromStorage(status),
      startedAt: DateTime.parse(startedAtUtc),
      endedAt: endedAtUtc == null ? null : DateTime.parse(endedAtUtc!),
      notes: notes,
      exercises: exercises.map((item) => item.toEntity()).toList(),
    );
  }
}

extension WorkoutEntityMapper on WorkoutSession {
  WorkoutLocalModel toLocalModel() {
    return WorkoutLocalModel(
      id: id,
      schemaVersion: WorkoutLocalModel.currentSchemaVersion,
      status: status.name,
      startedAtUtc: startedAt.toUtc().toIso8601String(),
      endedAtUtc: endedAt?.toUtc().toIso8601String(),
      notes: notes,
      exercises: exercises.map((item) => item.toLocalModel()).toList(),
    );
  }
}
```

> Contoh di atas menunjukkan batas tanggung jawab. Nama field dan implementasi generated adapter mengikuti model final yang diuji dengan versi Hive CE yang dipasang.

### 5.2 Result dan Failure

Semua operasi use case mengembalikan `Result<T>` buatan sendiri sebagaimana dipilih di Tech Stack. `fpdart` tidak digunakan.

```dart
// core/result/result.dart
sealed class Result<T> {
  const Result();
}

final class Success<T> extends Result<T> {
  const Success(this.data);
  final T data;
}

final class ErrorResult<T> extends Result<T> {
  const ErrorResult(this.failure);
  final AppFailure failure;
}
```

Jenis `AppFailure` yang disarankan:

| Failure | Sumber | Perilaku umum |
|---|---|---|
| `ValidationFailure` | Input program, set, profil, jadwal | Tampilkan kesalahan pada field terkait |
| `AuthenticationFailure` | Firebase Auth | Tampilkan pesan login; jangan bocorkan detail kredensial |
| `LocalStorageFailure` | Hive CE, adapter, migrasi, disk | Pertahankan layar; beri pesan bahwa data lokal gagal disimpan dan jangan mengklaim sukses |
| `RemoteStorageFailure` | Firestore | Data lokal tetap dapat dipakai; tandai pending sync dan coba lagi |
| `SyncConflictFailure` | Konflik last-write-wins | Terapkan aturan konflik, tandai hasil sinkronisasi, dan beri informasi bila perubahan record terganti |
| `PermissionFailure` | Notifikasi atau izin platform | Jelaskan izin opsional dan sediakan fallback |
| `ExportFailure` | Penyusunan atau berbagi CSV | Beri opsi mencoba kembali |
| `UnknownFailure` | Kasus tak terduga | Pesan umum; detail teknis hanya ke log yang aman |

**Penting untuk local-first:** bila penulisan Hive berhasil tetapi Firestore belum tersedia, operasi pencatatan latihan tetap dianggap berhasil secara lokal. Repository mengembalikan hasil lokal yang berhasil dengan status `pendingSync`; kegagalan cloud tidak boleh membuat pengguna kehilangan kemampuan melanjutkan latihan.

### 5.3 UseCase

Use case hanya mengandung satu tujuan bisnis dan memanggil kontrak repository, bukan datasource.

```dart
// core/usecase/usecase.dart
abstract interface class UseCase<T, P> {
  Future<Result<T>> call(P params);
}

final class NoParams {
  const NoParams();
}
```

Contoh use case:
- `GetRecommendedProgram`: memilih rekomendasi berdasarkan goal, level, dan frekuensi 1–7 hari; aturan deterministik berada di domain.
- `StartWorkout`: membuat aggregate sesi baru dengan ID stabil lalu menyimpannya ke Hive.
- `SaveSet`: memperbarui set dan aggregate sesi lokal, menunggu write selesai sebelum UI menampilkan set tersimpan.
- `FinishWorkout`: hanya mengubah status ke `completed` jika seluruh set/gerakan terencana selesai dan pengguna mengonfirmasi penyelesaian.
- `SavePartialWorkout`: menyimpan status `partial`, waktu berakhir, status set aktual, serta catatan bahwa sesi dihentikan lebih awal.
- `CalculateProgress`: menghitung kalender, volume, estimated 1RM, rekor, dan grafik dari record latihan lokal.
- `CalculateWeeklyStreak`: memakai target mingguan efektif dan kebijakan kelayakan sesi yang ditetapkan di `Rules.md`.
- `ExportWorkoutHistory`: menyusun CSV dari data lokal sehingga ekspor tetap dapat dilakukan tanpa internet.

### 5.4 Cubit-Only State Management

Seluruh state management fitur di Eidara menggunakan **Cubit** (selaras dengan `Rules.md` §1.6 & §6.1). Tidak digunakan class `Bloc` berbasis event.

| Cakupan | Dipakai untuk | Contoh |
|---|---|---|
| Layar sederhana | Load/filter/update | `ProfileCubit`, `SettingsCubit`, `CatalogCubit`, `ProgramsCubit`, `ProgressCubit`, `StreakCubit` |
| Alur kompleks | Lifecycle sesi, timer, sinkronisasi | `WorkoutCubit`, `RestTimerCubit`, `SyncStatusCubit` |

State dibuat immutable dengan Freezed. State layar minimal membedakan `initial`, `loading`, `success/data`, `empty`, dan `failure`. Data yang tersimpan lokal dapat memiliki metadata `syncStatus` terpisah dari status konten.

### 5.5 Registrasi DI per modul

Setiap modul menyediakan fungsi/injeksi yang mendaftarkan datasource, repository, use case, lalu Cubit/Bloc. Registrasi global di `configureDependencies()` dilakukan setelah Firebase dan Hive siap.

```dart
// core/di/injection.dart
final sl = GetIt.instance;

Future<void> configureDependencies() async {
  await registerCoreModule(sl);       // Hive, Firebase, router, services
  registerAuthModule(sl);
  registerTrainingSetupModule(sl);
  registerExerciseCatalogModule(sl);
  registerProgramsModule(sl);
  registerWorkoutModule(sl);
  registerProgressModule(sl);
  registerStreakModule(sl);
  registerAccountModule(sl);
}
```

Nama fungsi dan pola anotasi dapat disesuaikan dengan generated registration `injectable`; contoh di atas memperlihatkan urutan dependensi, bukan mengharuskan registrasi manual.

## 6. Core System

### 6.1 Entry Point dan Bootstrap

Urutan bootstrap yang direkomendasikan:

1. `WidgetsFlutterBinding.ensureInitialized()`.
2. Muat konfigurasi flavor `dev` atau `prod`.
3. Inisialisasi Firebase dengan konfigurasi flavor yang sesuai.
4. Inisialisasi Hive CE, daftarkan seluruh TypeAdapter, buka box yang diperlukan, dan jalankan migrasi schema bila ada.
5. Inisialisasi timezone dan notifikasi lokal.
6. Siapkan DI (`get_it`/`injectable`), repository, sync coordinator, dan service global.
7. Pasang `BlocObserver` dan error zone tanpa merekam kredensial atau detail latihan pribadi.
8. Jalankan `App` melalui `runApp`.

Hive harus siap sebelum layar yang membutuhkan data latihan dirender. Bila Hive gagal dibuka atau migrasi gagal, aplikasi tidak boleh melanjutkan seolah-olah data sesi tersedia.

```dart
// bootstrap.dart (pola konseptual)
Future<void> bootstrap(FutureOr<Widget> Function() builder) async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeFirebaseForFlavor();
  await initializeHive();
  await initializeLocalNotifications();
  await configureDependencies();
  runApp(await builder());
}
```

### 6.2 Dependency Injection

- Gunakan satu `GetIt.instance`.
- `injectable` digunakan bersama `get_it`; jalur generator stabil adalah `build_runner`.
- Jangan aktifkan `lean_builder` untuk MVP.
- Registrasi infrastruktur (Hive boxes, Firestore instance, notification service, sync coordinator) sebagai singleton.
- Repository sebagai lazy singleton selama tidak menyimpan state layar.
- Use case sebagai factory atau lazy singleton sesuai kebutuhan.
- Cubit/Bloc layar sebagai factory agar lifecycle mengikuti route.

### 6.3 Autentikasi dan Routing (`auto_route`)

Metode login:
- Email dan kata sandi.
- Google Sign-In.
- Sign in with Apple pada iOS.

`AuthRepository` membungkus Firebase Auth. Domain hanya menerima `AuthUser` atau status autentikasi, bukan `firebase_auth.User`.

Guard utama:
- `AuthGuard`: mengarahkan pengguna yang belum login ke halaman autentikasi.
- `OnboardingGuard` (bila onboarding wajib ditampilkan untuk profil baru): memeriksa status onboarding tanpa memaksa pengguna mengisi data tubuh.

Rute utama yang mengikuti inventaris layar PRD:
- Splash/Startup dan Login/Register.
- Onboarding profil dan pemilihan tujuan/jadwal.
- Home.
- Programs dan Program Builder.
- Exercise Catalog dan Exercise Detail.
- Active Workout dan Workout Summary.
- Progress, Workout History, dan Workout Detail.
- Profile, Settings, Export, serta Account Deletion.

Login pertama memerlukan internet. Setelah pengguna berhasil login dan data awal telah dimuat, fitur inti harus dapat digunakan dalam mode pesawat. Navigasi tidak boleh menampilkan halaman yang mengakses data akun lain ketika pengguna logout atau berganti akun.

### 6.4 Katalog Gerakan dan Template Program

- Katalog gerakan disimpan sebagai JSON berversi di `assets/catalog/`.
- Template rekomendasi disimpan sebagai JSON berversi di `assets/programs/` atau format aset terstruktur yang ditentukan saat implementasi.
- Setiap gerakan mempunyai `exerciseId` stabil yang tidak berubah antar versi katalog.
- Setiap template mempunyai ID dan versi tersendiri; program yang disalin pengguna menjadi program milik pengguna dan tidak berubah ketika template aplikasi diperbarui.
- Rekomendasi dipilih oleh domain service berdasarkan `goal` (bulking/cutting), `trainingLevel` (beginner/intermediate/advanced), serta frekuensi 1–7 hari. Frekuensi cepat 2, 3, dan 5 hari hanyalah shortcut UI, bukan batas algoritma.
- Rekomendasi harus deterministik dan tidak memanggil AI.
- Katalog yang sudah tidak direkomendasikan hanya dinonaktifkan dari pilihan baru; record riwayat tetap menyimpan snapshot nama gerakan.
- Guide MuscleWiki dibuka melalui `url_launcher` di browser eksternal. Jangan menyalin media atau konten MuscleWiki ke aset aplikasi. URL/slug disimpan sebagai field terpisah agar bisa diganti bila ketentuan atau URL berubah.

### 6.5 Hive CE — Local Database

Hive CE menjadi primary local store bagi data latihan yang harus tersedia offline.

Box yang direkomendasikan:

| Box | Isi | Kunci utama |
|---|---|---|
| `programs` | Program rekomendasi yang disalin dan program custom pengguna | `programId` |
| `active_workouts` | Aggregate sesi yang sedang berjalan, termasuk gerakan dan set | `sessionId` |
| `workouts` | Riwayat sesi `completed` dan `partial` | `sessionId` |
| `weekly_targets` | Riwayat target dan jadwal dengan tanggal mulai berlaku | `targetId` atau `effectiveWeekKey` |
| `streak_protections` | Catatan penggunaan perlindungan streak | `protectionId` |
| `sync_outbox` | Perubahan lokal yang belum dikirim atau perlu diulang | `operationId` |
| `derived_indexes` | Indeks/cache progres per gerakan/tanggal yang bisa dibangun ulang | kombinasi key stabil |

Catatan implementasi:
- Semua record milik pengguna harus diisolasi berdasarkan `uid`. Gunakan box terpisah per UID atau key namespace yang konsisten; jangan pernah memakai cache akun A untuk akun B.
- Model Hive menggunakan TypeAdapter hasil `hive_ce_generator`. `typeId` harus unik dan tidak boleh dipakai ulang setelah rilis.
- Setiap model persisten memiliki `schemaVersion` atau strategi migrasi yang ekuivalen.
- Sesi aktif disimpan sebagai satu aggregate record: satu sesi memuat exercise log dan set log. Setiap perubahan penting memperbarui aggregate sesi tersebut.
- `await` setiap write penting. Jalankan `flush()` pada checkpoint yang ditentukan, misalnya setelah menyimpan set, sebelum menyelesaikan/meninggalkan sesi, dan saat melakukan operasi yang memerlukan kepastian persistensi.
- Jangan mengandalkan transaksi atomik lintas beberapa Hive box. Jika suatu operasi memerlukan lebih dari satu box, buat urutan tulis yang dapat dipulihkan dan uji kondisi aplikasi berhenti di tengah operasi.
- Indeks progres adalah data turunan, bukan sumber kebenaran. Indeks boleh dihapus dan dibangun ulang dari record workout.
- `shared_preferences` hanya untuk preferensi perangkat sederhana seperti tema, bahasa, satuan, dan preferensi pengingat; bukan untuk sesi aktif atau set.

### 6.6 Firestore — Cloud Data Model

Firestore adalah salinan cloud untuk sinkronisasi, backup lintas perangkat, dan pemulihan setelah login di perangkat baru. Aplikasi tetap membaca/menulis data latihan lokal melalui Hive CE terlebih dahulu.

Struktur koleksi yang disarankan:

```text
users/{uid}
├── profile/main
├── settings/main                 # hanya preferensi akun yang perlu tersinkron
├── programs/{programId}
├── workouts/{sessionId}
├── weeklyTargets/{targetId}
└── streakProtections/{protectionId}
```

Field umum untuk dokumen yang disinkronkan:

| Field | Tujuan |
|---|---|
| `id` | ID stabil yang sama dengan record lokal |
| `schemaVersion` | Versi bentuk dokumen untuk migrasi |
| `createdAtUtc` | Waktu pembuatan dari aplikasi dalam UTC |
| `clientUpdatedAtUtc` | Waktu edit menurut perangkat pembuat perubahan |
| `updatedByDeviceId` | Penanda perangkat untuk audit/tie-break |
| `serverUpdatedAt` | Timestamp server saat perubahan diterima Firestore |
| `deletedAtUtc` | Tombstone untuk penghapusan yang perlu disinkronkan |

Field lokal seperti path box, status queue, retry count, dan error sinkronisasi tidak dikirim sebagai bagian dari model domain. Metadata lokal dapat disimpan terpisah dari remote DTO.

Aturan umum:
- Semua dokumen pengguna berada di bawah `users/{uid}`.
- Security Rules harus memastikan pengguna terautentikasi hanya dapat membaca/menulis dokumen dengan UID miliknya.
- Validasi bentuk/ukuran dokumen dan field yang diizinkan dilakukan di Security Rules sejauh memungkinkan; validasi bisnis tetap dilakukan di domain.
- App Check disiapkan dan enforcement diaktifkan menjelang rilis publik sesuai Tech Stack.
- Firestore cache offline tidak menggantikan Hive CE sebagai sumber data lokal untuk sesi aktif.
- Hindari menulis satu dokumen Firestore per set. Satu sesi disimpan sebagai satu dokumen aggregate dan disinkronkan saat sesi selesai atau checkpoint penting, sesuai pengujian kuota.

### 6.7 Sync Coordinator dan Last-Write-Wins

Sinkronisasi dijalankan oleh `SyncCoordinator` di `core/sync/`. Coordinator tidak menghitung progres atau streak; ia hanya mengirim dan menerima perubahan data.

**Pemicu sinkronisasi:**
- Setelah login dan data awal tersedia.
- Saat aplikasi kembali ke foreground.
- Setelah perubahan lokal penting tersimpan.
- Saat koneksi kembali tersedia (bila mekanisme deteksi koneksi digunakan).
- Setelah retry tertunda mencapai jadwalnya.

**Alur local-to-cloud:**
1. Repository menulis perubahan ke Hive CE dan menunggu Future selesai.
2. Record ditandai `pendingSync`; operasi dengan ID stabil masuk ke outbox atau dapat ditemukan melalui pemindaian record pending saat startup.
3. Sync coordinator memproses queue satu per satu per record, bukan mengirim setiap ketukan UI.
4. Remote datasource mengirim `set`/upsert ke path Firestore yang menggunakan ID record sama.
5. Setelah server mengonfirmasi, metadata lokal diubah menjadi `synced` dan operasi queue ditandai selesai.
6. Jika aplikasi berhenti setelah upload tetapi sebelum status lokal diperbarui, operasi yang sama boleh dikirim ulang. ID yang sama membuat retry idempotent.
7. Kegagalan jaringan tidak menghapus data lokal; record tetap pending dan dicoba ulang dengan backoff.

**Alur cloud-to-local:**
1. Ambil dokumen remote yang berubah sejak sinkronisasi terakhir atau dengarkan snapshot saat aplikasi aktif.
2. Petakan DTO remote ke Entity.
3. Bandingkan versi record lokal dan remote.
4. Terapkan pemenang sesuai aturan last-write-wins yang ditetapkan untuk record tersebut.
5. Tulis hasil ke Hive CE dan perbarui metadata sinkronisasi.

**Unit konflik:**
- Satu program adalah satu unit konflik.
- Satu sesi latihan beserta daftar gerakan dan set adalah satu aggregate/unit konflik pada MVP.
- Satu target mingguan dan satu catatan perlindungan streak masing-masing merupakan record terpisah.
- Perubahan pada record lain yang tidak berkonflik tidak boleh tertimpa.

**Aturan last-write-wins untuk MVP:**
- Bandingkan `clientUpdatedAtUtc` untuk menentukan perubahan yang lebih baru.
- Bila timestamp sama, gunakan `updatedByDeviceId` sebagai tie-breaker deterministik.
- Simpan `serverUpdatedAt` untuk audit urutan penerimaan server, bukan sebagai pengganti waktu edit pengguna.
- Jika remote menang, ganti aggregate lokal; jika local menang, kirim versi lokal ke Firestore.
- Catat konflik yang menyebabkan satu versi tergantikan dan tampilkan informasi yang tidak mengganggu pengguna bila diperlukan.

**Trade-off dan risiko:**
- Jam dua perangkat dapat berbeda. Karena itu `clientUpdatedAtUtc` tidak selalu mencerminkan urutan edit sebenarnya. Uji clock skew dan tetapkan batas toleransi sebelum rilis.
- Bila dua perangkat offline mengubah sesi yang sama, satu aggregate sesi yang menang dapat menggantikan perubahan perangkat lain, termasuk set yang tidak diedit pada perangkat pemenang. Ini adalah trade-off last-write-wins yang dipilih untuk MVP, bukan merge per set.
- Jika data menunjukkan kebutuhan merge tingkat set, ubah granularitas record (misalnya satu dokumen per exercise log/set) atau evaluasi model sinkronisasi lain sebelum menambah kompleksitas.
- Penghapusan record menggunakan tombstone (`deletedAtUtc`) agar record yang sudah dihapus tidak muncul lagi dari perangkat lain saat sinkronisasi.

### 6.8 Timer Istirahat dan Notifikasi

- Timer tidak boleh bergantung pada `Timer.periodic` sebagai sumber waktu yang benar.
- Ketika timer dimulai, simpan `restEndsAtUtc`; ketika dijeda, simpan `remainingSecondsAtPause` dan status `paused`.
- Saat aplikasi kembali aktif, hitung sisa waktu dari timestamp dan status terakhir.
- Jadwalkan satu notifikasi lokal untuk waktu habis bila izin tersedia. Batalkan atau perbarui notifikasi ketika timer dijeda, dilewati, atau sesi selesai.
- Jika izin notifikasi ditolak, countdown dalam aplikasi tetap berfungsi dengan bunyi/getar ketika aplikasi aktif; tampilkan penjelasan cara mengaktifkan izin.
- Pengingat jadwal latihan merupakan P1. Streak P0 tidak boleh bergantung pada izin notifikasi.
- Durasi timer yang diubah saat sesi berlangsung hanya berlaku untuk sesi tersebut kecuali pengguna memilih menyimpannya ke program.

### 6.9 Progress, PR, dan Streak Engine

Semua rumus perhitungan ditempatkan pada domain service/use case Dart murni dan dihitung dari record lokal agar halaman Progress tersedia offline.

**Progress:**
- Riwayat membaca sesi `completed` dan `partial` sesuai aturan kelayakan data yang disepakati pada `Rules.md`.
- Grafik per gerakan menggunakan `exerciseId` stabil dan snapshot nama gerakan.
- Estimated 1RM utama menggunakan rumus Epley dari set kerja dengan 1–12 repetisi; set pemanasan tidak dipakai untuk rekor utama.
- Rekor pendamping meliputi beban terberat dan volume terbesar per gerakan sesuai PRD.
- Total volume dihitung dari set yang memenuhi aturan pencatatan volume di `Rules.md`.
- Indeks statistik di Hive bersifat cache; hasil harus dapat dibangun ulang dari workout records.

**Streak:**
- Minggu kalender berjalan Senin–Minggu berdasarkan zona waktu perangkat.
- Target mingguan yang berubah di tengah minggu memiliki `effectiveFromWeek` pada Senin minggu berikutnya. Target lama tetap tersedia agar riwayat minggu sebelumnya tidak dihitung ulang dengan target baru.
- `StreakEngine` menerima daftar sesi yang memenuhi syarat konsistensi, target efektif tiap minggu, dan catatan minggu terlindungi.
- Minggu `protected` mempertahankan kesinambungan streak tetapi tidak membuat sesi, set, volume, atau rekor fiktif.
- Status apakah sesi parsial dihitung sebagai kehadiran masih **[TBD: PRD Q-024]**. Jangan hard-code sesi parsial sebagai sesi selesai sebelum aturan ini disahkan.
- Detail aktivasi perlindungan, kuota tiga kali per bulan, dan periode reset masih **[TBD: PRD Q-025]** dan harus ditetapkan di `Rules.md` sebelum implementasi final.

**Progressive overload:**
- Domain service memeriksa catatan dua sesi berturut-turut untuk gerakan dan beban yang sama.
- Jika seluruh set kerja memenuhi batas atas repetisi pada dua sesi tersebut, aplikasi boleh memberi saran kenaikan terkecil yang tersedia (umumnya sekitar 2–5% bila memungkinkan).
- Saran hanya berupa rekomendasi untuk sesi berikutnya; pengguna dapat menerima, menolak, atau mengubahnya. Tidak ada kenaikan otomatis.
- Bila data tidak cukup atau gerakan tidak memakai pencatatan beban/repetisi, tidak ada rekomendasi beban.

### 6.10 Analitik dan Crash Reporting

- Firebase Analytics dinonaktifkan sampai pengguna memberikan persetujuan eksplisit.
- Pengguna dapat menarik persetujuan; setelah ditarik, pengiriman event dihentikan.
- Event yang diizinkan mengikuti daftar PRD dan tidak boleh menyertakan email, gender, tinggi, berat badan, beban, repetisi, catatan sesi, atau isi profil.
- Crashlytics, bila diaktifkan, tidak boleh menerima kredensial, token, isi catatan, atau detail latihan pribadi melalui custom log/key.
- Analytics tidak boleh menjadi dependensi agar fitur inti bekerja.

### 6.11 Ekspor Data dan Penghapusan Akun

**Ekspor CSV:**
- `ExportWorkoutHistory` membaca dari repository lokal, sehingga dapat berjalan offline.
- File dibuat melalui `path_provider` dan dibagikan melalui `share_plus`.
- Kolom dan format final ditetapkan di `Rules.md`/spesifikasi ekspor; nilai numerik harus memiliki satuan yang jelas.
- Ekspor mencakup record yang sudah tersinkron maupun yang masih lokal/pending, dengan penanda status bila relevan.

**Penghapusan akun:**
- Penghapusan akun memerlukan autentikasi ulang bila diminta Firebase/platform dan harus dilakukan ketika online.
- Repository menghapus semua dokumen cloud milik UID dan data lokal pada seluruh box/namespace akun setelah operasi remote dikonfirmasi.
- Firestore tidak menghapus subcollection secara otomatis ketika dokumen induk dihapus. **[Keputusan implementasi terbuka]**: pilih mekanisme penghapusan berhalaman dari klien atau endpoint tepercaya/Cloud Function sebelum fitur ini dirilis. Jangan menampilkan status sukses sebelum semua data cloud dan lokal yang wajib dihapus sudah ditangani.
- Jika proses terputus sebagian, tampilkan status dan sediakan retry yang aman; jangan menghapus satu-satunya salinan lokal sebelum strategi penghapusan remote berhasil.

## 7. State Management

1. **Cubit-only:** seluruh state management fitur menggunakan Cubit (selaras `Rules.md`). Satu Cubit per layar atau alur yang memiliki lifecycle jelas; jangan membuat Cubit global tanpa kebutuhan.
2. Cubit hanya memanggil use case. Dilarang memanggil Hive, Firestore, atau datasource secara langsung.
3. `WorkoutCubit` menangani alur sesi: mulai sesi, ubah input set, tandai set selesai, tambah/hapus set, lewati gerakan, mulai/jeda/lewati timer, selesai, dan simpan parsial.
4. `RestTimerCubit` boleh dipisah bila timer dan lifecycle notifikasi perlu digunakan lintas layar; sumber waktu tetap timestamp, bukan counter UI.
5. `ProgressCubit` memanggil use case perhitungan dan dapat memuat ulang saat workout baru disimpan.
6. `StreakCubit` membaca ringkasan streak dari domain use case; jangan menghitung streak di widget.
7. `SyncStatusCubit` menampilkan status offline/syncing/pending/error secara global tanpa menghalangi alur pencatatan lokal.
8. Tombol aksi yang dapat memicu operasi ganda dikunci selama proses lokal sedang berjalan. Operasi cloud retry tetap aman karena ID stabil.
9. `AppBlocObserver` hanya mencatat nama Cubit/state yang aman; hindari dump seluruh state karena dapat berisi beban, repetisi, profil, atau catatan pengguna.

## 8. Penanganan Error dan Keadaan Offline

| Sumber | Failure/status | Perilaku UI |
|---|---|---|
| Hive berhasil, Firestore offline | `pendingSync` | Tampilkan data normal; indikator sinkronisasi tertunda. Jangan meminta pengguna mengulang input. |
| Hive gagal menulis | `LocalStorageFailure` | Jangan tampilkan set sebagai tersimpan; beri peringatan jelas dan opsi mencoba lagi. |
| Firestore timeout/5xx | `RemoteStorageFailure` | Simpan perubahan lokal; retry otomatis saat kondisi memungkinkan. |
| Konflik dua perangkat | `SyncConflict`/versi tergantikan | Terapkan last-write-wins per record; beri informasi bila perubahan sesi diganti versi lain. |
| Login pertama tanpa koneksi | `AuthenticationFailure`/offline | Jelaskan login awal membutuhkan internet; jangan membuat akun lokal palsu. |
| Katalog kosong/gagal dibaca | `CatalogFailure` | Tampilkan error pemuatan; jangan menampilkan program rekomendasi tanpa daftar gerakan valid. |
| Program tidak lengkap | `ValidationFailure` | Tunjukkan sesi/gerakan yang belum lengkap sebelum program dapat dimulai. |
| Sesi diakhiri sebelum semua target selesai | Status `partial` | Simpan sesi dengan catatan parsial; jangan tampilkan sebagai completed. |
| Timer saat notifikasi ditolak | `PermissionFailure` | Countdown dalam aplikasi tetap berjalan; berikan fallback saat aplikasi aktif. |
| Guide tidak dapat dibuka | `ExternalLinkFailure` | Tampilkan pesan bahwa guide membutuhkan internet/tautan tidak tersedia. |
| Ekspor gagal | `ExportFailure` | Pertahankan data sumber; tampilkan opsi mencoba kembali. |
| Penghapusan akun terputus | `AccountDeletionPending` | Jangan menyatakan berhasil; tampilkan status dan opsi melanjutkan proses. |
| Kegagalan tak terduga | `UnknownFailure` | Pesan umum; detail teknis ke log aman/Crashlytics bila aktif. |

Prinsip utama: **kegagalan sinkronisasi bukan kegagalan menyimpan latihan secara lokal**. Sebaliknya, kegagalan penulisan lokal adalah kegagalan kritis untuk aksi pencatatan dan tidak boleh disamarkan sebagai keberhasilan.

## 9. Keamanan dan Privasi Data

- Seluruh data cloud berada di bawah path `users/{uid}` dan dilindungi Firestore Security Rules.
- Aplikasi tidak menyimpan service account key, private key, signing key, atau token rahasia di repository.
- Firebase client config bukan pengganti Security Rules; akses tetap wajib dibatasi di server.
- Aktifkan Firebase App Check enforcement menjelang rilis publik setelah pengujian.
- Pisahkan project Firebase `dev` dan `prod`.
- Box/record lokal harus diisolasi per UID. Saat logout, tutup akses ke namespace pengguna tersebut; jangan menampilkan cache akun sebelumnya kepada akun lain.
- Penghapusan akun harus menghapus data di perangkat dan cloud sesuai PRD.
- Jangan memasukkan data tubuh, email, beban, repetisi, dan catatan latihan ke parameter analytics atau log debug.
- Consent analytics harus eksplisit, dapat ditarik, dan dihormati sebelum inisialisasi/pengiriman event.
- Kebijakan privasi dan syarat penggunaan harus tersedia sebelum rilis publik; detail kepatuhan UU PDP ditetapkan bersama dokumen legal/PRD.

## 10. Konvensi Kode

| Hal | Aturan |
|---|---|
| Nama file | `snake_case.dart` |
| Kelas | `PascalCase`; akhiran peran: `Screen`, `Cubit`, `Bloc`, `State`, `Model`, `Dto`, `Mapper`, `RepositoryImpl`, `LocalDataSource`, `RemoteDataSource`, `Service` |
| Use case | Kata kerja: `StartWorkout`, `SaveSet`, `FinishWorkout`, `GetWorkoutHistory`, `CalculateWeeklyStreak` |
| Entitas domain | Nama bisnis tanpa suffix teknis: `WorkoutSession`, `TrainingProgram`, `WeeklyTarget`, `ExerciseDefinition` |
| Model penyimpanan | Akhiran `LocalModel` atau `RemoteDto`; tidak digunakan langsung oleh presentation/domain |
| Mapper | `XxxMapper` di `data/mappers/`; hanya melakukan konversi dan normalisasi, bukan aturan bisnis |
| ID | Semua record buatan klien memiliki stable ID; ID sesi/operasi tidak dibuat ulang saat retry |
| Timestamp | Timestamp event disimpan dalam UTC; kalender/streak ditentukan menggunakan zona waktu perangkat dan minggu Senin–Minggu |
| Satuan | Simpan nilai canonical metric (kg/cm) di domain/storage; konversi ke imperial hanya pada boundary input/tampilan/ekspor sesuai pilihan pengguna |
| Status sesi | Enum eksplisit: `inProgress`, `completed`, `partial`; jangan menyimpulkan status hanya dari ada/tidaknya `endedAt` |
| Status sinkronisasi | Metadata lokal eksplisit: `pendingSync`, `synced`, `syncError` atau bentuk setara; jangan dicampur dengan status workout |
| Hive TypeAdapter | `typeId` unik dan stabil; jangan pernah menggunakan ulang ID yang sudah diterbitkan |
| Migrasi | Setiap perubahan schema Hive/Firestore memiliki strategi migrasi dan test fixture data versi sebelumnya |
| Warna | Mengacu pada token tema/`ColorName` atau `AppColors`; jangan menanam raw hex di widget |
| Teks UI | Melalui `slang` (`t.<key>`); jangan hardcode string di widget |
| Waktu timer | Simpan `restEndsAtUtc`/remaining saat pause; jangan menyimpan counter UI sebagai sumber kebenaran |
| Log | Jangan mencatat email, token, profil tubuh, catatan latihan, atau detail beban/repetisi |
| Kode async | `await` write penting Hive/Firestore; jangan melepas Future penyimpanan tanpa penanganan error |

## 11. Strategi Pengujian

| Jenis | Cakupan | Alat |
|---|---|---|
| Unit test domain | Rekomendasi program 1–7 hari, validasi program, progresi beban, Epley/PR, volume, streak, target efektif minggu | `flutter_test` |
| Unit test mapper | Hive Local Model/Firestore DTO ke Entity dan sebaliknya; konversi UTC, unit, enum | `flutter_test`, fixture JSON |
| Repository test | Local-first read/write, pending sync, tombstone, last-write-wins, retry idempotent | Fake datasource, `mocktail` |
| Hive persistence test | Buka/tulis/baca ulang, TypeAdapter, flush, schema migration, isolate UID | Hive CE + temporary test directory |
| Bloc/Cubit test | Sesi aktif, menyimpan set, finish/partial, timer, progress, streak, status sync | `bloc_test`, `mocktail` |
| Widget test | Sesi aktif, input set, dialog partial, Progress, streak calendar, state error/empty | `flutter_test` |
| Integration test | Login, onboarding, pilih program, latihan, selesai, history, export | `integration_test` |
| Offline test | Airplane mode, local save, app force-close, reopen, reconnect, sync | Perangkat Android/iOS nyata |
| Konflik multi-device | Dua perangkat edit record yang sama dan record berbeda; verifikasi LWW dan tidak ada overwrite lintas record | Dua perangkat/test account |
| Timer test | Background, screen lock, app resume, pause/skip, notification permission denied | Perangkat Android/iOS nyata |
| Security Rules | Pengguna A tidak dapat membaca/menulis data pengguna B; data tanpa auth ditolak | Firebase Emulator Suite |
| Export/delete test | CSV mencakup data lokal pending; penghapusan seluruh subcollection dan local namespace | Unit + integration test |
| Accessibility | Font sistem besar, kontras, screen reader label, touch target | Perangkat nyata dan widget test |

**Skenario wajib sebelum fitur inti dianggap siap:**
1. Aktifkan mode pesawat; mulai sesi; masukkan beban/repetisi; tandai set selesai; paksa tutup aplikasi; buka lagi; data set tetap ada.
2. Selesaikan sesi penuh; pastikan status `completed`, ringkasan, volume, dan PR konsisten.
3. Akhiri sesi sebelum seluruh set selesai; pastikan status `partial` dan catatan tersimpan, serta tidak dilabeli completed.
4. Lakukan perubahan offline pada dua perangkat; sambungkan keduanya; pastikan konflik di record yang sama menerapkan last-write-wins dan record lain tidak hilang.
5. Putuskan koneksi setelah dokumen berhasil diunggah tetapi sebelum status lokal berubah; retry tidak boleh membuat dokumen duplikat.
6. Ganti akun; pastikan box/namespace akun sebelumnya tidak tampil pada akun baru.
7. Uji pergantian minggu Senin–Minggu, perubahan target efektif Senin berikutnya, dan perlindungan streak sesuai aturan final `Rules.md`.
8. Uji Hive adapter/schema migration dari fixture versi lama.
9. Uji ekspor saat ada record pending sync.
10. Uji penghapusan akun yang terputus di tengah proses; UI tidak boleh menyatakan seluruh data sudah terhapus bila proses belum lengkap.

## 12. Checklist Menambah Fitur Baru

1. Pastikan requirement, prioritas, dan acceptance criteria tersedia di PRD/Rules.
2. Buat modul di `lib/src/modules/<nama_fitur>/` dengan layer `{data, domain, presentation}` sesuai kompleksitas fitur.
3. Definisikan Entity, aturan bisnis, dan kontrak repository di `domain/` terlebih dahulu.
4. Buat Local Model/Remote DTO yang diperlukan, TypeAdapter Hive CE, mapper, datasource, serta repository implementation.
5. Untuk data pengguna yang dapat diubah offline, definisikan stable ID, metadata versi, status sinkronisasi, tombstone, dan unit konflik.
6. Tambahkan use case; jangan letakkan aturan bisnis pada Cubit/Bloc atau mapper.
7. Daftarkan datasource, repository, use case, dan Cubit/Bloc di DI.
8. Buat Cubit/Bloc dan state immutable; UI hanya mengonsumsi state dan mengirim event/action.
9. Tambahkan route dan auth guard yang relevan.
10. Tambahkan kunci string Indonesia dan Inggris di file slang, lalu jalankan generator slang.
11. Tambahkan aset/katalog berversi bila diperlukan; jangan mengubah ID gerakan yang sudah dipakai riwayat.
12. Tulis unit, repository, Bloc, dan widget test; tambahkan integration/offline/conflict test bila fitur menyimpan data.
13. Jalankan generator `build_runner`, formatter, `flutter analyze`, dan seluruh test.
14. Pastikan dokumentasi PRD, Architecture, Tech Stack, Userflow, dan Rules diperbarui bila perilaku atau keputusan arsitektur berubah.

## 13. Keputusan Arsitektur yang Masih Terbuka

| ID | Topik | Status | Catatan / tindakan |
|---|---|---|---|
| ADR-001 | Hive CE sebagai primary local store | Dipilih provisional | Luluskan walking skeleton: persistensi, `await`/`flush`, adapter, migrasi, volume data, dan query Progress sebelum fondasi dikunci. Jika tidak memenuhi kebutuhan, evaluasi Drift/SQLite. |
| ADR-002 | Last-write-wins untuk sinkronisasi | Dipilih di PRD, detail implementasi draft | Tetapkan sumber timestamp dan toleransi clock skew; uji dua perangkat offline/online. Unit konflik MVP adalah satu aggregate sesi atau satu program. |
| ADR-003 | Kelayakan sesi parsial untuk konsistensi/streak | **TBD — PRD Q-024** | Sesi parsial wajib disimpan; aturan hitungan kehadiran belum boleh diasumsikan. Tetapkan di Rules.md. |
| ADR-004 | Aktivasi/reset kuota perlindungan streak | **TBD — PRD Q-025** | Maksimal tiga kali per bulan sudah ditetapkan; reset, aktivasi, dan cakupan satu penggunaan harus ditulis di Rules.md. |
| ADR-005 | Penghapusan seluruh data Firestore | **TBD** | Firestore tidak cascade-delete subcollection. Putuskan client-side paginated deletion atau backend tepercaya/Cloud Function; uji proses terputus. |
| ADR-006 | ID generator untuk record offline | Dipilih (`uuid`) | Package `uuid` ditambahkan ke Tech Stack dan dipakai melalui abstraksi `IdGenerator` untuk membuat ID stabil tanpa jaringan. |
| ADR-007 | Detail agregat/index Progress di Hive | Draft | Uji query 1–2 tahun data latihan; indeks hanya cache yang dapat dibangun ulang dari workout records. |
| ADR-008 | `material_ui` | Dipilih bersyarat | Pertahankan jika walking skeleton lulus validasi Flutter 3.50, slang, aksesibilitas, shimmer, dan package UI terkait. |
| ADR-009 | Skema cloud Firestore final | Draft | Finalisasi field dan Security Rules setelah semua domain model serta strategi penghapusan akun ditetapkan. |

---

**Dokumen terkait:**
- `PRD_Eidara_v1.3.md` — kebutuhan dan perilaku produk.
- `Tech_Stack_Eidara_v1.3.md` — teknologi dan batasan teknis yang dipilih.
- `Userflow.md` — alur pengguna dan navigasi layar (akan disusun).
- `Rules.md` — aturan program rekomendasi, progresi beban, perhitungan progres, streak, perlindungan streak, dan validasi latihan (akan disusun).
