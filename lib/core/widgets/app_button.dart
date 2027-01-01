import 'package:material_ui/material_ui.dart';

import '../motion/reduced_motion.dart';
import '../theme/app_motion.dart';
import '../theme/app_spacing.dart';

enum AppButtonVariant { primary, secondary }

/// Themed button with a hover lift and a press scale.
class AppButton extends StatefulWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = AppButtonVariant.primary,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final AppButtonVariant variant;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null;
    final child = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(child: Text(widget.label)),
        if (widget.icon != null) ...[
          const SizedBox(width: AppSpacing.xs),
          Icon(widget.icon, size: AppSpacing.md + 2),
        ],
      ],
    );

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Listener(
        onPointerDown: (_) => setState(() => _pressed = true),
        onPointerUp: (_) => setState(() => _pressed = false),
        onPointerCancel: (_) => setState(() => _pressed = false),
        child: AnimatedSlide(
          offset: Offset(0, enabled && _hovered ? AppMotion.hoverLift : 0),
          duration: context.motion(AppMotion.fast),
          curve: AppMotion.standard,
          child: AnimatedScale(
            scale: enabled && _pressed ? AppMotion.pressedScale : 1,
            duration: context.motion(AppMotion.fast),
            child: switch (widget.variant) {
              AppButtonVariant.primary => FilledButton(
                  onPressed: widget.onPressed,
                  child: child,
                ),
              AppButtonVariant.secondary => OutlinedButton(
                  onPressed: widget.onPressed,
                  child: child,
                ),
            },
          ),
        ),
      ),
    );
  }
}
