import 'package:flutter_test/flutter_test.dart';
import 'package:where_is_kenny/config/constants.dart';
import 'package:where_is_kenny/services/found_kenny_tracker.dart';
import 'package:where_is_kenny/services/hot_cold_tracker.dart';
import 'package:where_is_kenny/services/navigation_math.dart';

void main() {
  const kLat = KennyLocation.latitude, kLon = KennyLocation.longitude;

  group('NavigationMath.bearing', () {
    test('cardinal directions to Kenny', () {
      expect(NavigationMath.bearing(kLat - 0.01, kLon, kLat, kLon), closeTo(0, 0.5)); // from south -> N
      expect(NavigationMath.bearing(kLat + 0.01, kLon, kLat, kLon), closeTo(180, 0.5));
      expect(NavigationMath.bearing(kLat, kLon - 0.02, kLat, kLon), closeTo(90, 1));
      expect(NavigationMath.bearing(kLat, kLon + 0.02, kLat, kLon), closeTo(270, 1));
    });

    test('Tromsø city centre -> Kenny is north-west (on the mainland side)', () {
      // Storgata / Tromsø centre
      final b = NavigationMath.bearing(69.6492, 18.9553, kLat, kLon);
      expect(NavigationMath.cardinal(b), anyOf('NW', 'W'));
    });
  });

  group('NavigationMath.relative', () {
    test('wraps around north', () {
      expect(NavigationMath.relative(10, 350), closeTo(20, 1e-9));
      expect(NavigationMath.relative(350, 10), closeTo(-20, 1e-9));
      expect(NavigationMath.relative(180, 0), closeTo(180, 1e-9));
      expect(NavigationMath.relative(90, 90), 0);
    });
  });

  test('cardinal labels', () {
    expect(NavigationMath.cardinal(0), 'N');
    expect(NavigationMath.cardinal(359), 'N');
    expect(NavigationMath.cardinal(44), 'NE');
    expect(NavigationMath.cardinal(225), 'SW');
    expect(NavigationMath.cardinal(-90), 'W');
  });

  group('AngleSmoother', () {
    test('averages across 0/360 without swinging through 180', () {
      final s = AngleSmoother(alpha: 0.5);
      s.add(350);
      final v = s.add(10);
      expect(NavigationMath.relative(v, 0).abs(), lessThan(1));
    });

    test('jitter is damped, real turns are followed', () {
      final s = AngleSmoother(alpha: 0.3);
      for (var i = 0; i < 40; i++) {
        s.add(i.isEven ? 95 : 85); // +/-5 deg sensor noise
      }
      expect(NavigationMath.relative(s.value!, 90).abs(), lessThan(3));
      for (var i = 0; i < 15; i++) {
        s.add(180); // user turns around
      }
      expect(NavigationMath.relative(s.value!, 180).abs(), lessThan(2));
    });
  });

  group('HotColdTracker', () {
    test('GPS jitter while standing still never reports a trend', () {
      final t = HotColdTracker();
      final out = <Trend>[];
      for (var i = 0; i < 100; i++) {
        out.add(t.update(200 + (i % 7) - 3.0, 8)); // +/-3 m wobble
      }
      expect(out.where((e) => e != Trend.none), isEmpty);
    });

    test('walking towards Kenny says warmer, walking away says colder', () {
      final t = HotColdTracker();
      final out = <Trend>[];
      for (var d = 300.0; d >= 100; d -= 2) {
        out.add(t.update(d, 5));
      }
      expect(out.where((e) => e == Trend.colder), isEmpty);
      expect(out.where((e) => e == Trend.warmer).length, greaterThan(5));

      out.clear();
      for (var d = 100.0; d <= 200; d += 2) {
        out.add(t.update(d, 5));
      }
      expect(out.where((e) => e == Trend.warmer), isEmpty);
      expect(out.where((e) => e == Trend.colder).length, greaterThan(3));
    });

    test('poor GPS accuracy needs a bigger move', () {
      final t = HotColdTracker();
      t.update(300, 40);
      expect(t.update(280, 40), Trend.none); // 20 m < 30 m (0.75 * 40)
      expect(t.update(265, 40), Trend.warmer);
    });

    test('far away (driving) needs proportionally bigger moves', () {
      final t = HotColdTracker();
      t.update(20000, 5);
      expect(t.update(19700, 5), Trend.none); // 300 m < 3 % of 20 km
      expect(t.update(19350, 5), Trend.warmer);
    });
  });

  group('FoundKennyTracker', () {
    test('fires once, ignores wobble at the statue, re-arms after leaving', () {
      final t = FoundKennyTracker();
      final fired = [
        for (final d in <double>[40, 12, 6, 4.5, 3, 7, 4, 9, 2, 20, 4]) t.update(d),
      ];
      expect(fired.where((f) => f).length, 1);
      expect(fired[3], isTrue);

      // walk away > 30 m, come back
      expect(t.update(35), isFalse);
      expect(t.update(3), isTrue);
    });
  });
}
