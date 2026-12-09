import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:where_is_kenny/app.dart';
import 'package:where_is_kenny/config/distance_messages.dart';
import 'package:where_is_kenny/l10n/gen/app_localizations.dart';

Map<String, dynamic> readArb(String file) =>
    jsonDecode(File('lib/l10n/$file').readAsStringSync()) as Map<String, dynamic>;

void main() {
  final en = readArb('app_en.arb');
  final keys = en.keys.where((k) => !k.startsWith('@')).toSet();
  final files = Directory('lib/l10n')
      .listSync()
      .whereType<File>()
      .map((f) => f.uri.pathSegments.last)
      .where((n) => n.endsWith('.arb'))
      .toList()
    ..sort();

  test('13 languages: English + the tourist set', () {
    final codes = AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet();
    expect(codes, containsAll(['en', 'nb', 'de', 'es', 'fr', 'it', 'nl', 'sv', 'fi', 'pl', 'zh', 'ja', 'ko']));
  });

  for (final file in files) {
    group(file, () {
      final arb = readArb(file);
      test('has every key, no extras', () {
        final got = arb.keys.where((k) => !k.startsWith('@')).toSet();
        expect(got.difference(keys), isEmpty, reason: 'extra keys');
        expect(keys.difference(got), isEmpty, reason: 'missing keys');
      });

      test('keeps every placeholder', () {
        final ph = RegExp(r'\{(\w+)\}');
        for (final k in keys) {
          final want = ph.allMatches(en[k] as String).map((m) => m[1]).toSet();
          final have = ph.allMatches(arb[k] as String).map((m) => m[1]).toSet();
          expect(have, want, reason: '$file $k');
        }
      });

      test('8 compass directions and at least 5 messages per distance band', () {
        expect((arb['cardinals'] as String).split(','), hasLength(8));
        for (final k in keys.where((k) => k.startsWith('msg') || k == 'loadingMessages')) {
          expect(DistanceMessages.lines(arb[k] as String).length, greaterThanOrEqualTo(5),
              reason: '$file $k');
        }
      });
    });
  }

  test('device language picks the right translation, English otherwise', () {
    final supported = AppLocalizations.supportedLocales;
    Locale pick(List<Locale> l) => resolveAppLocale(l, supported);
    expect(pick([const Locale('de', 'AT')]).languageCode, 'de');
    expect(pick([const Locale('no')]).languageCode, 'nb'); // old Norwegian code
    expect(pick([const Locale('nn')]).languageCode, 'nb'); // Nynorsk
    expect(pick([const Locale('zh', 'CN')]).languageCode, 'zh');
    expect(pick([const Locale('pt', 'BR')]).languageCode, 'en'); // unsupported
    expect(pick([const Locale('pt'), const Locale('es')]).languageCode, 'es'); // 2nd choice
    expect(pick([]).languageCode, 'en');
  });

  testWidgets('every language renders the found-Kenny badge text', (t) async {
    for (final locale in AppLocalizations.supportedLocales) {
      await t.pumpWidget(MaterialApp(
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(builder: (c) => Text(AppLocalizations.of(c).youFoundKenny)),
      ));
      await t.pump();
      final text = t.widget<Text>(find.byType(Text)).data!;
      expect(text, isNotEmpty, reason: locale.toString());
    }
  });
}
