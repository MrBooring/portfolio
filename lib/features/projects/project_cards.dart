import 'package:material_ui/material_ui.dart';

import '../../core/layout/responsive.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/glow_card.dart';
import '../../core/widgets/social_link.dart';
import '../../core/widgets/tech_chip.dart';
import '../../data/models/project.dart';
import 'project_visual.dart';

class _Details extends StatelessWidget {
  const _Details({required this.project, required this.compact});

  final Project project;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          project.category.toUpperCase(),
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.primary,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          project.name,
          style: compact
              ? theme.textTheme.titleLarge
              : theme.textTheme.headlineMedium,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          project.summary,
          style: compact
              ? theme.textTheme.bodyMedium
              : theme.textTheme.bodyLarge,
        ),
        if (project.highlights.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.md),
          for (final item in project.highlights)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.chevron_right,
                    size: AppSpacing.lg,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: AppSpacing.xxs),
                  Expanded(
                    child: Text(item, style: theme.textTheme.bodyMedium),
                  ),
                ],
              ),
            ),
        ],
        if (project.stack.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [for (final item in project.stack) TechChip(item)],
          ),
        ],
        if (project.links.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.md,
            children: [
              for (final link in project.links)
                SocialLink(label: link.label, url: link.url),
            ],
          ),
        ],
      ],
    );
  }
}

/// Large card; on desktop the artwork alternates sides.
class FeaturedProjectCard extends StatelessWidget {
  const FeaturedProjectCard({
    super.key,
    required this.project,
    required this.reversed,
  });

  final Project project;
  final bool reversed;

  @override
  Widget build(BuildContext context) {
    final details = _Details(project: project, compact: false);
    final visual = ProjectVisual(project: project);

    return GlowCard(
      padding: EdgeInsets.all(
        context.responsive(mobile: AppSpacing.md, desktop: AppSpacing.xl),
      ),
      child: context.screenSize == ScreenSize.desktop
          ? Row(
              children: [
                Expanded(flex: 5, child: reversed ? visual : details),
                const SizedBox(width: AppSpacing.xxl),
                Expanded(flex: 5, child: reversed ? details : visual),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                visual,
                const SizedBox(height: AppSpacing.lg),
                details,
              ],
            ),
    );
  }
}

class CompactProjectCard extends StatelessWidget {
  const CompactProjectCard({super.key, required this.project});

  final Project project;

  static const double _thumbHeight = 220;

  @override
  Widget build(BuildContext context) {
    return GlowCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Details(project: project, compact: true),
          if (project.screenshots.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                for (var i = 0; i < project.screenshots.length; i++)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                    child: Image.asset(
                      project.screenshots[i],
                      // A fixed width keeps intrinsic sizing stable.
                      width: _thumbHeight / 2,
                      height: _thumbHeight,
                      fit: BoxFit.cover,
                      semanticLabel: '${project.name} screen ${i + 1}',
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
