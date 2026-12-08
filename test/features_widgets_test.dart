import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:where_is_kenny/features/distance/widgets/compass_arrow.dart';
import 'package:where_is_kenny/features/distance/widgets/found_kenny_celebration.dart';
import 'package:where_is_kenny/features/distance/widgets/hot_cold_badge.dart';
import 'package:where_is_kenny/services/heading_service.dart';
import 'package:where_is_kenny/services/hot_cold_tracker.dart';
import 'package:where_is_kenny/services/share_service.dart';
import 'package:where_is_kenny/l10n/gen/app_localizations.dart';

Widget wrap(Widget w) => MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: Center(child: w)),
    );

String caption(WidgetTester t) =>
    t.widget<Text>(find.byKey(const ValueKey('compass-caption'))).data!;

double arrowTurns(WidgetTester t) => t
    .widget<AnimatedRotation>(find.byKey(const ValueKey('kenny-arrow')))
    .turns;

void main() {
  group('CompassArrow', () {
    testWidgets('no compass: shows map direction, arrow points at bearing', (t) async {
      await t.pumpWidget(wrap(const CompassArrow(bearingToKenny: 90, color: Colors.orange)));
      expect(caption(t), 'Kenny is to the E');
      expect(arrowTurns(t), closeTo(0.25, 1e-9));
    });

    testWidgets('with compass: tells you which way to turn', (t) async {
      final c = StreamController<HeadingReading>();
      await t.pumpWidget(wrap(CompassArrow(
        bearingToKenny: 90,
        color: Colors.orange,
        headings: c.stream,
      )));

      c.add(const HeadingReading(0)); // facing north, Kenny east
      await t.pump();
      expect(caption(t), 'Turn right 90° · E');
      expect(arrowTurns(t), closeTo(0.25, 1e-9));

      // Turn to face Kenny (smoothed, so feed a few readings)
      for (var i = 0; i < 30; i++) {
        c.add(const HeadingReading(85));
        await t.pump();
      }
      expect(caption(t), 'Straight ahead · E');
      expect((arrowTurns(t) * 360).abs(), lessThan(10));
      await c.close();
    });

    testWidgets('arrow takes the short way round when crossing north', (t) async {
      final c = StreamController<HeadingReading>();
      await t.pumpWidget(wrap(CompassArrow(
        bearingToKenny: 0,
        color: Colors.orange,
        headings: c.stream,
      )));
      c.add(const HeadingReading(10));
      await t.pump();
      final before = arrowTurns(t) * 360; // -10
      for (var i = 0; i < 30; i++) {
        c.add(const HeadingReading(350));
        await t.pump();
      }
      final after = arrowTurns(t) * 360; // +10, not 370 or -350
      expect(before, closeTo(-10, 0.5));
      expect(after, closeTo(10, 1));
      await c.close();
    });

    testWidgets('asks for calibration when the compass is unsure', (t) async {
      final c = StreamController<HeadingReading>();
      await t.pumpWidget(wrap(CompassArrow(
        bearingToKenny: 0,
        color: Colors.orange,
        headings: c.stream,
      )));
      c.add(const HeadingReading(0, accuracy: 45));
      await t.pump();
      expect(find.textContaining('figure 8'), findsOneWidget);
      await c.close();
    });
  });

  testWidgets('HotColdBadge shows warmer/colder and keeps its height', (t) async {
    await t.pumpWidget(wrap(const HotColdBadge(trend: Trend.none)));
    final h0 = t.getSize(find.byType(HotColdBadge)).height;
    expect(find.text('Warmer!'), findsNothing);

    await t.pumpWidget(wrap(const HotColdBadge(trend: Trend.warmer)));
    await t.pumpAndSettle();
    expect(find.text('Warmer!'), findsOneWidget);
    expect(t.getSize(find.byType(HotColdBadge)).height, h0);

    await t.pumpWidget(wrap(const HotColdBadge(trend: Trend.colder)));
    await t.pumpAndSettle();
    expect(find.text('Colder…'), findsOneWidget);
  });

  group('FoundKennyCelebration', () {
    testWidgets('card shows date and visit number; share gets a rendered image',
        (t) async {
      t.view.physicalSize = const Size(1080, 2340);
      t.view.devicePixelRatio = 3;
      addTearDown(t.view.reset);

      ui.Image? shared;
      var photoTaps = 0;
      await t.pumpWidget(MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: FoundKennyCelebration(
          foundCount: 3,
          now: DateTime(2026, 12, 8),
          onShareCard: (_, img) async => shared = img,
          onTakePhoto: (_) async => photoTaps++,
        ),
      ));
      await t.pump(const Duration(seconds: 4)); // let confetti finish

      expect(find.text('I FOUND KENNY!'), findsOneWidget);
      expect(find.text('Dec 8, 2026 · visit #3'), findsOneWidget);
      expect(find.text('#WhereIsKennyNorway'), findsOneWidget);

      await t.runAsync(() async {
        await t.tap(find.byKey(const ValueKey('share-card')));
        for (var i = 0; i < 20 && shared == null; i++) {
          await Future<void>.delayed(const Duration(milliseconds: 50));
          await t.pump();
        }
      });
      expect(shared, isNotNull);
      expect(shared!.width, greaterThan(300)); // captured at 3x

      await t.tap(find.byKey(const ValueKey('take-photo')));
      await t.pump();
      expect(photoTaps, 1);
    });

    testWidgets('first visit shows just the date', (t) async {
      await t.pumpWidget(MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: FoundKennyCelebration(foundCount: 1, now: DateTime(2026, 7, 1)),
      ));
      await t.pump(const Duration(seconds: 4));
      expect(find.text('Jul 1, 2026'), findsOneWidget);
    });
  });

  test('hashtags lead with #WhereIsKennyNorway and are copied as one line',
      () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    String? copied;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        copied = (call.arguments as Map)['text'] as String;
      }
      return null;
    });
    await ShareService.copyHashtags();
    expect(ShareService.hashtags.first, '#WhereIsKennyNorway');
    expect(copied, startsWith('#WhereIsKennyNorway #WhereIsKenny'));
    expect(ShareService.caption('Hi'), startsWith('Hi\n#WhereIsKennyNorway'));
  });
}
