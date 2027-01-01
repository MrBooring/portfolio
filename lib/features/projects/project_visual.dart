import 'package:material_ui/material_ui.dart';

import '../../core/motion/reduced_motion.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_spacing.dart';
import '../../data/models/project.dart';

/// Screenshots, or abstract artwork, that zooms slightly on hover.
class ProjectVisual extends StatefulWidget {
  const ProjectVisual({super.key, required this.project});

  final Project project;

  @override
  State<ProjectVisual> createState() => _ProjectVisualState();
}

class _ProjectVisualState extends State<ProjectVisual> {
  static const double _height = 420;
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final project = widget.project;

    final art = project.screenshots.isEmpty
        ? ExcludeSemantics(
            child: CustomPaint(
              size: Size.infinite,
              painter: _MotifPainter(project.motif, theme.colorScheme),
            ),
          )
        : _Screens(project: project);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            child: ColoredBox(
              color: theme.colorScheme.surfaceContainerLow,
              child: SizedBox(
                height: _height,
                child: AnimatedScale(
                  scale: _hovered ? 1.04 : 1,
                  duration: context.motion(AppMotion.medium),
                  curve: AppMotion.standard,
                  child: art,
                ),
              ),
            ),
          ),
          if (project.note != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(project.note!, style: theme.textTheme.bodySmall),
          ],
        ],
      ),
    );
  }
}

class _Screens extends StatelessWidget {
  const _Screens({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var i = 0; i < project.screenshots.length; i++) ...[
            if (i > 0) const SizedBox(width: AppSpacing.md),
            Flexible(
              child: Padding(
                // Offsets alternate screens.
                padding: EdgeInsets.only(
                  top: i.isOdd ? AppSpacing.xl : 0,
                  bottom: i.isOdd ? 0 : AppSpacing.xl,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  child: Image.asset(
                    project.screenshots[i],
                    fit: BoxFit.contain,
                    filterQuality: FilterQuality.medium,
                    semanticLabel: '${project.name} screen ${i + 1}',
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _MotifPainter extends CustomPainter {
  const _MotifPainter(this.motif, this.colors);

  final ProjectMotif motif;
  final ColorScheme colors;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final unit = size.shortestSide / 10;
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = colors.outline;
    final accent = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..color = colors.primary;
    final fill = Paint()..color = colors.primary.withValues(alpha: 0.14);

    canvas.drawCircle(center, unit * 4.4, fill);

    switch (motif) {
      case ProjectMotif.scan:
        // Viewfinder corners around a test strip.
        final r = unit * 3;
        for (final sx in [-1.0, 1.0]) {
          for (final sy in [-1.0, 1.0]) {
            final corner = center + Offset(sx * r, sy * r);
            canvas.drawLine(corner, corner - Offset(sx * unit, 0), accent);
            canvas.drawLine(corner, corner - Offset(0, sy * unit), accent);
          }
        }
        final strip = RRect.fromRectAndRadius(
          Rect.fromCenter(center: center, width: unit * 1.6, height: unit * 4.4),
          Radius.circular(unit * 0.4),
        );
        canvas.drawRRect(strip, line);
        for (var i = 0; i < 3; i++) {
          canvas.drawCircle(
            center + Offset(0, (i - 1) * unit * 1.2),
            unit * 0.38,
            Paint()..color = colors.primary.withValues(alpha: 0.35 + i * 0.25),
          );
        }
        canvas.drawLine(
          center - Offset(r, 0),
          center + Offset(r, 0),
          accent..strokeWidth = 1.5,
        );
      case ProjectMotif.ledger:
        const heights = [2.0, 3.2, 2.6, 4.2, 5.0];
        final base = center.dy + unit * 2.6;
        for (var i = 0; i < heights.length; i++) {
          final x = center.dx + (i - 2) * unit * 1.4;
          final bar = RRect.fromRectAndRadius(
            Rect.fromLTRB(
              x - unit * 0.45,
              base - heights[i] * unit,
              x + unit * 0.45,
              base,
            ),
            Radius.circular(unit * 0.2),
          );
          canvas.drawRRect(bar, Paint()..color = colors.surfaceContainerHigh);
          canvas.drawRRect(bar, i == heights.length - 1 ? accent : line);
        }
        canvas.drawLine(
          Offset(center.dx - unit * 3.6, base),
          Offset(center.dx + unit * 3.6, base),
          line,
        );
      case ProjectMotif.shield:
        Path shield(double s) => Path()
          ..moveTo(center.dx, center.dy - s)
          ..lineTo(center.dx + s * 0.85, center.dy - s * 0.6)
          ..quadraticBezierTo(
            center.dx + s * 0.8,
            center.dy + s * 0.6,
            center.dx,
            center.dy + s,
          )
          ..quadraticBezierTo(
            center.dx - s * 0.8,
            center.dy + s * 0.6,
            center.dx - s * 0.85,
            center.dy - s * 0.6,
          )
          ..close();
        canvas.drawPath(shield(unit * 3.6), line);
        canvas.drawPath(shield(unit * 2.6), accent);
        canvas.drawPath(
          Path()
            ..moveTo(center.dx - unit, center.dy)
            ..lineTo(center.dx - unit * 0.2, center.dy + unit * 0.8)
            ..lineTo(center.dx + unit * 1.2, center.dy - unit * 0.8),
          accent,
        );
    }
  }

  @override
  bool shouldRepaint(_MotifPainter old) =>
      old.motif != motif || old.colors != colors;
}
