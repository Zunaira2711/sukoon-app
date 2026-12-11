import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'core/config/firebase_setup.dart';
import 'firebase_options.dart';

/// Where the app starts. Runs once, when the app opens.
Future<void> main() async {
  // Lets Flutter talk to the phone/browser before the first screen appears.
  // Needed because we start Firebase before runApp.
  WidgetsFlutterBinding.ensureInitialized();

  // Start Firebase (File 8): the local emulator by default, or your real
  // project sukoon-cbbb6 when run with --dart-define=USE_EMULATORS=false.
  // DefaultFirebaseOptions comes from firebase_options.dart, made by
  // `flutterfire configure`.
  await setUpFirebase(realOptions: DefaultFirebaseOptions.currentPlatform);

  // ProviderScope switches Riverpod on for the whole app (File 9's providers).
  runApp(const ProviderScope(child: SukoonApp()));
}
