import 'package:material_ui/material_ui.dart';

import '../../core/layout/responsive.dart';
import '../../core/motion/reduced_motion.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_spacing.dart';
import '../../data/models/experience.dart';
import 'pipeline_wire.dart';
import 'story_card.dart';

/// A light tours the roles in a loop, drifting while each card is read and
/// speeding up into the next. Manual choices carry the tour on from there.
class ExperienceJourney extends StatefulWidget {
  const ExperienceJourney({super.key, required this.roles});

  /// Oldest first.
  final List<Experience> roles;

  @override
  State<ExperienceJourney> createState() => _ExperienceJourneyState();
}

class _ExperienceJourneyState extends State<ExperienceJourney>
    with TickerProviderStateMixin {
  /// Share of a segment covered while the card is being read.
  static const double _drift = 0.4;

  /// One leg: the slow drift, then the dash to the next role.
  late final AnimationController _leg = AnimationController(
    vsync: this,
    duration: AppMotion.rest + AppMotion.travel,
  )
    ..addListener(_move)
    ..addStatusListener(_onLegEnd);

  /// Carries the light to a role the visitor picked.
  late final AnimationController _glide = AnimationController(
    vsync: this,
    duration: AppMotion.travel,
  )..addListener(_move);

  /// In node units: 0 is the first role, -1 and [_last] + 1 are the edges.
  final _position = ValueNotifier<double>(0);

  int _index = 0;
  double _glideFrom = 0;
  bool _paused = false;
  bool _details = false;
  bool _started = false;

  int get _last => widget.roles.length - 1;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (context.reduceMotion) {
      // No tour: open on the current role.
      if (!_started) _index = _last;
      _position.value = _index.toDouble();
    }
    _started = true;
    _sync();
  }

  /// Runs or holds the tour. Ticks only happen while it is on screen.
  void _sync() {
    if (context.reduceMotion || _paused || _details) {
      _leg.stop();
    } else if (!_glide.isAnimating && !_leg.isAnimating) {
      _leg.forward();
    }
  }

  void _move() {
    if (_glide.isAnimating) {
      final t = Curves.easeInOut.transform(_glide.value);
      _position.value = _glideFrom + (_index - _glideFrom) * t;
      return;
    }
    const split = 7 / 8.6;
    final atEnd = _index == _last;
    final drift = atEnd ? 1.0 : _drift;
    final t = _leg.value;
    if (t < split) {
      _position.value = _index + drift * (t / split);
      return;
    }
    final dash = Curves.easeInOut.transform((t - split) / (1 - split));
    // After the latest role the light re-enters from the left edge.
    _position.value =
        atEnd ? dash - 1 : _index + drift + (1 - drift) * dash;
  }

  void _onLegEnd(AnimationStatus status) {
    if (status != AnimationStatus.completed) return;
    setState(() {
      _index = (_index + 1) % widget.roles.length;
      _details = false;
    });
    _leg.forward(from: 0);
  }

  void _select(int index) {
    _leg
      ..stop()
      ..value = 0;
    _glideFrom = _position.value.clamp(0, _last.toDouble());
    setState(() {
      _index = index;
      _details = false;
    });
    if (context.reduceMotion) {
      _position.value = index.toDouble();
    } else {
      _glide.forward(from: 0).then((_) {
        if (mounted) _sync();
      });
    }
  }

  void _togglePlay() {
    setState(() {
      _paused = !_paused;
      if (!_paused) _details = false;
    });
    _sync();
  }

  /// Open details hold the tour until they are closed.
  void _toggleDetails() {
    setState(() => _details = !_details);
    _sync();
  }

  @override
  void dispose() {
    _leg.dispose();
    _glide.dispose();
    _position.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final playLabel = _paused || _details ? 'Play' : 'Pause';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PipelineWire(
          roles: widget.roles,
          position: _position,
          selected: _index,
          onSelected: _select,
          showNames: context.screenSize != ScreenSize.mobile,
        ),
        IndexedStack(
          index: _index,
          sizing: StackFit.passthrough,
          children: [
            for (var i = 0; i <= _last; i++)
              StoryCard(
                experience: widget.roles[i],
                active: i == _index,
                detailsOpen: i == _index && _details,
                onToggleDetails: _toggleDetails,
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            IconButton(
              tooltip: 'Previous role',
              onPressed: _index > 0 ? () => _select(_index - 1) : null,
              icon: const Icon(Icons.chevron_left),
            ),
            Text(
              '${_index + 1} / ${widget.roles.length}',
              style: theme.textTheme.labelMedium,
            ),
            IconButton(
              tooltip: 'Next role',
              onPressed: _index < _last ? () => _select(_index + 1) : null,
              icon: const Icon(Icons.chevron_right),
            ),
            OutlinedButton(onPressed: _togglePlay, child: Text(playLabel)),
          ],
        ),
      ],
    );
  }
}
