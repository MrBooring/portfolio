import 'package:material_ui/material_ui.dart';

import '../../core/layout/equal_height_grid.dart';
import '../../core/layout/responsive.dart';
import '../../core/layout/section_container.dart';
import '../../core/motion/reveal_on_scroll.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/glow_card.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/tech_chip.dart';
import '../../data/models/skill_category.dart';
import '../../data/skill_content.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    const categories = SkillContent.categories;
    final columns = context.responsive(mobile: 1, tablet: 2, desktop: 3);

    return SectionContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const RevealOnScroll(
            child: SectionHeader(
              eyebrow: 'Skills',
              title: 'Technical toolkit',
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          EqualHeightGrid(
            columns: columns,
            children: [
              for (var i = 0; i < categories.length; i++)
                RevealOnScroll(
                  delay: AppMotion.stagger * (i % columns),
                  child: _CategoryCard(categories[i]),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard(this.category);

  final SkillCategory category;

  @override
  Widget build(BuildContext context) {
    return GlowCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(category.name, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [for (final skill in category.skills) TechChip(skill)],
          ),
        ],
      ),
    );
  }
}
