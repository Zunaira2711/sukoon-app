
///   flutter run                               -> demo (the default)
///   flutter run --dart-define=ENV=production  -> production, for later
enum AppEnvironment { demo, production }

class AppConfig {
  static const _env = String.fromEnvironment('ENV', defaultValue: 'demo');

  static AppEnvironment get environment =>
      _env == 'production' ? AppEnvironment.production : AppEnvironment.demo;

  static bool get isDemo => environment == AppEnvironment.demo;

  /// false = use the online Firebase project (sukoon-cbbb6).
  /// To use the local emulator instead:
  ///   flutter run --dart-define=USE_EMULATORS=true
  static const useEmulators =
      bool.fromEnvironment('USE_EMULATORS', defaultValue: false);

  /// Where the local emulator is, if it is used.
  static const emulatorHost =
      String.fromEnvironment('EMULATOR_HOST', defaultValue: 'localhost');
}