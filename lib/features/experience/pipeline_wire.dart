import 'dart:math' as math;

import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:material_ui/material_ui.dart';

import '../../core/motion/reduced_motion.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_spacing.dart';
import '../../data/models/experience.dart';

/// Curved wire with one node per role, carrying moving signals.
class PipelineWire extends StatefulWidget {
  const PipelineWire({
    super.key,
    required this.roles,
    required this.selected,
    required this.onSelected,
    required this.showNames,
    required this.position,
  });

  /// Where the light is, in node units. See [ExperienceJourney].
  final ValueListenable<double> position;

  /// Oldest first.
  final List<Experience> roles;
  final int selected;
  final ValueChanged<int> onSelected;

  /// False on narrow screens, where only the years fit.
  final bool showNames;

  @override
  State<PipelineWire> createState() => _PipelineWireState();
}

class _PipelineWireState extends State<PipelineWire>
    with SingleTickerProviderStateMixin {
  static const double _height = 164;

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

  /// Room at both edges for the light to leave and re-enter.
  static double _inset(double width) =>
      math.min(AppSpacing.xxxl, width * 0.08);

  static Offset _node(int i, int count, double width) {
    final inset = _inset(width);
    final step = (width - inset * 2) / (count - 1);
    return Offset(inset + step * i, i.isEven ? 90 : 42);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      height: _height,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final count = widget.roles.length;
          final points = [
            for (var i = 0; i < count; i++) _node(i, count, width),
          ];
          final slot = math.min(140.0, (width - _inset(width) * 2) / (count - 1));
          return Stack(
            children: [
              Positioned.fill(
                child: RepaintBoundary(
                  child: CustomPaint(
                    painter: _WirePainter(
                      loop: _loop,
                      position: widget.position,
                      points: points,
                      selected: widget.selected,
                      colors: theme.colorScheme,
                    ),
                  ),
                ),
              ),
              for (var i = 0; i < count; i++)
                Positioned(
                  // Labels stay inside the edges at both ends.
                  left: (points[i].dx - slot / 2).clamp(0.0, width - slot),
                  top: points[i].dy - AppSpacing.lg,
                  width: slot,
                  child: _NodeButton(
                    key: ValueKey('role-node-$i'),
                    role: widget.roles[i],
                    selected: i == widget.selected,
                    showName: widget.showNames,
                    onTap: () => widget.onSelected(i),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _NodeButton extends StatelessWidget {
  const _NodeButton({
    super.key,
    required this.role,
    required this.selected,
    required this.showName,
    required this.onTap,
  });

  final Experience role;
  final bool selected;
  final bool showName;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = selected ? theme.colorScheme.primary : null;
    return Semantics(
      button: true,
      selected: selected,
      label: '${role.company}, ${role.role}, ${role.period}',
      excludeSemantics: true,
      onTap: onTap,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        onTap: onTap,
        child: Column(
          children: [
            const SizedBox(height: AppSpacing.touchTarget + AppSpacing.xs),
            if (showName)
              Text(
                role.shortName,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleSmall?.copyWith(color: color),
              ),
            Text(
              // The start year alone fits narrow screens.
              showName ? role.years : role.years.split(' ').first,
              textAlign: TextAlign.center,
              maxLines: 1,
              style: theme.textTheme.labelMedium?.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}

class _WirePainter extends CustomPainter {
  _WirePainter({
    required this.loop,
    required this.position,
    required this.points,
    required this.selected,
    required this.colors,
  }) : super(repaint: Listenable.merge([loop, position]));

  final ValueListenable<double> position;

  final Animation<double> loop;
  final List<Offset> points;
  final int selected;
  final ColorScheme colors;

  @override
  void paint(Canvas canvas, Size size) {
    // Lead-in and lead-out run to the edges.
    final inset = points.first.dx;
    final path = Path()
      ..moveTo(0, points.first.dy)
      ..lineTo(inset, points.first.dy);
    for (var i = 1; i < points.length; i++) {
      final a = points[i - 1];
      final b = points[i];
      final mid = (a.dx + b.dx) / 2;
      path.cubicTo(mid, a.dy, mid, b.dy, b.dx, b.dy);
    }
    path.lineTo(size.width, points.last.dy);
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = colors.outline,
    );

    final metric = path.computeMetrics().first;
    final dot = Paint()..color = colors.primary;
    // The trail travelled so far stays lit.
    final last = points.length - 1;
    final p = position.value;
    final between = metric.length - inset * 2;
    final head = p < 0
        ? inset * (1 + p)
        : p <= last
            ? inset + between * p / last
            : metric.length - inset + inset * (p - last);
    canvas.drawPath(
      metric.extractPath(0, head),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..color = colors.primary,
    );
    // Beam from the selected node down to its card.
    canvas.drawLine(
      points[selected] + const Offset(0, 26),
      Offset(points[selected].dx, size.height),
      Paint()..color = colors.primary.withValues(alpha: 0.35),
    );
    for (var i = 7; i >= 0; i--) {
      final at = metric
          .getTangentForOffset(math.max(0.0, head - i * 9))!
          .position;
      canvas.drawCircle(
        at,
        8.0 - i * 0.8,
        Paint()..color = colors.primary.withValues(alpha: 1 - i * 0.12),
      );
    }

    for (var i = 0; i < points.length; i++) {
      final active = i == selected;
      canvas.drawCircle(points[i], 16, Paint()..color = colors.surfaceContainer);
      canvas.drawCircle(
        points[i],
        16,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = active ? colors.primary : colors.outline,
      );
      final pulse = math.sin(loop.value * math.pi * 12);
      canvas.drawCircle(points[i], active ? 7 + 2 * pulse : 4, dot);
      if (!active) continue;
      // Rotating dashed ring.
      final ring = Rect.fromCircle(center: points[i], radius: 26);
      final arc = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = colors.primary;
      for (var k = 0; k < 6; k++) {
        final start = loop.value * math.pi * 2 + k * math.pi / 3;
        canvas.drawArc(ring, start, math.pi / 5, false, arc);
      }
    }
  }

  @override
  bool shouldRepaint(_WirePainter old) =>
      old.selected != selected ||
      old.colors != colors ||
      old.points.first != points.first ||
      old.points.last != points.last;
}
