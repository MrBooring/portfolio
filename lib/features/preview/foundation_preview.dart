import 'package:material_ui/material_ui.dart';

import '../../core/layout/section_container.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/glow_card.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/tech_chip.dart';
import '../../data/portfolio_content.dart';

/// Temporary Phase 1 screen that exercises the design system.
/// Phase 2 replaces it with the hero and navigation.
class FoundationPreview extends StatelessWidget {
  const FoundationPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            eyebrow: PortfolioContent.title,
            title: PortfolioContent.name,
            description: PortfolioContent.summary,
          ),
          const SizedBox(height: AppSpacing.xl),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              AppButton(
                label: 'Primary action',
                icon: Icons.arrow_forward,
                onPressed: () {},
              ),
              AppButton(
                label: 'Secondary action',
                variant: AppButtonVariant.secondary,
                onPressed: () {},
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),
          GlowCard(
            child: Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: [
                for (final item in PortfolioContent.coreStack) TechChip(item),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
