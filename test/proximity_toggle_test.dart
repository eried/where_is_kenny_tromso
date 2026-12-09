import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:where_is_kenny/features/distance/widgets/proximity_beeper.dart';
import 'package:where_is_kenny/services/audio_service.dart';
import 'package:where_is_kenny/l10n/gen/app_localizations.dart';

/// Records beeper calls instead of touching real audio.
class FakeAudioService extends AudioService {
  final calls = <String>[];
  @override
  void startProximityBeep(double distanceMeters) => calls.add('start');
  @override
  void updateProximityBeep(double distanceMeters) => calls.add('update');
  @override
  void stopProximityBeep() => calls.add('stop');
}

Widget host(FakeAudioService audio, bool enabled) => MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: ProximityBeeperToggle(
          audioService: audio,
          distanceMeters: 30,
          initialEnabled: enabled,
        ),
      ),
    );

void main() {
  testWidgets('button follows the screen when Kenny is reached (auto sound-off)',
      (tester) async {
    final audio = FakeAudioService();
    await tester.pumpWidget(host(audio, true));
    expect(find.text('Sound ON'), findsOneWidget);

    // DistanceScreen turns sound off when you reach Kenny.
    await tester.pumpWidget(host(audio, false));
    expect(find.text('Sound OFF'), findsOneWidget,
        reason: 'v1.0.0 kept showing "Sound ON" here');

    // One tap must turn it back on (v1.0.0 needed two taps).
    audio.calls.clear();
    await tester.tap(find.byType(IconButton));
    await tester.pump();
    expect(find.text('Sound ON'), findsOneWidget);
    expect(audio.calls, ['start']);
  });
}
