import 'package:material_ui/material_ui.dart';

/// Pauses every animation below it while scrolled out of view.
class ActiveWhenVisible extends StatefulWidget {
  const ActiveWhenVisible({super.key, required this.child});

  final Widget child;

  @override
  State<ActiveWhenVisible> createState() => _ActiveWhenVisibleState();
}

class _ActiveWhenVisibleState extends State<ActiveWhenVisible> {
  ScrollPosition? _position;
  bool _visible = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _position?.removeListener(_check);
    _position = Scrollable.maybeOf(context)?.position;
    _position?.addListener(_check);
    MediaQuery.sizeOf(context); // Re-check after a window resize.
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  void _check() {
    if (!mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.attached || !box.hasSize) return;
    final top = box.localToGlobal(Offset.zero).dy;
    final visible =
        top < MediaQuery.sizeOf(context).height && top + box.size.height > 0;
    if (visible != _visible) setState(() => _visible = visible);
  }

  @override
  void dispose() {
    _position?.removeListener(_check);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      TickerMode(enabled: _visible, child: widget.child);
}
