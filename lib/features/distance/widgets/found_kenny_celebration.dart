import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart' show RenderRepaintBoundary;
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import '../../../l10n/gen/app_localizations.dart';

import '../../../services/share_service.dart';

/// Full-screen "You found Kenny!" moment: confetti, a shareable card, and a
/// shortcut to take a photo with Kenny. Shown once per visit (see
/// FoundKennyTracker). Pure Flutter + share_plus/image_picker, same on iOS.
Future<void> showFoundKennyCelebration(
  BuildContext context, {
  required int foundCount,
}) {
  return showGeneralDialog(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withValues(alpha: 0.75),
    transitionDuration: const Duration(milliseconds: 350),
    pageBuilder: (_, _, _) => FoundKennyCelebration(foundCount: foundCount),
    transitionBuilder: (_, anim, _, child) => ScaleTransition(
      scale: CurvedAnimation(parent: anim, curve: Curves.easeOutBack),
      child: child,
    ),
  );
}

class FoundKennyCelebration extends StatefulWidget {
  const FoundKennyCelebration({
    super.key,
    required this.foundCount,
    this.now,
    this.onShareCard,
    this.onTakePhoto,
  });

  /// How many visits so far, including this one.
  final int foundCount;
  final DateTime? now;

  /// Test hooks; default to the real share sheet / camera.
  final Future<void> Function(BuildContext, ui.Image card)? onShareCard;
  final Future<void> Function(BuildContext)? onTakePhoto;

  @override
  State<FoundKennyCelebration> createState() => _FoundKennyCelebrationState();
}

class _FoundKennyCelebrationState extends State<FoundKennyCelebration>
    with SingleTickerProviderStateMixin {
  final _cardKey = GlobalKey();
  late final AnimationController _confetti = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3200),
  )..forward();
  late final List<_Particle> _particles = _Particle.burst(70, math.Random(7));
  bool _busy = false;

  @override
  void dispose() {
    _confetti.dispose();
    super.dispose();
  }

  Future<ui.Image> _captureCard() async {
    final boundary =
        _cardKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
    return boundary.toImage(pixelRatio: 3);
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.maybeOf(context)
            ?.showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).shareError('$e'))));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _shareCard(BuildContext buttonContext) => _run(() async {
        final intro = AppLocalizations.of(context).shareCaption;
        final image = await _captureCard();
        if (widget.onShareCard != null) {
          if (!buttonContext.mounted) return;
          return widget.onShareCard!(buttonContext, image);
        }
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        if (!buttonContext.mounted) return;
        await ShareService.shareCard(buttonContext, bytes!.buffer.asUint8List(), intro);
      });

  Future<void> _takePhoto(BuildContext buttonContext) => _run(() async {
        if (widget.onTakePhoto != null) return widget.onTakePhoto!(buttonContext);
        final intro = AppLocalizations.of(context).shareCaption;
        final photo = await ImagePicker().pickImage(
          source: ImageSource.camera,
          preferredCameraDevice: CameraDevice.front,
          imageQuality: 85,
          maxWidth: 2400,
        );
        if (photo == null || !buttonContext.mounted) return;
        await ShareService.sharePhoto(buttonContext, photo.path, intro);
      });

  @override
  Widget build(BuildContext context) {
    final now = widget.now ?? DateTime.now();
    final l = AppLocalizations.of(context);
    return Material(
      type: MaterialType.transparency,
      child: Stack(
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedBuilder(
                animation: _confetti,
                builder: (_, _) => CustomPaint(
                  painter: _ConfettiPainter(_particles, _confetti.value),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 380),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      RepaintBoundary(
                        key: _cardKey,
                        child: _ShareCard(date: now, foundCount: widget.foundCount),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: Builder(
                              builder: (btnCtx) => FilledButton.icon(
                                key: const ValueKey('take-photo'),
                                onPressed: _busy ? null : () => _takePhoto(btnCtx),
                                icon: const Icon(Icons.photo_camera_front),
                                label: Text(l.takeSelfie, maxLines: 1, overflow: TextOverflow.ellipsis),
                                style: FilledButton.styleFrom(
                                  backgroundColor: const Color(0xFFFF6B35),
                                  minimumSize: const Size.fromHeight(52),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Builder(
                              builder: (btnCtx) => OutlinedButton.icon(
                                key: const ValueKey('share-card'),
                                onPressed: _busy ? null : () => _shareCard(btnCtx),
                                icon: const Icon(Icons.ios_share),
                                label: Text(l.share, maxLines: 1, overflow: TextOverflow.ellipsis),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  side: const BorderSide(color: Colors.white38),
                                  minimumSize: const Size.fromHeight(52),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '${l.hashtagsHint}\n${ShareService.hashtags.first}',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white.withValues(alpha: 0.55), fontSize: 13),
                      ),
                      const SizedBox(height: 4),
                      TextButton(
                        key: const ValueKey('close-celebration'),
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text(l.close, style: const TextStyle(color: Colors.white70)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ShareCard extends StatelessWidget {
  const _ShareCard({required this.date, required this.foundCount});
  final DateTime date;
  final int foundCount;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final dateText = DateFormat.yMMMd(l.localeName).format(date);
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFF6B35), Color(0xFFE0452B), Color(0xFF1a1a2e)],
          stops: [0, 0.55, 1],
        ),
        boxShadow: const [BoxShadow(color: Colors.black54, blurRadius: 24)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset('assets/images/kenny_splash_icon.png', height: 120),
          const SizedBox(height: 12),
          Text(
            l.cardTitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Finnlandsfjellet, Tromsø · 489 m',
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
          const SizedBox(height: 2),
          Text(
            foundCount > 1 ? l.cardVisit(dateText, foundCount) : dateText,
            key: const ValueKey('card-date'),
            style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 14),
          ),
          const SizedBox(height: 14),
          Text(
            ShareService.hashtags.first,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _Particle {
  _Particle(this.x, this.vx, this.vy, this.spin, this.color, this.size);
  final double x, vx, vy, spin, size;
  final Color color;

  static const _colors = [
    Color(0xFFFF6B35), Color(0xFFFFC145), Color(0xFF4CAF50),
    Color(0xFF64FFDA), Colors.white, Color(0xFFE0452B),
  ];

  static List<_Particle> burst(int n, math.Random r) => List.generate(
        n,
        (_) => _Particle(
          r.nextDouble(),
          (r.nextDouble() - 0.5) * 0.5,
          0.5 + r.nextDouble() * 0.7,
          (r.nextDouble() - 0.5) * 12,
          _colors[r.nextInt(_colors.length)],
          5 + r.nextDouble() * 6,
        ),
      );
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter(this.particles, this.t);
  final List<_Particle> particles;
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    if (t >= 1) return;
    final paint = Paint();
    final fade = t < 0.75 ? 1.0 : (1 - t) / 0.25;
    for (final p in particles) {
      final x = (p.x + p.vx * t) * size.width;
      final y = (-0.1 + p.vy * t * 1.6) * size.height;
      paint.color = p.color.withValues(alpha: fade);
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(p.spin * t);
      canvas.drawRect(Rect.fromCenter(center: Offset.zero, width: p.size, height: p.size * 0.5), paint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter old) => old.t != t;
}
