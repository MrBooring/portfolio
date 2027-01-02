import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/layout/responsive.dart';
import '../../core/motion/reduced_motion.dart';
import '../../core/theme/app_breakpoints.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_spacing.dart';
import 'portfolio_section.dart';

/// Fixed top navigation: inline links on desktop, a drop-down menu below it.
class NavBar extends StatefulWidget {
  const NavBar({
    super.key,
    required this.active,
    required this.scrolled,
    required this.onSelected,
  });

  final PortfolioSection active;
  final bool scrolled;
  final ValueChanged<PortfolioSection> onSelected;

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  bool _menuOpen = false;

  static final List<PortfolioSection> _links = PortfolioSection.values
      .where((section) => section != PortfolioSection.home)
      .toList();

  void _select(PortfolioSection section) {
    setState(() => _menuOpen = false);
    widget.onSelected(section);
  }

  void _close() {
    if (_menuOpen) setState(() => _menuOpen = false);
  }

  Widget _menu(BuildContext context, bool open) {
    final theme = Theme.of(context);
    final content = open
        ? ConstrainedBox(
            // Keeps the menu reachable on short landscape screens.
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(context).height -
                  AppSpacing.navHeight * 2,
            ),
            child: SingleChildScrollView(
              primary: false,
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: Column(
                children: [
                  for (final section in _links)
                    ListTile(
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: context.pageGutter,
                      ),
                      title: Text(
                        section.label,
                        style: theme.textTheme.titleMedium,
                      ),
                      selected: section == widget.active,
                      onTap: () => _select(section),
                    ),
                ],
              ),
            ),
          )
        : const SizedBox(width: double.infinity);

    // AnimatedSize asserts with a zero duration, so leave it out entirely.
    if (context.reduceMotion) return content;
    return AnimatedSize(
      duration: AppMotion.medium,
      curve: AppMotion.standard,
      alignment: Alignment.topCenter,
      child: content,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final desktop = context.screenSize == ScreenSize.desktop;
    final menuOpen = _menuOpen && !desktop;
    final solid = widget.scrolled || menuOpen;

    final bar = AnimatedContainer(
      duration: context.motion(AppMotion.medium),
      decoration: BoxDecoration(
        color: colors.surface.withValues(alpha: solid ? 0.94 : 0),
        border: Border(
          bottom: BorderSide(
            color: colors.outlineVariant.withValues(alpha: solid ? 1 : 0),
          ),
        ),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: SafeArea(
          bottom: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: AppSpacing.navHeight,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: context.pageGutter),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: AppBreakpoints.maxContentWidth,
                      ),
                      child: Row(
                        children: [
                          _Brand(onTap: () => _select(PortfolioSection.home)),
                          const Spacer(),
                          if (desktop)
                            for (final section in _links)
                              _NavLink(
                                label: section.label,
                                active: section == widget.active,
                                onTap: () => _select(section),
                              )
                          else
                            IconButton(
                              tooltip: menuOpen ? 'Close menu' : 'Open menu',
                              onPressed: () =>
                                  setState(() => _menuOpen = !_menuOpen),
                              icon: Icon(menuOpen ? Icons.close : Icons.menu),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              _menu(context, menuOpen),
            ],
          ),
        ),
      ),
    );

    return CallbackShortcuts(
      bindings: {const SingleActivator(LogicalKeyboardKey.escape): _close},
      child: TapRegion(onTapOutside: (_) => _close(), child: bar),
    );
  }
}

class _Brand extends StatelessWidget {
  const _Brand({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      button: true,
      label: 'Back to top',
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xs),
          child: Text.rich(
            TextSpan(
              text: 'SV',
              children: [
                TextSpan(
                  text: '.',
                  style: TextStyle(color: theme.colorScheme.primary),
                ),
              ],
            ),
            style: theme.textTheme.titleLarge,
          ),
        ),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  const _NavLink({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final highlighted = widget.active || _hovered;

    return Semantics(
      button: true,
      selected: widget.active,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        onTap: widget.onTap,
        onHover: (value) => setState(() => _hovered = value),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          child: IntrinsicWidth(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  widget.label,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: highlighted
                        ? theme.colorScheme.onSurface
                        : theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.xxs),
                // Scaled at paint time so it never affects the link's layout.
                TweenAnimationBuilder<double>(
                  tween: Tween(
                    end: widget.active ? 1.0 : (_hovered ? 0.4 : 0.0),
                  ),
                  duration: context.motion(AppMotion.medium),
                  curve: AppMotion.standard,
                  builder: (context, scale, child) => Transform.scale(
                    scaleX: scale,
                    alignment: Alignment.centerLeft,
                    child: child,
                  ),
                  child: Container(height: 2, color: theme.colorScheme.primary),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
