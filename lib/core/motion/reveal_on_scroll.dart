import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../layout/responsive.dart';
import '../theme/app_motion.dart';
import '../theme/app_spacing.dart';
import 'reduced_motion.dart';

typedef RevealBuilder = Widget Function(
  BuildContext context,
  double progress,
  Widget child,
);

/// Animates [child] in once, the first time it scrolls into view.
///
/// The default transition fades, lifts and scales, with a blur on desktop.
/// Pass [builder] to drive something else with the same progress.
class RevealOnScroll extends StatefulWidget {
  const RevealOnScroll({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.builder,
  });

  final Widget child;

  /// Extra wait, used to stagger neighbours.
  final Duration delay;
  final RevealBuilder? builder;

  @override
  State<RevealOnScroll> createState() => _RevealOnScrollState();
}

class _RevealOnScrollState extends State<RevealOnScroll>
    with SingleTickerProviderStateMixin {
  /// Fraction of the window height an item must rise above to start.
  static const double _trigger = 0.9;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppMotion.slow + widget.delay,
  );
  ScrollPosition? _position;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _position?.removeListener(_check);
    _position = null;
    if (context.reduceMotion) {
      _controller.value = 1;
      return;
    }
    if (!_controller.isDismissed) return;
    _position = Scrollable.maybeOf(context)?.position;
    _position?.addListener(_check);
    // Items already on screen get no scroll event.
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  void _check() {
    if (!mounted || !_controller.isDismissed) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.attached || !box.hasSize) return;

    final height = MediaQuery.sizeOf(context).height;
    final top = box.localToGlobal(Offset.zero).dy;
    final position = _position;
    final atEnd = position != null &&
        position.hasContentDimensions &&
        position.pixels >= position.maxScrollExtent;
    if (top < height * _trigger || atEnd) {
      _position?.removeListener(_check);
      _position = null;
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _position?.removeListener(_check);
    _controller.dispose();
    super.dispose();
  }

  Widget _transition(BuildContext context, double t, Widget child) {
    Widget result = Transform.translate(
      offset: Offset(0, AppSpacing.xl * (1 - t)),
      child: Transform.scale(scale: 0.97 + 0.03 * t, child: child),
    );
    // Blur is costly, so desktop only.
    if (context.screenSize == ScreenSize.desktop) {
      final sigma = 8 * (1 - t);
      result = ImageFiltered(
        enabled: t < 1,
        imageFilter: ui.ImageFilter.blur(
          sigmaX: sigma,
          sigmaY: sigma,
          tileMode: TileMode.decal,
        ),
        child: result,
      );
    }
    // Keeps hidden content visible to screen readers.
    return Opacity(opacity: t, alwaysIncludeSemantics: true, child: result);
  }

  @override
  Widget build(BuildContext context) {
    final total = _controller.duration!.inMicroseconds;
    final curve = Interval(
      widget.delay.inMicroseconds / total,
      1,
      curve: AppMotion.emphasized,
    );
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) => (widget.builder ?? _transition)(
        context,
        curve.transform(_controller.value),
        child!,
      ),
    );
  }
}
