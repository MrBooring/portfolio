import 'package:material_ui/material_ui.dart';

import '../motion/reduced_motion.dart';
import '../theme/app_motion.dart';
import '../theme/app_spacing.dart';

/// Technology label that lights up on hover.
class TechChip extends StatefulWidget {
  const TechChip(this.label, {super.key});

  final String label;

  @override
  State<TechChip> createState() => _TechChipState();
}

class _TechChipState extends State<TechChip> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: context.motion(AppMotion.fast),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: _hovered
              ? colors.primaryContainer
              : colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          border: Border.all(
            color: _hovered ? colors.primary : colors.outlineVariant,
          ),
        ),
        child: Text(
          widget.label,
          style: theme.textTheme.labelMedium?.copyWith(
            color: _hovered ? colors.onPrimaryContainer : null,
          ),
        ),
      ),
    );
  }
}
