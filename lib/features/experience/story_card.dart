import 'package:material_ui/material_ui.dart';

import '../../core/layout/responsive.dart';
import '../../core/motion/reduced_motion.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/glow_card.dart';
import '../../core/widgets/tech_chip.dart';
import '../../data/models/experience.dart';

/// One role: a problem statement, then what was done about it.
class StoryCard extends StatelessWidget {
  const StoryCard({
    super.key,
    required this.experience,
    required this.active,
  });

  final Experience experience;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: active ? 1 : 0),
      duration: active ? context.motion(AppMotion.travel) : Duration.zero,
      builder: (context, t, _) => CustomPaint(
        foregroundPainter:
            _BorderTrace(t, Theme.of(context).colorScheme.primary),
        child: GlowCard(
          padding: EdgeInsets.all(
            context.responsive(mobile: AppSpacing.lg, desktop: AppSpacing.xl),
          ),
          child: _content(context, t),
        ),
      ),
    );
  }

  Widget _arrive(double t, double start, Widget child) {
    final p = Interval(start, start + 0.45, curve: AppMotion.emphasized)
        .transform(t);
    return Opacity(
      opacity: p,
      alwaysIncludeSemantics: true,
      child: Transform.translate(
        offset: Offset(0, AppSpacing.md * (1 - p)),
        child: child,
      ),
    );
  }

  Widget _content(BuildContext context, double t) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    final identity = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(experience.period, style: theme.textTheme.labelMedium),
        const SizedBox(height: AppSpacing.xs),
        Text(experience.company, style: theme.textTheme.headlineSmall),
        Text(
          experience.project == null
              ? experience.role
              : '${experience.role} · ${experience.project}',
          style: theme.textTheme.titleSmall?.copyWith(color: primary),
        ),
        const SizedBox(height: AppSpacing.lg),
        _arrive(
          t,
          0.1,
          Text(experience.headline, style: theme.textTheme.headlineLarge),
        ),
        Text(experience.headlineCaption, style: theme.textTheme.bodySmall),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.xs,
          runSpacing: AppSpacing.xs,
          children: [for (final item in experience.stack) TechChip(item)],
        ),
      ],
    );

    final story = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _arrive(
          t,
          0.2,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Problem statement', style: theme.textTheme.titleLarge),
              const SizedBox(height: AppSpacing.xs),
              Text(experience.problem, style: theme.textTheme.bodyLarge),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        _arrive(
          t,
          0.45,
          Text(experience.story, style: theme.textTheme.bodyLarge),
        ),
      ],
    );

    if (context.screenSize != ScreenSize.desktop) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [identity, const SizedBox(height: AppSpacing.lg), story],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 4, child: identity),
        const SizedBox(width: AppSpacing.xxl),
        Expanded(flex: 7, child: story),
      ],
    );
  }
}

/// A light that runs once around the card as it arrives.
class _BorderTrace extends CustomPainter {
  const _BorderTrace(this.progress, this.color);

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0 || progress >= 1) return;
    final outline = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Offset.zero & size,
          const Radius.circular(AppSpacing.radiusLg),
        ),
      );
    final metric = outline.computeMetrics().first;
    final head = metric.length * progress;
    canvas.drawPath(
      metric.extractPath(head - metric.length * 0.2, head),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(_BorderTrace old) =>
      old.progress != progress || old.color != color;
}
