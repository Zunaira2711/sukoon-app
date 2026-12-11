/// Which version of the app is running: the demo, or the real (production) one.
///
/// 
///   flutter run                               -> demo (the default)
///   flutter run --dart-define=ENV=production  -> production, used later
enum AppEnvironment { demo, production }

class AppConfig {
  /// Reads the value given with --dart-define=ENV=... when the app starts.
  /// If nothing is given, it is 'demo'.
  static const _env = String.fromEnvironment('ENV', defaultValue: 'demo');

  static AppEnvironment get environment =>
      _env == 'production' ? AppEnvironment.production : AppEnvironment.demo;

  static bool get isDemo => environment == AppEnvironment.demo;

  /// The demo talks to Firebase running on  laptop (the emulator),
  /// not to the internet.
  static const useEmulators = bool.fromEnvironment('USE_EMULATORS', defaultValue: true);

  /// Where the emulator is:
  ///   'localhost' when the app runs in Chrome on the same laptop.
  ///   '10.0.2.2'  when the app runs in the Android emulator
  ///               (that is how the Android emulator reaches  laptop).
  static const emulatorHost = String.fromEnvironment('EMULATOR_HOST', defaultValue: 'localhost');

  /// Demo exercises have not been checked by a clinician yet, so they are
  /// shown only in the demo, with a "Demo" label. Production shows only
  /// clinician-approved exercises.
  static bool get allowUnreviewedExercises => isDemo;

  /// Uploading a doctor's licence needs Firebase Storage, which the demo
  /// does not use. In the demo the admin approves using the PM&DC number.
  static bool get licenceUploadEnabled => !isDemo;
}