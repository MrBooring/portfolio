import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/layout/responsive.dart';
import '../../core/motion/reduced_motion.dart';
import '../../core/theme/app_motion.dart';

/// Grid and drifting accent light behind the page, plus a pointer light on
/// desktop. Repaints without rebuilding widgets.
class AmbientBackground extends StatefulWidget {
  const AmbientBackground({super.key, required this.pointer});

  /// Pointer position, or null when the mouse is outside the window.
  final ValueNotifier<Offset?> pointer;

  @override
  State<AmbientBackground> createState() => _AmbientBackgroundState();
}

class _AmbientBackgroundState extends State<AmbientBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _drift = AnimationController(
    vsync: this,
    duration: AppMotion.ambientLoop,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final animate =
        !context.reduceMotion && context.screenSize == ScreenSize.desktop;
    if (!animate) {
      _drift.stop();
    } else if (!_drift.isAnimating) {
      _drift.repeat();
    }
  }

  @override
  void dispose() {
    _drift.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(child: CustomPaint(painter: _GridPainter(colors))),
        RepaintBoundary(
          child: CustomPaint(
            painter: _AmbientPainter(
              colors: colors,
              drift: _drift,
              pointer: widget.pointer,
            ),
          ),
        ),
      ],
    );
  }
}

class _GridPainter extends CustomPainter {
  const _GridPainter(this.colors);

  final ColorScheme colors;

  static const double _cell = 64;

  @override
  void paint(Canvas canvas, Size size) {
    final grid = Paint()
      ..color = colors.outlineVariant.withValues(alpha: 0.28)
      ..strokeWidth = 1;
    for (double x = 0; x <= size.width; x += _cell) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    for (double y = 0; y <= size.height; y += _cell) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }
  }

  @override
  bool shouldRepaint(_GridPainter oldDelegate) => oldDelegate.colors != colors;
}

class _AmbientPainter extends CustomPainter {
  _AmbientPainter({
    required this.colors,
    required this.drift,
    required this.pointer,
  }) : super(repaint: Listenable.merge([drift, pointer]));

  final ColorScheme colors;
  final Animation<double> drift;
  final ValueNotifier<Offset?> pointer;

  void _light(Canvas canvas, Offset center, double radius, Color color) {
    final rect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..shader = RadialGradient(
          colors: [color, color.withValues(alpha: 0)],
        ).createShader(rect),
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    final angle = drift.value * math.pi * 2;
    _light(
      canvas,
      Offset(
        size.width * (0.8 + 0.06 * math.cos(angle)),
        size.height * (0.15 + 0.08 * math.sin(angle)),
      ),
      size.longestSide * 0.45,
      colors.primary.withValues(alpha: 0.11),
    );
    _light(
      canvas,
      Offset(
        size.width * (0.1 + 0.05 * math.sin(angle)),
        size.height * (0.85 + 0.05 * math.cos(angle)),
      ),
      size.longestSide * 0.4,
      colors.secondary.withValues(alpha: 0.09),
    );

    final position = pointer.value;
    if (position != null) {
      _light(canvas, position, 260, colors.primary.withValues(alpha: 0.08));
    }
  }

  @override
  bool shouldRepaint(_AmbientPainter oldDelegate) =>
      oldDelegate.colors != colors;
}
