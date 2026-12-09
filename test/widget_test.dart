import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:where_is_kenny/l10n/gen/app_localizations.dart';
import 'dart:ui' show Locale;
import 'package:where_is_kenny/config/constants.dart';
import 'package:where_is_kenny/config/distance_messages.dart';
import 'package:where_is_kenny/services/unit_converter.dart';

void main() {
  group('UnitConverter', () {
    test('metric formatting switches m -> km at 1000 m', () {
      expect(UnitConverter.formatDistance(250, system: UnitSystem.metric), '250 m');
      expect(UnitConverter.formatDistance(1500, system: UnitSystem.metric), '1.50 km');
      expect(UnitConverter.getDistanceUnit(999, system: UnitSystem.metric), 'm');
      expect(UnitConverter.getDistanceUnit(1000, system: UnitSystem.metric), 'km');
    });

    test('imperial formatting switches ft -> mi at one mile', () {
      expect(UnitConverter.getDistanceUnit(100, system: UnitSystem.imperial), 'ft');
      expect(UnitConverter.getDistanceUnit(1609.35, system: UnitSystem.imperial), 'mi');
      expect(UnitConverter.formatDistance(1609.344, system: UnitSystem.imperial), '1.00 mi');
    });
  });

  group('DistanceMessages', () {
    test('returns a non-empty message for every distance band', () {
      for (final d in [0.5, 5, 20, 75, 300, 800, 3000, 8000, 30000, 80000, 500000]) {
        expect(DistanceMessages.getMessage(d.toDouble(), lookupAppLocalizations(const Locale('en'))), isNotEmpty, reason: 'distance $d');
      }
    });
  });

  group('AdConfig', () {
    tearDown(() => debugDefaultTargetPlatformOverride = null);

    test('debug builds always use Google test ad units', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      expect(AdConfig.bannerUnitId, startsWith('ca-app-pub-3940256099942544/'));
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      expect(AdConfig.bannerUnitId, startsWith('ca-app-pub-3940256099942544/'));
    });

    test('desktop platforms get no ads', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      expect(AdConfig.bannerUnitId, isNull);
    });
  });
}
