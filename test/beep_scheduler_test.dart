import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:where_is_kenny/services/beep_scheduler.dart';

/// "Records" every beep with its timestamp, like a microphone would.
class RecordingSink implements BeepSink {
  RecordingSink(this.clock);
  final Duration Function() clock;
  final List<(Duration, BeepProfile)> beeps = [];
  bool throwNext = false;
  bool neverComplete = false;

  @override
  Future<void> play(BeepProfile profile) async {
    if (throwNext) {
      throwNext = false;
      throw Exception('audio device busy');
    }
    beeps.add((clock(), profile));
    if (neverComplete) {
      // Simulates a player that never reports completion: must not wedge us.
      await Future<void>.delayed(const Duration(days: 1));
    }
  }

  @override
  Future<void> stop() async {}
}

List<int> gapsMs(List<(Duration, BeepProfile)> beeps) => [
      for (var i = 1; i < beeps.length; i++)
        (beeps[i].$1 - beeps[i - 1].$1).inMilliseconds,
    ];

void main() {
  group('BeepProfile.forDistance (same feel as v1.0.0)', () {
    test('far away is slow and low', () {
      final p = BeepProfile.forDistance(150000);
      expect(p.intervalMs, inInclusiveRange(15000, 20000));
      expect(p.frequencyHz, 400);
    });

    test('gets faster and higher as you approach', () {
      final distances = <double>[80000, 30000, 7000, 3000, 700, 300, 75, 20];
      final profiles = distances.map(BeepProfile.forDistance).toList();
      for (var i = 1; i < profiles.length; i++) {
        expect(profiles[i].intervalMs, lessThan(profiles[i - 1].intervalMs),
            reason: '${distances[i]} m should beep faster than ${distances[i - 1]} m');
        expect(profiles[i].frequencyHz, greaterThanOrEqualTo(profiles[i - 1].frequencyHz));
      }
    });

    test('never faster than 100 ms and beep fits inside its interval', () {
      for (var d = 0.0; d < 200000; d += 37) {
        final p = BeepProfile.forDistance(d);
        expect(p.intervalMs, greaterThanOrEqualTo(100));
        expect(p.durationMs, lessThan(p.intervalMs));
      }
    });
  });

  group('BeepScheduler', () {
    test('first beep immediately, then a steady rhythm', () {
      fakeAsync((async) {
        final sink = RecordingSink(() => async.elapsed);
        final s = BeepScheduler(sink)..start(300); // 100-500 m band
        async.elapse(const Duration(seconds: 5));
        final expected = BeepProfile.forDistance(300).intervalMs;
        expect(sink.beeps.first.$1, Duration.zero);
        expect(gapsMs(sink.beeps), everyElement(expected));
        s.dispose();
      });
    });

    test('GPS jitter does NOT reset the rhythm or add extra beeps', () {
      fakeAsync((async) {
        final sink = RecordingSink(() => async.elapsed);
        final s = BeepScheduler(sink)..start(60);
        // GPS updates every 130 ms, bouncing between 58 and 62 m.
        for (var i = 0; i < 40; i++) {
          async.elapse(const Duration(milliseconds: 130));
          s.updateDistance(i.isEven ? 58 : 62);
        }
        final gaps = gapsMs(sink.beeps);
        expect(gaps, isNotEmpty);
        // The old code fired an extra "immediate" beep on many updates,
        // giving gaps far below the band's minimum (250 ms).
        expect(gaps, everyElement(greaterThanOrEqualTo(250)));
        s.dispose();
      });
    });

    test('a player that never completes cannot silence the beeper', () {
      fakeAsync((async) {
        final sink = RecordingSink(() => async.elapsed)..neverComplete = true;
        final s = BeepScheduler(sink)..start(300);
        async.elapse(const Duration(seconds: 4));
        // Old code: one beep, then silence forever (stuck _isPlayingBeep).
        expect(sink.beeps.length, greaterThan(4));
        s.dispose();
      });
    });

    test('an audio error skips one beep but keeps going', () {
      fakeAsync((async) {
        final sink = RecordingSink(() => async.elapsed)..throwNext = true;
        final s = BeepScheduler(sink)..start(300);
        async.elapse(const Duration(seconds: 3));
        expect(sink.beeps.length, greaterThan(3));
        s.dispose();
      });
    });

    test('approaching speeds up on the next beep, without an extra beep', () {
      fakeAsync((async) {
        final sink = RecordingSink(() => async.elapsed);
        final s = BeepScheduler(sink)..start(3000); // ~2.25 s interval
        async.elapse(const Duration(milliseconds: 500));
        s.updateDistance(300); // much closer now
        expect(sink.beeps.length, 1, reason: 'no extra beep on update');
        async.elapse(const Duration(seconds: 4));
        final lastGap = gapsMs(sink.beeps).last;
        expect(lastGap, BeepProfile.forDistance(300).intervalMs);
        s.dispose();
      });
    });

    test('reaching Kenny (< 5 m) stops beeping and fires the callback once', () {
      fakeAsync((async) {
        final sink = RecordingSink(() => async.elapsed);
        var reached = 0;
        final s = BeepScheduler(sink, onReachedKenny: () => reached++)..start(30);
        async.elapse(const Duration(seconds: 1));
        s.updateDistance(4);
        final count = sink.beeps.length;
        async.elapse(const Duration(seconds: 3));
        expect(sink.beeps.length, count);
        expect(reached, 1);
        expect(s.isRunning, isFalse);
        s.dispose();
      });
    });

    test('stop() silences immediately and start() again works', () {
      fakeAsync((async) {
        final sink = RecordingSink(() => async.elapsed);
        final s = BeepScheduler(sink)..start(300);
        async.elapse(const Duration(seconds: 1));
        s.stop();
        final count = sink.beeps.length;
        async.elapse(const Duration(seconds: 3));
        expect(sink.beeps.length, count);
        s.start(300);
        async.elapse(const Duration(seconds: 1));
        expect(sink.beeps.length, greaterThan(count));
        s.dispose();
      });
    });
  });
}
