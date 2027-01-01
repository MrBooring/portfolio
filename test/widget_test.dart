import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/app/app.dart';
import 'package:portfolio/core/layout/responsive.dart';
import 'package:portfolio/data/portfolio_content.dart';
import 'package:portfolio/data/project_content.dart';
import 'package:portfolio/data/skill_content.dart';
import 'package:portfolio/features/navigation/nav_bar.dart';

void setWidth(WidgetTester tester, double width) {
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

/// With animations off the page can settle.
void reduceMotion(WidgetTester tester) {
  tester.platformDispatcher.accessibilityFeaturesTestValue =
      const FakeAccessibilityFeatures(disableAnimations: true);
  addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
}

double scrollOffset(WidgetTester tester) => tester
    .widget<SingleChildScrollView>(find.byType(SingleChildScrollView).first)
    .controller!
    .offset;

void main() {
  test('breakpoints map widths to screen sizes', () {
    expect(ScreenSize.fromWidth(599), ScreenSize.mobile);
    expect(ScreenSize.fromWidth(600), ScreenSize.tablet);
    expect(ScreenSize.fromWidth(1023), ScreenSize.tablet);
    expect(ScreenSize.fromWidth(1024), ScreenSize.desktop);
  });

  for (final width in [320.0, 768.0, 1024.0, 1440.0]) {
    testWidgets('hero animates without errors at ${width.toInt()}px',
        (tester) async {
      setWidth(tester, width);

      await tester.pumpWidget(const PortfolioApp());
      // The looping animations never settle, so step through time instead.
      for (var i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 400));
      }

      expect(find.text(PortfolioContent.name), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('desktop navigation scrolls to a section', (tester) async {
    setWidth(tester, 1440);
    reduceMotion(tester);
    await tester.pumpWidget(const PortfolioApp());
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(NavBar),
        matching: find.text('Experience'),
      ),
    );
    await tester.pumpAndSettle();

    expect(scrollOffset(tester), greaterThan(0));
    expect(tester.takeException(), isNull);
  });

  testWidgets('mobile menu opens, navigates and closes', (tester) async {
    setWidth(tester, 360);
    reduceMotion(tester);
    await tester.pumpWidget(const PortfolioApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Open menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ListTile, 'Skills'));
    await tester.pumpAndSettle();

    expect(find.byType(ListTile), findsNothing);
    expect(scrollOffset(tester), greaterThan(0));
    expect(tester.takeException(), isNull);
  });

  testWidgets('mobile menu animates open with motion on', (tester) async {
    setWidth(tester, 360);
    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(seconds: 2));

    await tester.tap(find.byTooltip('Open menu'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.widgetWithText(ListTile, 'Skills'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('experience lists every role', (tester) async {
    setWidth(tester, 360);
    reduceMotion(tester);
    await tester.pumpWidget(const PortfolioApp());
    await tester.pumpAndSettle();

    for (final item in PortfolioContent.experience) {
      expect(find.text(item.period), findsOneWidget);
    }
  });

  testWidgets('sections reveal when scrolled into view', (tester) async {
    setWidth(tester, 1440);
    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(seconds: 2));

    final last = find.text(PortfolioContent.experience.last.company);
    double opacity() => tester
        .widget<Opacity>(
          find.ancestor(of: last, matching: find.byType(Opacity)).first,
        )
        .opacity;
    expect(opacity(), 0);

    await tester.ensureVisible(last);
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));

    expect(opacity(), 1);
    expect(tester.takeException(), isNull);
  });

  testWidgets('projects and skills are listed', (tester) async {
    setWidth(tester, 320);
    reduceMotion(tester);
    await tester.pumpWidget(const PortfolioApp());
    await tester.pumpAndSettle();

    for (final project in [
      ...ProjectContent.featured,
      ...ProjectContent.more,
    ]) {
      expect(find.text(project.name), findsOneWidget);
    }
    for (final category in SkillContent.categories) {
      expect(find.text(category.name), findsOneWidget);
    }
    expect(tester.takeException(), isNull);
  });
}
