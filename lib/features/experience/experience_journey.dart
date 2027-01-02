import 'package:material_ui/material_ui.dart';

import '../../core/layout/responsive.dart';
import '../../core/motion/reduced_motion.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_spacing.dart';
import '../../data/models/experience.dart';
import 'pipeline_wire.dart';
import 'story_card.dart';

/// A light travels from the first role to the latest, once. The card changes
/// when it arrives; any manual choice hands control to the visitor.
class ExperienceJourney extends StatefulWidget {
  const ExperienceJourney({super.key, required this.roles});

  /// Oldest first.
  final List<Experience> roles;

  @override
  State<ExperienceJourney> createState() => _ExperienceJourneyState();
}

class _ExperienceJourneyState extends State<ExperienceJourney>
    with TickerProviderStateMixin {
  late final AnimationController _position = AnimationController(
    vsync: this,
    duration: AppMotion.travel,
  );
  late final AnimationController _rest = AnimationController(
    vsync: this,
    duration: AppMotion.rest,
  )..addStatusListener(_onRested);

  int _index = 0;
  bool _playing = true;
  bool _details = false;
  bool _started = false;

  int get _last => widget.roles.length - 1;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (context.reduceMotion) {
      // No tour: open on the current role.
      _playing = false;
      _rest.stop();
      if (!_started) _index = _last;
      _position.value = _index / _last;
    } else if (!_started) {
      // Ticks only once the section is on screen.
      _rest.forward();
    }
    _started = true;
  }

  void _onRested(AnimationStatus status) {
    if (status != AnimationStatus.completed || !_playing) return;
    if (_index == _last) {
      setState(() => _playing = false);
      return;
    }
    final next = _index + 1;
    _position.animateTo(next / _last, curve: Curves.easeInOut).then((_) {
      if (!mounted) return;
      setState(() {
        _index = next;
        _details = false;
      });
      _rest.forward(from: 0);
    });
  }

  void _select(int index) {
    _rest.stop();
    setState(() {
      _playing = false;
      _index = index;
      _details = false;
    });
    if (context.reduceMotion) {
      _position.value = index / _last;
    } else {
      _position.animateTo(index / _last, curve: Curves.easeInOut);
    }
  }

  bool get _finished => !_playing && _index == _last;

  void _togglePlay() {
    if (_playing) {
      _rest.stop();
      _position.stop();
      setState(() => _playing = false);
      return;
    }
    if (_finished) {
      // Replay from the first role.
      _position.value = 0;
      setState(() => _index = 0);
    } else {
      _position.value = _index / _last;
      setState(() {});
    }
    _playing = true;
    _rest.forward(from: 0);
  }

  void _toggleDetails() {
    // Reading the details pauses the tour.
    _rest.stop();
    _position.stop();
    setState(() {
      _playing = false;
      _details = !_details;
    });
  }

  @override
  void dispose() {
    _position.dispose();
    _rest.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final playLabel =
        _playing ? 'Pause' : (_finished ? 'Replay' : 'Play');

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
