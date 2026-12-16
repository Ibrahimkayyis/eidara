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

	/// id: 'Panduan latihan gym & pelacak progres — Walking Skeleton'
	String get subtitle => 'Panduan latihan gym & pelacak progres — Walking Skeleton';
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

	/// id: 'MASUK KE EIDARA'
	String get title => 'MASUK KE EIDARA';

	/// id: 'Masuk untuk memulihkan program dan riwayat latihan Anda.'
	String get subtitle => 'Masuk untuk memulihkan program dan riwayat latihan Anda.';

	/// id: 'Email'
	String get emailLabel => 'Email';

	/// id: 'nama@email.com'
	String get emailHint => 'nama@email.com';

	/// id: 'Kata Sandi'
	String get passwordLabel => 'Kata Sandi';

	/// id: 'Minimal 6 karakter'
	String get passwordHint => 'Minimal 6 karakter';

	/// id: 'Masuk'
	String get signIn => 'Masuk';

	/// id: 'Daftar Akun Baru'
	String get register => 'Daftar Akun Baru';

	/// id: 'Belum punya akun? Daftar'
	String get switchToRegister => 'Belum punya akun? Daftar';

	/// id: 'Sudah punya akun? Masuk'
	String get switchToSignIn => 'Sudah punya akun? Masuk';

	/// id: 'Lanjutkan dengan Google'
	String get continueWithGoogle => 'Lanjutkan dengan Google';

	/// id: 'Lanjutkan dengan Apple'
	String get continueWithApple => 'Lanjutkan dengan Apple';

	/// id: 'Format email tidak valid.'
	String get invalidEmail => 'Format email tidak valid.';

	/// id: 'Kata sandi minimal 6 karakter.'
	String get invalidPassword => 'Kata sandi minimal 6 karakter.';

	/// id: 'Autentikasi gagal. Periksa koneksi atau kredensial Anda.'
	String get authFailed => 'Autentikasi gagal. Periksa koneksi atau kredensial Anda.';

	/// id: 'Masuk sebagai: $email'
	String signedInAs({required Object email}) => 'Masuk sebagai: ${email}';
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
			'app.subtitle' => 'Panduan latihan gym & pelacak progres — Walking Skeleton',
			'common.loading' => 'Memuat...',
			'common.retry' => 'Coba Lagi',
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
			'auth.title' => 'MASUK KE EIDARA',
			'auth.subtitle' => 'Masuk untuk memulihkan program dan riwayat latihan Anda.',
			'auth.emailLabel' => 'Email',
			'auth.emailHint' => 'nama@email.com',
			'auth.passwordLabel' => 'Kata Sandi',
			'auth.passwordHint' => 'Minimal 6 karakter',
			'auth.signIn' => 'Masuk',
			'auth.register' => 'Daftar Akun Baru',
			'auth.switchToRegister' => 'Belum punya akun? Daftar',
			'auth.switchToSignIn' => 'Sudah punya akun? Masuk',
			'auth.continueWithGoogle' => 'Lanjutkan dengan Google',
			'auth.continueWithApple' => 'Lanjutkan dengan Apple',
			'auth.invalidEmail' => 'Format email tidak valid.',
			'auth.invalidPassword' => 'Kata sandi minimal 6 karakter.',
			'auth.authFailed' => 'Autentikasi gagal. Periksa koneksi atau kredensial Anda.',
			'auth.signedInAs' => ({required Object email}) => 'Masuk sebagai: ${email}',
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
