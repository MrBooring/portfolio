import 'package:material_ui/material_ui.dart';

import '../../core/layout/equal_height_grid.dart';
import '../../core/layout/responsive.dart';
import '../../core/layout/section_container.dart';
import '../../core/motion/reveal_on_scroll.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/section_header.dart';
import '../../data/project_content.dart';
import 'project_cards.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    const featured = ProjectContent.featured;
    const more = ProjectContent.more;

    return SectionContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const RevealOnScroll(
            child: SectionHeader(
              eyebrow: 'Projects',
              title: 'Featured projects',
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          for (var i = 0; i < featured.length; i++) ...[
            if (i > 0) const SizedBox(height: AppSpacing.lg),
            RevealOnScroll(
              child: FeaturedProjectCard(
                project: featured[i],
                reversed: i.isOdd,
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.xxl),
          RevealOnScroll(
            child: Text(
              'More work',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          EqualHeightGrid(
            columns: context.responsive(mobile: 1, tablet: 2, desktop: 2),
            children: [
              for (var i = 0; i < more.length; i++)
                RevealOnScroll(
                  delay: AppMotion.stagger * (i % 2),
                  child: CompactProjectCard(project: more[i]),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
