/// Fires the "found Kenny" celebration exactly once per visit.
///
/// Triggers when within [foundRadius] (same 5 m as the "0" display and the
/// beeper auto-stop). GPS wobble around the statue must not re-trigger it, so
/// it only re-arms after walking [rearmRadius] away again.
class FoundKennyTracker {
  FoundKennyTracker({this.foundRadius = 5, this.rearmRadius = 30});

  final double foundRadius;
  final double rearmRadius;
  bool _armed = true;

  /// Returns true only on the update where Kenny is found.
  bool update(double distance) {
    if (_armed && distance < foundRadius) {
      _armed = false;
      return true;
    }
    if (!_armed && distance > rearmRadius) _armed = true;
    return false;
  }
}
