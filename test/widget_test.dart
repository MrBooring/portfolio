import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/app/app.dart';
import 'package:portfolio/core/layout/responsive.dart';
import 'package:portfolio/data/portfolio_content.dart';

void main() {
  test('breakpoints map widths to screen sizes', () {
    expect(ScreenSize.fromWidth(599), ScreenSize.mobile);
    expect(ScreenSize.fromWidth(600), ScreenSize.tablet);
    expect(ScreenSize.fromWidth(1023), ScreenSize.tablet);
    expect(ScreenSize.fromWidth(1024), ScreenSize.desktop);
  });

  for (final width in [320.0, 768.0, 1440.0]) {
    testWidgets('app lays out without errors at ${width.toInt()}px',
        (tester) async {
      tester.view.physicalSize = Size(width, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const PortfolioApp());
      await tester.pumpAndSettle();

      expect(find.text(PortfolioContent.name), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
