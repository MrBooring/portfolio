import 'package:material_ui/material_ui.dart';

import '../../core/layout/section_container.dart';
import '../../core/motion/active_when_visible.dart';
import '../../core/motion/reduced_motion.dart';
import '../../core/motion/reveal_on_scroll.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/tech_chip.dart';
import '../../data/skill_content.dart';
import 'skill_marquee.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  static const int _perRow = 2;

  /// Still layout for reduced motion.
  Widget _list(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final category in SkillContent.categories)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  category.name,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                for (final skill in category.skills) TechChip(skill),
              ],
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    const categories = SkillContent.categories;

    return SectionContainer(
      compact: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const RevealOnScroll(
            child: SectionHeader(
              eyebrow: 'Skills',
              title: 'Technical toolkit',
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          RevealOnScroll(
            child: context.reduceMotion
                ? _list(context)
                : ActiveWhenVisible(
                    child: Column(
                      children: [
                        for (var i = 0; i < categories.length; i += _perRow)
                          Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppSpacing.sm,
                            ),
                            child: SkillMarquee(
                              categories: categories.sublist(i, i + _perRow),
                              reversed: (i ~/ _perRow).isOdd,
                            ),
                          ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
