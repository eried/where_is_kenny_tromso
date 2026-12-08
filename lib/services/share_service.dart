import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

/// Serverless sharing: everything goes through the phone's own share sheet
/// (Instagram, Facebook, WhatsApp, ...). Posts are found again by hashtag;
/// nobody owns a hashtag, so #WhereIsKennyNorway is just a convention we use
/// everywhere (app, store listing, README).
class ShareService {
  ShareService._();

  /// Lead tag first: it's the one we promote.
  static const hashtags = [
    '#WhereIsKennyNorway',
    '#WhereIsKenny',
    '#KennyTromsø',
    '#Finnlandsfjellet',
    '#Tromsø',
    '#VisitTromso',
    '#NorthernNorway',
    '#SouthPark',
  ];

  static String get hashtagLine => hashtags.join(' ');

  /// [intro] is the translated first line ("I found Kenny..."); hashtags
  /// stay the same in every language so posts are found under one tag.
  static String caption(String intro) => '$intro\n$hashtagLine';

  /// Instagram drops text passed by the share sheet, so hashtags also go to
  /// the clipboard and the user can paste them into their post.
  static Future<void> copyHashtags() =>
      Clipboard.setData(ClipboardData(text: hashtagLine));

  static Rect? _origin(BuildContext context) {
    // Required on iPad (share popover anchor); harmless elsewhere.
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return null;
    return box.localToGlobal(Offset.zero) & box.size;
  }

  static Future<void> shareCard(BuildContext context, Uint8List png, String intro) async {
    final origin = _origin(context);
    await copyHashtags();
    await SharePlus.instance.share(ShareParams(
      text: caption(intro),
      files: [XFile.fromData(png, mimeType: 'image/png', name: 'found_kenny.png')],
      sharePositionOrigin: origin,
    ));
  }

  static Future<void> sharePhoto(BuildContext context, String path, String intro) async {
    final origin = _origin(context);
    await copyHashtags();
    await SharePlus.instance.share(ShareParams(
      text: caption(intro),
      files: [XFile(path, mimeType: 'image/jpeg')],
      sharePositionOrigin: origin,
    ));
  }
}
