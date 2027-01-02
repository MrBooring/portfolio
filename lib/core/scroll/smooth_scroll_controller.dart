import 'dart:ui' show clampDouble;

import 'package:material_ui/material_ui.dart';

import '../theme/app_motion.dart';

/// Eases each mouse wheel notch instead of jumping by it.
class SmoothScrollController extends ScrollController {
  /// Off for reduced motion.
  bool smooth = true;

  @override
  ScrollPosition createScrollPosition(
    ScrollPhysics physics,
    ScrollContext context,
    ScrollPosition? oldPosition,
  ) {
    return _SmoothPosition(
      owner: this,
      physics: physics,
      context: context,
      oldPosition: oldPosition,
    );
  }
}

class _SmoothPosition extends ScrollPositionWithSingleContext {
  _SmoothPosition({
    required this.owner,
    required super.physics,
    required super.context,
    super.oldPosition,
  });

  /// Smaller steps come from trackpads, which are already smooth.
  static const double _notch = 40;

  final SmoothScrollController owner;

  /// Where the running ease is heading.
  double? _target;

  @override
  void pointerScroll(double delta) {
    if (!owner.smooth || delta.abs() < _notch) {
      _target = null;
      super.pointerScroll(delta);
      return;
    }
    // Quick notches add up rather than restarting from where the page is.
    final to = clampDouble(
      (_target ?? pixels) + delta,
      minScrollExtent,
      maxScrollExtent,
    );
    _target = to;
    animateTo(to, duration: AppMotion.wheel, curve: Curves.easeOutCubic)
        .whenComplete(() {
      if (_target == to) _target = null;
    });
  }
}
