import 'package:material_ui/material_ui.dart';

import '../../data/content_scope.dart';
import '../../core/layout/section_container.dart';
import '../../core/motion/reveal_on_scroll.dart';
import '../../core/theme/app_spacing.dart';

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SectionContainer(
      compact: true,
      child: RevealOnScroll(
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border.symmetric(
              horizontal: BorderSide(color: theme.colorScheme.outlineVariant),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: AppSpacing.xl,
              runSpacing: AppSpacing.md,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'EDUCATION',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      context.content.education.degree,
                      style: theme.textTheme.titleLarge,
                    ),
                    Text(
                      context.content.education.college,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
                Text(
                  context.content.education.studyYears,
                  style: theme.textTheme.labelMedium,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
