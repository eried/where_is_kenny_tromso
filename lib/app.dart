import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'features/distance/distance_screen.dart';
import 'features/soundboard/soundboard_screen.dart';
import 'features/model_viewer/model_viewer_screen.dart';
// import 'features/splash/splash_screen.dart'; // COMMENTED OUT - Using native splash only
import 'shared/theme/app_theme.dart';
import 'l10n/gen/app_localizations.dart';

/// Picks the first device language we support, else English.
/// Norwegian phones may report "no" or "nn" (Nynorsk): both get Bokmål.
Locale resolveAppLocale(List<Locale>? preferred, Iterable<Locale> supported) {
  const english = Locale('en');
  for (final locale in preferred ?? const <Locale>[]) {
    var code = locale.languageCode.toLowerCase();
    if (code == 'no' || code == 'nn') code = 'nb';
    for (final s in supported) {
      if (s.languageCode == code) return s;
    }
  }
  return english;
}

class WhereIsKennyApp extends StatelessWidget {
  const WhereIsKennyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      // Follows the device language; English when it isn't supported.
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      localeListResolutionCallback: (locales, supported) =>
          resolveAppLocale(locales, supported),
      theme: AppTheme.darkTheme,
      home: const _OrientationWrapper(),
    );
  }
}

class _OrientationWrapper extends StatelessWidget {
  const _OrientationWrapper();

  @override
  Widget build(BuildContext context) {
    final shortestSide = MediaQuery.of(context).size.shortestSide;
    final isTablet = shortestSide >= 600;

    if (isTablet) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
    } else {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
    }

    return const MainNavigationScreen();
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    DistanceScreen(),
    SoundboardScreen(),
    ModelViewerScreen(),
  ];

  List<NavigationItem> _navItems(AppLocalizations l) => [
    NavigationItem(
      icon: Icons.location_on_outlined,
      activeIcon: Icons.location_on,
      label: l.navDistance,
    ),
    NavigationItem(
      icon: Icons.volume_up_outlined,
      activeIcon: Icons.volume_up,
      label: l.navSounds,
    ),
    NavigationItem(
      icon: Icons.view_in_ar_outlined,
      activeIcon: Icons.view_in_ar,
      label: l.navModel,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          items: _navItems(l)
              .map(
                (item) => BottomNavigationBarItem(
                  icon: Icon(item.icon),
                  activeIcon: Icon(item.activeIcon),
                  label: item.label,
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}

class NavigationItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;

  const NavigationItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}
