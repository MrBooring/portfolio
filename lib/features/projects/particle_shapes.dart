import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../data/models/project.dart';

/// Target points for each motif, inside a 300 x 300 box centred on zero.
List<Offset> particleShape(ProjectMotif motif, int count) {
  final random = math.Random(motif.index + 1);
  double jitter() => (random.nextDouble() - 0.5) * 12;

  List<Offset> along(List<Path> strokes) {
    final metrics = [for (final p in strokes) ...p.computeMetrics()];
    final total = metrics.fold(0.0, (sum, m) => sum + m.length);
    return List.generate(count, (i) {
      var d = total * i / count;
      for (final metric in metrics) {
        if (d <= metric.length) {
          return metric.getTangentForOffset(d)!.position +
              Offset(jitter(), jitter());
        }
        d -= metric.length;
      }
      return Offset.zero;
    });
  }

  List<Offset> inside(Path path) {
    final bounds = path.getBounds();
    final points = <Offset>[];
    while (points.length < count) {
      final p = Offset(
        bounds.left + random.nextDouble() * bounds.width,
        bounds.top + random.nextDouble() * bounds.height,
      );
      if (path.contains(p)) points.add(p);
    }
    return points;
  }

  switch (motif) {
    case ProjectMotif.scan:
      return along([
        Path()
          ..moveTo(-140, 0)
          ..lineTo(-70, 0)
          ..lineTo(-40, -60)
          ..lineTo(0, 80)
          ..lineTo(40, -105)
          ..lineTo(70, 0)
          ..lineTo(140, 0),
      ]);
    case ProjectMotif.ledger:
      const heights = [80.0, 120.0, 100.0, 170.0, 220.0];
      final bars = Path();
      for (var i = 0; i < heights.length; i++) {
        final x = -110.0 + i * 55;
        bars.addRect(Rect.fromLTRB(x - 17, 110 - heights[i], x + 17, 110));
      }
      return inside(bars);
    case ProjectMotif.droplet:
      return inside(
        Path()
          ..moveTo(0, -135)
          ..cubicTo(40, -75, 92, -15, 92, 45)
          ..arcToPoint(const Offset(-92, 45), radius: const Radius.circular(92))
          ..cubicTo(-92, -15, -40, -75, 0, -135)
          ..close(),
      );
    case ProjectMotif.shield:
      return along([
        Path()
          ..moveTo(0, -125)
          ..lineTo(105, -85)
          ..cubicTo(105, 30, 65, 95, 0, 130)
          ..cubicTo(-65, 95, -105, 30, -105, -85)
          ..close(),
        Path()
          ..moveTo(-48, -5)
          ..lineTo(-12, 32)
          ..lineTo(55, -42),
      ]);
  }
}
