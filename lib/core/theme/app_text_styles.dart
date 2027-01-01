import 'dart:ui' show FontVariation;

import 'package:material_ui/material_ui.dart';

/// Font families and the type scale behind [ThemeData.textTheme].
abstract final class AppTextStyles {
  static const String display = 'SpaceGrotesk';
  static const String body = 'Inter';
  static const String mono = 'JetBrainsMono';

  static TextStyle _style(
    String family,
    double size,
    int weight, {
    required Color color,
    double height = 1.5,
    double spacing = 0,
  }) {
    return TextStyle(
      fontFamily: family,
      fontSize: size,
      fontWeight: FontWeight.values[weight ~/ 100 - 1],
      // The bundled files are variable fonts.
      fontVariations: [FontVariation('wght', weight.toDouble())],
      color: color,
      height: height,
      letterSpacing: spacing,
    );
  }

  /// [scale] shrinks the large styles on narrow screens.
  static TextTheme textTheme(ColorScheme colors, {double scale = 1}) {
    final strong = colors.onSurface;
    final soft = colors.onSurfaceVariant;

    TextStyle head(double size, int weight, double height, double spacing) =>
        _style(display, size * scale, weight,
            color: strong, height: height, spacing: spacing);

    return TextTheme(
      displayLarge: head(68, 700, 1.05, -1.6),
      displayMedium: head(52, 700, 1.1, -1.2),
      displaySmall: head(42, 700, 1.15, -0.8),
      headlineLarge: head(36, 600, 1.2, -0.6),
      headlineMedium: head(30, 600, 1.25, -0.4),
      headlineSmall: head(26, 600, 1.3, -0.2),
      titleLarge: _style(display, 21, 600, color: strong, height: 1.35),
      titleMedium: _style(body, 17, 600, color: strong),
      titleSmall: _style(body, 15, 600, color: strong),
      bodyLarge: _style(body, 17, 400, color: soft, height: 1.7),
      bodyMedium: _style(body, 15, 400, color: soft, height: 1.65),
      bodySmall: _style(body, 13, 400, color: soft),
      labelLarge: _style(body, 15, 600, color: strong, spacing: 0.2),
      labelMedium: _style(mono, 13, 500, color: soft, spacing: 0.4),
      labelSmall: _style(mono, 12, 500, color: soft, spacing: 1.4),
    );
  }
}
