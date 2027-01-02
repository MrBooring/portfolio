import 'package:material_ui/material_ui.dart';

import '../../core/layout/equal_height_grid.dart';
import '../../core/layout/responsive.dart';
import '../../core/layout/section_container.dart';
import '../../core/motion/active_when_visible.dart';
import '../../core/motion/reveal_on_scroll.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/glow_card.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/social_link.dart';
import '../../data/closing_content.dart';
import 'speed_race.dart';

class AchievementsSection extends StatelessWidget {
  const AchievementsSection({super.key});

  @override
  Widget build(BuildContext context) {
    const cards = [
      _MetricCard(
        from: 583,
        to: 44,
        suffix: 'ms',
        caption: ClosingContent.latencyCaption,
      ),
      _MetricCard(
        from: 0,
        to: 12,
        suffix: '%',
        caption: ClosingContent.sizeCaption,
      ),
      _MetricCard(text: 'G20', caption: ClosingContent.expoCaption),
      _MetricCard(
        text: 'Merged',
        caption: ClosingContent.openSourceCaption,
        link: ClosingContent.openSourceUrl,
      ),
    ];
    final columns = context.responsive(mobile: 1, tablet: 2, desktop: 4);

    return SectionContainer(
      compact: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const RevealOnScroll(
            child: SectionHeader(
              eyebrow: 'Achievements',
              title: 'Measured impact',
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          const RevealOnScroll(child: ActiveWhenVisible(child: SpeedRace())),
          const SizedBox(height: AppSpacing.md),
          EqualHeightGrid(
            columns: columns,
            children: [
              for (var i = 0; i < cards.length; i++)
                RevealOnScroll(
                  delay: AppMotion.stagger * (i % columns),
                  child: cards[i],
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// A large figure that counts to its value as it appears.
class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.caption,
    this.from = 0,
    this.to = 0,
    this.suffix = '',
    this.text,
    this.link,
  });

  final String caption;
  final int from;
  final int to;
  final String suffix;

  /// Shown instead of a counter.
  final String? text;
  final String? link;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.headlineLarge?.copyWith(
      color: theme.colorScheme.primary,
    );
    return GlowCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (text != null)
            Text(text!, style: style)
          else
            RevealOnScroll(
              builder: (context, t, _) => Text(
                '${(from + (to - from) * t).round()}$suffix',
                style: style,
              ),
              child: const SizedBox.shrink(),
            ),
          const SizedBox(height: AppSpacing.sm),
          Text(caption, style: theme.textTheme.bodyMedium),
          if (link != null) SocialLink(label: 'Pull request', url: link!),
        ],
      ),
    );
  }
}
