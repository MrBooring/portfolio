import 'package:material_ui/material_ui.dart';

/// All animation timing lives here.
abstract final class AppMotion {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration medium = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 700);
  static const Duration stagger = Duration(milliseconds: 90);
  static const Duration intro = Duration(milliseconds: 1800);
  static const Duration scroll = Duration(milliseconds: 700);
  static const Duration visualLoop = Duration(seconds: 6);
  static const Duration travel = Duration(milliseconds: 1600);
  static const Duration rest = Duration(seconds: 7);
  static const Duration marquee = Duration(seconds: 45);
  static const Duration wheel = Duration(milliseconds: 420);
  static const Duration gather = Duration(milliseconds: 2400);
  static const Duration assemble = Duration(seconds: 7);
  /// How long a confirmation such as "Copied" stays up.
  static const Duration confirm = Duration(seconds: 2);
  static const Duration dwell = Duration(seconds: 6);
  static const Duration emerge = Duration(milliseconds: 2600);
  static const Duration ambientLoop = Duration(seconds: 18);

  static const Curve standard = Curves.easeOutCubic;
  static const Curve emphasized = Curves.easeOutQuint;

  static const double hoverLift = -0.06;
  static const double pressedScale = 0.97;
}
