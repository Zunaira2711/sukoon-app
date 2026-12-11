import 'package:material_ui/material_ui.dart';
/// Sukoon's colours, from the colour guide (proposal §6.7).
/// Cool, soft colours calm the screen. Coral is used ONLY for emergencies,
/// so it always means "help".
class SukoonColors {
  static const deepTeal = Color(0xFF1F5F5B); // main buttons, active items
  static const mistBlue = Color(0xFFEAF3F7); // screen background
  static const softWhite = Color(0xFFF9FBFC); // cards
  static const sage = Color(0xFFA9C5B4); // breathing, charts (decoration only)
  static const sageTint = Color(0xFFDCEAE2); // light sage backgrounds
  static const lavender = Color(0xFFB8B3E6); // accent
  static const lavenderTint = Color(0xFFE7E5F7); // doctor notes background
  static const lavenderInk = Color(0xFF4A4390); // text on lavender
  static const slate = Color(0xFF26323A); // main text
  static const slateMuted = Color(0xFF4E5F69); // secondary text
  static const border = Color(0xFFCFDFE7); // field borders

  /// Emergency only. White text on #E4705A is too faint (3.1:1, fails WCAG AA),
  /// so filled Help buttons use the deeper #C4503A (4.6:1, passes).
  static const emergency = Color(0xFFC4503A);
  static const emergencyLight = Color(0xFFE4705A);
}

/// One theme for the whole app, so every screen looks the same
/// without repeating styles.
class SukoonTheme {
  static ThemeData light() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: SukoonColors.deepTeal,
      primary: SukoonColors.deepTeal,
      secondary: SukoonColors.sage,
      tertiary: SukoonColors.lavender,
      surface: SukoonColors.softWhite,
      onSurface: SukoonColors.slate,
      error: SukoonColors.emergency,
    );
    const rounded14 = BorderRadius.all(Radius.circular(14));

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: SukoonColors.mistBlue,
      // Rounded, friendly font. Until Nunito is added, Flutter uses the
      // phone's normal sans-serif font, which is fine.
      fontFamily: 'Nunito',

      appBarTheme: const AppBarTheme(
        backgroundColor: SukoonColors.mistBlue,
        foregroundColor: SukoonColors.slate,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),

      // Main buttons: full width, 52 px tall (easy to tap), pill shaped.
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: SukoonColors.deepTeal,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(52),
          shape: const StadiumBorder(),
          textStyle: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
        ),
      ),

      // Second-choice buttons: outlined in teal.
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: SukoonColors.deepTeal,
          minimumSize: const Size.fromHeight(52),
          shape: const StadiumBorder(),
          side: const BorderSide(color: SukoonColors.deepTeal, width: 2),
          textStyle: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
        ),
      ),

      // Text fields: white, rounded, teal border when typing.
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        border: OutlineInputBorder(borderRadius: rounded14),
        enabledBorder: OutlineInputBorder(
          borderRadius: rounded14,
          borderSide: BorderSide(color: SukoonColors.border, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: rounded14,
          borderSide: BorderSide(color: SukoonColors.deepTeal, width: 2),
        ),
      ),

      // Cards: soft white, no shadow, rounded corners.
      cardTheme: const CardThemeData(
        color: SukoonColors.softWhite,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
      ),
    );
  }
}