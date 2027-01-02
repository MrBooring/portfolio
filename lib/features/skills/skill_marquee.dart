import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_motion.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/tech_chip.dart';
import '../../data/models/skill_category.dart';

/// One endlessly drifting row of skills. Hovering or pressing holds it still.
class SkillMarquee extends StatefulWidget {
  const SkillMarquee({
    super.key,
    required this.categories,
    required this.reversed,
  });

  final List<SkillCategory> categories;

  /// Drifts left to right.
  final bool reversed;

  @override
  State<SkillMarquee> createState() => _SkillMarqueeState();
}

class _SkillMarqueeState extends State<SkillMarquee>
    with SingleTickerProviderStateMixin {
  static const double _height = AppSpacing.touchTarget;

  late final AnimationController _loop = AnimationController(
    vsync: this,
    duration: AppMotion.marquee,
  )..repeat();

  @override
  void dispose() {
    _loop.dispose();
    super.dispose();
  }

  /// A mouse is still hovering after a click, so only touch resumes here.
  void _release(PointerDeviceKind kind) {
    if (kind != PointerDeviceKind.mouse) _loop.repeat();
  }

  /// Half of the strip. Listed twice so it always outruns the screen.
  Widget _half() {
    final theme = Theme.of(context);
    return Row(
      children: [
        for (var repeat = 0; repeat < 2; repeat++)
          for (final category in widget.categories) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Text(
                category.name,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
            for (final skill in category.skills)
              Padding(
                padding: const EdgeInsets.only(right: AppSpacing.xs),
                child: TechChip(skill),
              ),
          ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // Screen readers get each category once, without the repeats.
    final label = [
      for (final c in widget.categories) '${c.name}: ${c.skills.join(', ')}',
    ].join('. ');

    return Semantics(
      label: label,
      excludeSemantics: true,
      child: MouseRegion(
        onEnter: (_) => _loop.stop(),
        onExit: (_) => _loop.repeat(),
        child: Listener(
          onPointerDown: (_) => _loop.stop(),
          onPointerUp: (event) => _release(event.kind),
          onPointerCancel: (event) => _release(event.kind),
          // Fades both ends.
          child: ShaderMask(
          blendMode: BlendMode.dstIn,
          shaderCallback: (bounds) {
            final solid = Theme.of(context).colorScheme.onSurface;
            final clear = solid.withValues(alpha: 0);
            return LinearGradient(
              colors: [clear, solid, solid, clear],
              stops: const [0, 0.08, 0.92, 1],
            ).createShader(bounds);
          },
          child: ClipRect(
            child: SizedBox(
              height: _height,
              child: OverflowBox(
                maxWidth: double.infinity,
                alignment: Alignment.centerLeft,
                child: AnimatedBuilder(
                  animation: _loop,
                  builder: (context, child) {
                    final t =
                        widget.reversed ? 1 - _loop.value : _loop.value;
                    return FractionalTranslation(
                      translation: Offset(-0.5 * t, 0),
                      child: child,
                    );
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [_half(), _half()],
                  ),
                ),
              ),
            ),
          ),
        ),
        ),
      ),
    );
  }
}
