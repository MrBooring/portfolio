import 'package:material_ui/material_ui.dart';

import '../../core/layout/responsive.dart';
import '../../core/layout/section_container.dart';
import '../../core/motion/active_when_visible.dart';
import '../../core/motion/auto_cycle.dart';
import '../../core/motion/reveal_on_scroll.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/section_header.dart';
import '../../data/portfolio_content.dart';
import 'pipeline_wire.dart';
import 'role_card.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final roles = PortfolioContent.experience.reversed.toList();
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
          const SizedBox(height: AppSpacing.xl),
          RevealOnScroll(
            child: ActiveWhenVisible(
              child: AutoCycle(
                count: roles.length,
                // Open on the current role.
                initial: roles.length - 1,
                builder: (context, index, dwell, select) => Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    PipelineWire(
                      roles: roles,
                      selected: index,
                      onSelected: select,
                      showNames: context.screenSize != ScreenSize.mobile,
                    ),
                    // Sized to the tallest role, so the page never jumps.
                    IndexedStack(
                      index: index,
                      sizing: StackFit.passthrough,
                      children: [
                        for (var i = 0; i < roles.length; i++)
                          RoleCard(experience: roles[i], active: i == index),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
