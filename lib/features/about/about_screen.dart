import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import '../../l10n/gen/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../services/ads_service.dart';
import '../../config/constants.dart';
import '../../services/share_service.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  bool _locationRevealed = false;

  AppLocalizations get l => AppLocalizations.of(context);

  /// Returns true if the URL was opened.
  Future<bool> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    try {
      if (await canLaunchUrl(uri)) {
        return await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } catch (_) {}
    return false;
  }

  void _showRevealConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1a1a2e),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(Icons.warning_amber, color: Colors.orange),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                l.revealTitle,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
        content: Text(
          l.revealBody,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.8),
            fontSize: 14,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              l.keepHidden,
              style: TextStyle(color: Colors.white.withValues(alpha: 0.6)),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              setState(() => _locationRevealed = true);
            },
            child: Text(l.reveal, style: const TextStyle(color: Colors.orange)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1a1a2e),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0f0f1a),
        title: Text(l.aboutTitle),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Kenny Header
            Center(
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.orange,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.orange.withValues(alpha: 0.4),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: const Center(
                  child: Text(
                    'K',
                    style: TextStyle(
                      fontSize: 64,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Center(
              child: Text(
                l.statueTitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            Center(
              child: Text(
                l.statueSubtitle,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white.withValues(alpha: 0.6),
                ),
              ),
            ),
            const SizedBox(height: 32),

            // The Story
            _buildSection(
              l.mysteryTitle,
              l.mysteryBody,
            ),
            const SizedBox(height: 24),

            // The Artist
            _buildSection(l.artistTitle, ''),
            const SizedBox(height: 8),
            Text(
              l.artistBody,
              style: TextStyle(
                fontSize: 15,
                height: 1.6,
                color: Colors.white.withValues(alpha: 0.85),
              ),
            ),
            const SizedBox(height: 24),

            // The Creation
            _buildSection(l.creationTitle, ''),
            const SizedBox(height: 8),
            Text(
              l.creationBody,
              style: TextStyle(
                fontSize: 15,
                height: 1.6,
                color: Colors.white.withValues(alpha: 0.85),
              ),
            ),
            const SizedBox(height: 24),

            // The Location (Hidden by default)
            _buildSection(l.locationTitle, ''),
            const SizedBox(height: 12),
            if (!_locationRevealed)
              _buildHiddenLocation()
            else
              _buildRevealedLocation(),
            const SizedBox(height: 24),

            // Official Response
            _buildSection(
              l.officialTitle,
              l.officialBody,
            ),
            const SizedBox(height: 24),

            // Why Kenny?
            _buildSection(
              l.whyTitle,
              l.whyBody,
            ),
            const SizedBox(height: 32),

            // News Sources
            _buildSection(l.newsTitle, ''),
            const SizedBox(height: 12),
            _buildNewsLink(
              'Dagbladet',
              'Dukket opp - ler fortsatt',
              'https://www.dagbladet.no/nyheter/dukket-opp-ler-fortsatt/83374210',
            ),
            _buildNewsLink(
              'Dagbladet',
              'Fjellsjokk: Kunstneren står fram',
              'https://www.dagbladet.no/nyheter/fjellsjokk-star-fram/83378163',
            ),
            _buildNewsLink(
              'Nordlys',
              'Mysteriet er løst: Jeg tror Kenny kommer til å elske Tromsø',
              'https://www.nordlys.no/mysteriet-er-lost-jeg-tror-kenny-kommer-til-a-elske-tromso/s/5-34-2194006',
            ),
            _buildNewsLink(
              'Nordlys',
              'Hvem har gjort dette? – Jeg lo hele veien ned',
              'https://www.nordlys.no/hvem-har-gjort-dette-jeg-lo-hele-veien-ned/s/5-34-2193691',
            ),
            _buildNewsLink(
              'iTromsø',
              'Sjekk hvem som dukket opp på en fjelltopp på Kvaløya',
              'https://www.itromso.no/nyheter/i/0V1KjG/sjekk-hvem-som-dukket-opp-paa-en-fjelltopp-paa-kvaloeya',
            ),
            _buildNewsLink(
              'iTromsø',
              'Har skapt kontrovers: Nå svarer kunstneren på kritikken',
              'https://www.itromso.no/nyheter/i/QMVxpW/fjellskulptur-i-plast-skaper-kontrovers-visuell-forurensning',
            ),
            _buildNewsLink(
              'Reddit',
              'South Park Kenny statue discussion',
              'https://www.reddit.com/r/southpark/comments/1m8w1cq/this_thing_was_randomly_placed_in_a_mountain_in/',
            ),
            const SizedBox(height: 24),

            // Tag Kenny Online
            _buildSection(l.tagTitle, ''),
            const SizedBox(height: 12),
            Center(
              child: GestureDetector(
                onTap: () async {
                  await ShareService.copyHashtags();
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(l.hashtagsCopied),
                        backgroundColor: Colors.green,
                        behavior: SnackBarBehavior.floating,
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  }
                },
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.purple.withValues(alpha: 0.3),
                        Colors.pink.withValues(alpha: 0.3),
                        Colors.orange.withValues(alpha: 0.3),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Colors.pink.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Text(
                    ShareService.hashtags.join(' '),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      height: 1.4,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                l.tapToCopyHashtags,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white.withValues(alpha: 0.5),
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Visit Kenny
            _buildSection(
              l.visitTitle,
              l.visitBody,
            ),
            const SizedBox(height: 32),

            // Credits
            _buildSection(l.creditsTitle, ''),
            const SizedBox(height: 12),
            LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 400;
                final credits = [
                  _buildCreditLink(
                    icon: Icons.brush,
                    label: l.creditAppStatue,
                    name: 'Erwin Ried',
                    url: 'https://ried.cl',
                  ),
                  _buildCreditLink(
                    icon: Icons.view_in_ar,
                    label: l.credit3dModel,
                    name: 'JHN_K on Cults3D',
                    url: 'https://cults3d.com/en/3d-model/art/kenny-mccormick-south-park',
                  ),
                  _buildCreditLink(
                    icon: Icons.print,
                    label: l.creditPrintedOn,
                    name: 'BambuLab H2D by @eried',
                    url: 'https://makerworld.com/en/@eried',
                  ),
                  _buildCreditLink(
                    icon: Icons.volume_up,
                    label: l.creditSounds,
                    name: 'MyInstants.com',
                    url: 'https://www.myinstants.com/en/search/?name=kenny',
                  ),
                ];
                if (isWide) {
                  return Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: credits.map((c) => SizedBox(
                      width: (constraints.maxWidth - 8) / 2,
                      child: c,
                    )).toList(),
                  );
                }
                return Column(
                  children: credits.map((c) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: c,
                  )).toList(),
                );
              },
            ),
            const SizedBox(height: 32),

            // Disclaimer
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.red.withValues(alpha: 0.2),
                ),
              ),
              child: Column(
                children: [
                  Text(
                    l.disclaimerTitle,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.red.withValues(alpha: 0.8),
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l.disclaimerBody,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.white.withValues(alpha: 0.5),
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            // Privacy: policy link always visible (Apple 5.1.1 + Play);
            // ad-consent button for users where Google requires it (EEA/UK/CH).
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                children: [
                  TextButton.icon(
                    onPressed: () => _launchUrl(AppConfig.privacyPolicyUrl),
                    icon: const Icon(Icons.policy_outlined, size: 18),
                    label: Text(l.privacyPolicy),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white.withValues(alpha: 0.6),
                    ),
                  ),
                  FutureBuilder<bool>(
                    future: adsService.isPrivacyOptionsRequired(),
                    builder: (context, snapshot) {
                      if (snapshot.data != true) return const SizedBox.shrink();
                      return TextButton.icon(
                        onPressed: adsService.showPrivacyOptions,
                        icon: const Icon(Icons.privacy_tip_outlined, size: 18),
                        label: Text(l.privacySettings),
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.white.withValues(alpha: 0.6),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
        ),
        ),
      ),
    );
  }

  Widget _buildHiddenLocation() {
    return Center(
      child: GestureDetector(
        onTap: _showRevealConfirmation,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.orange.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.orange),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.lock_open, color: Colors.orange, size: 20),
              const SizedBox(width: 10),
              Text(
                l.revealLocation,
                style: const TextStyle(
                  color: Colors.orange,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openInMaps() async {
    const lat = 69.705561, lon = 18.832721;
    // Native map app first: Apple Maps on iOS, geo: intent on Android.
    final nativeUrl = defaultTargetPlatform == TargetPlatform.iOS
        ? 'https://maps.apple.com/?ll=$lat,$lon&q=Kenny'
        : 'geo:$lat,$lon?q=$lat,$lon(Kenny)';
    const webUrl = 'https://www.google.com/maps/search/?api=1&query=$lat,$lon';

    if (!await _launchUrl(nativeUrl)) {
      await _launchUrl(webUrl);
    }
  }

  Widget _buildRevealedLocation() {
    return GestureDetector(
      onTap: _openInMaps,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.green.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.green.withValues(alpha: 0.3),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.location_on, color: Colors.green.withValues(alpha: 0.8)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l.kennysLocation,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ),
                Icon(
                  Icons.open_in_new,
                  color: Colors.green.withValues(alpha: 0.6),
                  size: 18,
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildLocationRow(l.latitude, '69.705561°N'),
            _buildLocationRow(l.longitude, '18.832721°E'),
            _buildLocationRow(l.altitude, l.altitudeValue('488.8')),
            const SizedBox(height: 12),
            Text(
              l.tapToOpenMaps,
              style: TextStyle(
                fontSize: 12,
                color: Colors.green.withValues(alpha: 0.7),
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13,
                color: Colors.white.withValues(alpha: 0.5),
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.white,
              fontFamily: 'monospace',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.orange,
          ),
        ),
        if (content.isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(
            content,
            style: TextStyle(
              fontSize: 15,
              height: 1.6,
              color: Colors.white.withValues(alpha: 0.85),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildNewsLink(String source, String title, String url) {
    return InkWell(
      onTap: () => _launchUrl(url),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            const Icon(Icons.article, color: Colors.orange, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    source,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withValues(alpha: 0.5),
                    ),
                  ),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.open_in_new,
              color: Colors.white.withValues(alpha: 0.5),
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCreditLink({
    required IconData icon,
    required String label,
    required String name,
    required String url,
  }) {
    return InkWell(
      onTap: () => _launchUrl(url),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.orange, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withValues(alpha: 0.5),
                    ),
                  ),
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.orange,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.open_in_new,
              color: Colors.white.withValues(alpha: 0.5),
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}
