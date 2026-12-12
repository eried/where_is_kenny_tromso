import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:where_is_kenny/features/distance/widgets/compass_ring.dart';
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

/// Spoken description (angles are never printed on screen).
bool says(WidgetTester t, String text) =>
    find.bySemanticsLabel(RegExp(RegExp.escape(text))).evaluate().isNotEmpty;

double dotDeg(WidgetTester t) => t
    .widget<TweenAnimationBuilder<double>>(find.byKey(const ValueKey('kenny-dot')))
    .tween
    .end!;

Widget ring({double bearing = 0, Stream<HeadingReading>? headings}) => CompassRing(
      bearingToKenny: bearing,
      diameter: 280,
      headings: headings,
      child: const Text('355 m'),
    );

void main() {
  group('CompassRing', () {
    testWidgets('no compass: dot at the map bearing, number inside, no angle text', (t) async {
      final h = t.ensureSemantics();
      await t.pumpWidget(wrap(ring(bearing: 90)));
      expect(find.text('355 m'), findsOneWidget);
      expect(dotDeg(t), closeTo(90, 1e-9));
      expect(says(t, 'Kenny is to the E'), isTrue);
      expect(find.textContaining('°'), findsNothing);
      h.dispose();
    });

    testWidgets('with compass: dot shows where to walk', (t) async {
      final h = t.ensureSemantics();
      final c = StreamController<HeadingReading>();
      await t.pumpWidget(wrap(ring(bearing: 90, headings: c.stream)));

      c.add(const HeadingReading(0)); // facing north, Kenny east
      await t.pump();
      expect(dotDeg(t), closeTo(90, 1e-9));
      expect(says(t, 'Turn right 90° · E'), isTrue);

      for (var i = 0; i < 30; i++) {
        c.add(const HeadingReading(85));
        await t.pump();
      }
      expect(dotDeg(t).abs(), lessThan(10));
      expect(says(t, 'Straight ahead · E'), isTrue);
      expect(find.textContaining('°'), findsNothing);
      await c.close();
      h.dispose();
    });

    testWidgets('dot takes the short way round when crossing north', (t) async {
      final c = StreamController<HeadingReading>();
      await t.pumpWidget(wrap(ring(bearing: 0, headings: c.stream)));
      c.add(const HeadingReading(10));
      await t.pump();
      final before = dotDeg(t); // -10
      for (var i = 0; i < 30; i++) {
        c.add(const HeadingReading(350));
        await t.pump();
      }
      expect(before, closeTo(-10, 0.5));
      expect(dotDeg(t), closeTo(10, 1)); // not 370 or -350
      await c.close();
    });

    testWidgets('hidden unless flat; dot while turning, chevron when still, then fades', (t) async {
      double tw(String key) => t
          .widget<TweenAnimationBuilder<double>>(find.byKey(ValueKey(key)))
          .tween
          .end!;
      Future<void> settle() async {
        await t.pump();
        await t.pump();
      }

      final c = StreamController<HeadingReading>();
      final flat = StreamController<bool>();
      await t.pumpWidget(wrap(CompassRing(
        bearingToKenny: 90,
        diameter: 280,
        headings: c.stream,
        flat: flat.stream,
        child: const Text('355 m'),
      )));
      c.add(const HeadingReading(0));
      await settle();
      expect(tw('kenny-visible'), 0); // not flat yet: nothing shown

      flat.add(true);
      await settle();
      expect(tw('kenny-visible'), 1);
      expect(tw('kenny-chevron'), 1); // flat and still: chevron

      c.add(const HeadingReading(40)); // turning
      await settle();
      expect(tw('kenny-visible'), 1);
      expect(tw('kenny-chevron'), 0); // dot while moving

      await t.pump(const Duration(milliseconds: 800)); // stopped
      expect(tw('kenny-chevron'), 1);
      expect(tw('kenny-visible'), 1);

      await t.pump(const Duration(seconds: 4) + const Duration(milliseconds: 100));
      expect(tw('kenny-visible'), 0); // idle: fades away

      c.add(const HeadingReading(80)); // moves again: back
      await settle();
      expect(tw('kenny-visible'), 1);

      flat.add(false); // tilted up: hidden
      await settle();
      expect(tw('kenny-visible'), 0);

      await t.pumpAndSettle();
      await c.close();
      await flat.close();
    });
    testWidgets('unsure compass: faint arc only while turning, no text, no arrow', (t) async {
      double tw(String key) => t
          .widget<TweenAnimationBuilder<double>>(find.byKey(ValueKey(key)))
          .tween
          .end!;
      final c = StreamController<HeadingReading>();
      final flat = StreamController<bool>();
      final turning = StreamController<bool>();
      await t.pumpWidget(wrap(CompassRing(
        bearingToKenny: 90,
        diameter: 280,
        headings: c.stream,
        flat: flat.stream,
        turning: turning.stream,
        child: const Text('355 m'),
      )));
      flat.add(true);
      c.add(const HeadingReading(0, accuracy: 15)); // good: dot/arrow
      await t.pump();
      await t.pump();
      expect(tw('kenny-arc'), 0);
      expect(tw('kenny-visible'), 1);

      c.add(const HeadingReading(0, accuracy: 45)); // unsure
      await t.pump();
      expect(tw('kenny-arc'), 1);
      expect(tw('kenny-visible'), 0); // still: nothing shown
      expect(find.textContaining('figure 8'), findsNothing);

      // Wobble alone (no gyro turn) doesn't bring it back.
      c.add(const HeadingReading(4, accuracy: 45));
      await t.pump();
      expect(tw('kenny-visible'), 0);

      turning.add(true);
      await t.pump();
      expect(tw('kenny-visible'), 1);

      turning.add(false);
      await t.pump(const Duration(milliseconds: 800));
      expect(tw('kenny-visible'), 0); // stopped: fades away, no arrow

      c.add(const HeadingReading(4, accuracy: 15)); // calibrated again
      await t.pump();
      expect(tw('kenny-arc'), 0);
      await t.pump(const Duration(seconds: 5));
      await c.close();
      await flat.close();
      await turning.close();
    });
  });
  group('HeadingService', () {
    test('accuracy: unknown stays unknown, interference makes it unsure', () {
      expect(HeadingService.effectiveAccuracy(-1, null), isNull);
      expect(HeadingService.effectiveAccuracy(15, 53), 15);
      expect(HeadingService.effectiveAccuracy(90, 53), 90);
      expect(HeadingService.effectiveAccuracy(15, 120), 60); // magnet nearby
      expect(HeadingService.effectiveAccuracy(null, 12), 60);
      expect(HeadingReading(0, accuracy: HeadingService.effectiveAccuracy(15, 53)).uncertain, isFalse);
      expect(const HeadingReading(0, accuracy: 30).uncertain, isTrue);
      expect(const HeadingReading(0).uncertain, isFalse);
    });
    test('turning comes from rotation around the screen axis', () async {
      final out = await HeadingService.turningFromRotation(Stream.fromIterable([
        (0.0, 0.0, 0.05),
        (0.4, 0.3, 0.1), // tilting while walking: not turning
        (0.0, 0.0, 0.8),
        (0.0, 0.0, 0.9),
        (0.0, 0.0, 0.1),
      ])).toList();
      expect(out, [false, true, false]);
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

  test('flatness from gravity, with hysteresis', () async {
    final g = Stream.fromIterable(<(double, double, double)>[
      (0, 9.8, 0.5), // upright
      (0, 3.0, 9.3), // ~18° tilt: flat
      (0, 6.2, 7.6), // ~39°: still flat (hysteresis)
      (0, 7.5, 6.3), // ~50°: not flat
      (0, 0, 9.8), // flat again
    ]);
    expect(await HeadingService.flatnessFromGravity(g).toList(), [false, true, false, true]);
  });
}