import 'package:material_ui/material_ui.dart';

import '../layout/responsive.dart';
import '../theme/app_spacing.dart';

/// Eyebrow label plus section title.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    this.description,
  });

  final String eyebrow;
  final String title;
  final String? description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          eyebrow.toUpperCase(),
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.primary,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Semantics(
          header: true,
          child: Text(
            title,
            style: context.responsive(
              mobile: theme.textTheme.headlineMedium,
              desktop: theme.textTheme.displaySmall,
            ),
          ),
        ),
        if (description != null) ...[
          const SizedBox(height: AppSpacing.md),
          Text(description!, style: theme.textTheme.bodyLarge),
        ],
      ],
    );
  }
}
