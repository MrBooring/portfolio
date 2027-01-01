import 'package:material_ui/material_ui.dart';

/// All animation timing lives here.
abstract final class AppMotion {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration medium = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 700);
  static const Duration stagger = Duration(milliseconds: 90);

  static const Curve standard = Curves.easeOutCubic;
  static const Curve emphasized = Curves.easeOutQuint;

  static const double hoverLift = -0.06;
  static const double pressedScale = 0.97;
}
