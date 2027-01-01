import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/layout/responsive.dart';
import '../../core/motion/reduced_motion.dart';
import '../../core/theme/app_motion.dart';
import '../../core/widgets/tech_chip.dart';

/// Exploded View / ViewModel / Model stack with data moving between layers.
/// Still on mobile and when reduced motion is requested.
class ArchitectureVisual extends StatefulWidget {
  const ArchitectureVisual({super.key});

  @override
  State<ArchitectureVisual> createState() => _ArchitectureVisualState();
}

class _ArchitectureVisualState extends State<ArchitectureVisual>
    with SingleTickerProviderStateMixin {
  late final AnimationController _loop = AnimationController(
    vsync: this,
    duration: AppMotion.visualLoop,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final animate =
        !context.reduceMotion && context.screenSize != ScreenSize.mobile;
    if (!animate) {
      _loop.stop();
    } else if (!_loop.isAnimating) {
      _loop.repeat();
    }
  }

  @override
  void dispose() {
    _loop.dispose();
    super.dispose();
  }

  Widget _floating(Alignment alignment, double phase, String label) {
    return Align(
      alignment: alignment,
      child: ExcludeSemantics(
        child: AnimatedBuilder(
          animation: _loop,
          child: TechChip(label),
          builder: (context, child) => Transform.translate(
            offset: Offset(0, 8 * math.sin(_loop.value * math.pi * 2 + phase)),
            child: child,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AspectRatio(
      aspectRatio: 1.05,
      child: Stack(
        children: [
          Positioned.fill(
            child: Semantics(
              label: 'Diagram of a layered app architecture: '
                  'view, view model and model',
              child: RepaintBoundary(
                child: CustomPaint(
                  painter: _StackPainter(
                    loop: _loop,
                    colors: theme.colorScheme,
                    labelStyle: theme.textTheme.labelSmall!,
                  ),
                ),
              ),
            ),
          ),
          _floating(const Alignment(-1, -0.85), 0, 'build()'),
          _floating(const Alignment(1, -0.6), 2, 'ref.watch'),
          _floating(const Alignment(-0.95, 0.75), 4, '<T>'),
          _floating(const Alignment(0.95, 0.9), 1, 'async*'),
        ],
      ),
    );
  }
}

class _StackPainter extends CustomPainter {
  _StackPainter({
    required this.loop,
    required this.colors,
    required this.labelStyle,
  }) : super(repaint: loop);

  final Animation<double> loop;
  final ColorScheme colors;
  final TextStyle labelStyle;

  static const _labels = ['VIEW', 'VIEWMODEL', 'MODEL'];
  static const double _depth = 14;

  @override
  void paint(Canvas canvas, Size size) {
    final halfWidth = size.width * 0.36;
    final halfHeight = halfWidth * 0.42;
    final centers = [
      for (var i = 0; i < 3; i++)
        Offset(
          size.width / 2,
          size.height * (0.26 + 0.24 * i) +
              4 * math.sin(loop.value * math.pi * 2 + i * 1.6),
        ),
    ];

    // Bottom layer first so upper layers overlap it.
    for (var i = 2; i >= 0; i--) {
      _plate(canvas, centers[i], halfWidth, halfHeight, i);
    }

    final line = Paint()
      ..color = colors.primary.withValues(alpha: 0.35)
      ..strokeWidth = 1;
    final dot = Paint()..color = colors.primary;
    final halo = Paint()..color = colors.primary.withValues(alpha: 0.18);

    for (final side in [-1.0, 1.0]) {
      final shift = Offset(side * halfWidth, 0);
      final top = centers.first + shift;
      final bottom = centers.last + shift;
      canvas.drawLine(top, bottom, line);
      // Data rises on the left, events descend on the right.
      for (final phase in [0.0, 0.5]) {
        final t = (loop.value * 2 + phase) % 1;
        final point = side < 0
            ? Offset.lerp(bottom, top, t)!
            : Offset.lerp(top, bottom, t)!;
        canvas.drawCircle(point, 7, halo);
        canvas.drawCircle(point, 3, dot);
      }
    }
  }

  void _plate(Canvas canvas, Offset c, double w, double h, int index) {
    final top = Path()
      ..moveTo(c.dx, c.dy - h)
      ..lineTo(c.dx + w, c.dy)
      ..lineTo(c.dx, c.dy + h)
      ..lineTo(c.dx - w, c.dy)
      ..close();
    final side = Path()
      ..moveTo(c.dx - w, c.dy)
      ..lineTo(c.dx, c.dy + h)
      ..lineTo(c.dx + w, c.dy)
      ..lineTo(c.dx + w, c.dy + _depth)
      ..lineTo(c.dx, c.dy + h + _depth)
      ..lineTo(c.dx - w, c.dy + _depth)
      ..close();
    final edge = Paint()
      ..style = PaintingStyle.stroke
      ..color = index == 0 ? colors.primary : colors.outline;

    canvas.drawPath(side, Paint()..color = colors.surfaceContainerLow);
    canvas.drawPath(side, edge);
    canvas.drawPath(
      top,
      Paint()..color = colors.surfaceContainerHigh.withValues(alpha: 0.94),
    );
    canvas.drawPath(top, edge);

    // Labels sit low on each plate, clear of the layer above.
    final text = TextPainter(
      text: TextSpan(
        text: _labels[index],
        style: labelStyle.copyWith(
          color: index == 0 ? colors.primary : colors.onSurface,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    final labelCenter = c + Offset(0, index == 0 ? 0 : h * 0.55);
    text.paint(canvas, labelCenter - Offset(text.width / 2, text.height / 2));
    text.dispose();
  }

  @override
  bool shouldRepaint(_StackPainter oldDelegate) =>
      oldDelegate.colors != colors || oldDelegate.labelStyle != labelStyle;
}
