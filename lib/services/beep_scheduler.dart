import 'dart:async';
import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart';

/// How the proximity beep sounds at a given distance.
///
/// Pure data + pure function: no audio, no platform code, so it is unit
/// tested and identical on Android and iOS.
@immutable
class BeepProfile {
  const BeepProfile({
    required this.intervalMs,
    required this.frequencyHz,
    required this.durationMs,
  });

  final int intervalMs;
  final int frequencyHz;
  final int durationMs;

  /// Same curve as v1.0.0 (slow & low far away, crazy fast & high up close).
  static BeepProfile forDistance(double meters) {
    double t;
    if (meters > 100000) {
      t = ((meters - 100000) / 100000).clamp(0.0, 1.0);
      return BeepProfile(intervalMs: 15000 + (t * 5000).round(), frequencyHz: 400, durationMs: 80);
    } else if (meters > 50000) {
      t = (meters - 50000) / 50000;
      return BeepProfile(intervalMs: 10000 + (t * 5000).round(), frequencyHz: 450, durationMs: 80);
    } else if (meters > 10000) {
      t = (meters - 10000) / 40000;
      return BeepProfile(intervalMs: 5000 + (t * 5000).round(), frequencyHz: 500, durationMs: 80);
    } else if (meters > 5000) {
      t = (meters - 5000) / 5000;
      return BeepProfile(intervalMs: 3000 + (t * 2000).round(), frequencyHz: 600, durationMs: 80);
    } else if (meters > 1000) {
      t = (meters - 1000) / 4000;
      return BeepProfile(intervalMs: 1500 + (t * 1500).round(), frequencyHz: 700, durationMs: 80);
    } else if (meters > 500) {
      t = (meters - 500) / 500;
      return BeepProfile(intervalMs: 800 + (t * 700).round(), frequencyHz: 800, durationMs: 80);
    } else if (meters > 100) {
      t = (meters - 100) / 400;
      return BeepProfile(intervalMs: 400 + (t * 400).round(), frequencyHz: 900, durationMs: 40);
    } else if (meters > 50) {
      t = (meters - 50) / 50;
      return BeepProfile(intervalMs: 250 + (t * 150).round(), frequencyHz: 1000, durationMs: 40);
    } else {
      t = (meters / 50).clamp(0.0, 1.0);
      return BeepProfile(
        intervalMs: 100 + (t * 150).round(),
        frequencyHz: 1100 + ((1 - t) * 100).round(),
        durationMs: 25,
      );
    }
  }

  /// Cache key for the generated waveform.
  String get soundKey => '${frequencyHz}_$durationMs';

  @override
  bool operator ==(Object other) =>
      other is BeepProfile &&
      other.intervalMs == intervalMs &&
      other.frequencyHz == frequencyHz &&
      other.durationMs == durationMs;

  @override
  int get hashCode => Object.hash(intervalMs, frequencyHz, durationMs);

  @override
  String toString() => 'Beep(${intervalMs}ms, ${frequencyHz}Hz, ${durationMs}ms)';
}

/// Whatever actually makes the sound. Implemented with audioplayers in the
/// app and with a recording fake in tests.
abstract class BeepSink {
  Future<void> play(BeepProfile profile);
  Future<void> stop();
}

/// Keeps a steady beep rhythm that follows the distance.
///
/// Fixes from v1.0.0:
/// - Distance updates never restart the rhythm or fire extra beeps
///   (GPS jitter near Kenny used to cause double/stuttering beeps).
/// - Playback is fire-and-forget: a player that never reports completion
///   or throws cannot silence the beeper (it used to go quiet until toggled).
/// - Getting much closer shortens the pending wait, so speed-up is immediate
///   even from the 15-20 s "far away" band.
class BeepScheduler {
  BeepScheduler(this._sink, {VoidCallback? onReachedKenny})
      : _onReachedKenny = onReachedKenny;

  static const double reachedKennyMeters = 5;

  final BeepSink _sink;
  final VoidCallback? _onReachedKenny;

  Timer? _timer;
  BeepProfile? _profile;
  Stopwatch? _clock; // fake_async compatible time source
  Duration _lastBeepAt = Duration.zero;
  Duration _nextBeepAt = Duration.zero;

  bool get isRunning => _timer != null;

  void start(double meters) {
    if (isRunning) return;
    _clock = clock.stopwatch()..start();
    _profile = BeepProfile.forDistance(meters);
    _beepAndScheduleNext();
  }

  void updateDistance(double meters) {
    if (!isRunning) return;
    if (meters < reachedKennyMeters) {
      stop();
      _onReachedKenny?.call();
      return;
    }
    final next = BeepProfile.forDistance(meters);
    _profile = next;

    // Only ever pull the next beep EARLIER (never fire now, never push later
    // than the rhythm already promised).
    final candidate = _lastBeepAt + Duration(milliseconds: next.intervalMs);
    if (candidate < _nextBeepAt) {
      final now = _clock!.elapsed;
      _schedule(candidate < now ? now : candidate);
    }
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
    _clock?.stop();
    unawaited(_sink.stop().catchError((Object _) {}));
  }

  void dispose() => stop();

  void _beepAndScheduleNext() {
    final profile = _profile!;
    _lastBeepAt = _clock!.elapsed;
    // Schedule first so audio problems can never break the rhythm.
    _schedule(_lastBeepAt + Duration(milliseconds: profile.intervalMs));
    unawaited(_sink.play(profile).catchError((Object e) {
      debugPrint('Beep failed (skipped): $e');
    }));
  }

  void _schedule(Duration at) {
    _timer?.cancel();
    _nextBeepAt = at;
    final wait = at - _clock!.elapsed;
    _timer = Timer(wait.isNegative ? Duration.zero : wait, _beepAndScheduleNext);
  }
}
