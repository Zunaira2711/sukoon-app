import 'package:material_ui/material_ui.dart';

import '../core/config/app_config.dart';
import '../core/widgets/form_widgets.dart';
import 'theme.dart';

/// The root of the app.
class SukoonApp extends StatelessWidget {
  const SukoonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sukoon',
      debugShowCheckedModeBanner: false, // hides Flutter's red "DEBUG" ribbon
      theme: SukoonTheme.light(), // File 6
      // Day 2 replaces this with AuthGate, which picks the screen by role.
      home: const _StartScreen(),
      // Wraps every screen, so the "DEMO" ribbon shows everywhere.
      builder: (context, child) => _DemoRibbon(child: child ?? const SizedBox.shrink()),
    );
  }
}

/// A "DEMO" ribbon in the corner of every screen in demo builds, so demo
/// data is never mistaken for real patient data. Hidden in production.
class _DemoRibbon extends StatelessWidget {
  const _DemoRibbon({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!AppConfig.isDemo) return child;
    return Banner(
      message: 'DEMO',
      location: BannerLocation.topStart,
      color: SukoonColors.lavender,
      textStyle: const TextStyle(
        color: SukoonColors.slate,
        fontSize: 11,
        fontWeight: FontWeight.w800,
      ),
      child: child,
    );
  }
}

/// Temporary first screen for Day 1: shows that the app, theme and
/// configuration work, and which Firebase it is connected to.
class _StartScreen extends StatelessWidget {
  const _StartScreen();

  @override
  Widget build(BuildContext context) {
    final firebaseWhere = AppConfig.useEmulators
        ? 'Local emulator on this computer (demo-sukoon)'
        : 'Online Firebase project';

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 110,
                height: 110,
                decoration: const BoxDecoration(color: SukoonColors.sageTint, shape: BoxShape.circle),
                alignment: Alignment.center,
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: const BoxDecoration(color: SukoonColors.sage, shape: BoxShape.circle),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Sukoon',
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.w800, color: SukoonColors.deepTeal),
              ),
              const SizedBox(height: 8),
              const Text(
                'Day 1 complete: the app runs.',
                style: TextStyle(fontSize: 17, color: SukoonColors.slateMuted),
              ),
              const SizedBox(height: 24),
              InfoBox(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Firebase', style: TextStyle(fontWeight: FontWeight.w800)),
                    const SizedBox(height: 4),
                    Text(firebaseWhere),
                    const SizedBox(height: 10),
                    const Text('Build', style: TextStyle(fontWeight: FontWeight.w800)),
                    const SizedBox(height: 4),
                    Text(AppConfig.isDemo ? 'Demo (content labelled "Demo")' : 'Production'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}