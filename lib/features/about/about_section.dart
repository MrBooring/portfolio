import 'package:material_ui/material_ui.dart';

import '../../core/layout/responsive.dart';
import '../../core/layout/section_container.dart';
import '../../core/motion/reveal_on_scroll.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/glow_card.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/tech_chip.dart';
import '../../data/portfolio_content.dart';

/// Bento layout: a statement card beside highlight tiles.
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    const statement = RevealOnScroll(child: _Statement());
    const highlights = _Highlights();
    final desktop = context.screenSize == ScreenSize.desktop;

    return SectionContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const RevealOnScroll(
            child: SectionHeader(
              eyebrow: 'About',
              title: PortfolioContent.aboutTitle,
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          if (desktop)
            const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 6, child: statement),
                SizedBox(width: AppSpacing.md),
                Expanded(flex: 5, child: highlights),
              ],
            )
          else ...[
            statement,
            const SizedBox(height: AppSpacing.md),
            highlights,
          ],
        ],
      ),
    );
  }
}

class _Statement extends StatelessWidget {
  const _Statement();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GlowCard(
      padding: EdgeInsets.all(
        context.responsive(mobile: AppSpacing.lg, desktop: AppSpacing.xxl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            PortfolioContent.aboutIntro,
            style: theme.textTheme.headlineSmall,
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(PortfolioContent.aboutBody, style: theme.textTheme.bodyLarge),
          const SizedBox(height: AppSpacing.xl),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              for (final domain in PortfolioContent.domains) TechChip(domain),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          const Divider(),
          const SizedBox(height: AppSpacing.md),
          Text(PortfolioContent.backendNote, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _Highlights extends StatelessWidget {
  const _Highlights();

  static const List<Widget> _tiles = [
    _YearsTile(),
    _Tile(
      icon: Icons.rocket_launch_outlined,
      title: 'Production',
      caption: 'Application development for real users',
    ),
    _Tile(
      icon: Icons.devices_outlined,
      title: 'Cross-platform',
      caption: 'Android, iOS and web with Flutter',
    ),
    _Tile(
      icon: Icons.speed_outlined,
      title: 'Performance',
      caption: 'Web INP cut from about 1100ms to 120ms',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    Widget tile(int index) => RevealOnScroll(
          delay: AppMotion.stagger * index,
          child: _tiles[index],
        );

    if (context.screenSize == ScreenSize.mobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < _tiles.length; i++) ...[
            if (i > 0) const SizedBox(height: AppSpacing.md),
            tile(i),
          ],
        ],
      );
    }

    return Column(
      children: [
        for (var row = 0; row < _tiles.length; row += 2) ...[
          if (row > 0) const SizedBox(height: AppSpacing.md),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: tile(row)),
                const SizedBox(width: AppSpacing.md),
                Expanded(child: tile(row + 1)),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// Counts up to the years of experience when revealed.
class _YearsTile extends StatelessWidget {
  const _YearsTile();

  @override
  Widget build(BuildContext context) {
    return RevealOnScroll(
      builder: (context, progress, child) => _Tile(
        icon: Icons.timeline,
        title: '${(4 * progress).round()}+',
        caption: 'Years of experience',
        large: true,
      ),
      child: const SizedBox.shrink(),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.icon,
    required this.title,
    required this.caption,
    this.large = false,
  });

  final IconData icon;
  final String title;
  final String caption;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GlowCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: theme.colorScheme.primary),
          const SizedBox(height: AppSpacing.lg),
          Text(
            title,
            style: large
                ? theme.textTheme.displaySmall
                : theme.textTheme.titleLarge,
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(caption, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}
