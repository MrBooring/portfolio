import 'package:material_ui/material_ui.dart';

import '../theme/app_breakpoints.dart';
import '../theme/app_spacing.dart';
import 'responsive.dart';

/// Centres a section and applies the page gutters.
class SectionContainer extends StatelessWidget {
  const SectionContainer({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.responsive(
          mobile: AppSpacing.lg,
          tablet: AppSpacing.xxl,
          desktop: AppSpacing.xxxl,
        ),
        vertical: context.responsive(
          mobile: AppSpacing.sectionMobile,
          tablet: AppSpacing.sectionTablet,
          desktop: AppSpacing.sectionDesktop,
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppBreakpoints.maxContentWidth,
          ),
          child: SizedBox(width: double.infinity, child: child),
        ),
      ),
    );
  }
}
