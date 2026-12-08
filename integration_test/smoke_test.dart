// On-device smoke test for the IOS_PORTING.md checklist.
// Run: flutter test integration_test/smoke_test.dart -d <simulator-id>
// Pre-grant location first: xcrun simctl privacy <id> grant location com.eried.whereiskenny
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:where_is_kenny/features/distance/widgets/proximity_beeper.dart';
import 'package:where_is_kenny/features/soundboard/sound_button.dart';
import 'package:where_is_kenny/main.dart' as app;

Future<void> wait(WidgetTester t, int seconds) async {
  for (var i = 0; i < seconds * 10; i++) {
    await t.pump(const Duration(milliseconds: 100));
  }
}

void step(String name) => debugPrint('SMOKE_STEP $name');

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('checklist walk-through', (t) async {
    app.main();
    for (var i = 0; i < 45; i++) {
      await wait(t, 1);
      if (find.text('Distance to Kenny').evaluate().isNotEmpty) break;
    }
    await wait(t, 3);
    step('distance');
    expect(find.text('Distance to Kenny'), findsOneWidget);

    // Unit toggle
    final wasMetric = find.text('Metric').evaluate().isNotEmpty;
    await t.tap(find.byIcon(wasMetric ? Icons.straighten : Icons.square_foot));
    await wait(t, 3);
    step('units_toggled');
    expect(find.text(wasMetric ? 'Imperial' : 'Metric'), findsOneWidget);
    await t.tap(find.byIcon(wasMetric ? Icons.square_foot : Icons.straighten));
    await wait(t, 2);

    // Proximity beeper on, listen, off
    await t.tap(find.byType(ProximityBeeperToggle));
    await wait(t, 6);
    step('beeper_on');
    await t.tap(find.byType(ProximityBeeperToggle));
    await wait(t, 2);

    // Soundboard: press every button
    await t.tap(find.text('Sounds'));
    await wait(t, 3);
    step('sounds');
    var pressed = 0;
    final scrollable = find.byType(Scrollable).first;
    final seen = <String>{};
    for (var guard = 0; guard < 40; guard++) {
      final buttons = find.byType(SoundButton).hitTestable();
      var tappedThisPass = false;
      for (final e in buttons.evaluate().toList()) {
        final id = (e.widget as SoundButton).label;
        if (!seen.add(id)) continue;
        await t.tap(find.byWidget(e.widget), warnIfMissed: false);
        await wait(t, 2);
        pressed++;
        tappedThisPass = true;
      }
      if (!tappedThisPass) break;
      await t.drag(scrollable, const Offset(0, -300), warnIfMissed: false);
      await wait(t, 1);
    }
    debugPrint('SMOKE_SOUNDS_PRESSED $pressed');
    expect(pressed, greaterThan(0));

    // 3D model
    await t.tap(find.text('3D Model'));
    await wait(t, 20);
    step('model');
    await t.dragFrom(t.getCenter(find.byType(Scaffold).first), const Offset(150, 0));
    await wait(t, 4);
    step('model_dragged');

    // About -> Reveal Location -> Maps
    await t.tap(find.text('Distance'));
    await wait(t, 2);
    await t.tap(find.byIcon(Icons.info_outline));
    await wait(t, 3);
    step('about');
    expect(find.text('About Kenny'), findsOneWidget);
    await t.scrollUntilVisible(find.text('Reveal Location'), 200,
        scrollable: find.byType(Scrollable).last);
    await wait(t, 1);
    await t.tap(find.text('Reveal Location'));
    await wait(t, 2);
    step('reveal_dialog');
    await t.tap(find.text('Reveal'));
    await wait(t, 3);
    step('revealed');
    expect(find.byIcon(Icons.location_on), findsWidgets);
    await t.tap(find.byIcon(Icons.open_in_new).first, warnIfMissed: false);
    await wait(t, 8);
    step('maps_opened');
  });
}
