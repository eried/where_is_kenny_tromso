import 'dart:async';
import 'dart:typed_data';
import 'dart:math' as math;
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'beep_scheduler.dart';

class AudioService {
  // Track active sound players for each sound (allow up to 5 simultaneous instances)
  final Map<String, List<AudioPlayer>> _activePlayers = {};
  final Map<String, DateTime> _lastPlayTime = {};
  static const int _maxSimultaneousSounds = 5;
  static const Duration _cooldownDuration = Duration(seconds: 1);

  // Proximity beeper: timing lives in BeepScheduler (pure Dart, unit tested),
  // sound output in _AudioPlayersBeepSink below.
  late final _AudioPlayersBeepSink _beepSink = _AudioPlayersBeepSink(_wavFor);
  late final BeepScheduler _beeper = BeepScheduler(
    _beepSink,
    onReachedKenny: () => onReachedKenny?.call(),
  );

  // Generated beep waveforms, keyed by BeepProfile.soundKey
  final Map<String, Uint8List> _beepCache = {};

  // Callback when sound should auto-stop (reached Kenny)
  VoidCallback? onReachedKenny;

  Uint8List _wavFor(BeepProfile p) => _beepCache.putIfAbsent(
        p.soundKey,
        () => _generateBeepWav(frequency: p.frequencyHz.toDouble(), durationMs: p.durationMs),
      );
  /// Generate a simple WAV beep sound in memory
  Uint8List _generateBeepWav({
    required double frequency,
    required int durationMs,
    int sampleRate = 22050,
  }) {
    final numSamples = (sampleRate * durationMs / 1000).round();
    final samples = Int16List(numSamples);

    // Generate sine wave
    for (int i = 0; i < numSamples; i++) {
      final t = i / sampleRate;
      // Apply envelope to avoid clicks
      double envelope = 1.0;
      final attackSamples = (sampleRate * 0.01).round(); // 10ms attack
      final releaseSamples = (sampleRate * 0.01).round(); // 10ms release
      if (i < attackSamples) {
        envelope = i / attackSamples;
      } else if (i > numSamples - releaseSamples) {
        envelope = (numSamples - i) / releaseSamples;
      }
      samples[i] = (math.sin(2 * math.pi * frequency * t) * 32767 * 0.5 * envelope).round();
    }

    // Create WAV file in memory
    final wavData = ByteData(44 + numSamples * 2);

    // RIFF header
    wavData.setUint8(0, 0x52); // R
    wavData.setUint8(1, 0x49); // I
    wavData.setUint8(2, 0x46); // F
    wavData.setUint8(3, 0x46); // F
    wavData.setUint32(4, 36 + numSamples * 2, Endian.little);
    wavData.setUint8(8, 0x57); // W
    wavData.setUint8(9, 0x41); // A
    wavData.setUint8(10, 0x56); // V
    wavData.setUint8(11, 0x45); // E

    // fmt chunk
    wavData.setUint8(12, 0x66); // f
    wavData.setUint8(13, 0x6D); // m
    wavData.setUint8(14, 0x74); // t
    wavData.setUint8(15, 0x20); // (space)
    wavData.setUint32(16, 16, Endian.little);
    wavData.setUint16(20, 1, Endian.little); // PCM
    wavData.setUint16(22, 1, Endian.little); // Mono
    wavData.setUint32(24, sampleRate, Endian.little);
    wavData.setUint32(28, sampleRate * 2, Endian.little);
    wavData.setUint16(32, 2, Endian.little);
    wavData.setUint16(34, 16, Endian.little);

    // data chunk
    wavData.setUint8(36, 0x64); // d
    wavData.setUint8(37, 0x61); // a
    wavData.setUint8(38, 0x74); // t
    wavData.setUint8(39, 0x61); // a
    wavData.setUint32(40, numSamples * 2, Endian.little);

    for (int i = 0; i < numSamples; i++) {
      wavData.setInt16(44 + i * 2, samples[i], Endian.little);
    }

    return wavData.buffer.asUint8List();
  }

  /// Play a sound from the soundboard - supports multiple simultaneous instances with cooldown
  Future<void> playSound(String soundId, String assetPath) async {
    // Check cooldown - prevent same sound from playing more than once per second
    final now = DateTime.now();
    final lastPlayed = _lastPlayTime[soundId];
    if (lastPlayed != null && now.difference(lastPlayed) < _cooldownDuration) {
      debugPrint('Sound $soundId is on cooldown');
      return; // Still in cooldown, ignore this play request
    }

    // Update last play time
    _lastPlayTime[soundId] = now;

    // Initialize list if needed
    _activePlayers[soundId] ??= [];

    // Clean up completed players
    _activePlayers[soundId]!.removeWhere((player) {
      if (player.state == PlayerState.completed || player.state == PlayerState.stopped) {
        player.dispose();
        return true;
      }
      return false;
    });

    // Limit simultaneous sounds
    if (_activePlayers[soundId]!.length >= _maxSimultaneousSounds) {
      // Stop and dispose oldest player
      final oldestPlayer = _activePlayers[soundId]!.removeAt(0);
      await oldestPlayer.stop();
      await oldestPlayer.dispose();
    }

    // Create new player for this sound instance
    final player = AudioPlayer();

    // Configure to mix with other audio
    await player.setAudioContext(
      AudioContext(
        iOS: AudioContextIOS(
          category: AVAudioSessionCategory.playback,
          options: {AVAudioSessionOptions.mixWithOthers},
        ),
        android: AudioContextAndroid(
          isSpeakerphoneOn: false,
          stayAwake: false,
          contentType: AndroidContentType.music,
          usageType: AndroidUsageType.media,
          audioFocus: AndroidAudioFocus.none, // Don't request focus, just mix
        ),
      ),
    );

    _activePlayers[soundId]!.add(player);

    // Auto-cleanup when complete
    player.onPlayerComplete.listen((_) async {
      _activePlayers[soundId]?.remove(player);
      await player.dispose();
    });

    // Play the sound
    try {
      await player.play(AssetSource(assetPath));
    } catch (e) {
      debugPrint('Error playing sound $soundId: $e');
      _activePlayers[soundId]?.remove(player);
      await player.dispose();
    }
  }

  /// Soundboard tap: stops the sound if it is still playing, otherwise plays it.
  Future<void> toggleSound(String soundId, String assetPath) async {
    final active = _activePlayers[soundId];
    if (active != null && active.isNotEmpty) {
      final players = List<AudioPlayer>.of(active);
      active.clear();
      _lastPlayTime.remove(soundId); // so the next tap plays right away
      debugPrint('Sound $soundId stopped by a second tap');
      for (final player in players) {
        try {
          await player.stop();
        } catch (_) {}
        await player.dispose();
      }
      return;
    }
    await playSound(soundId, assetPath);
  }

  /// Play a sound directly from asset path
  Future<void> playSoundFromAsset(String assetPath) async {
    final player = AudioPlayer();
    try {
      // Configure to mix with other audio
      await player.setAudioContext(
        AudioContext(
          iOS: AudioContextIOS(
            category: AVAudioSessionCategory.playback,
            options: {AVAudioSessionOptions.mixWithOthers},
          ),
          android: AudioContextAndroid(
            isSpeakerphoneOn: false,
            stayAwake: false,
            contentType: AndroidContentType.music,
            usageType: AndroidUsageType.media,
            audioFocus: AndroidAudioFocus.none,
          ),
        ),
      );

      await player.play(AssetSource(assetPath));
      // Auto-dispose after playback
      player.onPlayerComplete.listen((_) {
        player.dispose();
      });
    } catch (e) {
      debugPrint('Error playing sound: $e');
      player.dispose();
    }
  }

  /// Start proximity beeping
  void startProximityBeep(double distanceMeters) => _beeper.start(distanceMeters);

  /// Follow the distance; never restarts the rhythm (see BeepScheduler)
  void updateProximityBeep(double distanceMeters) => _beeper.updateDistance(distanceMeters);

  /// Stop proximity beeping
  void stopProximityBeep() => _beeper.stop();

  /// Check if beeping is active
  bool get isBeeping => _beeper.isRunning;

  void dispose() {
    _beeper.dispose();
    _beepSink.dispose();
    // Dispose all active sound players
    for (final playerList in _activePlayers.values) {
      for (final player in playerList) {
        player.dispose();
      }
    }
    _activePlayers.clear();
    _lastPlayTime.clear();
    _beepCache.clear();
  }
}

/// Plays proximity beeps through one long-lived AudioPlayer.
///
/// - The waveform is loaded once per pitch and replayed (stop() with
///   ReleaseMode.stop just rewinds on Android and iOS), instead of being
///   re-prepared for every beep, which used to drop beeps at fast intervals.
/// - Never waits for "completed" events, so nothing can get stuck.
/// - If a beep is still starting when the next one is due, the new one is
///   dropped instead of queued, and a hung platform call times out.
class _AudioPlayersBeepSink implements BeepSink {
  _AudioPlayersBeepSink(this._wavFor);

  final Uint8List Function(BeepProfile) _wavFor;
  AudioPlayer? _player;
  String? _loadedKey;
  bool _busy = false;

  @override
  Future<void> play(BeepProfile profile) async {
    if (_busy) return; // previous beep still starting: skip, don't pile up
    _busy = true;
    try {
      await _play(profile).timeout(const Duration(milliseconds: 700));
    } catch (e) {
      // Fresh player next time (covers released/broken native players).
      await _reset();
      rethrow;
    } finally {
      _busy = false;
    }
  }

  Future<void> _play(BeepProfile profile) async {
    final player = _player ?? await _createPlayer();
    if (_loadedKey != profile.soundKey) {
      await player.setSource(BytesSource(_wavFor(profile), mimeType: 'audio/wav'));
      _loadedKey = profile.soundKey;
    } else {
      await player.stop(); // rewind, keeps the prepared source
    }
    await player.resume();
  }

  Future<AudioPlayer> _createPlayer() async {
    final player = AudioPlayer();
    await player.setReleaseMode(ReleaseMode.stop);
    await player.setAudioContext(
      AudioContext(
        iOS: AudioContextIOS(
          category: AVAudioSessionCategory.playback,
          options: {AVAudioSessionOptions.mixWithOthers},
        ),
        android: AudioContextAndroid(
          isSpeakerphoneOn: false,
          stayAwake: false,
          contentType: AndroidContentType.sonification,
          usageType: AndroidUsageType.assistanceSonification,
          // Mix with music/podcasts instead of ducking them on every beep.
          audioFocus: AndroidAudioFocus.none,
        ),
      ),
    );
    _player = player;
    return player;
  }

  Future<void> _reset() async {
    final old = _player;
    _player = null;
    _loadedKey = null;
    try {
      await old?.dispose();
    } catch (_) {}
  }

  @override
  Future<void> stop() async {
    try {
      await _player?.stop();
    } catch (_) {}
  }

  void dispose() => unawaited(_reset());
}