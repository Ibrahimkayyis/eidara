enum AppFlavor {
  dev,
  prod;

  bool get isDev => this == AppFlavor.dev;
  bool get isProd => this == AppFlavor.prod;

  static AppFlavor fromEnvironment() {
    const raw = String.fromEnvironment('FLAVOR', defaultValue: 'dev');
    return switch (raw.toLowerCase()) {
      'prod' => AppFlavor.prod,
      _ => AppFlavor.dev,
    };
  }
}

final class FlavorConfig {
  const FlavorConfig({
    required this.flavor,
    required this.appName,
    required this.firebaseProjectId,
    required this.googleServerClientId,
  });

  final AppFlavor flavor;
  final String appName;
  final String firebaseProjectId;

  /// Web OAuth 2.0 client ID (`client_type: 3` in `google-services.json`),
  /// required by `google_sign_in` v7 on Android to mint Firebase ID tokens.
  final String googleServerClientId;

  static const FlavorConfig dev = FlavorConfig(
    flavor: AppFlavor.dev,
    appName: 'Eidara Dev',
    firebaseProjectId: 'eidara-app-dev',
    googleServerClientId: '892058800128-qmq6ve741a17fdqtua0n086mp3ovdlse.apps.googleusercontent.com',
  );

  static const FlavorConfig prod = FlavorConfig(
    flavor: AppFlavor.prod,
    appName: 'Eidara',
    firebaseProjectId: 'eidara-app-prod',
    googleServerClientId: '310661431142-q605dj5p9v9g2ojjjhjcvl14j64jb3ou.apps.googleusercontent.com',
  );

  static String? googleServerClientIdForProject(String projectId) {
    if (projectId == dev.firebaseProjectId) return dev.googleServerClientId;
    if (projectId == prod.firebaseProjectId) return prod.googleServerClientId;
    return null;
  }
}
