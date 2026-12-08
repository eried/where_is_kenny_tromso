import 'dart:math' as math;

enum Trend { none, warmer, colder }

/// Decides "warmer" / "colder" from a stream of GPS distances.
///
/// GPS jitters by several metres even when standing still, so a trend is only
/// reported after moving clearly closer/farther than the last reference point:
/// at least [minStep] metres, more when GPS accuracy is poor, and a small
/// fraction of the distance when far away (so driving towards Tromsø doesn't
/// fire every second). Each report moves the reference, so it keeps working
/// as you walk.
class HotColdTracker {
  HotColdTracker({this.minStep = 10, this.relativeStep = 0.03});

  final double minStep;
  final double relativeStep;
  double? _reference;

  /// Movement needed (metres) before a trend is reported.
  double threshold(double distance, double accuracy) =>
      math.max(minStep, math.max(accuracy * 0.75, distance * relativeStep));

  Trend update(double distance, double accuracy) {
    final ref = _reference;
    if (ref == null) {
      _reference = distance;
      return Trend.none;
    }
    final step = threshold(ref, accuracy);
    if (distance <= ref - step) {
      _reference = distance;
      return Trend.warmer;
    }
    if (distance >= ref + step) {
      _reference = distance;
      return Trend.colder;
    }
    return Trend.none;
  }

  void reset() => _reference = null;
}
