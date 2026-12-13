import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

class AppTheme {
  static ThemeData create(Brightness brightness, {String? fontFamily}) {
    final isDark = brightness == Brightness.dark;
    final background = isDark ? const Color(0xFF101827) : AppColors.background;
    final surface = isDark ? const Color(0xFF1D2A3D) : AppColors.card;
    final text = isDark ? const Color(0xFFE8F0FC) : AppColors.text;
    final colors =
        ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: brightness,
        ).copyWith(
          primary: AppColors.primary,
          onPrimary: AppColors.text,
          secondary: AppColors.lilac,
          onSecondary: AppColors.text,
          tertiary: AppColors.teal,
          onTertiary: AppColors.text,
          surface: surface,
          onSurface: text,
          error: isDark ? const Color(0xFFFFB4AB) : const Color(0xFFB91C1C),
          onError: isDark ? const Color(0xFF690005) : Colors.white,
        );
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: fontFamily,
      colorScheme: colors,
      scaffoldBackgroundColor: background,
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: text,
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        color: surface,
        surfaceTintColor: Colors.transparent,
      ),
      drawerTheme: DrawerThemeData(backgroundColor: background),
      chipTheme: const ChipThemeData(
        backgroundColor: AppColors.lilac,
        labelStyle: TextStyle(color: AppColors.text),
        side: BorderSide.none,
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(foregroundColor: text),
      ),
    );
  }
}
