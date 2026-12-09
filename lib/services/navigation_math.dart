import 'dart:math' as math;

/// Pure geometry helpers for the compass arrow (no Flutter, no plugins).
class NavigationMath {
  NavigationMath._();

  static double _rad(double deg) => deg * math.pi / 180;
  static double _deg(double rad) => rad * 180 / math.pi;

  /// Initial great-circle bearing from point 1 to point 2, 0..360 (0 = north).
  static double bearing(double lat1, double lon1, double lat2, double lon2) {
    final p1 = _rad(lat1), p2 = _rad(lat2);
    final dl = _rad(lon2 - lon1);
    final y = math.sin(dl) * math.cos(p2);
    final x = math.cos(p1) * math.sin(p2) -
        math.sin(p1) * math.cos(p2) * math.cos(dl);
    return normalize360(_deg(math.atan2(y, x)));
  }

  static double normalize360(double deg) {
    final d = deg % 360;
    return d < 0 ? d + 360 : d;
  }

  /// Signed angle to turn from [heading] to face [bearing], -180..180
  /// (positive = turn right / clockwise).
  static double relative(double bearing, double heading) {
    final d = normalize360(bearing - heading);
    return d > 180 ? d - 360 : d;
  }

  static const _cardinals = ['N', 'NE', 'E', 'SE', 'S', 'SW', 'W', 'NW'];

  /// 8-point compass label for a bearing.
  static String cardinal(double bearing) => _cardinals[cardinalIndex(bearing)];

  /// 0 = N, 1 = NE ... 7 = NW.
  static int cardinalIndex(double bearing) =>
      ((normalize360(bearing) + 22.5) ~/ 45) % 8;
}

/// Low-pass filter for angles that wraps correctly (359 -> 1 is +2, not -358).
///
/// Smooths compass jitter so the arrow doesn't shake, while following real
/// turns quickly. [alpha] = weight of each new reading (0..1).
class AngleSmoother {
  AngleSmoother({this.alpha = 0.25});

  final double alpha;
  double? _sin, _cos;

  double? get value => _sin == null
      ? null
      : NavigationMath.normalize360(math.atan2(_sin!, _cos!) * 180 / math.pi);

  double add(double deg) {
    final r = deg * math.pi / 180;
    if (_sin == null) {
      _sin = math.sin(r);
      _cos = math.cos(r);
    } else {
      _sin = _sin! + alpha * (math.sin(r) - _sin!);
      _cos = _cos! + alpha * (math.cos(r) - _cos!);
    }
    return value!;
  }

  void reset() => _sin = _cos = null;
}
