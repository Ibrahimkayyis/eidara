///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsId = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.id,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <id>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$app$id app = Translations$app$id.internal(_root);
	late final Translations$splash$id splash = Translations$splash$id.internal(_root);
	late final Translations$common$id common = Translations$common$id.internal(_root);
	late final Translations$settings$id settings = Translations$settings$id.internal(_root);
	late final Translations$auth$id auth = Translations$auth$id.internal(_root);
	late final Translations$onboarding$id onboarding = Translations$onboarding$id.internal(_root);
	late final Translations$diagnostics$id diagnostics = Translations$diagnostics$id.internal(_root);
}

// Path: app
class Translations$app$id {
	Translations$app$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'Eidara'
	String get name => 'Eidara';

	/// id: 'BECOME WHO YOU CHOOSE TO BE.'
	String get tagline => 'BECOME WHO\nYOU CHOOSE\nTO BE.';

	/// id: 'BECOME WHO YOU CHOOSE TO BE.'
	String get taglineInline => 'BECOME WHO YOU CHOOSE TO BE.';

	/// id: 'Panduan latihan gym & pelacak progres — Walking Skeleton'
	String get subtitle => 'Panduan latihan gym & pelacak progres — Walking Skeleton';
}

// Path: splash
class Translations$splash$id {
	Translations$splash$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'Logo Eidara'
	String get logoSemantics => 'Logo Eidara';

	/// id: 'Gagal memuat aplikasi'
	String get errorTitle => 'Gagal memuat aplikasi';

	/// id: 'Terjadi kendala saat memeriksa sesi Anda. Silakan coba lagi.'
	String get errorSubtitle => 'Terjadi kendala saat memeriksa sesi Anda. Silakan coba lagi.';
}

// Path: common
class Translations$common$id {
	Translations$common$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'Memuat...'
	String get loading => 'Memuat...';

	/// id: 'Coba Lagi'
	String get retry => 'Coba Lagi';

	/// id: 'Kembali'
	String get back => 'Kembali';

	/// id: 'Keluar'
	String get logout => 'Keluar';

	/// id: 'DEV'
	String get devBadge => 'DEV';

	/// id: 'PROD'
	String get prodBadge => 'PROD';
}

// Path: settings
class Translations$settings$id {
	Translations$settings$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'Tema & Bahasa'
	String get title => 'Tema & Bahasa';

	/// id: 'Tema'
	String get themeLabel => 'Tema';

	/// id: 'Sistem'
	String get themeSystem => 'Sistem';

	/// id: 'Terang'
	String get themeLight => 'Terang';

	/// id: 'Gelap'
	String get themeDark => 'Gelap';

	/// id: 'Bahasa'
	String get languageLabel => 'Bahasa';

	/// id: 'Indonesia'
	String get langId => 'Indonesia';

	/// id: 'English'
	String get langEn => 'English';
}

// Path: auth
class Translations$auth$id {
	Translations$auth$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'MASUK.'
	String get title => 'MASUK.';

	/// id: 'Lanjutkan latihan dari titik terakhir Anda.'
	String get subtitle => 'Lanjutkan latihan dari titik terakhir Anda.';

	/// id: 'BUAT AKUN.'
	String get registerTitle => 'BUAT AKUN.';

	/// id: 'Become who you choose to be.'
	String get registerSubtitle => 'Become who you choose to be.';

	/// id: 'RESET KATA SANDI.'
	String get resetPasswordTitle => 'RESET KATA SANDI.';

	/// id: 'Masukkan email akun Anda dan kami akan mengirim tautan untuk mereset kata sandi.'
	String get resetPasswordSubtitle => 'Masukkan email akun Anda dan kami akan mengirim tautan untuk mereset kata sandi.';

	/// id: 'Kirim Tautan Reset'
	String get sendResetLink => 'Kirim Tautan Reset';

	/// id: 'Tautan reset terkirim'
	String get resetLinkSent => 'Tautan reset terkirim';

	/// id: 'Jika akun cocok dengan email ini, periksa kotak masuk Anda untuk petunjuk reset.'
	String get resetLinkSentDescription => 'Jika akun cocok dengan email ini, periksa kotak masuk Anda untuk petunjuk reset.';

	/// id: 'Belum menerima?'
	String get didntGetIt => 'Belum menerima?';

	/// id: 'Kirim ulang dalam ${seconds}d'
	String resendIn({required Object seconds}) => 'Kirim ulang dalam ${seconds}d';

	/// id: 'Kirim ulang'
	String get resendLink => 'Kirim ulang';

	/// id: 'Kembali ke Masuk'
	String get backToSignIn => 'Kembali ke Masuk';

	/// id: 'Nama Lengkap'
	String get fullNameLabel => 'Nama Lengkap';

	/// id: 'Nama lengkap Anda'
	String get fullNameHint => 'Nama lengkap Anda';

	/// id: 'Email'
	String get emailLabel => 'Email';

	/// id: 'kamu@contoh.com'
	String get emailHint => 'kamu@contoh.com';

	/// id: 'Kata Sandi'
	String get passwordLabel => 'Kata Sandi';

	/// id: 'Masukkan kata sandi Anda'
	String get passwordHint => 'Masukkan kata sandi Anda';

	/// id: 'Min. 8 karakter'
	String get registerPasswordHint => 'Min. 8 karakter';

	/// id: 'Konfirmasi Kata Sandi'
	String get confirmPasswordLabel => 'Konfirmasi Kata Sandi';

	/// id: 'Masukkan ulang kata sandi'
	String get confirmPasswordHint => 'Masukkan ulang kata sandi';

	/// id: 'Lihat'
	String get showPassword => 'Lihat';

	/// id: 'Sembunyi'
	String get hidePassword => 'Sembunyi';

	/// id: 'Lupa kata sandi?'
	String get forgotPassword => 'Lupa kata sandi?';

	/// id: 'Masuk'
	String get signIn => 'Masuk';

	/// id: 'Buat Akun'
	String get register => 'Buat Akun';

	/// id: 'atau lanjutkan dengan'
	String get orContinueWith => 'atau lanjutkan dengan';

	/// id: 'Baru di Eidara?'
	String get newToEidara => 'Baru di Eidara?';

	/// id: 'Buat Akun'
	String get createAccount => 'Buat Akun';

	/// id: 'Sudah punya akun?'
	String get alreadyHaveAccount => 'Sudah punya akun?';

	/// id: 'Google'
	String get googleShort => 'Google';

	/// id: 'Apple'
	String get appleShort => 'Apple';

	/// id: 'Belum punya akun? Daftar'
	String get switchToRegister => 'Belum punya akun? Daftar';

	/// id: 'Sudah punya akun? Masuk'
	String get switchToSignIn => 'Sudah punya akun? Masuk';

	/// id: 'Lanjutkan dengan Google'
	String get continueWithGoogle => 'Lanjutkan dengan Google';

	/// id: 'Lanjutkan dengan Apple'
	String get continueWithApple => 'Lanjutkan dengan Apple';

	/// id: 'Nama lengkap minimal 2 karakter.'
	String get invalidFullName => 'Nama lengkap minimal 2 karakter.';

	/// id: 'Format email tidak valid.'
	String get invalidEmail => 'Format email tidak valid.';

	/// id: 'Masukkan kata sandi Anda.'
	String get emptyPassword => 'Masukkan kata sandi Anda.';

	/// id: 'Kata sandi minimal 8 karakter.'
	String get invalidPassword => 'Kata sandi minimal 8 karakter.';

	/// id: 'Konfirmasi kata sandi tidak cocok.'
	String get passwordMismatch => 'Konfirmasi kata sandi tidak cocok.';

	/// id: 'Email atau kata sandi tidak sesuai. Silakan coba lagi.'
	String get authFailed => 'Email atau kata sandi tidak sesuai. Silakan coba lagi.';

	/// id: 'Halaman reset kata sandi segera tersedia.'
	String get forgotPasswordComingSoon => 'Halaman reset kata sandi segera tersedia.';

	/// id: 'Halaman pendaftaran akun segera tersedia.'
	String get createAccountComingSoon => 'Halaman pendaftaran akun segera tersedia.';

	/// id: 'Masuk sebagai: $email'
	String signedInAs({required Object email}) => 'Masuk sebagai: ${email}';

	late final Translations$auth$errors$id errors = Translations$auth$errors$id.internal(_root);
}

// Path: onboarding
class Translations$onboarding$id {
	Translations$onboarding$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'Lewati'
	String get skip => 'Lewati';

	/// id: 'Lanjutkan'
	String get continueAction => 'Lanjutkan';

	/// id: 'LANGKAH $current DARI $total · OPSIONAL'
	String stepOptional({required Object current, required Object total}) => 'LANGKAH ${current} DARI ${total} · OPSIONAL';

	/// id: 'LANGKAH $current DARI $total · ARAH LATIHAN'
	String stepTrainingDirection({required Object current, required Object total}) => 'LANGKAH ${current} DARI ${total} · ARAH LATIHAN';

	/// id: 'LANGKAH $current DARI $total · LEVEL PENGALAMAN'
	String stepExperienceLevel({required Object current, required Object total}) => 'LANGKAH ${current} DARI ${total} · LEVEL PENGALAMAN';

	/// id: 'LANGKAH $current DARI $total · TARGET & HARI MINGGUAN'
	String stepWeeklySchedule({required Object current, required Object total}) => 'LANGKAH ${current} DARI ${total} · TARGET & HARI MINGGUAN';

	/// id: 'LANGKAH $current DARI $total · PROGRAM REKOMENDASI'
	String stepRecommendedProgram({required Object current, required Object total}) => 'LANGKAH ${current} DARI ${total} · PROGRAM REKOMENDASI';

	late final Translations$onboarding$preview$id preview = Translations$onboarding$preview$id.internal(_root);
	late final Translations$onboarding$welcome$id welcome = Translations$onboarding$welcome$id.internal(_root);
	late final Translations$onboarding$builder$id builder = Translations$onboarding$builder$id.internal(_root);
	late final Translations$onboarding$catalogPicker$id catalogPicker = Translations$onboarding$catalogPicker$id.internal(_root);
	late final Translations$onboarding$schedule$id schedule = Translations$onboarding$schedule$id.internal(_root);
	late final Translations$onboarding$level$id level = Translations$onboarding$level$id.internal(_root);
	late final Translations$onboarding$goal$id goal = Translations$onboarding$goal$id.internal(_root);
	late final Translations$onboarding$profile$id profile = Translations$onboarding$profile$id.internal(_root);
}

// Path: diagnostics
class Translations$diagnostics$id {
	Translations$diagnostics$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'VALIDASI STACK'
	String get title => 'VALIDASI STACK';

	/// id: 'Verifikasi end-to-end Walking Skeleton sebelum pengembangan fitur P0.'
	String get subtitle => 'Verifikasi end-to-end Walking Skeleton sebelum pengembangan fitur P0.';

	/// id: 'UI, ScreenUtil & Shimmer'
	String get shimmerTitle => 'UI, ScreenUtil & Shimmer';

	/// id: 'Toggle Skeleton Shimmer'
	String get shimmerToggle => 'Toggle Skeleton Shimmer';

	/// id: 'Hive CE Local-First'
	String get hiveTitle => 'Hive CE Local-First';

	/// id: 'Simpan aggregate sesi + set dengan stable ID, await write, dan flush().'
	String get hiveDescription => 'Simpan aggregate sesi + set dengan stable ID, await write, dan flush().';

	/// id: 'Simpan & Flush Sesi Uji'
	String get hiveSave => 'Simpan & Flush Sesi Uji';

	/// id: 'Baca Ulang dari Hive'
	String get hiveReload => 'Baca Ulang dari Hive';

	/// id: 'Belum ada record uji di Hive CE untuk akun ini.'
	String get hiveEmpty => 'Belum ada record uji di Hive CE untuk akun ini.';

	/// id: 'Tersimpan lokal: $count record (terakhir: $id)'
	String hiveSaved({required Object count, required Object id}) => 'Tersimpan lokal: ${count} record (terakhir: ${id})';

	/// id: 'Firestore Offline Sync'
	String get firestoreTitle => 'Firestore Offline Sync';

	/// id: 'Tulis dokumen ke users/{uid}/diagnostics/{id}. Uji dalam mode pesawat lalu online kembali.'
	String get firestoreDescription => 'Tulis dokumen ke users/{uid}/diagnostics/{id}. Uji dalam mode pesawat lalu online kembali.';

	/// id: 'Tulis Dokumen Uji'
	String get firestoreWrite => 'Tulis Dokumen Uji';

	/// id: 'Status terakhir: $status'
	String firestoreStatus({required Object status}) => 'Status terakhir: ${status}';

	/// id: 'Timer Istirahat & Notifikasi Lokal'
	String get timerTitle => 'Timer Istirahat & Notifikasi Lokal';

	/// id: 'Timer berbasis timestamp (restEndsAtUtc) + jadwal notifikasi lokal 15 detik.'
	String get timerDescription => 'Timer berbasis timestamp (restEndsAtUtc) + jadwal notifikasi lokal 15 detik.';

	/// id: 'Mulai Timer 15 Detik'
	String get timerStart => 'Mulai Timer 15 Detik';

	/// id: 'Batalkan Timer'
	String get timerCancel => 'Batalkan Timer';

	/// id: 'Sisa waktu: $seconds detik'
	String timerRemaining({required Object seconds}) => 'Sisa waktu: ${seconds} detik';

	/// id: 'Timer tidak aktif'
	String get timerIdle => 'Timer tidak aktif';

	/// id: 'Waktu istirahat selesai!'
	String get timerDone => 'Waktu istirahat selesai!';

	/// id: 'Izin notifikasi ditolak; countdown dalam aplikasi tetap aktif.'
	String get timerPermissionDenied => 'Izin notifikasi ditolak; countdown dalam aplikasi tetap aktif.';

	/// id: 'Firebase Crashlytics'
	String get crashlyticsTitle => 'Firebase Crashlytics';

	/// id: 'Kirim laporan error non-fatal atau test crash ke konsol Firebase (khusus DEV).'
	String get crashlyticsDescription => 'Kirim laporan error non-fatal atau test crash ke konsol Firebase (khusus DEV).';

	/// id: 'Kirim Non-Fatal Error'
	String get crashlyticsNonFatal => 'Kirim Non-Fatal Error';

	/// id: 'Picu Test Crash'
	String get crashlyticsTestCrash => 'Picu Test Crash';

	/// id: 'Laporan non-fatal berhasil dikirim ke Crashlytics.'
	String get crashlyticsSent => 'Laporan non-fatal berhasil dikirim ke Crashlytics.';
}

// Path: auth.errors
class Translations$auth$errors$id {
	Translations$auth$errors$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'Email atau kata sandi tidak sesuai. Silakan coba lagi.'
	String get invalidCredential => 'Email atau kata sandi tidak sesuai. Silakan coba lagi.';

	/// id: 'Email ini sudah terdaftar. Silakan masuk atau reset kata sandi.'
	String get emailAlreadyInUse => 'Email ini sudah terdaftar. Silakan masuk atau reset kata sandi.';

	/// id: 'Kata sandi terlalu lemah. Gunakan minimal 8 karakter dengan kombinasi yang lebih kuat.'
	String get weakPassword => 'Kata sandi terlalu lemah. Gunakan minimal 8 karakter dengan kombinasi yang lebih kuat.';

	/// id: 'Format email tidak valid.'
	String get invalidEmail => 'Format email tidak valid.';

	/// id: 'Tidak ada koneksi internet. Login pertama dan reset kata sandi memerlukan internet.'
	String get networkError => 'Tidak ada koneksi internet. Login pertama dan reset kata sandi memerlukan internet.';

	/// id: 'Terlalu banyak percobaan. Silakan tunggu beberapa menit lalu coba lagi.'
	String get tooManyRequests => 'Terlalu banyak percobaan. Silakan tunggu beberapa menit lalu coba lagi.';

	/// id: 'Akun ini dinonaktifkan. Hubungi dukungan untuk bantuan lebih lanjut.'
	String get userDisabled => 'Akun ini dinonaktifkan. Hubungi dukungan untuk bantuan lebih lanjut.';

	/// id: 'Email ini sudah terhubung dengan metode masuk lain. Gunakan metode masuk sebelumnya.'
	String get accountExistsWithDifferentCredential => 'Email ini sudah terhubung dengan metode masuk lain. Gunakan metode masuk sebelumnya.';

	/// id: 'Masuk dengan Apple hanya tersedia pada perangkat Apple (iOS).'
	String get unsupportedPlatform => 'Masuk dengan Apple hanya tersedia pada perangkat Apple (iOS).';

	/// id: 'Konfigurasi Google Sign-In belum lengkap. Silakan coba lagi nanti.'
	String get googleConfigError => 'Konfigurasi Google Sign-In belum lengkap. Silakan coba lagi nanti.';

	/// id: 'Autentikasi gagal. Silakan coba lagi.'
	String get generic => 'Autentikasi gagal. Silakan coba lagi.';
}

// Path: onboarding.preview
class Translations$onboarding$preview$id {
	Translations$onboarding$preview$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: '$days Hari / Mgg'
	String daysPerWeekChip({required Object days}) => '${days} Hari / Mgg';

	/// id: '$day · SESI $letter'
	String sessionLabel({required Object day, required Object letter}) => '${day} · SESI ${letter}';

	/// id: '$count gerakan · istirahat ${restSeconds}d'
	String sessionMeta({required Object count, required Object restSeconds}) => '${count} gerakan · istirahat ${restSeconds}d';

	/// id: '+ $count lainnya'
	String moreExercises({required Object count}) => '+ ${count} lainnya';

	/// id: 'istirahat ${restSeconds}d'
	String restDurationShort({required Object restSeconds}) => 'istirahat ${restSeconds}d';

	/// id: 'Panduan latihan umum — bukan saran medis. Mulai dari beban ringan dan utamakan teknik yang benar.'
	String get disclaimer => 'Panduan latihan umum — bukan saran medis. Mulai dari beban ringan dan utamakan teknik yang benar.';

	/// id: 'Mulai Program Ini'
	String get startProgram => 'Mulai Program Ini';

	/// id: 'Sesuaikan Program Ini'
	String get customizePlan => 'Sesuaikan Program Ini';

	/// id: '$count Gerakan'
	String exercisesCountPill({required Object count}) => '${count} Gerakan';

	/// id: '$sets Total Set'
	String totalSetsPill({required Object sets}) => '${sets} Total Set';

	/// id: '~$minutes mnt'
	String estimatedMinutesPill({required Object minutes}) => '~${minutes} mnt';

	/// id: 'Panduan'
	String get guideButton => 'Panduan';

	/// id: 'Panduan gerakan $name akan tersedia di katalog lengkap.'
	String guideComingSoon({required Object name}) => 'Panduan gerakan ${name} akan tersedia di katalog lengkap.';

	/// id: 'Sesuaikan Sesi Ini'
	String get customizeSession => 'Sesuaikan Sesi Ini';

	/// id: 'Tutup detail sesi'
	String get closeSheetSemantics => 'Tutup detail sesi';

	late final Translations$onboarding$preview$muscles$id muscles = Translations$onboarding$preview$muscles$id.internal(_root);
	late final Translations$onboarding$preview$equipment$id equipment = Translations$onboarding$preview$equipment$id.internal(_root);
	late final Translations$onboarding$preview$equipmentDetail$id equipmentDetail = Translations$onboarding$preview$equipmentDetail$id.internal(_root);
	late final Translations$onboarding$preview$dayAbbrev$id dayAbbrev = Translations$onboarding$preview$dayAbbrev$id.internal(_root);
	late final Translations$onboarding$preview$goalChip$id goalChip = Translations$onboarding$preview$goalChip$id.internal(_root);
	late final Translations$onboarding$preview$levelChip$id levelChip = Translations$onboarding$preview$levelChip$id.internal(_root);
	late final Translations$onboarding$preview$titles$id titles = Translations$onboarding$preview$titles$id.internal(_root);
	late final Translations$onboarding$preview$sessionFocus$id sessionFocus = Translations$onboarding$preview$sessionFocus$id.internal(_root);
}

// Path: onboarding.welcome
class Translations$onboarding$welcome$id {
	Translations$onboarding$welcome$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'SELAMAT DATANG DI EIDARA.'
	String get title => 'SELAMAT DATANG\nDI EIDARA.';

	/// id: 'Jadilah sosok yang Anda pilih. Rencana latihan, pencatatan offline, dan streak mingguan Anda sudah siap.'
	String get subtitle => 'Jadilah sosok yang Anda pilih. Rencana latihan, pencatatan offline, dan streak mingguan Anda sudah siap.';

	/// id: 'TUJUAN'
	String get goalLabel => 'TUJUAN';

	/// id: 'TARGET'
	String get targetLabel => 'TARGET';

	/// id: 'Fleksibel'
	String get goalFlexible => 'Fleksibel';

	/// id: '${days}× / minggu'
	String targetPerWeek({required Object days}) => '${days}× / minggu';

	/// id: 'Anda dapat mengubah tujuan, jadwal, atau satuan kapan saja.'
	String get footerNote => 'Anda dapat mengubah tujuan, jadwal, atau satuan kapan saja.';

	/// id: 'Buka Dasbor'
	String get goToDashboard => 'Buka Dasbor';
}

// Path: onboarding.builder
class Translations$onboarding$builder$id {
	Translations$onboarding$builder$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'PEMBUAT PROGRAM'
	String get screenTitle => 'PEMBUAT PROGRAM';

	/// id: 'NAMA PROGRAM'
	String get programNameLabel => 'NAMA PROGRAM';

	/// id: '${count}× / mgg · Salinan Kustom'
	String customCopyMeta({required Object count}) => '${count}× / mgg · Salinan Kustom';

	/// id: '$title (Salinan)'
	String copyNameTemplate({required Object title}) => '${title} (Salinan)';

	/// id: 'Ubah'
	String get editAction => 'Ubah';

	/// id: 'Selesai'
	String get doneAction => 'Selesai';

	/// id: '$day · $letter'
	String dayTabLabel({required Object day, required Object letter}) => '${day} · ${letter}';

	/// id: '+ Hari'
	String get addDay => '+ Hari';

	/// id: '$count gerakan'
	String exercisesCount({required Object count}) => '${count} gerakan';

	/// id: 'SET'
	String get setsLabel => 'SET';

	/// id: 'REP'
	String get repsLabel => 'REP';

	/// id: 'BEBAN'
	String get loadLabel => 'BEBAN';

	/// id: 'EST.'
	String get estBadge => 'EST.';

	/// id: 'ISTIRAHAT'
	String get restLabel => 'ISTIRAHAT';

	/// id: 'BB'
	String get bodyweightShort => 'BB';

	/// id: '$count gerakan · Seret ⋮⋮ untuk ubah urutan atau ketuk sel untuk edit'
	String reorderHint({required Object count}) => '${count} gerakan · Seret ⋮⋮ untuk ubah urutan atau ketuk sel untuk edit';

	/// id: '+ Tambah Gerakan dari Katalog'
	String get addExerciseFromCatalog => '+ Tambah Gerakan dari Katalog';

	/// id: 'Simpan & Aktifkan Program'
	String get saveAndActivate => 'Simpan & Aktifkan Program';

	/// id: 'Estimasi beban dikalibrasi dari profil Anda · Dapat diubah kapan saja'
	String get footerNote => 'Estimasi beban dikalibrasi dari profil Anda · Dapat diubah kapan saja';

	/// id: 'Opsi program lainnya'
	String get moreOptionsSemantics => 'Opsi program lainnya';

	/// id: 'Hapus $name'
	String removeExerciseSemantics({required Object name}) => 'Hapus ${name}';

	/// id: 'Reset ke Rekomendasi'
	String get resetToRecommended => 'Reset ke Rekomendasi';

	/// id: 'Hapus Hari Ini'
	String get deleteSession => 'Hapus Hari Ini';

	/// id: 'OPSI SESI & PROGRAM'
	String get optionsEyebrow => 'OPSI SESI & PROGRAM';

	/// id: '$dayTab — $title'
	String optionsSessionHeader({required Object dayTab, required Object title}) => '${dayTab} — ${title}';

	/// id: 'Ubah Nama Sesi'
	String get renameSessionTitle => 'Ubah Nama Sesi';

	/// id: 'Ubah judul atau hari latihan yang ditetapkan'
	String get renameSessionSubtitle => 'Ubah judul atau hari latihan yang ditetapkan';

	/// id: 'Duplikasi Sesi'
	String get duplicateSessionTitle => 'Duplikasi Sesi';

	/// id: 'Salin gerakan, set, dan timer istirahat'
	String get duplicateSessionSubtitle => 'Salin gerakan, set, dan timer istirahat';

	/// id: 'Hitung Ulang Est. Beban'
	String get recalculateLoadsTitle => 'Hitung Ulang Est. Beban';

	/// id: 'Perbarui beban awal dari profil Anda'
	String get recalculateLoadsSubtitle => 'Perbarui beban awal dari profil Anda';

	/// id: 'Estimasi beban awal diperbarui.'
	String get recalculateLoadsDone => 'Estimasi beban awal diperbarui.';

	/// id: 'Reset ke Default Template'
	String get resetDefaultsTitle => 'Reset ke Default Template';

	/// id: 'Pulihkan gerakan & target awal'
	String get resetDefaultsSubtitle => 'Pulihkan gerakan & target awal';

	/// id: 'Hapus Sesi ($dayTab)'
	String deleteSessionTitle({required Object dayTab}) => 'Hapus Sesi (${dayTab})';

	/// id: 'Memerlukan minimal 1 sesi dalam program'
	String get deleteSessionSubtitle => 'Memerlukan minimal 1 sesi dalam program';

	/// id: 'Buang Perubahan'
	String get discardChangesTitle => 'Buang Perubahan';

	/// id: 'Keluar dari pembuat tanpa menyimpan draf'
	String get discardChangesSubtitle => 'Keluar dari pembuat tanpa menyimpan draf';

	/// id: 'Judul Sesi'
	String get sessionTitleLabel => 'Judul Sesi';

	/// id: 'Hari Latihan'
	String get assignedDayLabel => 'Hari Latihan';

	/// id: 'Tutup opsi'
	String get closeOptionsSemantics => 'Tutup opsi';

	/// id: 'UBAH GERAKAN'
	String get editExerciseTitle => 'UBAH GERAKAN';

	/// id: 'Beban Awal (kg)'
	String get loadKgLabel => 'Beban Awal (kg)';

	/// id: 'Kosongkan untuk berat badan'
	String get loadOptionalHint => 'Kosongkan untuk berat badan';

	/// id: 'Terapkan Perubahan'
	String get applyChanges => 'Terapkan Perubahan';

	/// id: 'Batal'
	String get cancelAction => 'Batal';

	/// id: 'KATALOG GERAKAN'
	String get catalogTitle => 'KATALOG GERAKAN';

	/// id: 'Cari gerakan...'
	String get catalogSearchHint => 'Cari gerakan...';

	/// id: 'Tidak ada gerakan yang cocok.'
	String get catalogEmpty => 'Tidak ada gerakan yang cocok.';

	/// id: 'Belum ada gerakan di sesi ini. Tambahkan minimal satu gerakan untuk menyimpan.'
	String get emptySessionHint => 'Belum ada gerakan di sesi ini. Tambahkan minimal satu gerakan untuk menyimpan.';

	/// id: 'Masukkan nama program terlebih dahulu.'
	String get validationNameEmpty => 'Masukkan nama program terlebih dahulu.';

	/// id: 'Setiap sesi harus memiliki minimal satu gerakan.'
	String get validationEmptySession => 'Setiap sesi harus memiliki minimal satu gerakan.';

	late final Translations$onboarding$builder$dayShortTitle$id dayShortTitle = Translations$onboarding$builder$dayShortTitle$id.internal(_root);
	late final Translations$onboarding$builder$titlesInline$id titlesInline = Translations$onboarding$builder$titlesInline$id.internal(_root);
}

// Path: onboarding.catalogPicker
class Translations$onboarding$catalogPicker$id {
	Translations$onboarding$catalogPicker$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'TAMBAH GERAKAN'
	String get screenTitle => 'TAMBAH GERAKAN';

	/// id: 'Reset'
	String get resetAction => 'Reset';

	/// id: 'Tutup katalog gerakan'
	String get closeSemantics => 'Tutup katalog gerakan';

	/// id: 'Cari nama atau sinonim (mis. RDL, dada)...'
	String get searchHint => 'Cari nama atau sinonim (mis. RDL, dada)...';

	late final Translations$onboarding$catalogPicker$categories$id categories = Translations$onboarding$catalogPicker$categories$id.internal(_root);

	/// id: 'Semua'
	String get filterAll => 'Semua';

	/// id: 'Alat: $value'
	String equipmentFilter({required Object value}) => 'Alat: ${value}';

	/// id: 'Level: $value'
	String levelFilter({required Object value}) => 'Level: ${value}';

	/// id: 'Tipe: $value'
	String typeFilter({required Object value}) => 'Tipe: ${value}';

	/// id: 'Compound'
	String get typeCompound => 'Compound';

	/// id: 'Isolasi'
	String get typeIsolation => 'Isolasi';

	/// id: 'Beban'
	String get trackingLoad => 'Beban';

	/// id: 'BB'
	String get trackingBw => 'BB';

	/// id: '$category · $count GERAKAN · OFFLINE'
	String resultsSummary({required Object category, required Object count}) => '${category} · ${count} GERAKAN · OFFLINE';

	/// id: '$count dipilih'
	String selectedCount({required Object count}) => '${count} dipilih';

	/// id: 'Di Sesi'
	String get inSessionBadge => 'Di Sesi';

	/// id: 'Pilih $name'
	String selectExerciseSemantics({required Object name}) => 'Pilih ${name}';

	/// id: 'Batal pilih $name'
	String deselectExerciseSemantics({required Object name}) => 'Batal pilih ${name}';

	/// id: 'Tambah 1 Gerakan ke $session'
	String addSingleCta({required Object session}) => 'Tambah 1 Gerakan ke ${session}';

	/// id: 'Tambah $count Gerakan ke $session'
	String addMultipleCta({required Object count, required Object session}) => 'Tambah ${count} Gerakan ke ${session}';

	/// id: 'Pilih Gerakan untuk Ditambahkan'
	String get selectToAddCta => 'Pilih Gerakan untuk Ditambahkan';

	/// id: 'Katalog offline · Ketuk Panduan ↗ untuk demo gerakan MuscleWiki'
	String get footerNote => 'Katalog offline · Ketuk Panduan ↗ untuk demo gerakan MuscleWiki';

	/// id: 'Tidak ada gerakan yang cocok dengan filter.'
	String get emptyState => 'Tidak ada gerakan yang cocok dengan filter.';
}

// Path: onboarding.schedule
class Translations$onboarding$schedule$id {
	Translations$onboarding$schedule$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'JADWAL MINGGUAN.'
	String get title => 'JADWAL MINGGUAN.';

	/// id: 'Menetapkan target streak mingguan (Sen–Min) dan pengingat latihan.'
	String get subtitle => 'Menetapkan target streak mingguan (Sen–Min) dan pengingat latihan.';

	/// id: 'Pilihan Cepat'
	String get quickPresetsLabel => 'Pilihan Cepat';

	/// id: '$days Hari'
	String presetDays({required Object days}) => '${days} Hari';

	/// id: 'Kustom (1–7 hari)'
	String get customLabel => 'Kustom (1–7 hari)';

	/// id: '$days / mgg'
	String perWeekValue({required Object days}) => '${days} / mgg';

	/// id: 'Kurangi hari latihan mingguan'
	String get decreaseDaysSemantics => 'Kurangi hari latihan mingguan';

	/// id: 'Tambah hari latihan mingguan'
	String get increaseDaysSemantics => 'Tambah hari latihan mingguan';

	/// id: 'Hari Latihan ($count dipilih)'
	String trainingDaysLabel({required Object count}) => 'Hari Latihan (${count} dipilih)';

	late final Translations$onboarding$schedule$dayShort$id dayShort = Translations$onboarding$schedule$dayShort$id.internal(_root);
	late final Translations$onboarding$schedule$dayFull$id dayFull = Translations$onboarding$schedule$dayFull$id.internal(_root);

	/// id: 'SPLIT REKOMENDASI · $split'
	String recommendedSplitPrefix({required Object split}) => 'SPLIT REKOMENDASI · ${split}';

	late final Translations$onboarding$schedule$splits$id splits = Translations$onboarding$schedule$splits$id.internal(_root);

	/// id: 'Jarak pemulihan optimal untuk $goal tingkat $level. Latihan di hari lain tetap dihitung ke target mingguan Anda.'
	String splitDescriptionWithContext({required Object goal, required Object level}) => 'Jarak pemulihan optimal untuk ${goal} tingkat ${level}. Latihan di hari lain tetap dihitung ke target mingguan Anda.';

	/// id: 'Target latihan mingguan kustom Anda. Latihan di hari lain tetap dihitung ke target mingguan Anda.'
	String get splitDescriptionCustom => 'Target latihan mingguan kustom Anda. Latihan di hari lain tetap dihitung ke target mingguan Anda.';

	/// id: 'Jarak pemulihan optimal untuk rutinitas mingguan Anda. Latihan di hari lain tetap dihitung ke target mingguan Anda.'
	String get splitDescriptionFallback => 'Jarak pemulihan optimal untuk rutinitas mingguan Anda. Latihan di hari lain tetap dihitung ke target mingguan Anda.';

	late final Translations$onboarding$schedule$goalLower$id goalLower = Translations$onboarding$schedule$goalLower$id.internal(_root);
	late final Translations$onboarding$schedule$levelLower$id levelLower = Translations$onboarding$schedule$levelLower$id.internal(_root);

	/// id: 'Buat Program Saya'
	String get generatePlan => 'Buat Program Saya';
}

// Path: onboarding.level
class Translations$onboarding$level$id {
	Translations$onboarding$level$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'PENGALAMAN ANDA.'
	String get title => 'PENGALAMAN ANDA.';

	/// id: 'Digunakan untuk menyesuaikan volume mingguan, pemulihan, dan kompleksitas gerakan.'
	String get subtitle => 'Digunakan untuk menyesuaikan volume mingguan, pemulihan, dan kompleksitas gerakan.';

	/// id: 'Pemula'
	String get beginnerTitle => 'Pemula';

	/// id: 'Baru mulai atau < 6 bulan'
	String get beginnerDuration => 'Baru mulai atau < 6 bulan';

	/// id: 'Gerakan dasar terpandu, timer istirahat jelas, dan progres bertahap.'
	String get beginnerDescription => 'Gerakan dasar terpandu, timer istirahat jelas, dan progres bertahap.';

	/// id: 'Menengah'
	String get intermediateTitle => 'Menengah';

	/// id: '6 – 24 bulan latihan rutin'
	String get intermediateDuration => '6 – 24 bulan latihan rutin';

	/// id: 'Volume gerakan compound & isolasi seimbang lintas hari latihan.'
	String get intermediateDescription => 'Volume gerakan compound & isolasi seimbang lintas hari latihan.';

	/// id: 'Mahir'
	String get advancedTitle => 'Mahir';

	/// id: '2+ tahun latihan terstruktur'
	String get advancedDuration => '2+ tahun latihan terstruktur';

	/// id: 'Volume set mingguan lebih tinggi dengan spesialisasi kelompok otot.'
	String get advancedDescription => 'Volume set mingguan lebih tinggi dengan spesialisasi kelompok otot.';
}

// Path: onboarding.goal
class Translations$onboarding$goal$id {
	Translations$onboarding$goal$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'PILIH TUJUAN ANDA.'
	String get title => 'PILIH TUJUAN ANDA.';

	/// id: 'Pilih template program terpandu, atau susun jadwal latihan Anda sendiri.'
	String get subtitle => 'Pilih template program terpandu, atau susun jadwal latihan Anda sendiri.';

	/// id: 'Bulking'
	String get bulkingTitle => 'Bulking';

	/// id: 'Bangun massa otot & kekuatan dengan pola latihan progressive overload.'
	String get bulkingDescription => 'Bangun massa otot & kekuatan dengan pola latihan progressive overload.';

	/// id: 'Hipertrofi · Progressive Overload'
	String get bulkingTag => 'Hipertrofi · Progressive Overload';

	/// id: 'Cutting'
	String get cuttingTitle => 'Cutting';

	/// id: 'Pertahankan kekuatan otot dengan volume latihan yang berkelanjutan.'
	String get cuttingDescription => 'Pertahankan kekuatan otot dengan volume latihan yang berkelanjutan.';

	/// id: 'Pertahankan Kekuatan · Efisien'
	String get cuttingTag => 'Pertahankan Kekuatan · Efisien';

	/// id: 'Susun Sendiri'
	String get customTitle => 'Susun Sendiri';

	/// id: 'Buat sesi, gerakan, set, repetisi, dan timer istirahat sesuai kebutuhan.'
	String get customDescription => 'Buat sesi, gerakan, set, repetisi, dan timer istirahat sesuai kebutuhan.';

	/// id: 'Pembuat Program Custom'
	String get customTag => 'Pembuat Program Custom';
}

// Path: onboarding.profile
class Translations$onboarding$profile$id {
	Translations$onboarding$profile$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'PROFIL ANDA.'
	String get title => 'PROFIL ANDA.';

	/// id: 'Opsional — membantu memperkirakan beban awal yang aman. Bisa diubah atau dikosongkan kapan saja.'
	String get subtitle => 'Opsional — membantu memperkirakan beban awal yang aman. Bisa diubah atau dikosongkan kapan saja.';

	/// id: 'Satuan'
	String get unitsLabel => 'Satuan';

	/// id: 'Metrik (cm / kg)'
	String get metricOption => 'Metrik (cm / kg)';

	/// id: 'Imperial (ft / lbs)'
	String get imperialOption => 'Imperial (ft / lbs)';

	/// id: 'Gender (Opsional)'
	String get genderLabel => 'Gender (Opsional)';

	/// id: 'Laki-laki'
	String get genderMale => 'Laki-laki';

	/// id: 'Perempuan'
	String get genderFemale => 'Perempuan';

	/// id: 'Lewati'
	String get genderSkip => 'Lewati';

	/// id: 'Tinggi Badan (Opsional)'
	String get heightLabel => 'Tinggi Badan (Opsional)';

	/// id: 'Berat Badan (Opsional)'
	String get weightLabel => 'Berat Badan (Opsional)';

	/// id: 'cm'
	String get unitCm => 'cm';

	/// id: 'ft'
	String get unitFt => 'ft';

	/// id: 'kg'
	String get unitKg => 'kg';

	/// id: 'lbs'
	String get unitLbs => 'lbs';

	/// id: 'Disimpan secara pribadi di perangkat Anda. Hanya digunakan untuk estimasi beban.'
	String get privacyNote => 'Disimpan secara pribadi di perangkat Anda. Hanya digunakan untuk estimasi beban.';

	/// id: 'Masukkan angka yang valid.'
	String get invalidNumber => 'Masukkan angka yang valid.';

	/// id: 'Masukkan tinggi antara 100 – 250 cm.'
	String get heightOutOfRangeMetric => 'Masukkan tinggi antara 100 – 250 cm.';

	/// id: 'Masukkan tinggi antara 3.28 – 8.20 ft.'
	String get heightOutOfRangeImperial => 'Masukkan tinggi antara 3.28 – 8.20 ft.';

	/// id: 'Masukkan berat antara 30 – 300 kg.'
	String get weightOutOfRangeMetric => 'Masukkan berat antara 30 – 300 kg.';

	/// id: 'Masukkan berat antara 66.1 – 661.4 lbs.'
	String get weightOutOfRangeImperial => 'Masukkan berat antara 66.1 – 661.4 lbs.';
}

// Path: onboarding.preview.muscles
class Translations$onboarding$preview$muscles$id {
	Translations$onboarding$preview$muscles$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'Paha Depan'
	String get quads => 'Paha Depan';

	/// id: 'Dada'
	String get chest => 'Dada';

	/// id: 'Punggung'
	String get back => 'Punggung';

	/// id: 'Bahu'
	String get shoulders => 'Bahu';

	/// id: 'Core'
	String get core => 'Core';

	/// id: 'Hamstring'
	String get hamstrings => 'Hamstring';

	/// id: 'Glutes'
	String get glutes => 'Glutes';

	/// id: 'Betis'
	String get calves => 'Betis';

	/// id: 'Bisep'
	String get biceps => 'Bisep';

	/// id: 'Trisep'
	String get triceps => 'Trisep';

	/// id: 'Mobilitas'
	String get mobility => 'Mobilitas';
}

// Path: onboarding.preview.equipment
class Translations$onboarding$preview$equipment$id {
	Translations$onboarding$preview$equipment$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'Barbel'
	String get barbell => 'Barbel';

	/// id: 'Kabel'
	String get cable => 'Kabel';

	/// id: 'DB'
	String get dumbbell => 'DB';

	/// id: 'Mesin'
	String get machine => 'Mesin';

	/// id: 'Berat Badan'
	String get bodyweight => 'Berat Badan';
}

// Path: onboarding.preview.equipmentDetail
class Translations$onboarding$preview$equipmentDetail$id {
	Translations$onboarding$preview$equipmentDetail$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'Barbel Compound'
	String get barbellCompound => 'Barbel Compound';

	/// id: 'Barbel Isolasi'
	String get barbellIsolation => 'Barbel Isolasi';

	/// id: 'Mesin Kabel'
	String get cableMachine => 'Mesin Kabel';

	/// id: 'Dumbbell Compound'
	String get dumbbellCompound => 'Dumbbell Compound';

	/// id: 'Dumbbell Isolasi'
	String get dumbbellIsolation => 'Dumbbell Isolasi';

	/// id: 'Mesin Compound'
	String get machineCompound => 'Mesin Compound';

	/// id: 'Mesin Isolasi'
	String get machineIsolation => 'Mesin Isolasi';

	/// id: 'Berat Badan'
	String get bodyweight => 'Berat Badan';
}

// Path: onboarding.preview.dayAbbrev
class Translations$onboarding$preview$dayAbbrev$id {
	Translations$onboarding$preview$dayAbbrev$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'SEN'
	String get mon => 'SEN';

	/// id: 'SEL'
	String get tue => 'SEL';

	/// id: 'RAB'
	String get wed => 'RAB';

	/// id: 'KAM'
	String get thu => 'KAM';

	/// id: 'JUM'
	String get fri => 'JUM';

	/// id: 'SAB'
	String get sat => 'SAB';

	/// id: 'MIN'
	String get sun => 'MIN';
}

// Path: onboarding.preview.goalChip
class Translations$onboarding$preview$goalChip$id {
	Translations$onboarding$preview$goalChip$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'Bulking'
	String get bulking => 'Bulking';

	/// id: 'Cutting'
	String get cutting => 'Cutting';

	/// id: 'Susun Sendiri'
	String get custom => 'Susun Sendiri';
}

// Path: onboarding.preview.levelChip
class Translations$onboarding$preview$levelChip$id {
	Translations$onboarding$preview$levelChip$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'Pemula'
	String get beginner => 'Pemula';

	/// id: 'Menengah'
	String get intermediate => 'Menengah';

	/// id: 'Mahir'
	String get advanced => 'Mahir';
}

// Path: onboarding.preview.titles
class Translations$onboarding$preview$titles$id {
	Translations$onboarding$preview$titles$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'FONDASI FULL BODY.'
	String get fullBodyFoundation => 'FONDASI\nFULL BODY.';

	/// id: 'ESENSI FULL BODY.'
	String get fullBodyEssentials => 'ESENSI\nFULL BODY.';

	/// id: 'KONDISI FULL BODY.'
	String get fullBodyConditioning => 'KONDISI\nFULL BODY.';

	/// id: 'KEKUATAN UPPER / LOWER.'
	String get upperLowerStrength => 'KEKUATAN\nUPPER / LOWER.';

	/// id: 'DEFINISI UPPER / LOWER.'
	String get upperLowerCut => 'DEFINISI\nUPPER / LOWER.';

	/// id: 'UPPER LOWER + PPL.'
	String get hybridPplSplit => 'UPPER LOWER\n+ PPL.';

	/// id: 'PUSH PULL LEGS.'
	String get pushPullLegs => 'PUSH PULL\nLEGS.';

	/// id: 'PPL + PEMULIHAN AKTIF.'
	String get pplActiveRecovery => 'PPL + PEMULIHAN\nAKTIF.';
}

// Path: onboarding.preview.sessionFocus
class Translations$onboarding$preview$sessionFocus$id {
	Translations$onboarding$preview$sessionFocus$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'Full Body — Fokus Squat & Push'
	String get fullBodySquatPush => 'Full Body — Fokus Squat & Push';

	/// id: 'Full Body — Fokus Hinge & Bahu'
	String get fullBodyHingeOverhead => 'Full Body — Fokus Hinge & Bahu';

	/// id: 'Full Body — Fokus Kaki & Incline'
	String get fullBodyLegsIncline => 'Full Body — Fokus Kaki & Incline';

	/// id: 'Tubuh Atas — Kekuatan Push & Pull'
	String get upperStrength => 'Tubuh Atas — Kekuatan Push & Pull';

	/// id: 'Tubuh Bawah — Squat & Hinge'
	String get lowerStrength => 'Tubuh Bawah — Squat & Hinge';

	/// id: 'Tubuh Atas — Volume & Bahu'
	String get upperHypertrophy => 'Tubuh Atas — Volume & Bahu';

	/// id: 'Tubuh Bawah — Paha, Glutes & Core'
	String get lowerHypertrophy => 'Tubuh Bawah — Paha, Glutes & Core';

	/// id: 'Push — Dada, Bahu & Trisep'
	String get pushFocus => 'Push — Dada, Bahu & Trisep';

	/// id: 'Pull — Punggung, Bahu Belakang & Bisep'
	String get pullFocus => 'Pull — Punggung, Bahu Belakang & Bisep';

	/// id: 'Kaki — Paha Depan, Belakang & Betis'
	String get legsFocus => 'Kaki — Paha Depan, Belakang & Betis';

	/// id: 'Pemulihan Aktif — Mobilitas & Core'
	String get activeRecovery => 'Pemulihan Aktif — Mobilitas & Core';
}

// Path: onboarding.builder.dayShortTitle
class Translations$onboarding$builder$dayShortTitle$id {
	Translations$onboarding$builder$dayShortTitle$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'Sen'
	String get mon => 'Sen';

	/// id: 'Sel'
	String get tue => 'Sel';

	/// id: 'Rab'
	String get wed => 'Rab';

	/// id: 'Kam'
	String get thu => 'Kam';

	/// id: 'Jum'
	String get fri => 'Jum';

	/// id: 'Sab'
	String get sat => 'Sab';

	/// id: 'Min'
	String get sun => 'Min';
}

// Path: onboarding.builder.titlesInline
class Translations$onboarding$builder$titlesInline$id {
	Translations$onboarding$builder$titlesInline$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'Fondasi Full Body'
	String get fullBodyFoundation => 'Fondasi Full Body';

	/// id: 'Esensi Full Body'
	String get fullBodyEssentials => 'Esensi Full Body';

	/// id: 'Kondisi Full Body'
	String get fullBodyConditioning => 'Kondisi Full Body';

	/// id: 'Kekuatan Upper / Lower'
	String get upperLowerStrength => 'Kekuatan Upper / Lower';

	/// id: 'Definisi Upper / Lower'
	String get upperLowerCut => 'Definisi Upper / Lower';

	/// id: 'Upper Lower + PPL'
	String get hybridPplSplit => 'Upper Lower + PPL';

	/// id: 'Push Pull Legs'
	String get pushPullLegs => 'Push Pull Legs';

	/// id: 'PPL + Pemulihan Aktif'
	String get pplActiveRecovery => 'PPL + Pemulihan Aktif';
}

// Path: onboarding.catalogPicker.categories
class Translations$onboarding$catalogPicker$categories$id {
	Translations$onboarding$catalogPicker$categories$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'Semua'
	String get all => 'Semua';

	/// id: 'Dada'
	String get chest => 'Dada';

	/// id: 'Punggung'
	String get back => 'Punggung';

	/// id: 'Kaki'
	String get legs => 'Kaki';

	/// id: 'Bahu'
	String get shoulders => 'Bahu';

	/// id: 'Lengan'
	String get arms => 'Lengan';

	/// id: 'Core'
	String get core => 'Core';
}

// Path: onboarding.schedule.dayShort
class Translations$onboarding$schedule$dayShort$id {
	Translations$onboarding$schedule$dayShort$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'S'
	String get mon => 'S';

	/// id: 'S'
	String get tue => 'S';

	/// id: 'R'
	String get wed => 'R';

	/// id: 'K'
	String get thu => 'K';

	/// id: 'J'
	String get fri => 'J';

	/// id: 'S'
	String get sat => 'S';

	/// id: 'M'
	String get sun => 'M';
}

// Path: onboarding.schedule.dayFull
class Translations$onboarding$schedule$dayFull$id {
	Translations$onboarding$schedule$dayFull$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'Senin'
	String get mon => 'Senin';

	/// id: 'Selasa'
	String get tue => 'Selasa';

	/// id: 'Rabu'
	String get wed => 'Rabu';

	/// id: 'Kamis'
	String get thu => 'Kamis';

	/// id: 'Jumat'
	String get fri => 'Jumat';

	/// id: 'Sabtu'
	String get sat => 'Sabtu';

	/// id: 'Minggu'
	String get sun => 'Minggu';
}

// Path: onboarding.schedule.splits
class Translations$onboarding$schedule$splits$id {
	Translations$onboarding$schedule$splits$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'FULL BODY 1 HARI'
	String get oneDayFullBody => 'FULL BODY 1 HARI';

	/// id: 'FULL BODY 2 HARI'
	String get twoDayFullBody => 'FULL BODY 2 HARI';

	/// id: 'FULL BODY 3 HARI'
	String get threeDayFullBody => 'FULL BODY 3 HARI';

	/// id: 'UPPER / LOWER 4 HARI'
	String get fourDayUpperLower => 'UPPER / LOWER 4 HARI';

	/// id: 'UPPER / LOWER + PPL 5 HARI'
	String get fiveDayUpperLowerPpl => 'UPPER / LOWER + PPL 5 HARI';

	/// id: 'PUSH / PULL / LEGS 6 HARI'
	String get sixDayPpl => 'PUSH / PULL / LEGS 6 HARI';

	/// id: 'PPL 6 HARI + PEMULIHAN AKTIF'
	String get sevenDayPplActiveRecovery => 'PPL 6 HARI + PEMULIHAN AKTIF';
}

// Path: onboarding.schedule.goalLower
class Translations$onboarding$schedule$goalLower$id {
	Translations$onboarding$schedule$goalLower$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'bulking'
	String get bulking => 'bulking';

	/// id: 'cutting'
	String get cutting => 'cutting';
}

// Path: onboarding.schedule.levelLower
class Translations$onboarding$schedule$levelLower$id {
	Translations$onboarding$schedule$levelLower$id.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// id: 'pemula'
	String get beginner => 'pemula';

	/// id: 'menengah'
	String get intermediate => 'menengah';

	/// id: 'mahir'
	String get advanced => 'mahir';
}

/// The flat map containing all translations for locale <id>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'app.name' => 'Eidara',
			'app.tagline' => 'BECOME WHO\nYOU CHOOSE\nTO BE.',
			'app.taglineInline' => 'BECOME WHO YOU CHOOSE TO BE.',
			'app.subtitle' => 'Panduan latihan gym & pelacak progres — Walking Skeleton',
			'splash.logoSemantics' => 'Logo Eidara',
			'splash.errorTitle' => 'Gagal memuat aplikasi',
			'splash.errorSubtitle' => 'Terjadi kendala saat memeriksa sesi Anda. Silakan coba lagi.',
			'common.loading' => 'Memuat...',
			'common.retry' => 'Coba Lagi',
			'common.back' => 'Kembali',
			'common.logout' => 'Keluar',
			'common.devBadge' => 'DEV',
			'common.prodBadge' => 'PROD',
			'settings.title' => 'Tema & Bahasa',
			'settings.themeLabel' => 'Tema',
			'settings.themeSystem' => 'Sistem',
			'settings.themeLight' => 'Terang',
			'settings.themeDark' => 'Gelap',
			'settings.languageLabel' => 'Bahasa',
			'settings.langId' => 'Indonesia',
			'settings.langEn' => 'English',
			'auth.title' => 'MASUK.',
			'auth.subtitle' => 'Lanjutkan latihan dari titik terakhir Anda.',
			'auth.registerTitle' => 'BUAT AKUN.',
			'auth.registerSubtitle' => 'Become who you choose to be.',
			'auth.resetPasswordTitle' => 'RESET KATA SANDI.',
			'auth.resetPasswordSubtitle' => 'Masukkan email akun Anda dan kami akan mengirim tautan untuk mereset kata sandi.',
			'auth.sendResetLink' => 'Kirim Tautan Reset',
			'auth.resetLinkSent' => 'Tautan reset terkirim',
			'auth.resetLinkSentDescription' => 'Jika akun cocok dengan email ini, periksa kotak masuk Anda untuk petunjuk reset.',
			'auth.didntGetIt' => 'Belum menerima?',
			'auth.resendIn' => ({required Object seconds}) => 'Kirim ulang dalam ${seconds}d',
			'auth.resendLink' => 'Kirim ulang',
			'auth.backToSignIn' => 'Kembali ke Masuk',
			'auth.fullNameLabel' => 'Nama Lengkap',
			'auth.fullNameHint' => 'Nama lengkap Anda',
			'auth.emailLabel' => 'Email',
			'auth.emailHint' => 'kamu@contoh.com',
			'auth.passwordLabel' => 'Kata Sandi',
			'auth.passwordHint' => 'Masukkan kata sandi Anda',
			'auth.registerPasswordHint' => 'Min. 8 karakter',
			'auth.confirmPasswordLabel' => 'Konfirmasi Kata Sandi',
			'auth.confirmPasswordHint' => 'Masukkan ulang kata sandi',
			'auth.showPassword' => 'Lihat',
			'auth.hidePassword' => 'Sembunyi',
			'auth.forgotPassword' => 'Lupa kata sandi?',
			'auth.signIn' => 'Masuk',
			'auth.register' => 'Buat Akun',
			'auth.orContinueWith' => 'atau lanjutkan dengan',
			'auth.newToEidara' => 'Baru di Eidara?',
			'auth.createAccount' => 'Buat Akun',
			'auth.alreadyHaveAccount' => 'Sudah punya akun?',
			'auth.googleShort' => 'Google',
			'auth.appleShort' => 'Apple',
			'auth.switchToRegister' => 'Belum punya akun? Daftar',
			'auth.switchToSignIn' => 'Sudah punya akun? Masuk',
			'auth.continueWithGoogle' => 'Lanjutkan dengan Google',
			'auth.continueWithApple' => 'Lanjutkan dengan Apple',
			'auth.invalidFullName' => 'Nama lengkap minimal 2 karakter.',
			'auth.invalidEmail' => 'Format email tidak valid.',
			'auth.emptyPassword' => 'Masukkan kata sandi Anda.',
			'auth.invalidPassword' => 'Kata sandi minimal 8 karakter.',
			'auth.passwordMismatch' => 'Konfirmasi kata sandi tidak cocok.',
			'auth.authFailed' => 'Email atau kata sandi tidak sesuai. Silakan coba lagi.',
			'auth.forgotPasswordComingSoon' => 'Halaman reset kata sandi segera tersedia.',
			'auth.createAccountComingSoon' => 'Halaman pendaftaran akun segera tersedia.',
			'auth.signedInAs' => ({required Object email}) => 'Masuk sebagai: ${email}',
			'auth.errors.invalidCredential' => 'Email atau kata sandi tidak sesuai. Silakan coba lagi.',
			'auth.errors.emailAlreadyInUse' => 'Email ini sudah terdaftar. Silakan masuk atau reset kata sandi.',
			'auth.errors.weakPassword' => 'Kata sandi terlalu lemah. Gunakan minimal 8 karakter dengan kombinasi yang lebih kuat.',
			'auth.errors.invalidEmail' => 'Format email tidak valid.',
			'auth.errors.networkError' => 'Tidak ada koneksi internet. Login pertama dan reset kata sandi memerlukan internet.',
			'auth.errors.tooManyRequests' => 'Terlalu banyak percobaan. Silakan tunggu beberapa menit lalu coba lagi.',
			'auth.errors.userDisabled' => 'Akun ini dinonaktifkan. Hubungi dukungan untuk bantuan lebih lanjut.',
			'auth.errors.accountExistsWithDifferentCredential' => 'Email ini sudah terhubung dengan metode masuk lain. Gunakan metode masuk sebelumnya.',
			'auth.errors.unsupportedPlatform' => 'Masuk dengan Apple hanya tersedia pada perangkat Apple (iOS).',
			'auth.errors.googleConfigError' => 'Konfigurasi Google Sign-In belum lengkap. Silakan coba lagi nanti.',
			'auth.errors.generic' => 'Autentikasi gagal. Silakan coba lagi.',
			'onboarding.skip' => 'Lewati',
			'onboarding.continueAction' => 'Lanjutkan',
			'onboarding.stepOptional' => ({required Object current, required Object total}) => 'LANGKAH ${current} DARI ${total} · OPSIONAL',
			'onboarding.stepTrainingDirection' => ({required Object current, required Object total}) => 'LANGKAH ${current} DARI ${total} · ARAH LATIHAN',
			'onboarding.stepExperienceLevel' => ({required Object current, required Object total}) => 'LANGKAH ${current} DARI ${total} · LEVEL PENGALAMAN',
			'onboarding.stepWeeklySchedule' => ({required Object current, required Object total}) => 'LANGKAH ${current} DARI ${total} · TARGET & HARI MINGGUAN',
			'onboarding.stepRecommendedProgram' => ({required Object current, required Object total}) => 'LANGKAH ${current} DARI ${total} · PROGRAM REKOMENDASI',
			'onboarding.preview.daysPerWeekChip' => ({required Object days}) => '${days} Hari / Mgg',
			'onboarding.preview.sessionLabel' => ({required Object day, required Object letter}) => '${day} · SESI ${letter}',
			'onboarding.preview.sessionMeta' => ({required Object count, required Object restSeconds}) => '${count} gerakan · istirahat ${restSeconds}d',
			'onboarding.preview.moreExercises' => ({required Object count}) => '+ ${count} lainnya',
			'onboarding.preview.restDurationShort' => ({required Object restSeconds}) => 'istirahat ${restSeconds}d',
			'onboarding.preview.disclaimer' => 'Panduan latihan umum — bukan saran medis. Mulai dari beban ringan dan utamakan teknik yang benar.',
			'onboarding.preview.startProgram' => 'Mulai Program Ini',
			'onboarding.preview.customizePlan' => 'Sesuaikan Program Ini',
			'onboarding.preview.exercisesCountPill' => ({required Object count}) => '${count} Gerakan',
			'onboarding.preview.totalSetsPill' => ({required Object sets}) => '${sets} Total Set',
			'onboarding.preview.estimatedMinutesPill' => ({required Object minutes}) => '~${minutes} mnt',
			'onboarding.preview.guideButton' => 'Panduan',
			'onboarding.preview.guideComingSoon' => ({required Object name}) => 'Panduan gerakan ${name} akan tersedia di katalog lengkap.',
			'onboarding.preview.customizeSession' => 'Sesuaikan Sesi Ini',
			'onboarding.preview.closeSheetSemantics' => 'Tutup detail sesi',
			'onboarding.preview.muscles.quads' => 'Paha Depan',
			'onboarding.preview.muscles.chest' => 'Dada',
			'onboarding.preview.muscles.back' => 'Punggung',
			'onboarding.preview.muscles.shoulders' => 'Bahu',
			'onboarding.preview.muscles.core' => 'Core',
			'onboarding.preview.muscles.hamstrings' => 'Hamstring',
			'onboarding.preview.muscles.glutes' => 'Glutes',
			'onboarding.preview.muscles.calves' => 'Betis',
			'onboarding.preview.muscles.biceps' => 'Bisep',
			'onboarding.preview.muscles.triceps' => 'Trisep',
			'onboarding.preview.muscles.mobility' => 'Mobilitas',
			'onboarding.preview.equipment.barbell' => 'Barbel',
			'onboarding.preview.equipment.cable' => 'Kabel',
			'onboarding.preview.equipment.dumbbell' => 'DB',
			'onboarding.preview.equipment.machine' => 'Mesin',
			'onboarding.preview.equipment.bodyweight' => 'Berat Badan',
			'onboarding.preview.equipmentDetail.barbellCompound' => 'Barbel Compound',
			'onboarding.preview.equipmentDetail.barbellIsolation' => 'Barbel Isolasi',
			'onboarding.preview.equipmentDetail.cableMachine' => 'Mesin Kabel',
			'onboarding.preview.equipmentDetail.dumbbellCompound' => 'Dumbbell Compound',
			'onboarding.preview.equipmentDetail.dumbbellIsolation' => 'Dumbbell Isolasi',
			'onboarding.preview.equipmentDetail.machineCompound' => 'Mesin Compound',
			'onboarding.preview.equipmentDetail.machineIsolation' => 'Mesin Isolasi',
			'onboarding.preview.equipmentDetail.bodyweight' => 'Berat Badan',
			'onboarding.preview.dayAbbrev.mon' => 'SEN',
			'onboarding.preview.dayAbbrev.tue' => 'SEL',
			'onboarding.preview.dayAbbrev.wed' => 'RAB',
			'onboarding.preview.dayAbbrev.thu' => 'KAM',
			'onboarding.preview.dayAbbrev.fri' => 'JUM',
			'onboarding.preview.dayAbbrev.sat' => 'SAB',
			'onboarding.preview.dayAbbrev.sun' => 'MIN',
			'onboarding.preview.goalChip.bulking' => 'Bulking',
			'onboarding.preview.goalChip.cutting' => 'Cutting',
			'onboarding.preview.goalChip.custom' => 'Susun Sendiri',
			'onboarding.preview.levelChip.beginner' => 'Pemula',
			'onboarding.preview.levelChip.intermediate' => 'Menengah',
			'onboarding.preview.levelChip.advanced' => 'Mahir',
			'onboarding.preview.titles.fullBodyFoundation' => 'FONDASI\nFULL BODY.',
			'onboarding.preview.titles.fullBodyEssentials' => 'ESENSI\nFULL BODY.',
			'onboarding.preview.titles.fullBodyConditioning' => 'KONDISI\nFULL BODY.',
			'onboarding.preview.titles.upperLowerStrength' => 'KEKUATAN\nUPPER / LOWER.',
			'onboarding.preview.titles.upperLowerCut' => 'DEFINISI\nUPPER / LOWER.',
			'onboarding.preview.titles.hybridPplSplit' => 'UPPER LOWER\n+ PPL.',
			'onboarding.preview.titles.pushPullLegs' => 'PUSH PULL\nLEGS.',
			'onboarding.preview.titles.pplActiveRecovery' => 'PPL + PEMULIHAN\nAKTIF.',
			'onboarding.preview.sessionFocus.fullBodySquatPush' => 'Full Body — Fokus Squat & Push',
			'onboarding.preview.sessionFocus.fullBodyHingeOverhead' => 'Full Body — Fokus Hinge & Bahu',
			'onboarding.preview.sessionFocus.fullBodyLegsIncline' => 'Full Body — Fokus Kaki & Incline',
			'onboarding.preview.sessionFocus.upperStrength' => 'Tubuh Atas — Kekuatan Push & Pull',
			'onboarding.preview.sessionFocus.lowerStrength' => 'Tubuh Bawah — Squat & Hinge',
			'onboarding.preview.sessionFocus.upperHypertrophy' => 'Tubuh Atas — Volume & Bahu',
			'onboarding.preview.sessionFocus.lowerHypertrophy' => 'Tubuh Bawah — Paha, Glutes & Core',
			'onboarding.preview.sessionFocus.pushFocus' => 'Push — Dada, Bahu & Trisep',
			'onboarding.preview.sessionFocus.pullFocus' => 'Pull — Punggung, Bahu Belakang & Bisep',
			'onboarding.preview.sessionFocus.legsFocus' => 'Kaki — Paha Depan, Belakang & Betis',
			'onboarding.preview.sessionFocus.activeRecovery' => 'Pemulihan Aktif — Mobilitas & Core',
			'onboarding.welcome.title' => 'SELAMAT DATANG\nDI EIDARA.',
			'onboarding.welcome.subtitle' => 'Jadilah sosok yang Anda pilih. Rencana latihan, pencatatan offline, dan streak mingguan Anda sudah siap.',
			'onboarding.welcome.goalLabel' => 'TUJUAN',
			'onboarding.welcome.targetLabel' => 'TARGET',
			'onboarding.welcome.goalFlexible' => 'Fleksibel',
			'onboarding.welcome.targetPerWeek' => ({required Object days}) => '${days}× / minggu',
			'onboarding.welcome.footerNote' => 'Anda dapat mengubah tujuan, jadwal, atau satuan kapan saja.',
			'onboarding.welcome.goToDashboard' => 'Buka Dasbor',
			'onboarding.builder.screenTitle' => 'PEMBUAT PROGRAM',
			'onboarding.builder.programNameLabel' => 'NAMA PROGRAM',
			'onboarding.builder.customCopyMeta' => ({required Object count}) => '${count}× / mgg · Salinan Kustom',
			'onboarding.builder.copyNameTemplate' => ({required Object title}) => '${title} (Salinan)',
			'onboarding.builder.editAction' => 'Ubah',
			'onboarding.builder.doneAction' => 'Selesai',
			'onboarding.builder.dayTabLabel' => ({required Object day, required Object letter}) => '${day} · ${letter}',
			'onboarding.builder.addDay' => '+ Hari',
			'onboarding.builder.exercisesCount' => ({required Object count}) => '${count} gerakan',
			'onboarding.builder.setsLabel' => 'SET',
			'onboarding.builder.repsLabel' => 'REP',
			'onboarding.builder.loadLabel' => 'BEBAN',
			'onboarding.builder.estBadge' => 'EST.',
			'onboarding.builder.restLabel' => 'ISTIRAHAT',
			'onboarding.builder.bodyweightShort' => 'BB',
			'onboarding.builder.reorderHint' => ({required Object count}) => '${count} gerakan · Seret ⋮⋮ untuk ubah urutan atau ketuk sel untuk edit',
			'onboarding.builder.addExerciseFromCatalog' => '+ Tambah Gerakan dari Katalog',
			'onboarding.builder.saveAndActivate' => 'Simpan & Aktifkan Program',
			'onboarding.builder.footerNote' => 'Estimasi beban dikalibrasi dari profil Anda · Dapat diubah kapan saja',
			'onboarding.builder.moreOptionsSemantics' => 'Opsi program lainnya',
			'onboarding.builder.removeExerciseSemantics' => ({required Object name}) => 'Hapus ${name}',
			'onboarding.builder.resetToRecommended' => 'Reset ke Rekomendasi',
			'onboarding.builder.deleteSession' => 'Hapus Hari Ini',
			'onboarding.builder.optionsEyebrow' => 'OPSI SESI & PROGRAM',
			'onboarding.builder.optionsSessionHeader' => ({required Object dayTab, required Object title}) => '${dayTab} — ${title}',
			'onboarding.builder.renameSessionTitle' => 'Ubah Nama Sesi',
			'onboarding.builder.renameSessionSubtitle' => 'Ubah judul atau hari latihan yang ditetapkan',
			'onboarding.builder.duplicateSessionTitle' => 'Duplikasi Sesi',
			'onboarding.builder.duplicateSessionSubtitle' => 'Salin gerakan, set, dan timer istirahat',
			'onboarding.builder.recalculateLoadsTitle' => 'Hitung Ulang Est. Beban',
			'onboarding.builder.recalculateLoadsSubtitle' => 'Perbarui beban awal dari profil Anda',
			'onboarding.builder.recalculateLoadsDone' => 'Estimasi beban awal diperbarui.',
			'onboarding.builder.resetDefaultsTitle' => 'Reset ke Default Template',
			'onboarding.builder.resetDefaultsSubtitle' => 'Pulihkan gerakan & target awal',
			'onboarding.builder.deleteSessionTitle' => ({required Object dayTab}) => 'Hapus Sesi (${dayTab})',
			'onboarding.builder.deleteSessionSubtitle' => 'Memerlukan minimal 1 sesi dalam program',
			'onboarding.builder.discardChangesTitle' => 'Buang Perubahan',
			'onboarding.builder.discardChangesSubtitle' => 'Keluar dari pembuat tanpa menyimpan draf',
			'onboarding.builder.sessionTitleLabel' => 'Judul Sesi',
			'onboarding.builder.assignedDayLabel' => 'Hari Latihan',
			'onboarding.builder.closeOptionsSemantics' => 'Tutup opsi',
			'onboarding.builder.editExerciseTitle' => 'UBAH GERAKAN',
			'onboarding.builder.loadKgLabel' => 'Beban Awal (kg)',
			'onboarding.builder.loadOptionalHint' => 'Kosongkan untuk berat badan',
			'onboarding.builder.applyChanges' => 'Terapkan Perubahan',
			'onboarding.builder.cancelAction' => 'Batal',
			'onboarding.builder.catalogTitle' => 'KATALOG GERAKAN',
			'onboarding.builder.catalogSearchHint' => 'Cari gerakan...',
			'onboarding.builder.catalogEmpty' => 'Tidak ada gerakan yang cocok.',
			'onboarding.builder.emptySessionHint' => 'Belum ada gerakan di sesi ini. Tambahkan minimal satu gerakan untuk menyimpan.',
			'onboarding.builder.validationNameEmpty' => 'Masukkan nama program terlebih dahulu.',
			'onboarding.builder.validationEmptySession' => 'Setiap sesi harus memiliki minimal satu gerakan.',
			'onboarding.builder.dayShortTitle.mon' => 'Sen',
			'onboarding.builder.dayShortTitle.tue' => 'Sel',
			'onboarding.builder.dayShortTitle.wed' => 'Rab',
			'onboarding.builder.dayShortTitle.thu' => 'Kam',
			'onboarding.builder.dayShortTitle.fri' => 'Jum',
			'onboarding.builder.dayShortTitle.sat' => 'Sab',
			'onboarding.builder.dayShortTitle.sun' => 'Min',
			'onboarding.builder.titlesInline.fullBodyFoundation' => 'Fondasi Full Body',
			'onboarding.builder.titlesInline.fullBodyEssentials' => 'Esensi Full Body',
			'onboarding.builder.titlesInline.fullBodyConditioning' => 'Kondisi Full Body',
			'onboarding.builder.titlesInline.upperLowerStrength' => 'Kekuatan Upper / Lower',
			'onboarding.builder.titlesInline.upperLowerCut' => 'Definisi Upper / Lower',
			'onboarding.builder.titlesInline.hybridPplSplit' => 'Upper Lower + PPL',
			'onboarding.builder.titlesInline.pushPullLegs' => 'Push Pull Legs',
			'onboarding.builder.titlesInline.pplActiveRecovery' => 'PPL + Pemulihan Aktif',
			'onboarding.catalogPicker.screenTitle' => 'TAMBAH GERAKAN',
			'onboarding.catalogPicker.resetAction' => 'Reset',
			'onboarding.catalogPicker.closeSemantics' => 'Tutup katalog gerakan',
			'onboarding.catalogPicker.searchHint' => 'Cari nama atau sinonim (mis. RDL, dada)...',
			'onboarding.catalogPicker.categories.all' => 'Semua',
			'onboarding.catalogPicker.categories.chest' => 'Dada',
			'onboarding.catalogPicker.categories.back' => 'Punggung',
			'onboarding.catalogPicker.categories.legs' => 'Kaki',
			'onboarding.catalogPicker.categories.shoulders' => 'Bahu',
			'onboarding.catalogPicker.categories.arms' => 'Lengan',
			'onboarding.catalogPicker.categories.core' => 'Core',
			'onboarding.catalogPicker.filterAll' => 'Semua',
			'onboarding.catalogPicker.equipmentFilter' => ({required Object value}) => 'Alat: ${value}',
			'onboarding.catalogPicker.levelFilter' => ({required Object value}) => 'Level: ${value}',
			'onboarding.catalogPicker.typeFilter' => ({required Object value}) => 'Tipe: ${value}',
			'onboarding.catalogPicker.typeCompound' => 'Compound',
			'onboarding.catalogPicker.typeIsolation' => 'Isolasi',
			'onboarding.catalogPicker.trackingLoad' => 'Beban',
			'onboarding.catalogPicker.trackingBw' => 'BB',
			'onboarding.catalogPicker.resultsSummary' => ({required Object category, required Object count}) => '${category} · ${count} GERAKAN · OFFLINE',
			'onboarding.catalogPicker.selectedCount' => ({required Object count}) => '${count} dipilih',
			'onboarding.catalogPicker.inSessionBadge' => 'Di Sesi',
			'onboarding.catalogPicker.selectExerciseSemantics' => ({required Object name}) => 'Pilih ${name}',
			'onboarding.catalogPicker.deselectExerciseSemantics' => ({required Object name}) => 'Batal pilih ${name}',
			'onboarding.catalogPicker.addSingleCta' => ({required Object session}) => 'Tambah 1 Gerakan ke ${session}',
			'onboarding.catalogPicker.addMultipleCta' => ({required Object count, required Object session}) => 'Tambah ${count} Gerakan ke ${session}',
			'onboarding.catalogPicker.selectToAddCta' => 'Pilih Gerakan untuk Ditambahkan',
			'onboarding.catalogPicker.footerNote' => 'Katalog offline · Ketuk Panduan ↗ untuk demo gerakan MuscleWiki',
			'onboarding.catalogPicker.emptyState' => 'Tidak ada gerakan yang cocok dengan filter.',
			'onboarding.schedule.title' => 'JADWAL MINGGUAN.',
			'onboarding.schedule.subtitle' => 'Menetapkan target streak mingguan (Sen–Min) dan pengingat latihan.',
			'onboarding.schedule.quickPresetsLabel' => 'Pilihan Cepat',
			'onboarding.schedule.presetDays' => ({required Object days}) => '${days} Hari',
			'onboarding.schedule.customLabel' => 'Kustom (1–7 hari)',
			'onboarding.schedule.perWeekValue' => ({required Object days}) => '${days} / mgg',
			'onboarding.schedule.decreaseDaysSemantics' => 'Kurangi hari latihan mingguan',
			'onboarding.schedule.increaseDaysSemantics' => 'Tambah hari latihan mingguan',
			'onboarding.schedule.trainingDaysLabel' => ({required Object count}) => 'Hari Latihan (${count} dipilih)',
			'onboarding.schedule.dayShort.mon' => 'S',
			'onboarding.schedule.dayShort.tue' => 'S',
			'onboarding.schedule.dayShort.wed' => 'R',
			'onboarding.schedule.dayShort.thu' => 'K',
			'onboarding.schedule.dayShort.fri' => 'J',
			'onboarding.schedule.dayShort.sat' => 'S',
			'onboarding.schedule.dayShort.sun' => 'M',
			'onboarding.schedule.dayFull.mon' => 'Senin',
			'onboarding.schedule.dayFull.tue' => 'Selasa',
			'onboarding.schedule.dayFull.wed' => 'Rabu',
			'onboarding.schedule.dayFull.thu' => 'Kamis',
			'onboarding.schedule.dayFull.fri' => 'Jumat',
			'onboarding.schedule.dayFull.sat' => 'Sabtu',
			'onboarding.schedule.dayFull.sun' => 'Minggu',
			'onboarding.schedule.recommendedSplitPrefix' => ({required Object split}) => 'SPLIT REKOMENDASI · ${split}',
			'onboarding.schedule.splits.oneDayFullBody' => 'FULL BODY 1 HARI',
			'onboarding.schedule.splits.twoDayFullBody' => 'FULL BODY 2 HARI',
			'onboarding.schedule.splits.threeDayFullBody' => 'FULL BODY 3 HARI',
			'onboarding.schedule.splits.fourDayUpperLower' => 'UPPER / LOWER 4 HARI',
			'onboarding.schedule.splits.fiveDayUpperLowerPpl' => 'UPPER / LOWER + PPL 5 HARI',
			'onboarding.schedule.splits.sixDayPpl' => 'PUSH / PULL / LEGS 6 HARI',
			'onboarding.schedule.splits.sevenDayPplActiveRecovery' => 'PPL 6 HARI + PEMULIHAN AKTIF',
			'onboarding.schedule.splitDescriptionWithContext' => ({required Object goal, required Object level}) => 'Jarak pemulihan optimal untuk ${goal} tingkat ${level}. Latihan di hari lain tetap dihitung ke target mingguan Anda.',
			'onboarding.schedule.splitDescriptionCustom' => 'Target latihan mingguan kustom Anda. Latihan di hari lain tetap dihitung ke target mingguan Anda.',
			'onboarding.schedule.splitDescriptionFallback' => 'Jarak pemulihan optimal untuk rutinitas mingguan Anda. Latihan di hari lain tetap dihitung ke target mingguan Anda.',
			'onboarding.schedule.goalLower.bulking' => 'bulking',
			'onboarding.schedule.goalLower.cutting' => 'cutting',
			'onboarding.schedule.levelLower.beginner' => 'pemula',
			'onboarding.schedule.levelLower.intermediate' => 'menengah',
			'onboarding.schedule.levelLower.advanced' => 'mahir',
			'onboarding.schedule.generatePlan' => 'Buat Program Saya',
			'onboarding.level.title' => 'PENGALAMAN ANDA.',
			'onboarding.level.subtitle' => 'Digunakan untuk menyesuaikan volume mingguan, pemulihan, dan kompleksitas gerakan.',
			'onboarding.level.beginnerTitle' => 'Pemula',
			'onboarding.level.beginnerDuration' => 'Baru mulai atau < 6 bulan',
			'onboarding.level.beginnerDescription' => 'Gerakan dasar terpandu, timer istirahat jelas, dan progres bertahap.',
			'onboarding.level.intermediateTitle' => 'Menengah',
			'onboarding.level.intermediateDuration' => '6 – 24 bulan latihan rutin',
			'onboarding.level.intermediateDescription' => 'Volume gerakan compound & isolasi seimbang lintas hari latihan.',
			'onboarding.level.advancedTitle' => 'Mahir',
			'onboarding.level.advancedDuration' => '2+ tahun latihan terstruktur',
			'onboarding.level.advancedDescription' => 'Volume set mingguan lebih tinggi dengan spesialisasi kelompok otot.',
			'onboarding.goal.title' => 'PILIH TUJUAN ANDA.',
			'onboarding.goal.subtitle' => 'Pilih template program terpandu, atau susun jadwal latihan Anda sendiri.',
			'onboarding.goal.bulkingTitle' => 'Bulking',
			'onboarding.goal.bulkingDescription' => 'Bangun massa otot & kekuatan dengan pola latihan progressive overload.',
			'onboarding.goal.bulkingTag' => 'Hipertrofi · Progressive Overload',
			'onboarding.goal.cuttingTitle' => 'Cutting',
			'onboarding.goal.cuttingDescription' => 'Pertahankan kekuatan otot dengan volume latihan yang berkelanjutan.',
			'onboarding.goal.cuttingTag' => 'Pertahankan Kekuatan · Efisien',
			'onboarding.goal.customTitle' => 'Susun Sendiri',
			'onboarding.goal.customDescription' => 'Buat sesi, gerakan, set, repetisi, dan timer istirahat sesuai kebutuhan.',
			'onboarding.goal.customTag' => 'Pembuat Program Custom',
			'onboarding.profile.title' => 'PROFIL ANDA.',
			'onboarding.profile.subtitle' => 'Opsional — membantu memperkirakan beban awal yang aman. Bisa diubah atau dikosongkan kapan saja.',
			'onboarding.profile.unitsLabel' => 'Satuan',
			'onboarding.profile.metricOption' => 'Metrik (cm / kg)',
			'onboarding.profile.imperialOption' => 'Imperial (ft / lbs)',
			'onboarding.profile.genderLabel' => 'Gender (Opsional)',
			'onboarding.profile.genderMale' => 'Laki-laki',
			'onboarding.profile.genderFemale' => 'Perempuan',
			'onboarding.profile.genderSkip' => 'Lewati',
			'onboarding.profile.heightLabel' => 'Tinggi Badan (Opsional)',
			'onboarding.profile.weightLabel' => 'Berat Badan (Opsional)',
			'onboarding.profile.unitCm' => 'cm',
			'onboarding.profile.unitFt' => 'ft',
			'onboarding.profile.unitKg' => 'kg',
			'onboarding.profile.unitLbs' => 'lbs',
			'onboarding.profile.privacyNote' => 'Disimpan secara pribadi di perangkat Anda. Hanya digunakan untuk estimasi beban.',
			'onboarding.profile.invalidNumber' => 'Masukkan angka yang valid.',
			'onboarding.profile.heightOutOfRangeMetric' => 'Masukkan tinggi antara 100 – 250 cm.',
			'onboarding.profile.heightOutOfRangeImperial' => 'Masukkan tinggi antara 3.28 – 8.20 ft.',
			'onboarding.profile.weightOutOfRangeMetric' => 'Masukkan berat antara 30 – 300 kg.',
			'onboarding.profile.weightOutOfRangeImperial' => 'Masukkan berat antara 66.1 – 661.4 lbs.',
			'diagnostics.title' => 'VALIDASI STACK',
			'diagnostics.subtitle' => 'Verifikasi end-to-end Walking Skeleton sebelum pengembangan fitur P0.',
			'diagnostics.shimmerTitle' => 'UI, ScreenUtil & Shimmer',
			'diagnostics.shimmerToggle' => 'Toggle Skeleton Shimmer',
			'diagnostics.hiveTitle' => 'Hive CE Local-First',
			'diagnostics.hiveDescription' => 'Simpan aggregate sesi + set dengan stable ID, await write, dan flush().',
			'diagnostics.hiveSave' => 'Simpan & Flush Sesi Uji',
			'diagnostics.hiveReload' => 'Baca Ulang dari Hive',
			'diagnostics.hiveEmpty' => 'Belum ada record uji di Hive CE untuk akun ini.',
			'diagnostics.hiveSaved' => ({required Object count, required Object id}) => 'Tersimpan lokal: ${count} record (terakhir: ${id})',
			'diagnostics.firestoreTitle' => 'Firestore Offline Sync',
			'diagnostics.firestoreDescription' => 'Tulis dokumen ke users/{uid}/diagnostics/{id}. Uji dalam mode pesawat lalu online kembali.',
			'diagnostics.firestoreWrite' => 'Tulis Dokumen Uji',
			'diagnostics.firestoreStatus' => ({required Object status}) => 'Status terakhir: ${status}',
			'diagnostics.timerTitle' => 'Timer Istirahat & Notifikasi Lokal',
			'diagnostics.timerDescription' => 'Timer berbasis timestamp (restEndsAtUtc) + jadwal notifikasi lokal 15 detik.',
			'diagnostics.timerStart' => 'Mulai Timer 15 Detik',
			'diagnostics.timerCancel' => 'Batalkan Timer',
			'diagnostics.timerRemaining' => ({required Object seconds}) => 'Sisa waktu: ${seconds} detik',
			'diagnostics.timerIdle' => 'Timer tidak aktif',
			'diagnostics.timerDone' => 'Waktu istirahat selesai!',
			'diagnostics.timerPermissionDenied' => 'Izin notifikasi ditolak; countdown dalam aplikasi tetap aktif.',
			'diagnostics.crashlyticsTitle' => 'Firebase Crashlytics',
			'diagnostics.crashlyticsDescription' => 'Kirim laporan error non-fatal atau test crash ke konsol Firebase (khusus DEV).',
			'diagnostics.crashlyticsNonFatal' => 'Kirim Non-Fatal Error',
			'diagnostics.crashlyticsTestCrash' => 'Picu Test Crash',
			'diagnostics.crashlyticsSent' => 'Laporan non-fatal berhasil dikirim ke Crashlytics.',
			_ => null,
		};
	}
}
