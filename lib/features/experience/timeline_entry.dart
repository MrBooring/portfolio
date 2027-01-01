import 'package:material_ui/material_ui.dart';

import '../../core/layout/responsive.dart';
import '../../core/motion/reveal_on_scroll.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/glow_card.dart';
import '../../core/widgets/tech_chip.dart';
import '../../data/models/experience.dart';

/// One role: a rail node that draws itself, and a card that slides in.
class TimelineEntry extends StatelessWidget {
  const TimelineEntry({
    super.key,
    required this.experience,
    required this.current,
    required this.last,
  });

  final Experience experience;
  final bool current;
  final bool last;

  static const double _periodWidth = 200;
  static const double _railWidth = 32;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final desktop = context.screenSize == ScreenSize.desktop;
    final dateWidth = desktop ? _periodWidth : 0.0;
    final period = Text(
      experience.period,
      style: theme.textTheme.labelMedium?.copyWith(
        color: current ? theme.colorScheme.primary : null,
      ),
    );

    return Stack(
      children: [
        Padding(
          padding: EdgeInsets.only(
            left: dateWidth + _railWidth + AppSpacing.sm,
            bottom: last ? 0 : AppSpacing.lg,
          ),
          child: RevealOnScroll(
            child: _RoleCard(
              experience: experience,
              period: desktop ? null : period,
            ),
          ),
        ),
        if (desktop)
          Positioned(
            left: 0,
            top: AppSpacing.lg,
            width: dateWidth,
            child: RevealOnScroll(child: period),
          ),
        Positioned(
          left: dateWidth,
          top: 0,
          bottom: 0,
          width: _railWidth,
          child: RevealOnScroll(
            builder: (context, progress, child) => CustomPaint(
              painter: _RailPainter(
                colors: theme.colorScheme,
                progress: progress,
                current: current,
                last: last,
              ),
            ),
            child: const SizedBox.shrink(),
          ),
        ),
      ],
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({required this.experience, this.period});

  final Experience experience;

  /// Shown inside the card when there is no date column.
  final Widget? period;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GlowCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (period != null) ...[
            period!,
            const SizedBox(height: AppSpacing.xs),
          ],
          Text(experience.company, style: theme.textTheme.titleLarge),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            experience.project == null
                ? experience.role
                : '${experience.role} · ${experience.project}',
            style: theme.textTheme.titleSmall?.copyWith(
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          for (final point in experience.points)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ExcludeSemantics(
                    child: Text('–  ', style: theme.textTheme.bodyMedium),
                  ),
                  Expanded(
                    child: Text(point, style: theme.textTheme.bodyMedium),
                  ),
                ],
              ),
            ),
          if (experience.stack.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: [for (final item in experience.stack) TechChip(item)],
            ),
          ],
        ],
      ),
    );
  }
}

class _RailPainter extends CustomPainter {
  const _RailPainter({
    required this.colors,
    required this.progress,
    required this.current,
    required this.last,
  });

  final ColorScheme colors;
  final double progress;
  final bool current;
  final bool last;

  @override
  void paint(Canvas canvas, Size size) {
    const nodeY = AppSpacing.lg + AppSpacing.xs;
    final x = size.width / 2;
    final end = last ? nodeY : size.height;
    final line = Paint()
      ..strokeWidth = 1.5
      ..color = colors.outlineVariant;
    canvas.drawLine(Offset(x, 0), Offset(x, end), line);
    // Accent line grows down as the entry arrives.
    line.color = colors.primary.withValues(alpha: 0.7);
    canvas.drawLine(Offset(x, 0), Offset(x, end * progress), line);

    final center = Offset(x, nodeY);
    if (current) {
      canvas.drawCircle(
        center,
        12 * progress,
        Paint()..color = colors.primary.withValues(alpha: 0.18),
      );
    }
    canvas.drawCircle(center, 6, Paint()..color = colors.surface);
    canvas.drawCircle(center, 6 * progress, Paint()..color = colors.primary);
    canvas.drawCircle(
      center,
      6,
      Paint()
        ..style = PaintingStyle.stroke
        ..color = colors.primary,
    );
  }

  @override
  bool shouldRepaint(_RailPainter old) =>
      old.progress != progress ||
      old.colors != colors ||
      old.current != current ||
      old.last != last;
}
