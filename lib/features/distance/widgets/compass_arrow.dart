import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import '../../../l10n/gen/app_localizations.dart';

import '../../../services/heading_service.dart';
import '../../../services/navigation_math.dart';

/// Arrow that points at Kenny.
///
/// With a compass: the dial turns with the phone (N stays north) and the arrow
/// points where to walk. Without one (no sensor, desktop, emulator): the dial
/// stays north-up and the arrow shows Kenny's direction on the map.
///
/// Pure Flutter drawing (no images, no platform code), identical on iOS.
class CompassArrow extends StatefulWidget {
  const CompassArrow({
    super.key,
    required this.bearingToKenny,
    required this.color,
    this.headings,
    this.size = 128,
    this.compact = false,
  });

  /// Degrees from true north to Kenny.
  final double bearingToKenny;
  final Color color;

  /// Compass readings (null = no compass). Injectable for tests.
  final Stream<HeadingReading>? headings;
  final double size;

  /// Smaller caption for tight layouts.
  final bool compact;

  @override
  State<CompassArrow> createState() => _CompassArrowState();
}

class _CompassArrowState extends State<CompassArrow> {
  final _smoother = AngleSmoother(alpha: 0.3);
  StreamSubscription<HeadingReading>? _sub;
  double? _heading;
  bool _needsCalibration = false;

  // Unwrapped angles so AnimatedRotation always takes the short way round.
  double _dialTurns = 0;
  double _arrowTurns = 0;

  @override
  void initState() {
    super.initState();
    _listen();
    _updateTurns();
  }

  @override
  void didUpdateWidget(CompassArrow old) {
    super.didUpdateWidget(old);
    if (old.headings != widget.headings) {
      _sub?.cancel();
      _smoother.reset();
      _heading = null;
      _listen();
    }
    _updateTurns();
  }

  void _listen() {
    _sub = widget.headings?.listen((r) {
      if (!mounted) return;
      setState(() {
        _heading = _smoother.add(r.heading);
        _needsCalibration = r.needsCalibration;
        _updateTurns();
      });
    });
  }

  static double _closest(double currentTurns, double targetDeg) {
    final currentDeg = currentTurns * 360;
    return (currentDeg + NavigationMath.relative(targetDeg, currentDeg)) / 360;
  }

  void _updateTurns() {
    final h = _heading ?? 0;
    _dialTurns = _closest(_dialTurns, -h);
    _arrowTurns = _closest(_arrowTurns, widget.bearingToKenny - h);
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  String _caption(AppLocalizations l) {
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
    const dur = Duration(milliseconds: 250);
    final s = widget.size;
    final l = AppLocalizations.of(context);
    final caption = _caption(l);
    return Semantics(
      label: l.compassSemantics(caption),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: s,
            height: s,
            child: Stack(
              alignment: Alignment.center,
              children: [
                AnimatedRotation(
                  turns: _dialTurns,
                  duration: dur,
                  child: CustomPaint(size: Size.square(s), painter: _DialPainter()),
                ),
                AnimatedRotation(
                  key: const ValueKey('kenny-arrow'),
                  turns: _arrowTurns,
                  duration: dur,
                  curve: Curves.easeOut,
                  child: CustomPaint(
                    size: Size.square(s * 0.58),
                    painter: _ArrowPainter(widget.color),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Text(
            caption,
            key: const ValueKey('compass-caption'),
            style: TextStyle(color: widget.color.withValues(alpha: 0.9), fontSize: widget.compact ? 12 : 15),
          ),
          if (_needsCalibration)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                l.compassCalibrate,
                style: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 12),
              ),
            ),
        ],
      ),
    );
  }
}

class _DialPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2;
    canvas.drawCircle(
      c,
      r - 2,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = Colors.white.withValues(alpha: 0.15),
    );
    final tick = Paint()..strokeCap = StrokeCap.round;
    for (var i = 1; i < 36; i++) {
      final major = i % 9 == 0;
      final a = i * 10 * math.pi / 180;
      final dir = Offset(math.sin(a), -math.cos(a));
      tick
        ..strokeWidth = major ? 2.5 : 1.2
        ..color = Colors.white.withValues(alpha: major ? 0.45 : 0.18);
      canvas.drawLine(c + dir * (r - (major ? 14 : 9)), c + dir * (r - 4), tick);
    }
    // North marker
    final tp = TextPainter(
      text: const TextSpan(
        text: 'N',
        style: TextStyle(color: Color(0xFFFF6B35), fontSize: 14, fontWeight: FontWeight.w800),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, Offset(c.dx - tp.width / 2, c.dy - r + 4));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ArrowPainter extends CustomPainter {
  _ArrowPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final path = Path()
      ..moveTo(w / 2, 0)
      ..lineTo(w * 0.80, h * 0.78)
      ..lineTo(w / 2, h * 0.62)
      ..lineTo(w * 0.20, h * 0.78)
      ..close();
    canvas.drawShadow(path, Colors.black, 4, false);
    canvas.drawPath(
      path,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [color, color.withValues(alpha: 0.6)],
        ).createShader(Offset.zero & size),
    );
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = 1.5
        ..color = Colors.white.withValues(alpha: 0.5),
    );
  }

  @override
  bool shouldRepaint(_ArrowPainter old) => old.color != color;
}
