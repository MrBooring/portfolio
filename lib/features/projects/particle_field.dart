import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../../core/layout/responsive.dart';
import '../../core/motion/reduced_motion.dart';
import '../../core/theme/app_motion.dart';
import '../../data/models/project.dart';
import 'particle_shapes.dart';

/// Particles that spring into [motif], turn gently and flee the pointer.
class ParticleField extends StatefulWidget {
  const ParticleField({super.key, required this.motif});

  final ProjectMotif motif;

  @override
  State<ParticleField> createState() => _ParticleFieldState();
}

class _ParticleFieldState extends State<ParticleField>
    with SingleTickerProviderStateMixin {
  late final AnimationController _loop = AnimationController(
    vsync: this,
    duration: AppMotion.ambientLoop,
  )..addListener(_step);

  _Swarm? _swarm;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final count = context.screenSize == ScreenSize.mobile ? 900 : 2000;
    if (_swarm?.count != count) {
      _swarm?.dispose();
      _swarm = _Swarm(count)..aim(widget.motif);
    }
    if (context.reduceMotion) {
      _loop.stop();
      _swarm!.settle();
    } else if (!_loop.isAnimating) {
      _loop.repeat();
    }
  }

  @override
  void didUpdateWidget(ParticleField old) {
    super.didUpdateWidget(old);
    if (old.motif == widget.motif) return;
    _swarm!.aim(widget.motif);
    if (context.reduceMotion) {
      _swarm!.settle();
    } else {
      _swarm!.burst();
    }
  }

  void _step() => _swarm!.step(math.sin(_loop.value * math.pi * 4) * 0.45);

  @override
  void dispose() {
    _loop.dispose();
    _swarm?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final swarm = _swarm!;
    return ExcludeSemantics(
      child: MouseRegion(
        onHover: (event) => swarm.pointer = event.localPosition,
        onExit: (_) => swarm.pointer = null,
        child: RepaintBoundary(
          child: CustomPaint(
            size: Size.infinite,
            painter: _SwarmPainter(
              swarm,
              Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
      ),
    );
  }
}

class _Swarm extends ChangeNotifier {
  _Swarm(this.count) {
    final random = math.Random(7);
    for (var i = 0; i < count; i++) {
      x[i] = (random.nextDouble() - 0.5) * 600;
      y[i] = (random.nextDouble() - 0.5) * 400;
      z[i] = (random.nextDouble() - 0.5) * 400;
      stiffness[i] = 0.012 + random.nextDouble() * 0.028;
      depth[i] = (random.nextDouble() - 0.5) * 50;
    }
  }

  final int count;
  late final x = Float64List(count);
  late final y = Float64List(count);
  late final z = Float64List(count);
  late final vx = Float64List(count);
  late final vy = Float64List(count);
  late final vz = Float64List(count);
  late final stiffness = Float64List(count);
  late final depth = Float64List(count);
  List<Offset> _target = const [];
  final _random = math.Random(11);

  double angle = 0;
  double scale = 1;
  Size size = Size.zero;
  Offset? pointer;

  void aim(ProjectMotif motif) {
    _target = particleShape(motif, count);
    notifyListeners();
  }

  void burst() {
    for (var i = 0; i < count; i++) {
      vx[i] += (_random.nextDouble() - 0.5) * 16;
      vy[i] += (_random.nextDouble() - 0.5) * 16;
      vz[i] += (_random.nextDouble() - 0.5) * 16;
    }
  }

  /// Jumps straight to the shape, for reduced motion.
  void settle() {
    for (var i = 0; i < count; i++) {
      x[i] = _target[i].dx;
      y[i] = _target[i].dy;
      z[i] = depth[i];
      vx[i] = vy[i] = vz[i] = 0;
    }
    angle = 0;
    notifyListeners();
  }

  void step(double newAngle) {
    angle = newAngle;
    final p = pointer;
    for (var i = 0; i < count; i++) {
      vx[i] += (_target[i].dx - x[i]) * stiffness[i];
      vy[i] += (_target[i].dy - y[i]) * stiffness[i];
      vz[i] += (depth[i] - z[i]) * stiffness[i];
      if (p != null) {
        final dx = x[i] * scale + size.width / 2 - p.dx;
        final dy = y[i] * scale + size.height / 2 - p.dy;
        final d = dx * dx + dy * dy;
        if (d < 3600) {
          final force = (3600 - d) / 3600 * 3 / (math.sqrt(d) + 1);
          vx[i] += dx * force;
          vy[i] += dy * force;
        }
      }
      vx[i] *= 0.84;
      vy[i] *= 0.84;
      vz[i] *= 0.84;
      x[i] += vx[i];
      y[i] += vy[i];
      z[i] += vz[i];
    }
    notifyListeners();
  }
}

class _SwarmPainter extends CustomPainter {
  _SwarmPainter(this.swarm, this.color) : super(repaint: swarm);

  final _Swarm swarm;
  final Color color;

  /// Alpha and dot size for far, middle and near particles.
  static const _layers = [(0.35, 1.8), (0.6, 2.2), (0.9, 2.8)];

  @override
  void paint(Canvas canvas, Size size) {
    swarm
      ..size = size
      ..scale = math.min(size.width, size.height) / 330;
    final buffers =
        List.generate(_layers.length, (_) => Float32List(swarm.count * 2));
    final used = List.filled(_layers.length, 0);
    final cos = math.cos(swarm.angle);
    final sin = math.sin(swarm.angle);

    for (var i = 0; i < swarm.count; i++) {
      final rx = swarm.x[i] * cos + swarm.z[i] * sin;
      final rz = swarm.z[i] * cos - swarm.x[i] * sin;
      final k = 600 / (600 + rz);
      final layer = rz > 25 ? 0 : (rz > -25 ? 1 : 2);
      final n = used[layer];
      buffers[layer][n] = size.width / 2 + rx * k * swarm.scale;
      buffers[layer][n + 1] = size.height / 2 + swarm.y[i] * k * swarm.scale;
      used[layer] = n + 2;
    }

    for (var l = 0; l < _layers.length; l++) {
      canvas.drawRawPoints(
        ui.PointMode.points,
        Float32List.sublistView(buffers[l], 0, used[l]),
        Paint()
          ..color = color.withValues(alpha: _layers[l].$1)
          ..strokeWidth = _layers[l].$2
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(_SwarmPainter old) =>
      old.color != color || old.swarm != swarm;
}
