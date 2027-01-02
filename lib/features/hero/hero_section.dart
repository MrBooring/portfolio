import 'package:material_ui/material_ui.dart';

import '../../data/content_scope.dart';
import '../../core/layout/responsive.dart';
import '../../core/motion/reduced_motion.dart';
import '../../core/theme/app_breakpoints.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/link_opener.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/social_link.dart';
import 'device_visual.dart';
import 'particle_logo.dart';
import 'reveal_text.dart';

class HeroSection extends StatefulWidget {
  const HeroSection({
    super.key,
    required this.onViewProjects,
    required this.visible,
  });

  final VoidCallback onViewProjects;

  /// False once the hero has scrolled away, to pause its animation.
  final ValueNotifier<bool> visible;

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _intro = AnimationController(
    vsync: this,
    duration: AppMotion.intro,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (context.reduceMotion) {
      _intro.value = 1;
    } else if (_intro.isDismissed) {
      _intro.forward();
    }
  }

  @override
  void dispose() {
    _intro.dispose();
    super.dispose();
  }

  Widget _fade(double start, Widget child) => IntroFade(
        animation: _intro,
        start: start,
        end: (start + 0.35).clamp(0, 1),
        child: child,
      );

  Widget _copy(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ParticleLogo(
          height: context.responsive(mobile: 64.0, desktop: 96.0),
        ),
        const SizedBox(height: AppSpacing.lg),
        _fade(
          0,
          Text(
            context.content.profile.name,
            style: theme.textTheme.titleLarge?.copyWith(
              color: theme.colorScheme.primary,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        _fade(
          0.05,
          Text(context.content.profile.title, style: theme.textTheme.labelMedium),
        ),
        const SizedBox(height: AppSpacing.lg),
        RevealText(
          text: context.content.profile.headline,
          animation: _intro,
          style: theme.textTheme.displayMedium,
        ),
        const SizedBox(height: AppSpacing.lg),
        _fade(
          0.5,
          Text(context.content.profile.summary, style: theme.textTheme.bodyLarge),
        ),
        const SizedBox(height: AppSpacing.xl),
        _fade(
          0.6,
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              AppButton(
                label: 'View projects',
                icon: Icons.arrow_downward,
                onPressed: widget.onViewProjects,
              ),
              AppButton(
                label: 'Get in touch',
                icon: Icons.mail_outline,
                variant: AppButtonVariant.secondary,
                onPressed: () => LinkOpener.email(context),
              ),
              AppButton(
                label: 'Résumé',
                icon: Icons.download,
                variant: AppButtonVariant.secondary,
                onPressed: () => LinkOpener.open(
                  context,
                  Uri.base.resolve(context.content.profile.resumeFile),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        _fade(
          0.65,
          Wrap(
            spacing: AppSpacing.md,
            children: [
              SocialLink(label: 'GitHub', url: context.content.profile.gitHubUrl),
              SocialLink(label: 'LinkedIn', url: context.content.profile.linkedInUrl),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final desktop = context.screenSize == ScreenSize.desktop;
    final visual = _fade(
      0.35,
      ValueListenableBuilder<bool>(
        valueListenable: widget.visible,
        // ArchitectureVisual is the earlier figure, kept to switch back.
        child: const DeviceVisual(),
        builder: (context, visible, child) =>
            TickerMode(enabled: visible, child: child!),
      ),
    );

    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: MediaQuery.sizeOf(context).height),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          context.pageGutter,
          AppSpacing.navHeight + AppSpacing.xl,
          context.pageGutter,
          AppSpacing.xxl,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppBreakpoints.maxContentWidth,
            ),
            child: desktop
                ? Row(
                    children: [
                      Expanded(flex: 6, child: _copy(context)),
                      const SizedBox(width: AppSpacing.xxl),
                      Expanded(flex: 5, child: visual),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _copy(context),
                      const SizedBox(height: AppSpacing.xxl),
                      Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 480),
                          child: visual,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
