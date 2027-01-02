import 'package:material_ui/material_ui.dart';

import '../../core/layout/responsive.dart';
import '../../core/motion/auto_cycle.dart';
import '../../core/motion/reduced_motion.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/glow_card.dart';
import '../../data/models/project.dart';
import 'particle_field.dart';
import 'project_cards.dart';

/// Tabs, a particle stage and the selected project's details.
class ProjectShowcase extends StatelessWidget {
  const ProjectShowcase({super.key, required this.projects});

  final List<Project> projects;

  @override
  Widget build(BuildContext context) {
    final desktop = context.screenSize == ScreenSize.desktop;
    return AutoCycle(
      count: projects.length,
      builder: (context, index, dwell, select) {
        final stage = _Stage(project: projects[index]);
        // Sized to the longest project, so the page never jumps.
        final details = IndexedStack(
          index: index,
          sizing: StackFit.passthrough,
          children: [
            for (final project in projects)
              ProjectDetails(project: project, compact: false),
          ],
        );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: [
                for (var i = 0; i < projects.length; i++)
                  _Tab(
                    key: ValueKey('project-tab-$i'),
                    label: projects[i].name,
                    selected: i == index,
                    dwell: dwell,
                    onTap: () => select(i),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            GlowCard(
              padding: EdgeInsets.all(desktop ? AppSpacing.xl : AppSpacing.md),
              child: desktop
                  ? Row(
                      children: [
                        Expanded(flex: 4, child: details),
                        const SizedBox(width: AppSpacing.xl),
                        Expanded(flex: 6, child: stage),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        stage,
                        const SizedBox(height: AppSpacing.md),
                        details,
                      ],
                    ),
            ),
          ],
        );
      },
    );
  }
}

/// The particle cloud; screenshots emerge from it once it has formed.
class _Stage extends StatelessWidget {
  const _Stage({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screens = project.screenshots;
    final height = context.responsive(mobile: 320.0, desktop: 440.0);

    return Column(
      children: [
        SizedBox(
          height: height,
          child: TweenAnimationBuilder<double>(
            key: ValueKey(project.name),
            tween: Tween(begin: 0, end: 1),
            duration: context.motion(AppMotion.emerge),
            builder: (context, t, field) {
              final shown = screens.isEmpty
                  ? 0.0
                  : const Interval(0.6, 1, curve: AppMotion.standard)
                      .transform(t);
              return Stack(
                fit: StackFit.expand,
                children: [
                  Opacity(opacity: 1 - 0.8 * shown, child: field),
                  if (shown > 0)
                    IgnorePointer(
                      child: Opacity(
                        opacity: shown,
                        child: Transform.scale(
                          scale: 0.85 + 0.15 * shown,
                          child: _screens(),
                        ),
                      ),
                    ),
                ],
              );
            },
            // The global key keeps one swarm alive while projects change.
            child: ParticleField(
              key: const GlobalObjectKey('particle-field'),
              motif: project.motif,
            ),
          ),
        ),
        Text(
          project.note ?? '',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall,
        ),
      ],
    );
  }

  Widget _screens() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < project.screenshots.length; i++)
          Flexible(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xs),
              child: Image.asset(
                project.screenshots[i],
                fit: BoxFit.contain,
                semanticLabel: '${project.name} screen ${i + 1}',
              ),
            ),
          ),
      ],
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({
    super.key,
    required this.label,
    required this.selected,
    required this.dwell,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final Animation<double> dwell;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Semantics(
      selected: selected,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          foregroundColor: selected ? colors.primary : colors.onSurface,
          side: BorderSide(color: selected ? colors.primary : colors.outline),
        ),
        child: IntrinsicWidth(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(label, textAlign: TextAlign.center),
              const SizedBox(height: AppSpacing.xxs),
              // Time left before the next project.
              AnimatedBuilder(
                animation: dwell,
                builder: (context, _) => Transform.scale(
                  scaleX: selected ? dwell.value : 0,
                  alignment: Alignment.centerLeft,
                  child: Container(height: 2, color: colors.primary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
