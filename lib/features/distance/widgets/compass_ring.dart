import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import '../../../l10n/gen/app_localizations.dart';

import '../../../services/heading_service.dart';
import '../../../services/navigation_math.dart';

/// An invisible circle around the distance with one tiny glowing dot on it
/// where Kenny is, and a short fading trail while the phone turns.
///
/// With a compass the dot shows where to walk. Without one (no sensor, desktop,
/// emulator) the dot shows Kenny's map direction.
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
    this.flat,
  });

  /// Degrees from true north to Kenny.
  final double bearingToKenny;
  final double diameter;
  final Color color;

  /// Compass readings (null = no compass). Injectable for tests.
  final Stream<HeadingReading>? headings;

  /// Phone held flat (null = unknown). Injectable for tests.
  final Stream<bool>? flat;

  /// Content in the middle of the ring (the distance).
  final Widget child;

  @override
  State<CompassRing> createState() => _CompassRingState();
}

class _CompassRingState extends State<CompassRing> {
  final _smoother = AngleSmoother(alpha: 0.3);
  StreamSubscription<HeadingReading>? _sub;
  StreamSubscription<bool>? _flatSub;
  Timer? _stillTimer;
  Timer? _hideTimer;
  late bool _flat = widget.flat == null; // no accelerometer: assume flat
  bool _moving = false;
  bool _faded = false;

  /// How long the chevron stays once the phone is still.
  static const hideAfter = Duration(seconds: 4);

  /// Only shown while the phone is held flat (where the compass is right):
  /// a dot while turning, a chevron once still, then it fades away until the
  /// phone moves again. Without a compass the dot simply stays.
  bool get _hasCompass => widget.headings != null;
  bool get _visible => !_hasCompass || (_flat && !_faded);
  bool get _showChevron => _hasCompass && !_moving;

  void _startHideTimer() {
    _hideTimer?.cancel();
    _hideTimer = Timer(hideAfter, () {
      if (mounted) setState(() => _faded = true);
    });
  }
  double? _heading;
  bool _needsCalibration = false;

  // Unwrapped degrees so tweens always take the short way round.
  double _dotDeg = 0;

  @override
  void initState() {
    super.initState();
    _listen();
    _listenFlat();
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
    if (old.flat != widget.flat) {
      _flatSub?.cancel();
      _flat = widget.flat == null;
      _listenFlat();
    }
    _update();
  }

  void _listen() {
    _sub = widget.headings?.listen((r) {
      if (!mounted) return;
      final before = _heading;
      setState(() {
        _heading = _smoother.add(r.heading);
        if (before != null && NavigationMath.relative(_heading!, before).abs() > 1.5) {
          _moving = true;
          _faded = false;
          _hideTimer?.cancel();
          _stillTimer?.cancel();
          _stillTimer = Timer(const Duration(milliseconds: 700), () {
            if (!mounted) return;
            setState(() => _moving = false);
            _startHideTimer();
          });
        }
        _needsCalibration = r.needsCalibration;
        _update();
      });
    });
  }

  void _listenFlat() {
    _flatSub = widget.flat?.listen((f) {
      if (!mounted) return;
      setState(() {
        _flat = f;
        _faded = false;
      });
      if (f && !_moving) _startHideTimer();
      if (!f) _hideTimer?.cancel();
    });
  }

  static double _closest(double current, double target) =>
      current + NavigationMath.relative(target, current);

  void _update() {
    final h = _heading ?? 0;
    _dotDeg = _closest(_dotDeg, widget.bearingToKenny - h);
  }

  @override
  void dispose() {
    _sub?.cancel();
    _flatSub?.cancel();
    _stillTimer?.cancel();
    _hideTimer?.cancel();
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
                key: const ValueKey('kenny-dot'),
                tween: Tween(end: _dotDeg),
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOut,
                builder: (context, dot, _) => TweenAnimationBuilder<double>(
                  tween: Tween(end: _dotDeg),
                  duration: const Duration(milliseconds: 900),
                  curve: Curves.easeOut,
                  builder: (context, tail, _) => TweenAnimationBuilder<double>(
                    key: const ValueKey('kenny-chevron'),
                    tween: Tween(end: _showChevron ? 1 : 0),
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeInOut,
                    builder: (context, chevron, _) => TweenAnimationBuilder<double>(
                      key: const ValueKey('kenny-visible'),
                      tween: Tween(end: _visible ? 1 : 0),
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeInOut,
                      builder: (context, visible, _) => CustomPaint(
                        size: Size.square(d),
                        painter: _RingPainter(
                          dotDeg: dot,
                          tailDeg: tail,
                          chevron: chevron,
                          visible: visible,
                          color: widget.color,
                        ),
                      ),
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
  _RingPainter({required this.dotDeg, required this.tailDeg, required this.chevron, required this.visible, required this.color});

  final double dotDeg;
  final double tailDeg;

  /// 0 = plain dot, 1 = chevron pointing at Kenny; crossfades in between.
  final double chevron;

  /// Overall opacity: 0 hides everything (phone not flat, or idle).
  final double visible;
  final Color color;

  static const _fullTrail = 20.0; // trail at full strength from this length
  static const _maxTrail = 70.0;

  @override
  void paint(Canvas canvas, Size size) {
    if (visible <= 0) return;
    final c = size.center(Offset.zero);
    final r = size.width / 2 - 10; // room for the glow
    Offset at(double deg, double radius) {
      final a = deg * math.pi / 180;
      return c + Offset(math.sin(a), -math.cos(a)) * radius;
    }

    // Very faint circle along the dot's path; fades in and out with the dot
    // and is a touch brighter next to it.
    final pathPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..shader = SweepGradient(
        transform: GradientRotation((dotDeg - 90) * math.pi / 180),
        colors: [
          Colors.white.withValues(alpha: 0.13 * visible),
          Colors.white.withValues(alpha: 0.05 * visible),
          Colors.white.withValues(alpha: 0.05 * visible),
          Colors.white.withValues(alpha: 0.13 * visible),
        ],
        stops: const [0, 0.25, 0.75, 1],
      ).createShader(Rect.fromCircle(center: c, radius: r));
    canvas.drawCircle(c, r, pathPaint);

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
        trail.color = color.withValues(alpha: 0.45 * visible * fade * t0 * t0);
        canvas.drawArc(rect, (from - 90) * math.pi / 180, gap / steps * math.pi / 180, false, trail);
      }
    }
    // Glowing dot, crossfading into a small chevron that points at Kenny.
    final p = at(dotDeg, r);
    final glow = Paint()
      ..color = color.withValues(alpha: 0.32 * visible)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5);
    canvas.drawCircle(p, 6, glow);
    final core = Color.lerp(color, Colors.white, 0.25)!;
    if (chevron < 1) {
      canvas.drawCircle(p, 3 * (1 - chevron * 0.5), Paint()..color = core.withValues(alpha: 0.7 * visible * (1 - chevron)));
    }
    if (chevron > 0) {
      canvas.save();
      canvas.translate(p.dx, p.dy);
      canvas.rotate(dotDeg * math.pi / 180); // up = outward = towards Kenny
      final s = 0.6 + 0.4 * chevron; // grows slightly as it appears
      // Solid navigation arrow with a notched tail.
      final path = Path()
        ..moveTo(0, -5.5 * s)
        ..lineTo(4.8 * s, 4 * s)
        ..lineTo(0, 1.8 * s)
        ..lineTo(-4.8 * s, 4 * s)
        ..close();
      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.fill
          ..color = core.withValues(alpha: 0.8 * visible * chevron),
      );      canvas.restore();
    }
  }
  @override
  bool shouldRepaint(_RingPainter old) =>
      old.dotDeg != dotDeg || old.tailDeg != tailDeg || old.chevron != chevron || old.visible != visible || old.color != color;
}
