import 'package:material_ui/material_ui.dart';

import '../../data/content_scope.dart';
import '../../core/layout/responsive.dart';
import '../../core/theme/app_breakpoints.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/social_link.dart';

class SiteFooter extends StatelessWidget {
  const SiteFooter({super.key, required this.onBackToTop});

  final VoidCallback onBackToTop;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        const Divider(),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.pageGutter,
            vertical: AppSpacing.lg,
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppBreakpoints.maxContentWidth,
            ),
            child: SizedBox(
              width: double.infinity,
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: AppSpacing.lg,
                runSpacing: AppSpacing.sm,
                children: [
                  Text(
                    '© ${DateTime.now().year} ${context.content.profile.name}',
                    style: theme.textTheme.labelMedium,
                  ),
                  Wrap(
                    spacing: AppSpacing.md,
                    children: [
                      SocialLink(
                        label: 'GitHub',
                        url: context.content.profile.gitHubUrl,
                      ),
                      SocialLink(
                        label: 'LinkedIn',
                        url: context.content.profile.linkedInUrl,
                      ),
                    ],
                  ),
                  TextButton.icon(
                    onPressed: onBackToTop,
                    icon: const Icon(Icons.arrow_upward),
                    label: const Text('Back to top'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
