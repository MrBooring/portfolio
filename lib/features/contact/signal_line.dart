import 'package:material_ui/material_ui.dart';

import '../../core/motion/reduced_motion.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_spacing.dart';

/// Pulses travelling from both sides into the middle.
class SignalLine extends StatefulWidget {
  const SignalLine({super.key});

  @override
  State<SignalLine> createState() => _SignalLineState();
}

class _SignalLineState extends State<SignalLine>
    with SingleTickerProviderStateMixin {
  late final AnimationController _loop = AnimationController(
    vsync: this,
    duration: AppMotion.visualLoop,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (context.reduceMotion) {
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

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: RepaintBoundary(
        child: CustomPaint(
          size: const Size(double.infinity, AppSpacing.xl),
          painter: _SignalPainter(_loop, Theme.of(context).colorScheme),
        ),
      ),
    );
  }
}

class _SignalPainter extends CustomPainter {
  _SignalPainter(this.loop, this.colors) : super(repaint: loop);

  final Animation<double> loop;
  final ColorScheme colors;

  @override
  void paint(Canvas canvas, Size size) {
    final y = size.height / 2;
    final middle = size.width / 2;
    canvas.drawLine(
      Offset(0, y),
      Offset(size.width, y),
      Paint()..color = colors.outline,
    );
    for (var i = 0; i < 3; i++) {
      final t = (loop.value * 2 + i / 3) % 1;
      for (final x in [middle * t, size.width - middle * t]) {
        canvas.drawCircle(
          Offset(x, y),
          3,
          Paint()..color = colors.primary.withValues(alpha: t),
        );
      }
    }
    canvas.drawCircle(Offset(middle, y), 6, Paint()..color = colors.primary);
  }

  @override
  bool shouldRepaint(_SignalPainter old) => old.colors != colors;
}
