import 'package:material_ui/material_ui.dart';
import '../../../l10n/gen/app_localizations.dart';

import '../../../services/hot_cold_tracker.dart';

/// "Warmer!" / "Colder!" pill. Keeps its height when hidden so the layout
/// doesn't jump each time it appears.
class HotColdBadge extends StatelessWidget {
  const HotColdBadge({super.key, required this.trend});
  final Trend trend;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        transitionBuilder: (child, anim) => FadeTransition(
          opacity: anim,
          child: ScaleTransition(scale: anim, child: child),
        ),
        child: trend == Trend.none ? const SizedBox.shrink() : _pill(context),
      ),
    );
  }

  Widget _pill(BuildContext context) {
    final l = AppLocalizations.of(context);
    final warm = trend == Trend.warmer;
    final color = warm ? const Color(0xFFFF6B35) : const Color(0xFF4FC3F7);
    return Container(
      key: ValueKey(trend),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.6)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(warm ? Icons.local_fire_department : Icons.ac_unit, color: color, size: 20),
          const SizedBox(width: 6),
          Text(
            warm ? l.warmer : l.colder,
            style: TextStyle(color: color, fontSize: 16, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
