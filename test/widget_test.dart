import 'dart:convert';
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/app/app.dart';
import 'package:portfolio/core/layout/responsive.dart';
import 'package:portfolio/data/content_repository.dart';
import 'package:portfolio/data/firestore_content_repository.dart';
import 'package:portfolio/data/models/portfolio_data.dart';
import 'package:portfolio/features/navigation/nav_bar.dart';

final content = PortfolioData.fromJson(
  jsonDecode(File(AssetContentRepository.path).readAsStringSync()) as Json,
);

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

double scrollOffset(WidgetTester tester) =>
    tester.state<ScrollableState>(find.byType(Scrollable).first).position.pixels;

/// Centres a target so the fixed navigation bar cannot cover it.
Future<void> reveal(WidgetTester tester, Finder finder) =>
    Scrollable.ensureVisible(tester.element(finder), alignment: 0.5);

void main() {
  FirestoreContentRepository firestore(http.Response response) =>
      FirestoreContentRepository(
        projectId: 'test',
        apiKey: 'key',
        client: MockClient((_) async => response),
      );

  test('content loads from a Firestore document', () async {
    final source = File(AssetContentRepository.path).readAsStringSync();
    final body = jsonEncode({
      'fields': {
        'json': {'stringValue': source},
      },
    });

    final loaded = await firestore(
      http.Response.bytes(utf8.encode(body), 200),
    ).load();

    expect(loaded.profile.name, content.profile.name);
    expect(loaded.contactTitle, content.contactTitle);
  });

  test('a failed request falls back to the bundled content', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final loaded = await FallbackContentRepository(
      firestore(http.Response('denied', 403)),
      const AssetContentRepository(),
    ).load();

    expect(loaded.profile.name, content.profile.name);
  });

  test('the bundled content loads', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final loaded = await const AssetContentRepository().load();

    expect(loaded.profile.name, isNotEmpty);
    expect(loaded.experience, isNotEmpty);
  });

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

      await tester.pumpWidget(PortfolioApp(content: content));
      // The looping animations never settle, so step through time instead.
      for (var i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 400));
      }

      expect(find.text(content.profile.name), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('desktop navigation scrolls to a section', (tester) async {
    setWidth(tester, 1440);
    reduceMotion(tester);
    await tester.pumpWidget(PortfolioApp(content: content));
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
    await tester.pumpWidget(PortfolioApp(content: content));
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
    await tester.pumpWidget(PortfolioApp(content: content));
    await tester.pump(const Duration(seconds: 2));

    await tester.tap(find.byTooltip('Open menu'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.widgetWithText(ListTile, 'Skills'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('each pipeline node shows its role', (tester) async {
    setWidth(tester, 360);
    reduceMotion(tester);
    await tester.pumpWidget(PortfolioApp(content: content));
    await tester.pumpAndSettle();

    final roles = content.experience.reversed.toList();
    for (var i = 0; i < roles.length; i++) {
      final node = find.byKey(ValueKey('role-node-$i'));
      await reveal(tester, node);
      await tester.tap(node);
      await tester.pumpAndSettle();
      expect(find.text(roles[i].period), findsOneWidget);
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('journey plays by itself and loops', (tester) async {
    setWidth(tester, 1440);
    await tester.pumpWidget(PortfolioApp(content: content));
    await tester.pump(const Duration(seconds: 2));
    await reveal(tester, find.byKey(const ValueKey('role-node-0')));

    Future<void> run(int seconds) async {
      for (var i = 0; i < seconds * 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    final roles = content.experience.reversed.toList();
    expect(find.text(roles.first.problem), findsOneWidget);
    await run(30);
    expect(find.text(roles.last.problem), findsOneWidget);
    await run(8);
    expect(find.text(roles.first.problem), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final width in [360.0, 1440.0]) {
    testWidgets('project tabs switch at ${width.toInt()}px with motion on',
        (tester) async {
      setWidth(tester, width);
      await tester.pumpWidget(PortfolioApp(content: content));
      await tester.pump(const Duration(seconds: 2));

      for (var i = 0; i < content.featuredProjects.length; i++) {
        final tab = find.byKey(ValueKey('project-tab-$i'));
        await reveal(tester, tab);
        await tester.pump(const Duration(seconds: 1));
        await tester.tap(tab);
        for (var f = 0; f < 10; f++) {
          await tester.pump(const Duration(milliseconds: 300));
        }
        expect(
          find.text(content.featuredProjects[i].summary),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
      }
    });
  }

  testWidgets('sections reveal when scrolled into view', (tester) async {
    setWidth(tester, 1440);
    await tester.pumpWidget(PortfolioApp(content: content));
    await tester.pump(const Duration(seconds: 2));

    final last = find.text(content.education.degree);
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
    await tester.pumpWidget(PortfolioApp(content: content));
    await tester.pumpAndSettle();

    for (final project in [
      ...content.featuredProjects,
      ...content.otherProjects,
    ]) {
      // Featured names appear on the tab and in the details.
      expect(find.text(project.name), findsAtLeastNWidgets(1));
    }
    for (final category in content.skills) {
      expect(find.text(category.name), findsOneWidget);
      for (final skill in category.skills) {
        expect(find.text(skill), findsAtLeastNWidgets(1));
      }
    }
    expect(tester.takeException(), isNull);
  });

  // Layout overflows throw, so walking the page catches them.
  for (final (size, textScale) in [
    (const Size(320, 640), 1.0),
    (const Size(360, 740), 1.5),
    (const Size(740, 360), 1.0),
    (const Size(768, 1024), 1.3),
    (const Size(1440, 900), 1.0),
  ]) {
    testWidgets(
        'no overflow from top to bottom at ${size.width.toInt()}x'
        '${size.height.toInt()}, text x$textScale', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = textScale;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final report = FlutterError.onError!;
      FlutterError.onError = (details) {
        debugPrint(details.toString());
        report(details);
      };
      addTearDown(() => FlutterError.onError = report);
      await tester.pumpWidget(PortfolioApp(content: content));
      await tester.pump(const Duration(seconds: 2));

      final scrollable = tester.state<ScrollableState>(
        find.byType(Scrollable).first,
      );
      for (var y = 0.0;
          y < scrollable.position.maxScrollExtent;
          y += size.height * 0.8) {
        scrollable.position.jumpTo(y);
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
        expect(tester.takeException(), isNull);
      }
      FlutterError.onError = report;
    });
  }

  testWidgets('keyboard scrolls the page', (tester) async {
    setWidth(tester, 1440);
    reduceMotion(tester);
    await tester.pumpWidget(PortfolioApp(content: content));
    await tester.pumpAndSettle();

    await tester.sendKeyEvent(LogicalKeyboardKey.pageDown);
    await tester.pumpAndSettle();

    expect(scrollOffset(tester), greaterThan(0));
  });

  testWidgets('wheel notches ease and add up', (tester) async {
    setWidth(tester, 1440);
    await tester.pumpWidget(PortfolioApp(content: content));
    await tester.pump(const Duration(seconds: 2));

    final mouse = TestPointer(1, PointerDeviceKind.mouse)
      ..hover(const Offset(700, 450));
    await tester.sendEventToBinding(mouse.scroll(const Offset(0, 100)));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(scrollOffset(tester), inExclusiveRange(0, 100));

    await tester.sendEventToBinding(mouse.scroll(const Offset(0, 100)));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(scrollOffset(tester), moreOrLessEquals(200, epsilon: 1));
    expect(tester.takeException(), isNull);
  });

  testWidgets('mobile menu closes on an outside tap', (tester) async {
    setWidth(tester, 360);
    reduceMotion(tester);
    await tester.pumpWidget(PortfolioApp(content: content));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Open menu'));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(180, 880));
    await tester.pumpAndSettle();

    expect(find.byType(ListTile), findsNothing);
  });

  for (final url in ['', 'https://rzp.io/example']) {
    testWidgets('coffee button ${url.isEmpty ? 'hidden' : 'shown'}',
        (tester) async {
      setWidth(tester, 360);
      reduceMotion(tester);
      final json = jsonDecode(
        File(AssetContentRepository.path).readAsStringSync(),
      ) as Json;
      (json['profile'] as Json)['supportUrl'] = url;

      await tester.pumpWidget(
        PortfolioApp(content: PortfolioData.fromJson(json)),
      );
      await tester.pumpAndSettle();

      expect(
        find.text('Buy me a coffee'),
        url.isEmpty ? findsNothing : findsOneWidget,
      );
    });
  }

  testWidgets('email copies and back to top works', (tester) async {
    setWidth(tester, 360);
    reduceMotion(tester);
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String?;
        }
        return null;
      },
    );
    await tester.pumpWidget(PortfolioApp(content: content));
    await tester.pumpAndSettle();

    expect(find.text(content.education.degree), findsOneWidget);
    expect(find.text('44ms'), findsOneWidget);

    await reveal(tester, find.text('Copy email'));
    await tester.tap(find.text('Copy email'));
    await tester.pump();
    expect(copied, content.profile.email);
    expect(find.text('Copied'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    expect(find.text('Copy email'), findsOneWidget);

    await reveal(tester, find.text('Back to top'));
    await tester.tap(find.text('Back to top'));
    await tester.pumpAndSettle();
    expect(scrollOffset(tester), 0);
    expect(tester.takeException(), isNull);
  });
}
