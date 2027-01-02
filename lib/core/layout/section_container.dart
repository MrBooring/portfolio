import 'package:material_ui/material_ui.dart';

import '../theme/app_breakpoints.dart';
import '../theme/app_spacing.dart';
import 'responsive.dart';

/// Centres a section and applies the page gutters.
class SectionContainer extends StatelessWidget {
  const SectionContainer({
    super.key,
    required this.child,
    this.compact = false,
  });

  /// Halves the vertical padding so a section can fit one screen.
  final bool compact;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.pageGutter,
        vertical: context.responsive(
              mobile: AppSpacing.sectionMobile,
              tablet: AppSpacing.sectionTablet,
              desktop: AppSpacing.sectionDesktop,
            ) *
            (compact ? 0.5 : 1),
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
