import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import '../../../l10n/gen/app_localizations.dart';

import '../../../services/heading_service.dart';
import '../../../services/navigation_math.dart';

/// Watch-style bezel around the distance: faint ticks that turn with the phone
/// (orange tick = north) and a glowing dot on the ring where Kenny is, with a
/// short fading trail behind it.
///
/// With a compass the dot shows where to walk. Without one (no sensor, desktop,
/// emulator) the bezel stays north-up and the dot shows Kenny's map direction.
///
/// Pure Flutter drawing (no images, no platform code), identical on iOS.
class CompassRing extends StatefulWidget {
  const CompassRing({
    super.key,
    required this.bearingToKenny,
    required this.diameter,
    required this.child,
    this.color = const Color(0xFFFF6B35),
    this.headings,
  });

  /// Degrees from true north to Kenny.
  final double bearingToKenny;
  final double diameter;
  final Color color;

  /// Compass readings (null = no compass). Injectable for tests.
  final Stream<HeadingReading>? headings;

  /// Content in the middle of the ring (the distance).
  final Widget child;

  @override
  State<CompassRing> createState() => _CompassRingState();
}

class _CompassRingState extends State<CompassRing> {
  final _smoother = AngleSmoother(alpha: 0.3);
  StreamSubscription<HeadingReading>? _sub;
  double? _heading;
  bool _needsCalibration = false;

  // Unwrapped degrees so tweens always take the short way round.
  double _dialDeg = 0;
  double _dotDeg = 0;

  @override
  void initState() {
    super.initState();
    _listen();
    _update();
  }

  @override
  void didUpdateWidget(CompassRing old) {
    super.didUpdateWidget(old);
    if (old.headings != widget.headings) {
      _sub?.cancel();
      _smoother.reset();
      _heading = null;
      _listen();
    }
    _update();
  }

  void _listen() {
    _sub = widget.headings?.listen((r) {
      if (!mounted) return;
      setState(() {
        _heading = _smoother.add(r.heading);
        _needsCalibration = r.needsCalibration;
        _update();
      });
    });
  }

  static double _closest(double current, double target) =>
      current + NavigationMath.relative(target, current);

  void _update() {
    final h = _heading ?? 0;
    _dialDeg = _closest(_dialDeg, -h);
    _dotDeg = _closest(_dotDeg, widget.bearingToKenny - h);
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  /// Spoken description only; nothing about angles is shown on screen.
  String _semantics(AppLocalizations l) {
    final names = l.cardinals.split(',').map((s) => s.trim()).toList();
    final index = NavigationMath.cardinalIndex(widget.bearingToKenny);
    final dir = names.length == 8 ? names[index] : NavigationMath.cardinal(widget.bearingToKenny);
    final h = _heading;
    if (h == null) return l.compassKennyIsTo(dir);
    final rel = NavigationMath.relative(widget.bearingToKenny, h);
    if (rel.abs() <= 15) return l.compassStraightAhead(dir);
    final deg = rel.abs().round();
    return rel > 0 ? l.compassTurnRight(deg, dir) : l.compassTurnLeft(deg, dir);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final d = widget.diameter;
    return Semantics(
      label: l.compassSemantics(_semantics(l)),
      child: SizedBox(
        width: d,
        height: d,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Dot moves quickly; the trail end follows more slowly, so turning
            // the phone stretches the glow out behind the dot.
            TweenAnimationBuilder<double>(
              tween: Tween(end: _dialDeg),
              duration: const Duration(milliseconds: 250),
              builder: (context, dial, _) => TweenAnimationBuilder<double>(
                key: const ValueKey('kenny-dot'),
                tween: Tween(end: _dotDeg),
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOut,
                builder: (context, dot, _) => TweenAnimationBuilder<double>(
                  tween: Tween(end: _dotDeg),
                  duration: const Duration(milliseconds: 900),
                  curve: Curves.easeOut,
                  builder: (context, tail, _) => CustomPaint(
                    size: Size.square(d),
                    painter: _RingPainter(dialDeg: dial, dotDeg: dot, tailDeg: tail, color: widget.color),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: d * 0.74,
              height: d * 0.5,
              child: Center(child: widget.child),
            ),
            if (_needsCalibration)
              Positioned(
                bottom: d * 0.14,
                child: Text(
                  l.compassCalibrate,
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.45), fontSize: 11),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({required this.dialDeg, required this.dotDeg, required this.tailDeg, required this.color});

  final double dialDeg;
  final double dotDeg;
  final double tailDeg;
  final Color color;

  static const _fullTrail = 20.0; // trail at full strength from this length
  static const _maxTrail = 70.0;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2 - 10; // room for the glow
    Offset at(double deg, double radius) {
      final a = deg * math.pi / 180;
      return c + Offset(math.sin(a), -math.cos(a)) * radius;
    }

    // Bezel: 60 faint ticks, every 5th a bit longer, north in orange.
    final tick = Paint()..strokeCap = StrokeCap.round;
    for (var i = 0; i < 60; i++) {
      final deg = dialDeg + i * 6;
      final north = i == 0;
      final major = i % 5 == 0;
      final len = north ? 11.0 : (major ? 8.0 : 4.5);
      tick
        ..strokeWidth = north ? 2.2 : (major ? 1.6 : 1.1)
        ..color = north
            ? color.withValues(alpha: 0.7)
            : Colors.white.withValues(alpha: major ? 0.16 : 0.07);
      canvas.drawLine(at(deg, r), at(deg, r - len), tick);
    }

    // Trail: from the lagging end to the dot. It only exists while the dot
    // moves; once the phone is still, the lagging end catches up and the
    // trail shrinks and fades away smoothly.
    final gap = (dotDeg - tailDeg).clamp(-_maxTrail, _maxTrail);
    if (gap.abs() > 0.5) {
      final fade = (gap.abs() / _fullTrail).clamp(0.0, 1.0);
      const steps = 18;
      final rect = Rect.fromCircle(center: c, radius: r);
      final trail = Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = 2.5
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);
      for (var s = 0; s < steps; s++) {
        final t0 = s / steps;
        final from = dotDeg - gap * (1 - t0);
        trail.color = color.withValues(alpha: 0.45 * fade * t0 * t0);
        canvas.drawArc(rect, (from - 90) * math.pi / 180, gap / steps * math.pi / 180, false, trail);
      }
    }
    // Glowing dot.
    final p = at(dotDeg, r);
    canvas.drawCircle(
      p,
      6,
      Paint()
        ..color = color.withValues(alpha: 0.32)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
    );
    canvas.drawCircle(p, 3, Paint()..color = Color.lerp(color, Colors.white, 0.25)!.withValues(alpha: 0.7));
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.dialDeg != dialDeg || old.dotDeg != dotDeg || old.tailDeg != tailDeg || old.color != color;
}
