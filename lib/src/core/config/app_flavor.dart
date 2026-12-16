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
  const FlavorConfig({required this.flavor, required this.appName});

  final AppFlavor flavor;
  final String appName;

  static const FlavorConfig dev = FlavorConfig(
    flavor: AppFlavor.dev,
    appName: 'Eidara Dev',
  );

  static const FlavorConfig prod = FlavorConfig(
    flavor: AppFlavor.prod,
    appName: 'Eidara',
  );
}
