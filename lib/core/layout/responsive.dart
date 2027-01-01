import 'package:material_ui/material_ui.dart';

import '../theme/app_breakpoints.dart';
import '../theme/app_spacing.dart';

enum ScreenSize {
  mobile,
  tablet,
  desktop;

  static ScreenSize fromWidth(double width) {
    if (width >= AppBreakpoints.desktop) return ScreenSize.desktop;
    if (width >= AppBreakpoints.tablet) return ScreenSize.tablet;
    return ScreenSize.mobile;
  }
}

extension ResponsiveContext on BuildContext {
  ScreenSize get screenSize =>
      ScreenSize.fromWidth(MediaQuery.sizeOf(this).width);

  /// Horizontal page padding.
  double get pageGutter => responsive(
        mobile: AppSpacing.lg,
        tablet: AppSpacing.xxl,
        desktop: AppSpacing.xxxl,
      );

  /// Picks a value for the current width. [tablet] falls back to [mobile].
  T responsive<T>({required T mobile, T? tablet, required T desktop}) {
    return switch (screenSize) {
      ScreenSize.mobile => mobile,
      ScreenSize.tablet => tablet ?? mobile,
      ScreenSize.desktop => desktop,
    };
  }
}
