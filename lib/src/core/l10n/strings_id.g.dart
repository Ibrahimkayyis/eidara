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
