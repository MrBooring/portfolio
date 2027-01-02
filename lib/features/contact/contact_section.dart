import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/layout/responsive.dart';
import '../../core/layout/section_container.dart';
import '../../core/motion/active_when_visible.dart';
import '../../core/motion/reveal_on_scroll.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/link_opener.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/glow_card.dart';
import '../../core/widgets/social_link.dart';
import '../../data/closing_content.dart';
import '../../data/portfolio_content.dart';
import 'signal_line.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  static const Duration _confirmFor = Duration(seconds: 2);

  Timer? _reset;
  bool _copied = false;

  Future<void> _copy() async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await Clipboard.setData(
        const ClipboardData(text: PortfolioContent.email),
      );
    } catch (error) {
      debugPrint('Copy failed: $error');
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Could not copy. Email: ${PortfolioContent.email}'),
        ),
      );
      return;
    }
    if (!mounted) return;
    setState(() => _copied = true);
    _reset?.cancel();
    _reset = Timer(_confirmFor, () {
      if (mounted) setState(() => _copied = false);
    });
  }

  @override
  void dispose() {
    _reset?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SectionContainer(
      child: RevealOnScroll(
        child: GlowCard(
          padding: EdgeInsets.all(
            context.responsive(mobile: AppSpacing.lg, desktop: AppSpacing.xxxl),
          ),
          child: Column(
            children: [
              Semantics(
                header: true,
                child: Text(
                  ClosingContent.contactTitle,
                  textAlign: TextAlign.center,
                  style: context.responsive(
                    mobile: theme.textTheme.headlineMedium,
                    desktop: theme.textTheme.displaySmall,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              const ActiveWhenVisible(child: SignalLine()),
              const SizedBox(height: AppSpacing.md),
              Text(
                PortfolioContent.email,
                textAlign: TextAlign.center,
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.lg),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  AppButton(
                    label: 'Contact me',
                    icon: Icons.mail_outline,
                    onPressed: () => LinkOpener.email(context),
                  ),
                  AppButton(
                    label: _copied ? 'Copied' : 'Copy email',
                    icon: _copied ? Icons.check : Icons.copy,
                    variant: AppButtonVariant.secondary,
                    onPressed: _copy,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              const Wrap(
                spacing: AppSpacing.md,
                children: [
                  SocialLink(
                    label: 'LinkedIn',
                    url: PortfolioContent.linkedInUrl,
                  ),
                  SocialLink(label: 'GitHub', url: PortfolioContent.gitHubUrl),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
