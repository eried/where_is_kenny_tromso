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

  /// +/- degrees, null if unknown.
  final double? accuracy;

  /// Above this the ring shows a soft arc instead of the precise dot/arrow.
  static const double preciseLimit = 15;

  /// True when the heading can't be trusted to within ±[preciseLimit]°.
  bool get uncertain => (accuracy ?? 0) > preciseLimit;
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
    final source = events;
    final android = defaultTargetPlatform == TargetPlatform.android;
    final correction = android ? tromsoDeclination : 0;

    // Android: also watch the raw field strength, so a car, bench or magnetic
    // phone case is noticed even when the phone thinks it is calibrated.
    // (iOS reports interference in its own accuracy; its raw magnetometer
    // includes the device's own bias, so it can't be compared like this.)
    double? field;
    StreamSubscription<MagnetometerEvent>? fieldSub;
    late final StreamController<HeadingReading> out;
    StreamSubscription<CompassEvent>? sub;
    out = StreamController<HeadingReading>.broadcast(
      onListen: () {
        if (android) {
          try {
            fieldSub = magnetometerEventStream(samplingPeriod: SensorInterval.uiInterval).listen(
              (m) => field = math.sqrt(m.x * m.x + m.y * m.y + m.z * m.z),
              onError: (_) {},
            );
          } catch (_) {}
        }
        sub = source.where((e) => e.heading != null).listen(
          (e) => out.add(HeadingReading(
            NavigationMath.normalize360(e.heading! + correction),
            accuracy: effectiveAccuracy(e.accuracy, field),
          )),
          onError: out.addError,
        );
      },
      onCancel: () {
        sub?.cancel();
        fieldSub?.cancel();
      },
    );
    return out.stream;
  }

  /// Earth's field around Tromsø is ~53 µT. Well outside this band something
  /// nearby is bending the compass.
  static const double fieldMin = 30, fieldMax = 75;

  /// Accuracy the app should believe: the sensor's own number (negative =
  /// unknown), made worse when the field strength shows interference.
  @visibleForTesting
  static double? effectiveAccuracy(double? reported, double? fieldMicroTesla) {
    final base = (reported == null || reported < 0) ? null : reported;
    final f = fieldMicroTesla;
    if (f != null && f > 0 && (f < fieldMin || f > fieldMax)) {
      return math.max(base ?? 0, 60);
    }
    return base;
  }

  /// True while the phone is being turned (gyroscope), false once it stops.
  /// Independent of the magnetometer, so a noisy compass doesn't look like
  /// turning. Null without a gyroscope.
  Stream<bool>? get isTurning {
    try {
      return turningFromRotation(
        gyroscopeEventStream(samplingPeriod: SensorInterval.uiInterval).map((e) => (e.x, e.y, e.z)),
      ).handleError((_) {});
    } catch (_) {
      return null;
    }
  }

  /// Rotation around the screen's axis faster than ~20°/s counts as turning.
  @visibleForTesting
  static Stream<bool> turningFromRotation(Stream<(double, double, double)> g) =>
      g.map((v) => v.$3.abs() > 0.35).distinct();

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
