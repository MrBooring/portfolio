import 'package:material_ui/material_ui.dart';

import '../../core/layout/responsive.dart';
import '../../core/layout/section_container.dart';
import '../../core/motion/active_when_visible.dart';
import '../../core/motion/reduced_motion.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/link_opener.dart';
import '../../core/widgets/glow_card.dart';
import '../../core/widgets/section_header.dart';

/// Dart typing itself out beside the widget it describes.
class CodePreviewSection extends StatelessWidget {
  const CodePreviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const SectionContainer(
      compact: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(eyebrow: 'Playground', title: 'From code to screen'),
          SizedBox(height: AppSpacing.lg),
          ActiveWhenVisible(enterAt: 0.8, child: _CodePreview()),
        ],
      ),
    );
  }
}

class _CodePreview extends StatefulWidget {
  const _CodePreview();

  @override
  State<_CodePreview> createState() => _CodePreviewState();
}

class _CodePreviewState extends State<_CodePreview>
    with SingleTickerProviderStateMixin {
  /// Each part of the code and, after it is typed, the widget it adds.
  static const _parts = [
    'Card(\n  child: Column(\n    children: [\n',
    "      Text('Hello!'),\n",
    "      Text('I build Flutter apps.'),\n",
    "      FilledButton(\n        child: Text('Say hello'),\n      ),\n",
    '    ],\n  ),\n)',
  ];

  static final String _code = _parts.join();

  late final AnimationController _typing = AnimationController(
    vsync: this,
    duration: AppMotion.typing,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (context.reduceMotion) {
      _typing.value = 1;
    } else if (_typing.isDismissed) {
      // Held by the ticker until the section is on screen.
      _typing.forward();
    }
  }

  @override
  void dispose() {
    _typing.dispose();
    super.dispose();
  }

  /// True once the code up to and including part [i] has been typed.
  bool _typed(int i, int count) =>
      count >= _parts.take(i + 1).join().length;

  Widget _editor(BuildContext context, int count) {
    final theme = Theme.of(context);
    return GlowCard(
      child: ExcludeSemantics(
        child: Text.rich(
          TextSpan(
            children: [
              TextSpan(text: _code.substring(0, count)),
              // Reserves the full size, so nothing shifts while typing.
              TextSpan(
                text: _code.substring(count),
                style: const TextStyle(color: Colors.transparent),
              ),
            ],
          ),
          style: theme.textTheme.labelMedium,
        ),
      ),
    );
  }

  Widget _part(bool shown, Widget child) {
    return Visibility(
      visible: shown,
      maintainSize: true,
      maintainAnimation: true,
      maintainState: true,
      child: Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: child,
      ),
    );
  }

  Widget _result(BuildContext context, int count) {
    final theme = Theme.of(context);
    return GlowCard(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _part(
            _typed(1, count),
            Text('Hello!', style: theme.textTheme.headlineMedium),
          ),
          _part(
            _typed(2, count),
            Text('I build Flutter apps.', style: theme.textTheme.bodyLarge),
          ),
          _part(
            _typed(3, count),
            FilledButton(
              onPressed: () => LinkOpener.email(context),
              child: const Text('Say hello'),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final desktop = context.screenSize == ScreenSize.desktop;
    return AnimatedBuilder(
      animation: _typing,
      builder: (context, _) {
        final count = (_typing.value * _code.length).round();
        final editor = _editor(context, count);
        final result = _result(context, count);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (desktop)
              Row(
                children: [
                  Expanded(child: editor),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(child: result),
                ],
              )
            else ...[
              editor,
              const SizedBox(height: AppSpacing.md),
              result,
            ],
            if (!context.reduceMotion)
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: () => _typing.forward(from: 0),
                  icon: const Icon(Icons.replay),
                  label: const Text('Type it again'),
                ),
              ),
          ],
        );
      },
    );
  }
}
