import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../data/content_scope.dart';
import '../../core/motion/reduced_motion.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/glow_card.dart';

/// Two lanes filling in real time, so the speed-up can be felt.
class SpeedRace extends StatefulWidget {
  const SpeedRace({super.key});

  @override
  State<SpeedRace> createState() => _SpeedRaceState();
}

class _SpeedRaceState extends State<SpeedRace>
    with SingleTickerProviderStateMixin {
  /// One run plus a pause to compare.
  static const int _cycleMs = 2600;

  late final AnimationController _run = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: _cycleMs),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (context.reduceMotion) {
      _run
        ..stop()
        ..value = 1;
    } else if (!_run.isAnimating) {
      _run.repeat();
    }
  }

  void _restart() {
    _run
      ..value = 0
      ..repeat();
  }

  @override
  void dispose() {
    _run.dispose();
    super.dispose();
  }

  Widget _lane(BuildContext context, String label, int ms, Color color) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AnimatedBuilder(
            animation: _run,
            builder: (context, _) {
              final elapsed = _run.value * _cycleMs;
              final done = elapsed >= ms;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    '$label · ${math.min(elapsed.round(), ms)}ms'
                    '${done ? ' · done' : ''}',
                    style: theme.textTheme.labelMedium,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  LinearProgressIndicator(
                    value: math.min(1, elapsed / ms),
                    minHeight: AppSpacing.sm,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                    color: color,
                    backgroundColor: theme.colorScheme.surfaceContainerHigh,
                    semanticsLabel: '$label, $ms milliseconds',
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GlowCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(context.content.impact.raceTitle, style: theme.textTheme.titleLarge),
          const SizedBox(height: AppSpacing.xxs),
          Text(context.content.impact.raceCaption, style: theme.textTheme.bodyMedium),
          _lane(
            context,
            'Before',
            context.content.impact.slowMs,
            theme.colorScheme.outline,
          ),
          _lane(
            context,
            'After',
            context.content.impact.fastMs,
            theme.colorScheme.primary,
          ),
          if (!context.reduceMotion)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: _restart,
                icon: const Icon(Icons.replay),
                label: const Text('Run again'),
              ),
            ),
        ],
      ),
    );
  }
}
