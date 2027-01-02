import 'package:material_ui/material_ui.dart';

import '../../core/motion/reduced_motion.dart';
import '../../core/theme/app_motion.dart';

/// A browser and a phone assembling the same screen together, on a loop.
class DeviceVisual extends StatefulWidget {
  const DeviceVisual({super.key});

  @override
  State<DeviceVisual> createState() => _DeviceVisualState();
}

class _DeviceVisualState extends State<DeviceVisual>
    with SingleTickerProviderStateMixin {
  late final AnimationController _loop = AnimationController(
    vsync: this,
    duration: AppMotion.assemble,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (context.reduceMotion) {
      _loop
        ..stop()
        ..value = 0.8;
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
    return Semantics(
      label: 'A web browser and a phone building the same screen together',
      child: AspectRatio(
        aspectRatio: _DevicePainter.width / _DevicePainter.height,
        child: RepaintBoundary(
          child: CustomPaint(
            painter: _DevicePainter(_loop, Theme.of(context).colorScheme),
          ),
        ),
      ),
    );
  }
}

class _DevicePainter extends CustomPainter {
  _DevicePainter(this.loop, this.colors) : super(repaint: loop);

  final Animation<double> loop;
  final ColorScheme colors;

  static const double width = 460;
  static const double height = 400;

  /// Blocks arrive in this order on both screens: bar, banner, three tiles,
  /// button. Each entry is its place in the browser, then on the phone.
  static const _blocks = [
    (Rect.fromLTWH(24, 64, 356, 22), Rect.fromLTWH(320, 174, 112, 16)),
    (Rect.fromLTWH(24, 100, 356, 92), Rect.fromLTWH(320, 200, 112, 60)),
    (Rect.fromLTWH(24, 206, 111, 66), Rect.fromLTWH(320, 270, 112, 24)),
    (Rect.fromLTWH(146, 206, 111, 66), Rect.fromLTWH(320, 301, 112, 24)),
    (Rect.fromLTWH(269, 206, 111, 66), Rect.fromLTWH(320, 332, 112, 24)),
    (Rect.fromLTWH(24, 286, 120, 26), Rect.fromLTWH(320, 366, 112, 20)),
  ];

  /// 0 to 1 for block [i]; everything fades away before the loop restarts.
  double _arrival(int i) {
    final t = loop.value;
    final enter = ((t - 0.04 - i * 0.08) / 0.16).clamp(0.0, 1.0);
    final leave = ((t - 0.9) / 0.1).clamp(0.0, 1.0);
    return Curves.easeOutCubic.transform(enter) * (1 - leave);
  }

  void _frame(Canvas canvas, Rect rect, double radius) {
    final shape = RRect.fromRectAndRadius(rect, Radius.circular(radius));
    canvas.drawRRect(shape, Paint()..color = colors.surfaceContainer);
    canvas.drawRRect(
      shape,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = colors.outline,
    );
  }

  void _block(Canvas canvas, Rect slot, int i) {
    final p = _arrival(i);
    if (p == 0) return;
    final rect = slot.shift(Offset(0, 18 * (1 - p)));
    final shape = RRect.fromRectAndRadius(rect, const Radius.circular(6));
    final accent = i == 1 || i == 5;
    canvas.drawRRect(
      shape,
      Paint()
        ..color = accent
            ? colors.primary.withValues(alpha: (i == 5 ? 0.95 : 0.2) * p)
            : colors.surfaceContainerHigh.withValues(alpha: p),
    );
    // Flashes as it lands.
    canvas.drawRRect(
      shape,
      Paint()
        ..style = PaintingStyle.stroke
        ..color = colors.primary.withValues(alpha: (1 - p) * p * 3),
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / width);

    _frame(canvas, const Rect.fromLTWH(4, 22, 396, 310), 14);
    canvas.drawLine(
      const Offset(4, 50),
      const Offset(400, 50),
      Paint()..color = colors.outline,
    );
    for (var i = 0; i < 3; i++) {
      canvas.drawCircle(
        Offset(22.0 + i * 14, 36),
        4,
        Paint()..color = i == 0 ? colors.primary : colors.outline,
      );
    }
    for (var i = 0; i < _blocks.length; i++) {
      _block(canvas, _blocks[i].$1, i);
    }

    // The phone overlaps the browser's corner.
    _frame(canvas, const Rect.fromLTWH(308, 146, 136, 250), 24);
    canvas.drawRRect(
      RRect.fromLTRBR(354, 156, 398, 163, const Radius.circular(4)),
      Paint()..color = colors.outline,
    );
    for (var i = 0; i < _blocks.length; i++) {
      _block(canvas, _blocks[i].$2, i);
    }
  }

  @override
  bool shouldRepaint(_DevicePainter old) => old.colors != colors;
}
