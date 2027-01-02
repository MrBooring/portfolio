import 'package:material_ui/material_ui.dart';

import '../theme/app_motion.dart';
import 'reduced_motion.dart';

typedef CycleBuilder = Widget Function(
  BuildContext context,
  int index,
  Animation<double> dwell,
  ValueChanged<int> select,
);

/// Steps through [count] items until the visitor picks one. Hovering pauses it.
class AutoCycle extends StatefulWidget {
  const AutoCycle({
    super.key,
    required this.count,
    required this.builder,
    this.initial = 0,
  });

  final int count;
  final int initial;
  final CycleBuilder builder;

  @override
  State<AutoCycle> createState() => _AutoCycleState();
}

class _AutoCycleState extends State<AutoCycle>
    with SingleTickerProviderStateMixin {
  late int _index = widget.initial;
  bool _manual = false;

  late final AnimationController _dwell = AnimationController(
    vsync: this,
    duration: AppMotion.dwell,
  )..addStatusListener(_onStatus);

  void _onStatus(AnimationStatus status) {
    if (status != AnimationStatus.completed) return;
    setState(() => _index = (_index + 1) % widget.count);
    _dwell.forward(from: 0);
  }

  void _resume() {
    if (!_manual && !context.reduceMotion) _dwell.forward();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (context.reduceMotion) {
      _dwell.stop();
    } else if (!_dwell.isAnimating) {
      _resume();
    }
  }

  void _select(int index) {
    _manual = true;
    _dwell
      ..stop()
      ..value = 0;
    setState(() => _index = index);
  }

  @override
  void dispose() {
    _dwell.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _dwell.stop(),
      onExit: (_) => _resume(),
      child: widget.builder(context, _index, _dwell, _select),
    );
  }
}
