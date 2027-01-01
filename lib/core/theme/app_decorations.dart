import 'package:material_ui/material_ui.dart';

import 'app_spacing.dart';

/// Shared box decorations, derived from the active [ColorScheme].
abstract final class AppDecorations {
  static BoxDecoration card(ColorScheme colors, {bool highlighted = false}) {
    return BoxDecoration(
      color: highlighted
          ? colors.surfaceContainerHigh
          : colors.surfaceContainer,
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      border: Border.all(
        color: highlighted
            ? colors.primary.withValues(alpha: 0.6)
            : colors.outlineVariant,
      ),
      boxShadow: [
        BoxShadow(
          color: colors.primary.withValues(alpha: highlighted ? 0.14 : 0),
          blurRadius: 32,
          spreadRadius: -8,
        ),
      ],
    );
  }

  /// Soft accent light for page backgrounds.
  static BoxDecoration ambient(ColorScheme colors) {
    return BoxDecoration(
      gradient: RadialGradient(
        center: const Alignment(0.8, -0.9),
        radius: 1.1,
        colors: [
          colors.primary.withValues(alpha: 0.10),
          colors.secondary.withValues(alpha: 0.04),
          colors.surface.withValues(alpha: 0),
        ],
        stops: const [0, 0.45, 1],
      ),
    );
  }
}
