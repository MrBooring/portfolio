import 'package:material_ui/material_ui.dart';

import '../motion/reduced_motion.dart';
import '../theme/app_decorations.dart';
import '../theme/app_motion.dart';
import '../theme/app_spacing.dart';

/// Surface card whose border and glow respond to hover.
class GlowCard extends StatefulWidget {
  const GlowCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  State<GlowCard> createState() => _GlowCardState();
}

class _GlowCardState extends State<GlowCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: context.motion(AppMotion.medium),
        curve: AppMotion.standard,
        padding: widget.padding,
        decoration: AppDecorations.card(
          Theme.of(context).colorScheme,
          highlighted: _hovered,
        ),
        child: widget.child,
      ),
    );
  }
}
