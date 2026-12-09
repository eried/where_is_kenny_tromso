import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:sensors_plus/sensors_plus.dart';

import 'navigation_math.dart';

/// One compass reading, already in degrees from TRUE north (0..360).
class HeadingReading {
  const HeadingReading(this.heading, {this.accuracy});
  final double heading;

  /// +/- degrees, null if unknown. Large values mean "needs calibration".
  final double? accuracy;
  bool get needsCalibration => (accuracy ?? 0) > 30;
}

/// Device compass heading, the same on Android and iOS.
///
/// - iOS (CoreLocation) already reports true north.
/// - Android (rotation-vector sensor) reports MAGNETIC north, so we add the
///   local magnetic declination. The app is only useful around Tromsø, where
///   it is ~8.8° E in 2026 (TRO observatory: 6.67° in 2017, +0.24°/yr).
///   Without this the arrow would point ~9° off, i.e. ~15 m sideways at 100 m.
class HeadingService {
  static const double tromsoDeclination = 8.8;

  /// Null when the device has no compass (or on desktop/web).
  Stream<HeadingReading>? get readings {
    final Stream<CompassEvent>? events;
    try {
      events = FlutterCompass.events;
    } catch (_) {
      return null;
    }
    if (events == null) return null;
    final correction =
        defaultTargetPlatform == TargetPlatform.android ? tromsoDeclination : 0;
    return events.where((e) => e.heading != null).map(
          (e) => HeadingReading(
            NavigationMath.normalize360(e.heading! + correction),
            accuracy: e.accuracy,
          ),
        );
  }

  /// True while the phone is held roughly flat (screen up), which is when the
  /// compass is most trustworthy. Null without an accelerometer.
  Stream<bool>? get isFlat {
    try {
      return flatnessFromGravity(
        accelerometerEventStream(samplingPeriod: SensorInterval.uiInterval)
            .map((e) => (e.x, e.y, e.z)),
      ).handleError((_) {});
    } catch (_) {
      return null;
    }
  }

  /// Gravity (x, y, z) -> flat yes/no, with hysteresis so it doesn't flicker:
  /// flat below ~35° tilt, not flat again above ~45°.
  @visibleForTesting
  static Stream<bool> flatnessFromGravity(Stream<(double, double, double)> g) {
    var flat = false;
    return g.map((v) {
      final (x, y, z) = v;
      final len = math.sqrt(x * x + y * y + z * z);
      if (len < 1) return flat;
      final up = z / len; // 1 = screen facing the sky
      if (!flat && up > 0.82) flat = true;
      if (flat && up < 0.70) flat = false;
      return flat;
    }).distinct();
  }
}
