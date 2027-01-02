import 'package:material_ui/material_ui.dart';

import '../motion/reduced_motion.dart';
import '../theme/app_motion.dart';
import '../theme/app_spacing.dart';
import '../utils/link_opener.dart';

/// Text link whose arrow nudges away on hover.
class SocialLink extends StatefulWidget {
  const SocialLink({super.key, required this.label, required this.url});

  final String label;
  final String url;

  @override
  State<SocialLink> createState() => _SocialLinkState();
}

class _SocialLinkState extends State<SocialLink> {
  bool _active = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = _active
        ? theme.colorScheme.primary
        : theme.colorScheme.onSurfaceVariant;

    return Semantics(
      link: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        onTap: () => LinkOpener.open(context, Uri.parse(widget.url)),
        onHover: (value) => setState(() => _active = value),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSpacing.touchTarget),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    widget.label,
                    style: theme.textTheme.labelMedium?.copyWith(color: color),
                  ),
                ),
                const SizedBox(width: AppSpacing.xxs),
                AnimatedSlide(
                  offset: _active ? const Offset(0.2, -0.2) : Offset.zero,
                  duration: context.motion(AppMotion.fast),
                  child: Icon(
                    Icons.arrow_outward,
                    size: AppSpacing.md,
                    color: color,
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
