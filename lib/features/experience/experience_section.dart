import 'package:material_ui/material_ui.dart';

import '../../core/layout/section_container.dart';
import '../../core/widgets/section_header.dart';
import '../../core/motion/reveal_on_scroll.dart';
import '../../core/theme/app_spacing.dart';
import '../../data/portfolio_content.dart';
import 'timeline_entry.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    const items = PortfolioContent.experience;
    return SectionContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const RevealOnScroll(
            child: SectionHeader(
              eyebrow: 'Experience',
              title: 'Where I have built',
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          for (var i = 0; i < items.length; i++)
            TimelineEntry(
              experience: items[i],
              current: i == 0,
              last: i == items.length - 1,
            ),
        ],
      ),
    );
  }
}
