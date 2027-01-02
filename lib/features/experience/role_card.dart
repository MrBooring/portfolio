import 'package:material_ui/material_ui.dart';

import '../../core/motion/reduced_motion.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/glow_card.dart';
import '../../core/widgets/tech_chip.dart';
import '../../data/models/experience.dart';

/// Role details whose lines arrive one by one when [active].
class RoleCard extends StatelessWidget {
  const RoleCard({super.key, required this.experience, required this.active});

  final Experience experience;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: active ? 1 : 0),
      duration: active ? context.motion(AppMotion.slow) : Duration.zero,
      builder: (context, t, _) => _card(context, t),
    );
  }

  Widget _line(double t, int index, Widget child) {
    final start = (0.08 * index).clamp(0.0, 0.5);
    final p = Interval(start, start + 0.5, curve: AppMotion.emphasized)
        .transform(t);
    return Opacity(
      opacity: p,
      alwaysIncludeSemantics: true,
      child: Transform.translate(
        offset: Offset(AppSpacing.lg * (1 - p), 0),
        child: child,
      ),
    );
  }

  Widget _card(BuildContext context, double t) {
    final theme = Theme.of(context);
    final points = experience.points;
    return GlowCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(experience.period, style: theme.textTheme.labelMedium),
          const SizedBox(height: AppSpacing.xs),
          _line(
            t,
            0,
            Text(experience.company, style: theme.textTheme.headlineSmall),
          ),
          _line(
            t,
            1,
            Text(
              experience.project == null
                  ? experience.role
                  : '${experience.role} · ${experience.project}',
              style: theme.textTheme.titleSmall?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          for (var i = 0; i < points.length; i++)
            _line(
              t,
              i + 2,
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                child: Text('–  ${points[i]}',
                    style: theme.textTheme.bodyMedium),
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
