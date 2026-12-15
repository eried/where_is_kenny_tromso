import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../services/location_service.dart';
import '../../services/audio_service.dart';
import '../../services/unit_converter.dart';
import '../../services/settings_service.dart';
import '../../services/ads_service.dart';
import '../../config/constants.dart';
import '../../config/distance_messages.dart';
import '../about/about_screen.dart';
import 'widgets/animated_distance.dart';
import 'widgets/proximity_beeper.dart';
import 'widgets/compass_ring.dart';
import 'widgets/hot_cold_badge.dart';
import 'widgets/found_kenny_celebration.dart';
import '../../services/heading_service.dart';
import '../../services/hot_cold_tracker.dart';
import '../../services/found_kenny_tracker.dart';
import '../../l10n/gen/app_localizations.dart';

class DistanceScreen extends StatefulWidget {
  const DistanceScreen({super.key});

  @override
  State<DistanceScreen> createState() => _DistanceScreenState();
}

class _DistanceScreenState extends State<DistanceScreen> {
  final LocationService _locationService = LocationService();
  final AudioService _audioService = AudioService();
  StreamSubscription<DistanceInfo>? _distanceSubscription;

  DistanceInfo? _currentDistance;
  LocationError? _error;
  bool _isLoading = true;
  late UnitSystem _unitSystem;
  late bool _soundEnabled;
  String _currentMessage = "Mmmph mmph mmmph!";
  double _lastMessageDistance = -1;

  // 1.1.0: compass arrow, warmer/colder, found-Kenny celebration
  final Stream<HeadingReading>? _headings = HeadingService().readings;
  final Stream<bool>? _flat = HeadingService().isFlat;
  final Stream<bool>? _turning = HeadingService().isTurning;
  StreamSubscription<HeadingReading>? _headingSub;
  double? _compassAccuracy;
  final HotColdTracker _hotCold = HotColdTracker();
  final FoundKennyTracker _foundTracker = FoundKennyTracker();
  Trend _trend = Trend.none;
  Timer? _trendTimer;
  bool _celebrating = false;

  // Ad banner state
  BannerAd? _bannerAd;
  bool _showAd = false;
  Timer? _adTimer;
  bool _isFirstOpen = true;

  // Distance threshold for "too far away" (100km)
  static const double _tooFarThreshold = 100000;

  @override
  void initState() {
    super.initState();
    _headingSub = _headings?.listen((r) => _compassAccuracy = r.accuracy, onError: (_) {});
    // Load saved settings
    _unitSystem = settingsService.unitSystem;
    _soundEnabled = settingsService.soundEnabled;

    // Setup auto-stop callback
    _audioService.onReachedKenny = () {
      if (mounted) {
        // Schedule after frame to avoid setState during build
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            setState(() {
              _soundEnabled = false;
              settingsService.soundEnabled = false;
            });
          }
        });
      }
    };

    _checkFirstOpen();
    _startTracking();
  }

  Future<void> _checkFirstOpen() async {
    final prefs = await SharedPreferences.getInstance();
    final hasOpenedBefore = prefs.getBool('has_opened_before') ?? false;

    if (!mounted) return;
    setState(() {
      _isFirstOpen = !hasOpenedBefore;
    });

    // Mark as opened
    if (!hasOpenedBefore) {
      await prefs.setBool('has_opened_before', true);
    }

    // No ads (and no consent prompt) on the very first launch, so the GDPR
    // form never collides with the location permission dialog. On later
    // launches: consent check + SDK init now, banner after 30 seconds.
    if (!_isFirstOpen) {
      adsService.init();
      _adTimer = Timer(const Duration(seconds: 30), () {
        _loadAd();
      });
    }
  }

  Future<void> _loadAd() async {
    final adUnitId = AdConfig.bannerUnitId;
    if (adUnitId == null) return; // No ad unit configured for this platform
    if (!await adsService.ready || !mounted) return; // No consent / SDK not ready

    _bannerAd = BannerAd(
      adUnitId: adUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          if (mounted) {
            setState(() {
              _showAd = true;
            });
          }
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          _bannerAd = null;
        },
      ),
    );

    _bannerAd?.load();
  }

  Future<void> _startTracking() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    _distanceSubscription = _locationService.distanceStream.listen(
      (distance) {
        setState(() {
          _currentDistance = distance;
          _isLoading = false;
          _error = null;
          // Update message when distance changes significantly (10% change)
          final distanceChange = (_lastMessageDistance - distance.distanceMeters).abs();
          if (_lastMessageDistance < 0 || distanceChange > _lastMessageDistance * 0.1 || distanceChange > 50) {
            _currentMessage = DistanceMessages.getMessage(distance.distanceMeters, AppLocalizations.of(context));
            _lastMessageDistance = distance.distanceMeters;
          }
        });
        _onDistanceForFeatures(distance);
      },
      onError: (error) {
        setState(() {
          if (error is LocationError) {
            _error = error;
          } else {
            _error = LocationError(LocationErrorType.permissionDenied, error.toString());
          }
          _isLoading = false;
        });
      },
    );

    await _locationService.startTracking();
  }

  void _onDistanceForFeatures(DistanceInfo d) {
    final meters = d.distanceMeters;
    if (meters < _tooFarThreshold && meters >= 5) {
      final trend = _hotCold.update(meters, d.accuracy);
      if (trend != Trend.none) {
        HapticFeedback.selectionClick();
        setState(() => _trend = trend);
        _trendTimer?.cancel();
        _trendTimer = Timer(const Duration(seconds: 4), () {
          if (mounted) setState(() => _trend = Trend.none);
        });
      }
    }
    if (_foundTracker.update(meters)) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _celebrate());
    }
  }

  Future<void> _celebrate() async {
    if (!mounted || _celebrating) return;
    _trendTimer?.cancel();
    setState(() {
      _celebrating = true; // also hides the banner behind the overlay
      _trend = Trend.none;
    });
    final count = settingsService.foundCount + 1;
    settingsService.foundCount = count;
    HapticFeedback.heavyImpact();
    _audioService.playSound('celebrate', 'sounds/woohoo.mp3');
    await showFoundKennyCelebration(context, foundCount: count);
    if (mounted) setState(() => _celebrating = false);
  }

  void _toggleUnits() {
    setState(() {
      _unitSystem = _unitSystem == UnitSystem.metric ? UnitSystem.imperial : UnitSystem.metric;
      settingsService.unitSystem = _unitSystem;
    });
  }

  void _onSoundToggled(bool enabled) {
    setState(() {
      _soundEnabled = enabled;
      settingsService.soundEnabled = enabled;
    });
  }

  void _showAccuracyInfo() {
    final accuracy = _currentDistance?.accuracy ?? 0;
    final isGood = accuracy < 20;
    final isMedium = accuracy >= 20 && accuracy < 50;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1a1a2e),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(
              isGood ? Icons.gps_fixed : (isMedium ? Icons.gps_not_fixed : Icons.gps_off),
              color: isGood ? Colors.green : (isMedium ? Colors.orange : Colors.red),
            ),
            const SizedBox(width: 12),
            Text(l.gpsAccuracyTitle, style: const TextStyle(color: Colors.white)),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.gpsCurrentAccuracy(accuracy.toStringAsFixed(1)),
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
              const SizedBox(height: 16),
              _buildAccuracyRow(Icons.gps_fixed, Colors.green, '< 20m', l.accuracyExcellent),
              _buildAccuracyRow(Icons.gps_not_fixed, Colors.orange, '20-50m', l.accuracyGood),
              _buildAccuracyRow(Icons.gps_off, Colors.red, '> 50m', l.accuracyPoor),
              const SizedBox(height: 16),
              Text(
                isGood
                    ? l.gpsExcellentText
                    : isMedium
                    ? l.gpsGoodText
                    : l.gpsPoorText,
                style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 14),
              ),
              if (_headings != null) ...[
                const SizedBox(height: 20),
                // Live, so the figure 8 visibly helps while the dialog is open.
                StreamBuilder<HeadingReading>(
                  stream: _headings,
                  builder: (context, snap) => _buildCompassInfo(snap.data?.accuracy ?? _compassAccuracy),
                ),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l.gotIt, style: const TextStyle(color: Colors.orange)),
          ),
        ],
      ),
    );
  }

  Widget _buildCompassInfo(double? accuracy) {
    final good = accuracy != null && accuracy <= HeadingReading.preciseLimit;
    final color = good ? Colors.green : Colors.orange;
    return Column(
      key: const ValueKey('compass-info'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.explore, color: color, size: 22),
            const SizedBox(width: 8),
            Text(l.compassTitle, style: const TextStyle(color: Colors.white, fontSize: 18)),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          accuracy == null ? l.compassAccuracyUnknown : l.compassAccuracy(accuracy.round().toString()),
          style: const TextStyle(color: Colors.white, fontSize: 16),
        ),
        const SizedBox(height: 8),
        Text(
          good ? l.compassGoodText : l.compassCalibrateText,
          style: TextStyle(color: good ? Colors.white.withValues(alpha: 0.7) : Colors.orange, fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildAccuracyRow(IconData icon, Color color, String range, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 8),
          Text(range, style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 14)),
          const Spacer(),
          Text(label, style: TextStyle(color: color, fontSize: 14)),
        ],
      ),
    );
  }

  IconData _getErrorIcon(LocationErrorType type) {
    switch (type) {
      case LocationErrorType.serviceDisabled:
        return Icons.gps_off;
      case LocationErrorType.permissionDenied:
        return Icons.location_off;
      case LocationErrorType.permissionDeniedForever:
        return Icons.block;
      case LocationErrorType.reducedAccuracy:
        return Icons.gps_not_fixed;
    }
  }

  AppLocalizations get l => AppLocalizations.of(context);

  String _pickLoadingMessage() {
    final all = DistanceMessages.lines(l.loadingMessages);
    return all[DateTime.now().second % all.length];
  }

  String _getErrorText(LocationErrorType type) {
    switch (type) {
      case LocationErrorType.serviceDisabled:
        return l.errorGpsOffText;
      case LocationErrorType.permissionDenied:
        return l.errorPermissionText;
      case LocationErrorType.permissionDeniedForever:
        return l.errorBlockedText;
      case LocationErrorType.reducedAccuracy:
        return l.errorReducedText;
    }
  }

  String _getErrorTitle(LocationErrorType type) {
    switch (type) {
      case LocationErrorType.serviceDisabled:
        return l.errorGpsOffTitle;
      case LocationErrorType.permissionDenied:
        return l.errorPermissionTitle;
      case LocationErrorType.permissionDeniedForever:
        return l.errorBlockedTitle;
      case LocationErrorType.reducedAccuracy:
        return l.errorReducedTitle;
    }
  }

  IconData _getActionIcon(LocationErrorType type) {
    switch (type) {
      case LocationErrorType.serviceDisabled:
        return Icons.settings;
      case LocationErrorType.permissionDenied:
        return Icons.my_location;
      case LocationErrorType.permissionDeniedForever:
        return Icons.settings;
      case LocationErrorType.reducedAccuracy:
        return Icons.settings;
    }
  }

  String _getActionLabel(LocationErrorType type) {
    switch (type) {
      case LocationErrorType.serviceDisabled:
        return l.actionEnableGps;
      case LocationErrorType.permissionDenied:
        return l.actionGrantPermission;
      case LocationErrorType.permissionDeniedForever:
        return l.actionOpenSettings;
      case LocationErrorType.reducedAccuracy:
        return l.actionOpenSettings;
    }
  }

  Future<void> _handleErrorAction(LocationErrorType type) async {
    switch (type) {
      case LocationErrorType.serviceDisabled:
        await Geolocator.openLocationSettings();
        break;
      case LocationErrorType.permissionDenied:
        // Try requesting permission again
        _startTracking();
        break;
      case LocationErrorType.permissionDeniedForever:
      case LocationErrorType.reducedAccuracy:
        await Geolocator.openAppSettings();
        break;
    }
  }

  @override
  void dispose() {
    _headingSub?.cancel();
    _distanceSubscription?.cancel();
    _locationService.dispose();
    _audioService.dispose();
    _adTimer?.cancel();
    _trendTimer?.cancel();
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1a1a2e),
      body: SafeArea(child: _buildBody()),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(color: Colors.orange),
            const SizedBox(height: 24),
            Text(
              _pickLoadingMessage(),
              style: const TextStyle(color: Colors.white70, fontSize: 20, fontStyle: FontStyle.italic),
            ),
          ],
        ),
      );
    }

    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                _getErrorIcon(_error!.type),
                size: 64,
                color: _error!.type == LocationErrorType.reducedAccuracy ? Colors.orange : Colors.red,
              ),
              const SizedBox(height: 16),
              Text(
                _getErrorTitle(_error!.type),
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                _getErrorText(_error!.type),
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 24),
              // Primary action button
              ElevatedButton.icon(
                onPressed: () => _handleErrorAction(_error!.type),
                icon: Icon(_getActionIcon(_error!.type)),
                label: Text(_getActionLabel(_error!.type)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
              ),
              // Secondary action for settings-related errors
              if (_error!.type == LocationErrorType.permissionDeniedForever ||
                  _error!.type == LocationErrorType.reducedAccuracy) ...[
                const SizedBox(height: 12),
                TextButton.icon(
                  onPressed: _startTracking,
                  icon: const Icon(Icons.refresh, size: 18),
                  label: Text(l.actionCheckAgain),
                  style: TextButton.styleFrom(foregroundColor: Colors.white70),
                ),
              ],
            ],
          ),
        ),
      );
    }

    final distance = _currentDistance?.distanceMeters ?? 0;
    final isTooFar = distance > _tooFarThreshold;
    final accuracy = _currentDistance?.accuracy ?? 0;
    final accuracyColor = accuracy < 20 ? Colors.green : (accuracy < 50 ? Colors.orange : Colors.red);

    return Column(
      children: [
        Expanded(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 40),
                    // Header with info button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(width: 48),
                        Expanded(
                          child: Text(
                            l.distanceTitle,
                            textAlign: TextAlign.center,
                            style: Theme.of(
                              context,
                            ).textTheme.headlineSmall?.copyWith(color: Colors.white70, letterSpacing: 2),
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.info_outline, color: Colors.white.withValues(alpha: 0.6)),
                          onPressed: () {
                            Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AboutScreen()));
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Finnlandsfjellet, Tromsø',
                      style: TextStyle(color: Colors.white.withValues(alpha: 0.4), fontSize: 14),
                    ),
                    // Middle block: arrow and message keep their size, only the big
                    // number shrinks when space runs out (short screens, banner ad,
                    // number grows near Kenny).
                    Expanded(
                      child: LayoutBuilder(
                        builder: (context, box) {
                          // The ring wraps the number; message + badge need ~130 px.
                          final ringDiameter = math.min(box.maxWidth - 8, box.maxHeight - 130).clamp(0.0, 340.0);
                          final showRing =
                              !isTooFar && distance >= 5 && _currentDistance != null && ringDiameter >= 170;
                          final number = FittedBox(
                            fit: BoxFit.scaleDown,
                            child: isTooFar
                                ? _buildTooFarMessage()
                                : AnimatedDistanceDisplayFancy(distanceMeters: distance, unitSystem: _unitSystem),
                          );
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Main distance display (inside the compass ring when
                              // there is room) or the "too far" message.
                              if (showRing)
                                CompassRing(
                                  bearingToKenny: _currentDistance!.bearingToKenny,
                                  diameter: ringDiameter,
                                  headings: _headings,
                                  flat: _flat,
                                  turning: _turning,
                                  child: number,
                                )
                              else
                                Flexible(child: number),
                              const SizedBox(height: 16),
                              // Direction indicator with random message
                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 300),
                                child: Text(
                                  _currentMessage,
                                  key: ValueKey(_currentMessage),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(color: Colors.white54, fontSize: 18),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              const SizedBox(height: 8),
                              HotColdBadge(trend: _trend),
                              const SizedBox(height: 8),
                            ],
                          );
                        },
                      ),
                    ),
                    // Ad banner (only shown after 30 seconds and not on first open)
                    if (_showAd && _bannerAd != null && !_celebrating)
                      Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        height: _bannerAd!.size.height.toDouble(),
                        child: AdWidget(ad: _bannerAd!),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
        // Controls: full screen width (outside the page padding and the
        // 500px column) in three equal slots, so each icon sits right above
        // its tab in the bar below. Faded so they don't compete with the
        // distance.
        _controls(l, distance, accuracy, accuracyColor),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _controls(AppLocalizations l, double distance, double accuracy, Color accuracyColor) {
    return Opacity(
      opacity: 0.6,
      child: Row(
        children: [
          // Unit toggle
          Expanded(
            child: Column(
              children: [
                IconButton(
                  onPressed: _toggleUnits,
                  iconSize: 48,
                  icon: Icon(
                    _unitSystem == UnitSystem.metric ? Icons.straighten : Icons.square_foot,
                    color: Colors.white70,
                  ),
                ),
                Text(
                  _unitSystem == UnitSystem.metric ? l.unitMetric : l.unitImperial,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 14, color: Colors.white54),
                ),
              ],
            ),
          ),
          // Proximity beeper
          Expanded(
            child: ProximityBeeperToggle(
              audioService: _audioService,
              distanceMeters: distance,
              initialEnabled: _soundEnabled,
              onToggled: _onSoundToggled,
            ),
          ),
          // Accuracy indicator (tappable)
          Expanded(
            child: GestureDetector(
              onTap: _showAccuracyInfo,
              child: Column(
                children: [
                  // Same 64px box as the IconButtons beside it, so the labels line up.
                  Container(
                    width: 48,
                    height: 48,
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: accuracyColor, width: 2),
                    ),
                    child: Center(
                      child: Text(
                        accuracy.toStringAsFixed(0),
                        style: TextStyle(color: accuracyColor, fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  Text(
                    l.accuracyLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 14, color: accuracyColor.withValues(alpha: 0.8)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTooFarMessage() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.travel_explore, size: 90, color: Colors.orange.withValues(alpha: 0.7)),
        const SizedBox(height: 16),
        Text(
          l.tooFarTitle,
          style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const SizedBox(height: 8),
        Text(l.tooFarSubtitle, style: TextStyle(fontSize: 20, color: Colors.white.withValues(alpha: 0.6))),
      ],
    );
  }
}
