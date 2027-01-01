import 'package:material_ui/material_ui.dart';

/// Every colour in the site. Edit here to re-skin it.
///
/// Widgets must read colours from `Theme.of(context).colorScheme`,
/// never from this class.
abstract final class AppColors {
  static const Color accent = Color(0xFF38E1F5);
  static const Color accentDim = Color(0xFF0E3A42);
  static const Color accentSecondary = Color(0xFF7C8CFF);
  static const Color onAccent = Color(0xFF041316);

  static const Color background = Color(0xFF0B0D10);
  static const Color surfaceLow = Color(0xFF101318);
  static const Color surface = Color(0xFF151920);
  static const Color surfaceHigh = Color(0xFF1C212A);

  static const Color textPrimary = Color(0xFFEDF1F7);
  static const Color textSecondary = Color(0xFF9BA5B4);

  static const Color border = Color(0xFF252B35);
  static const Color borderStrong = Color(0xFF3A4352);
  static const Color error = Color(0xFFFF6B7A);
}
