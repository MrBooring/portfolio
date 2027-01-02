import 'package:material_ui/material_ui.dart';

import '../../core/layout/section_container.dart';
import '../../core/motion/active_when_visible.dart';
import '../../core/motion/reveal_on_scroll.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/section_header.dart';
import '../../data/portfolio_content.dart';
import 'experience_journey.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final roles = PortfolioContent.experience.reversed.toList();
    return SectionContainer(
      compact: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const RevealOnScroll(
            child: SectionHeader(
              eyebrow: 'Experience',
              title: 'Where I have built',
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          RevealOnScroll(
            child: ActiveWhenVisible(
              enterAt: 0.7,
              child: ExperienceJourney(roles: roles),
            ),
          ),
        ],
      ),
    );
  }
}
