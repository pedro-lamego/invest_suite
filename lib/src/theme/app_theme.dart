import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:invest_suite/src/theme/palette.dart';

enum AppTheme { retail, neobank }

class ThemeController extends ChangeNotifier {
  ThemeController({AppTheme initial = AppTheme.retail}) : _theme = initial;

  AppTheme _theme;

  AppTheme get theme => _theme;
  ThemeMode get themeMode =>
      _theme == AppTheme.retail ? ThemeMode.light : ThemeMode.dark;

  void update(AppTheme next) {
    if (next == _theme) return;
    _theme = next;
    notifyListeners();
  }
}

ThemeData buildRetailTheme() {
  return ThemeData(
    brightness: Brightness.light,
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Palette.retailSeed,
      brightness: Brightness.light,
      primary: Palette.retailSeed,
      secondary: Palette.retailSecondary,
      surface: Palette.lightSurface,
    ),
    scaffoldBackgroundColor: Palette.lightBackground,
    textTheme: GoogleFonts.manropeTextTheme(),
    appBarTheme: const AppBarTheme(
      surfaceTintColor: Palette.lightSurface,
      elevation: 2,
      backgroundColor: Palette.lightSurface,
    ),
    // cardTheme: CardTheme(
    //   color: Colors.white,
    //   elevation: 3,
    //   margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
    //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    // ),
    chipTheme: ChipThemeData(
      side: BorderSide.none,
      backgroundColor: const Color(0xFFE5ECF8),
      selectedColor: Palette.retailSeed.withOpacity(0.12),
      labelStyle: const TextStyle(color: Colors.black87),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    ),
  );
}

ThemeData buildNeobankTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    scaffoldBackgroundColor: Palette.darkBackground,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Palette.neon,
      brightness: Brightness.dark,
      primary: Palette.neon,
      secondary: Palette.neonShadow,
      surface: Palette.darkSurface,
    ),
    textTheme: GoogleFonts.spaceGroteskTextTheme(
      ThemeData.dark().textTheme,
    ).apply(bodyColor: Colors.white, displayColor: Colors.white),
    // cardTheme: CardTheme(
    //   color: const Color(0xFF11182D),
    //   elevation: 6,
    //   margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
    //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    // ),
    chipTheme: const ChipThemeData(
      side: BorderSide.none,
      backgroundColor: Color(0xFF1B2943),
      selectedColor: Palette.neonShadow,
      labelStyle: TextStyle(color: Colors.white),
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    ),
  );
}
