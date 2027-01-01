import 'package:material_ui/material_ui.dart';

extension ReducedMotion on BuildContext {
  bool get reduceMotion => MediaQuery.disableAnimationsOf(this);

  /// [duration], or zero when the user asked for less motion.
  Duration motion(Duration duration) =>
      reduceMotion ? Duration.zero : duration;
}
