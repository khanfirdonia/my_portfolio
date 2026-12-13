import 'package:material_ui/material_ui.dart';

class AppColors {
  static Color backgroundOf(BuildContext context) =>
      Theme.of(context).scaffoldBackgroundColor;
  static Color cardOf(BuildContext context) =>
      Theme.of(context).colorScheme.surface;
  static Color textOf(BuildContext context) =>
      Theme.of(context).colorScheme.onSurface;

  // Palette Light Cosmic Minimalism
  static const Color background = Color(0xFFF7FBFF);
  static const Color primary = Color(0xFF86CFF5);
  static const Color lilac = Color(0xFFD8C7FF);
  static const Color teal = Color(0xFF88DED5);
  static const Color card = Color(0xFFFFFFFF);
  static const Color text = Color(0xFF293750);

  // Noms utilisés dans les écrans existants
  static const Color title = text;
  static const Color lilacText = text;
  static const Color primaryDark = text;

  static const Color waveBlue = primary;
  static const Color waveLilac = lilac;

  static const Color planetBlue = primary;
  static const Color planetViolet = lilac;
  static const Color purple = lilac;

  static const Color barBlue = primary;
  static const Color barLight = teal;
  static const Color star = teal;

  static const LinearGradient buttonGradient = LinearGradient(
    colors: [primary, teal],
  );
}
