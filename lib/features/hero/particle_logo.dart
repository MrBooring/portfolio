import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../../core/motion/reduced_motion.dart';
import '../../core/theme/app_motion.dart';

/// "SV." gathering out of scattered particles, once. Nothing repaints after.
class ParticleLogo extends StatefulWidget {
  const ParticleLogo({super.key, required this.height});

  final double height;

  @override
  State<ParticleLogo> createState() => _ParticleLogoState();
}

class _ParticleLogoState extends State<ParticleLogo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _gather = AnimationController(
    vsync: this,
    duration: AppMotion.gather,
  );

  final _letters = _Cloud.letters();
  final _dot = _Cloud.dot();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (context.reduceMotion) {
      _gather.value = 1;
    } else if (_gather.isDismissed) {
      _gather.forward();
    }
  }

  @override
  void dispose() {
    _gather.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ExcludeSemantics(
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(
            widget.height * _Cloud.width / _Cloud.height,
            widget.height,
          ),
          painter: _LogoPainter(
            _gather,
            [(_letters, colors.onSurface), (_dot, colors.primary)],
          ),
        ),
      ),
    );
  }
}

/// Where each particle starts and ends, in a 210 by 100 box.
class _Cloud {
  _Cloud._(List<Offset> targets, int seed) : to = targets {
    final random = math.Random(seed);
    for (var i = 0; i < targets.length; i++) {
      final angle = random.nextDouble() * math.pi * 2;
      final reach = 80 + random.nextDouble() * 220;
      from.add(targets[i] + Offset.fromDirection(angle, reach));
      delay.add(random.nextDouble() * 0.35);
    }
  }

  static const double width = 210;
  static const double height = 100;

  /// Half the thickness of a letter stroke.
  static const double _weight = 7;

  final List<Offset> to;
  final List<Offset> from = [];
  final List<double> delay = [];

  factory _Cloud.letters() {
    final s = Path()
      ..moveTo(66, 24)
      ..cubicTo(60, 2, 10, 2, 12, 29)
      ..cubicTo(14, 52, 70, 46, 69, 72)
      ..cubicTo(68, 100, 14, 98, 9, 74);
    final v = Path()
      ..moveTo(86, 9)
      ..lineTo(124, 91)
      ..lineTo(162, 9);

    final random = math.Random(3);
    final points = <Offset>[];
    for (final path in [s, v]) {
      for (final metric in path.computeMetrics()) {
        for (var d = 0.0; d < metric.length; d += 0.5) {
          final tangent = metric.getTangentForOffset(d)!;
          final across = Offset(-tangent.vector.dy, tangent.vector.dx);
          points.add(
            tangent.position +
                across * ((random.nextDouble() * 2 - 1) * _weight),
          );
        }
      }
    }
    return _Cloud._(points, 5);
  }

  factory _Cloud.dot() {
    final random = math.Random(9);
    return _Cloud._([
      for (var i = 0; i < 130; i++)
        const Offset(188, 86) +
            Offset.fromDirection(
              random.nextDouble() * math.pi * 2,
              math.sqrt(random.nextDouble()) * 11,
            ),
    ], 13);
  }
}

class _LogoPainter extends CustomPainter {
  _LogoPainter(this.gather, this.clouds) : super(repaint: gather);

  final Animation<double> gather;
  final List<(_Cloud, Color)> clouds;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.height / _Cloud.height;
    for (final (cloud, color) in clouds) {
      final buffer = Float32List(cloud.to.length * 2);
      for (var i = 0; i < cloud.to.length; i++) {
        final t = Curves.easeOutCubic.transform(
          ((gather.value - cloud.delay[i]) / 0.65).clamp(0.0, 1.0),
        );
        final p = Offset.lerp(cloud.from[i], cloud.to[i], t)! * scale;
        buffer[i * 2] = p.dx;
        buffer[i * 2 + 1] = p.dy;
      }
      canvas.drawRawPoints(
        ui.PointMode.points,
        buffer,
        Paint()
          // Faint while flying, solid once home.
          ..color = color.withValues(alpha: 0.25 + 0.75 * gather.value)
          ..strokeWidth = 2.2 * scale
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(_LogoPainter old) => old.gather != gather;
}
