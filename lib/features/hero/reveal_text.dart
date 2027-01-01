import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_motion.dart';

/// Fades and lifts [child] in during the [start]-[end] slice of [animation].
class IntroFade extends StatelessWidget {
  const IntroFade({
    super.key,
    required this.animation,
    required this.start,
    required this.end,
    required this.child,
  });

  final Animation<double> animation;
  final double start;
  final double end;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final curve = Interval(start, end, curve: AppMotion.emphasized);
    return AnimatedBuilder(
      animation: animation,
      child: child,
      builder: (context, child) {
        final t = curve.transform(animation.value);
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, 24 * (1 - t)),
            child: child,
          ),
        );
      },
    );
  }
}

/// Reveals [text] one word at a time.
class RevealText extends StatelessWidget {
  const RevealText({
    super.key,
    required this.text,
    required this.animation,
    this.style,
  });

  final String text;
  final Animation<double> animation;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final words = text.split(' ');
    return Semantics(
      header: true,
      label: text,
      excludeSemantics: true,
      child: Wrap(
        children: [
          for (var i = 0; i < words.length; i++)
            IntroFade(
              animation: animation,
              start: 0.1 + 0.4 * i / words.length,
              end: 0.4 + 0.4 * i / words.length,
              child: Text('${words[i]} ', style: style),
            ),
        ],
      ),
    );
  }
}
