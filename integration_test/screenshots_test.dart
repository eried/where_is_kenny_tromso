// Drives the app through the App Store screenshot scenes.
// Run through scripts/ios_screenshots.sh, which watches the SHOT_ lines this
// prints: SHOT_LOC moves the simulator's location, SHOT_TAKE saves a screenshot.
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:where_is_kenny/features/distance/widgets/proximity_beeper.dart';
import 'package:where_is_kenny/main.dart' as app;

const kennyLat = 69.705561, kennyLon = 18.832721;

Future<void> wait(WidgetTester t, double seconds) async {
  for (var i = 0; i < seconds * 10; i++) {
    await t.pump(const Duration(milliseconds: 100));
  }
}

/// Moves the simulated location [metresSouth] south of Kenny.
Future<void> moveTo(WidgetTester t, double metresSouth, double settle) async {
  final lat = kennyLat - metresSouth / 111320.0;
  debugPrint('SHOT_LOC ${lat.toStringAsFixed(6)} $kennyLon');
  await wait(t, settle);
}

Future<void> shot(WidgetTester t, String name) async {
  debugPrint('SHOT_TAKE $name');
  await wait(t, 3); // the script screenshots during this pause
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('store screenshots', (t) async {
    app.main();
    for (var i = 0; i < 45; i++) {
      await wait(t, 1);
      if (find.text('Distance to Kenny').evaluate().isNotEmpty) break;
    }
    if (find.text('Imperial').evaluate().isNotEmpty) {
      await t.tap(find.byIcon(Icons.square_foot)); // metres, as in Tromsø
      await wait(t, 1);
    }
    await moveTo(t, 900, 4);
    await t.tap(find.byType(ProximityBeeperToggle));
    await moveTo(t, 700, 3);
    await moveTo(t, 436, 2);
    await shot(t, '1_distance');

    await moveTo(t, 35, 4);
    await shot(t, '2_close');

    await moveTo(t, 0, 4);
    await shot(t, '3_found');
    final close = find.text('Close');
    if (close.evaluate().isNotEmpty) await t.tap(close.first);
    await wait(t, 2);
    await t.tap(find.byType(ProximityBeeperToggle));

    await t.tap(find.text('3D Model'));
    await wait(t, 20);
    final c = t.getCenter(find.byType(Scaffold).first);
    await t.dragFrom(c, const Offset(-420, 0)); // turn him to face the camera
    await wait(t, 4);
    await shot(t, '4_model');

    await t.tap(find.text('Distance'));
    await wait(t, 2);
    await t.tap(find.byIcon(Icons.info_outline));
    await wait(t, 3);
    await shot(t, '5_about');
    debugPrint('SHOT_DONE');
  });
}
