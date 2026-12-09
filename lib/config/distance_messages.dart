import 'dart:math';

import '../l10n/gen/app_localizations.dart';

/// Funny distance-band messages. The texts live in lib/l10n/app_*.arb
/// (one message per line), so each language can adapt its own jokes.
class DistanceMessages {
  static final _random = Random();

  /// A random message for the distance band, in the app's language.
  static String getMessage(double distanceMeters, AppLocalizations l) {
    final messages = messagesFor(distanceMeters, l);
    return messages[_random.nextInt(messages.length)];
  }

  static List<String> lines(String block) => block
      .split('\n')
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList();

  static List<String> messagesFor(double distance, AppLocalizations l) {
    final String block;
    if (distance > 100000) {
      block = l.msgTooFar;
    } else if (distance > 50000) {
      block = l.msgVeryFar;
    } else if (distance > 10000) {
      block = l.msgFar;
    } else if (distance > 5000) {
      block = l.msgMediumFar;
    } else if (distance > 1000) {
      block = l.msgGettingCloser;
    } else if (distance > 500) {
      block = l.msgPrettyClose;
    } else if (distance > 100) {
      block = l.msgVeryClose;
    } else if (distance > 50) {
      block = l.msgAlmostThere;
    } else if (distance > 10) {
      block = l.msgSoClose;
    } else {
      block = l.msgYouMadeIt;
    }
    return lines(block);
  }
}
