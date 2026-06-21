import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/constants/dummy_data.dart';
import 'package:mitti_khata/features/lands/lands_provider.dart';
import 'package:mitti_khata/core/models/models.dart';
import 'package:mitti_khata/features/lands/passport_provider.dart';
import 'package:mitti_khata/features/timeline/timeline_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:mitti_khata/core/routing/route_names.dart';
import 'package:mitti_khata/features/ai_advisor/ai_provider.dart';

class PassportDetailScreen extends ConsumerStatefulWidget {
  const PassportDetailScreen({super.key});

  @override
  ConsumerState<PassportDetailScreen> createState() => _PassportDetailScreenState();
}

class _PassportDetailScreenState extends ConsumerState<PassportDetailScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _docSearchController = TextEditingController();

  // Keys for scrolling to specific sections
  final GlobalKey _healthRingKey = GlobalKey();
  final GlobalKey _componentsKey = GlobalKey();
  final GlobalKey _soilProfileKey = GlobalKey();
  final GlobalKey _satelliteKey = GlobalKey();
  final GlobalKey _passportKey = GlobalKey();
  final GlobalKey _benefitsKey = GlobalKey();
  final GlobalKey _insightsKey = GlobalKey();
  final GlobalKey _docsKey = GlobalKey();
  final GlobalKey _timelineKey = GlobalKey();

  // UI Interactive States
  bool _isHealthRingExpanded = false;
  bool _isPassportExpanded = true;
  double _satelliteHistoryYear = 2026;
  String _selectedDocCategory = 'All';

  // Timeline Filters
  String _selectedTimelineYear = 'All';
  String _selectedTimelineSeason = 'All';

  // Component Card Expanded State (Tapping toggles info/recommendation)
  int? _expandedComponentIndex;

  @override
  void initState() {
    super.initState();
    _docSearchController.addListener(() {
      ref.read(documentSearchQueryProvider.notifier).state = _docSearchController.text;
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _docSearchController.dispose();
    super.dispose();
  }

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final land = ref.watch(selectedLandProvider);
    if (land == null) {
      return Scaffold(
        backgroundColor: MKColors.background,
        appBar: AppBar(backgroundColor: MKColors.background, elevation: 0),
        body: const Center(
          child: Text(
            'No land selected (कोई भूमि चयनित नहीं है)',
            style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 16),
          ),
        ),
      );
    }

    final activeOverlay = ref.watch(mapOverlayTypeProvider);

    return Scaffold(
      backgroundColor: MKColors.background,
      appBar: AppBar(
        backgroundColor: MKColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: MKColors.onSurface),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'ENVIRONMENTAL PASSPORT',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 10,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.5,
                color: MKColors.primary.withValues(alpha: 0.8),
              ),
            ),
            Text(
              'Khasra ${land.surveyNumber}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: 'Hanken Grotesk',
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: MKColors.onSurface,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined, color: MKColors.onSurface),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Sharing passport verification link...')),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          controller: _scrollController,
          padding: const EdgeInsets.only(left: 20, right: 20, top: 8, bottom: 120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── STEP 2: DIGITAL LAND PASSPORT CARD (Premium identity passport view) ──
              _buildDigitalPassport(land),
              const SizedBox(height: 24),

              // ── HERO SECTION ──
              _buildHeroSection(land),
              const SizedBox(height: 24),

              // ── QUICK ACTIONS NAV ──
              _buildQuickActions(),
              const SizedBox(height: 24),

              // ── STEP 3: PRAKRITI ENVIRONMENTAL SCORE ──
              _buildLandHealthRing(land),
              const SizedBox(height: 24),

              // ── STEP 4: SOIL HEALTH PROFILE ──
              _buildSoilHealthProfile(land),
              const SizedBox(height: 24),

              // ── ENVIRONMENTAL COMPONENT DETAILS ──
              _buildEnvironmentalComponents(land),
              const SizedBox(height: 24),

              // ── STEP 6: SATELLITE & MAP PREVIEW ──
              _buildSatelliteExperience(land, activeOverlay),
              const SizedBox(height: 24),

              // ── STEP 7: GOVERNMENT BENEFITS ──
              _buildGovernmentBenefitsSection(land),
              const SizedBox(height: 24),

              // ── STEP 9: AI INSIGHTS PLACEHOLDER ──
              _buildAiInsights(),
              const SizedBox(height: 24),

              // ── STEP 8: DOCUMENT VAULT ──
              _buildDocumentsSection(land),
              const SizedBox(height: 24),

              // ── STEP 5: LAND HISTORY TIMELINE WITH SEASON/YEAR FILTERS ──
              _buildLandHistoryTimeline(land),
            ],
          ),
        ),
      ),
    );
  }

  // ── HERO SECTION ──
  Widget _buildHeroSection(LandHolding land) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(color: MKColors.borderGray),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Satellite Mock Header
            Stack(
              children: [
                Container(
                  height: 180,
                  width: double.infinity,
                  color: const Color(0xFFDFEADF),
                  child: CustomPaint(
                    painter: _HeroSatellitePainter(),
                  ),
                ),
                // Gradient Overlay
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withValues(alpha: 0.6),
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.7),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                ),
                // Corner Badges & Overlays
                Positioned(
                  top: 16,
                  left: 16,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.circle, size: 8, color: Colors.greenAccent),
                        const SizedBox(width: 6),
                        Text(
                          'LIVE FEED',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: Colors.white.withValues(alpha: 0.9),
                            letterSpacing: 1.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 16,
                  right: 16,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: MKColors.primary,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          land.isVerified ? Icons.verified_rounded : Icons.pending_actions_rounded,
                          size: 14,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          land.isVerified ? 'VERIFIED' : 'PENDING',
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Owner & Village Details overlay on bottom of image
                Positioned(
                  bottom: 12,
                  left: 20,
                  right: 20,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              land.ownerName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontFamily: 'Hanken Grotesk',
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              '${land.village}, ${land.district}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 12,
                                color: Colors.white.withValues(alpha: 0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
                        ),
                        child: Text(
                          '${land.areaHectares} Ha',
                          style: const TextStyle(
                            fontFamily: 'Hanken Grotesk',
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            // Info Row Bottom
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'PRAKRITI IDENTITY',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: MKColors.outline,
                              letterSpacing: 1.0,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'MP-LND-${land.id}',
                            style: const TextStyle(
                              fontFamily: 'Hanken Grotesk',
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: MKColors.onSurface,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text(
                            'LAST AUDITED',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: MKColors.outline,
                              letterSpacing: 1.0,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'June 18, 2026',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: MKColors.primary.withValues(alpha: 0.9),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Divider(color: MKColors.borderGray, height: 1),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.shield_outlined, size: 16, color: MKColors.success),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Secured via Government Environmental Identity Protocol (v2.0)',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 11,
                            color: MKColors.onSurface.withValues(alpha: 0.7),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.05, end: 0, curve: Curves.easeOutCubic);
  }

  // ── QUICK ACTIONS ──
  Widget _buildQuickActions() {
    final List<Map<String, dynamic>> actions = [
      {'label': 'Passport ID', 'icon': Icons.badge_outlined, 'key': _passportKey, 'color': MKColors.emeraldGreen},
      {'label': 'Health Ring', 'icon': Icons.donut_large_rounded, 'key': _healthRingKey, 'color': MKColors.primary},
      {'label': 'Soil Profile', 'icon': Icons.science_outlined, 'key': _soilProfileKey, 'color': MKColors.primary},
      {'label': 'Satellite', 'icon': Icons.satellite_alt_rounded, 'key': _satelliteKey, 'color': MKColors.tertiary},
      {'label': 'Gov Benefits', 'icon': Icons.gavel_rounded, 'key': _benefitsKey, 'color': Colors.amber[800]!},
      {'label': 'AI Insights', 'icon': Icons.psychology_outlined, 'key': _insightsKey, 'color': Colors.indigo},
      {'label': 'Vault Docs', 'icon': Icons.folder_open_rounded, 'key': _docsKey, 'color': Colors.blueGrey},
      {'label': 'Timeline', 'icon': Icons.history_rounded, 'key': _timelineKey, 'color': MKColors.secondary},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Jump Navigation',
          style: TextStyle(
            fontFamily: 'Hanken Grotesk',
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: MKColors.outline,
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 84,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: actions.length,
            itemBuilder: (context, idx) {
              final act = actions[idx];
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: GestureDetector(
                  onTap: () => _scrollToSection(act['key']),
                  child: Container(
                    width: 96,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: MKColors.borderGray),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(act['icon'], color: act['color'], size: 22),
                        const SizedBox(height: 6),
                        Text(
                          act['label'],
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: MKColors.onSurface,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ── LAND HEALTH RING ──
  Widget _buildLandHealthRing(LandHolding land) {
    final double ratingNormalized = land.prakritiScore / 100.0;
    final Color scoreColor = MKColors.scoreColor(land.prakritiScore);

    return Container(
      key: _healthRingKey,
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: MKColors.borderGray),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Prakriti Health Score',
                    style: TextStyle(
                      fontFamily: 'Hanken Grotesk',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: MKColors.onSurface,
                    ),
                  ),
                  Text(
                    'Realtime ecological wellness indicator',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 12,
                      color: MKColors.outline,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: scoreColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text(
                  land.prakritiScore > 75 ? 'Grade A+' : 'Grade B',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: scoreColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          GestureDetector(
            onTap: () {
              setState(() {
                _isHealthRingExpanded = !_isHealthRingExpanded;
              });
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 140,
                      height: 140,
                      child: CircularProgressIndicator(
                        value: ratingNormalized,
                        strokeWidth: 14,
                        color: scoreColor,
                        backgroundColor: MKColors.borderGray,
                        strokeCap: StrokeCap.round,
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${land.prakritiScore}',
                          style: const TextStyle(
                            fontFamily: 'Hanken Grotesk',
                            fontSize: 38,
                            fontWeight: FontWeight.bold,
                            color: MKColors.onSurface,
                          ),
                        ),
                        const Text(
                          'PRAKRITI',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                            color: MKColors.outline,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildTrendRow('Weekly Trend', '+1.2%', Icons.trending_up_rounded, MKColors.emeraldGreen),
                      const SizedBox(height: 8),
                      _buildTrendRow('Monthly Trend', '+3.8%', Icons.trending_up_rounded, MKColors.emeraldGreen),
                      const SizedBox(height: 8),
                      _buildTrendRow('Soil Quality', 'Optimized', Icons.eco_outlined, MKColors.primary),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Text(
                            _isHealthRingExpanded ? 'Tap to hide analytics' : 'Tap to expand analytics',
                            style: const TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: MKColors.primary,
                            ),
                          ),
                          Icon(
                            _isHealthRingExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                            size: 16,
                            color: MKColors.primary,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Column(
              children: [
                const SizedBox(height: 20),
                const Divider(color: MKColors.borderGray),
                const SizedBox(height: 12),
                const Text(
                  'Detailed Soil & Hydration Breakdown',
                  style: TextStyle(
                    fontFamily: 'Hanken Grotesk',
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: MKColors.onSurface,
                  ),
                ),
                const SizedBox(height: 12),
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 3,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.1,
                  children: [
                    _buildMiniIndicator('Organic Carbon', '${land.organicCarbon}%', Icons.layers_outlined),
                    _buildMiniIndicator('pH Balance', '${land.pHLevel}', Icons.science_outlined),
                    _buildMiniIndicator('Hydration', '${land.waterRetentionIndex}%', Icons.water_drop_outlined),
                    _buildMiniIndicator('Nitrogen', '${land.nitrogenLevel} kg/h', Icons.waves_outlined),
                    _buildMiniIndicator('Phosphorus', '${land.phosphorusLevel} kg/h', Icons.bubble_chart_outlined),
                    _buildMiniIndicator('Potassium', '${land.potassiumLevel} kg/h', Icons.grain_outlined),
                  ],
                ),
              ],
            ),
            crossFadeState: _isHealthRingExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 300),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendRow(String title, String val, IconData icon, Color col) {
    return Row(
      children: [
        Icon(icon, size: 14, color: col),
        const SizedBox(width: 4),
        Text(
          '$title: ',
          style: const TextStyle(fontFamily: 'Inter', fontSize: 12, color: MKColors.outline),
        ),
        Text(
          val,
          style: TextStyle(fontFamily: 'Inter', fontSize: 12, fontWeight: FontWeight.bold, color: col),
        ),
      ],
    );
  }

  Widget _buildMiniIndicator(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: MKColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: MKColors.borderGray),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 16, color: MKColors.primary),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(fontFamily: 'Inter', fontSize: 9, color: MKColors.outline),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 11, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  // ── STEP 4: SOIL HEALTH PROFILE ──
  Widget _buildSoilHealthProfile(LandHolding land) {
    final fertilityRating = land.organicCarbon > 0.8 ? "High Fertility (उच्च उपजाऊ)" : "Medium Fertility (मध्यम उपजाऊ)";
    final fertilityColor = land.organicCarbon > 0.8 ? MKColors.emeraldGreen : MKColors.secondary;

    final metrics = [
      {
        'label': 'Soil Type / मिट्टी का प्रकार',
        'value': land.soilType,
        'desc': 'Determined by geographical texture.',
        'icon': Icons.terrain_rounded,
        'status': 'Optimal',
        'color': MKColors.primary
      },
      {
        'label': 'Organic Carbon / जैविक कार्बन',
        'value': '${land.organicCarbon}%',
        'desc': 'Measures organic richness. Healthy: >0.75%.',
        'icon': Icons.eco_rounded,
        'status': land.organicCarbon > 0.75 ? 'Healthy' : 'Moderate',
        'color': land.organicCarbon > 0.75 ? MKColors.emeraldGreen : MKColors.secondary
      },
      {
        'label': 'Nitrogen (N) / नाइट्रोजन',
        'value': '${land.nitrogenLevel} kg/ha',
        'desc': 'Helps leaves grow green and strong.',
        'icon': Icons.grain_rounded,
        'status': land.nitrogenLevel > 180 ? 'Healthy' : 'Needs Composting',
        'color': land.nitrogenLevel > 180 ? MKColors.emeraldGreen : MKColors.secondary
      },
      {
        'label': 'Phosphorus (P) / फास्फोरस',
        'value': '${land.phosphorusLevel} kg/ha',
        'desc': 'Promotes deep root development.',
        'icon': Icons.science_rounded,
        'status': land.phosphorusLevel > 22 ? 'Optimal' : 'Sufficient',
        'color': MKColors.emeraldGreen
      },
      {
        'label': 'Potassium (K) / पोटेशियम',
        'value': '${land.potassiumLevel} kg/ha',
        'desc': 'Increases disease immunity.',
        'icon': Icons.bolt_rounded,
        'status': 'Optimal',
        'color': MKColors.emeraldGreen
      },
      {
        'label': 'Moisture Index / मिट्टी की नमी',
        'value': '${land.waterRetentionIndex}%',
        'desc': 'Water holding capacity of soil.',
        'icon': Icons.water_drop_rounded,
        'status': land.waterRetentionIndex > 60 ? 'Optimal' : 'Stable',
        'color': MKColors.tertiary
      },
      {
        'label': 'pH Level / पीएच स्तर',
        'value': '${land.pHLevel}',
        'desc': 'Neutral pH (6.5-7.5) is best for absorption.',
        'icon': Icons.opacity_rounded,
        'status': (land.pHLevel >= 6.5 && land.pHLevel <= 7.5) ? 'Neutral' : 'Stable',
        'color': (land.pHLevel >= 6.5 && land.pHLevel <= 7.5) ? MKColors.emeraldGreen : MKColors.secondary
      },
    ];

    return Container(
      key: _soilProfileKey,
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: MKColors.borderGray),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Soil Health Profile',
                    style: TextStyle(
                      fontFamily: 'Hanken Grotesk',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: MKColors.onSurface,
                    ),
                  ),
                  Text(
                    'Soil parameters and fertility rating',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 12,
                      color: MKColors.outline,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: fertilityColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text(
                  fertilityRating,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: fertilityColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: metrics.length,
            itemBuilder: (context, idx) {
              final m = metrics[idx];
              final mColor = m['color'] as Color;
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: MKColors.background,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: MKColors.borderGray),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: mColor.withValues(alpha: 0.08),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(m['icon'] as IconData, color: mColor, size: 20),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  m['label'] as String,
                                  style: const TextStyle(
                                    fontFamily: 'Hanken Grotesk',
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: MKColors.onSurface,
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: mColor.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(100),
                                ),
                                child: Text(
                                  m['status'] as String,
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                    color: mColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            m['value'] as String,
                            style: const TextStyle(
                              fontFamily: 'Hanken Grotesk',
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: MKColors.onSurface,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            m['desc'] as String,
                            style: const TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 10,
                              color: MKColors.outline,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // ── ENVIRONMENTAL COMPONENTS ──
  Widget _buildEnvironmentalComponents(LandHolding land) {
    final List<Map<String, dynamic>> components = [
      {
        'title': 'Soil Quality',
        'hindi': 'मिट्टी गुणवत्ता',
        'icon': Icons.eco_rounded,
        'color': MKColors.primary,
        'value': '${land.organicCarbon}% Organic Carbon',
        'status': land.prakritiScore > 75 ? 'Optimal' : 'Adequate',
        'trend': '+0.2% monthly increase',
        'recommendation': 'Add organic mulch and utilize legume rotation cycles to sustain current carbon parameters.',
      },
      {
        'title': 'Water Retention',
        'hindi': 'जल संचय क्षमता',
        'icon': Icons.water_drop_rounded,
        'color': MKColors.tertiary,
        'value': '${land.waterRetentionIndex}% Retention',
        'status': land.waterRetentionIndex > 60 ? 'Optimal' : 'Stable',
        'trend': 'Stable water levels',
        'recommendation': 'Practice localized drip irrigation in early morning to reduce evapotranspiration losses.',
      },
      {
        'title': 'Tree Canopy',
        'hindi': 'वृक्ष आवरण',
        'icon': Icons.park_rounded,
        'color': MKColors.secondary,
        'value': '${land.treeCoverPercentage}% Cover',
        'status': land.treeCoverPercentage > 15 ? 'Good' : 'Moderate',
        'trend': '+12 trees planted',
        'recommendation': 'Integrate agroforestry boundaries with native Neem or Teak saplings for windbreak shield.',
      },
      {
        'title': 'Primary Crops',
        'hindi': 'फसल स्वास्थ्य',
        'icon': Icons.grass_rounded,
        'color': MKColors.emeraldGreen,
        'value': land.primaryCrop,
        'status': 'Healthy Cycle',
        'trend': 'Verified rotation',
        'recommendation': 'Ensure soil moisture levels match requirements before scheduling next seed sowing window.',
      },
      {
        'title': 'Carbon Credits',
        'hindi': 'कार्बन क्रेडिट',
        'icon': Icons.co2_rounded,
        'color': Colors.blueGrey,
        'value': '${land.estimatedCarbonCredits} Credits',
        'status': 'Registered',
        'trend': 'Accruing credits',
        'recommendation': 'Complete soil audit documentation before Q3 to claim accumulated organic carbon incentives.',
      },
      {
        'title': 'Biodiversity',
        'hindi': 'जैव विविधता',
        'icon': Icons.flutter_dash_rounded,
        'color': Colors.pinkAccent,
        'value': 'High Flora/Fauna Index',
        'status': 'Rich',
        'trend': 'Improving habitat',
        'recommendation': 'Maintain insectary zones and avoid chemical pesticides to cultivate wild pollinator nesting.',
      },
    ];

    return Column(
      key: _componentsKey,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Environmental Indicators',
                  style: TextStyle(
                    fontFamily: 'Hanken Grotesk',
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: MKColors.onSurface,
                  ),
                ),
                Text(
                  'Tap any card to show detailed farm recommendation',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12,
                    color: MKColors.outline,
                  ),
                ),
              ],
            ),
            Icon(Icons.touch_app_outlined, size: 18, color: MKColors.primary.withValues(alpha: 0.8)),
          ],
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: components.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.95,
          ),
          itemBuilder: (context, idx) {
            final comp = components[idx];
            final bool isExpanded = _expandedComponentIndex == idx;

            return GestureDetector(
              onTap: () {
                setState(() {
                  _expandedComponentIndex = isExpanded ? null : idx;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isExpanded ? comp['color'].withValues(alpha: 0.08) : Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: isExpanded ? comp['color'] : MKColors.borderGray,
                    width: isExpanded ? 1.5 : 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: isExpanded ? 0.04 : 0.01),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: SingleChildScrollView(
                  physics: const NeverScrollableScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(comp['icon'], color: comp['color'], size: 24),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: comp['color'].withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              comp['status'],
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                                color: comp['color'],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      if (!isExpanded) ...[
                        Text(
                          comp['title'],
                          style: const TextStyle(
                            fontFamily: 'Hanken Grotesk',
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: MKColors.onSurface,
                          ),
                        ),
                        Text(
                          comp['hindi'],
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 10,
                            color: MKColors.outline,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          comp['value'],
                          style: const TextStyle(
                            fontFamily: 'Hanken Grotesk',
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          comp['trend'],
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 10,
                            color: Colors.green[700],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ] else ...[
                        const Text(
                          'RECOMMENDED ACTION',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            color: MKColors.outline,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          comp['recommendation'],
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 11,
                            color: MKColors.onSurface.withValues(alpha: 0.8),
                            height: 1.4,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  // ── SATELLITE EXPERIENCE ──
  Widget _buildSatelliteExperience(LandHolding land, MapOverlayType activeOverlay) {
    return Container(
      key: _satelliteKey,
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: MKColors.borderGray),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Interactive Satellite Experience',
            style: TextStyle(
              fontFamily: 'Hanken Grotesk',
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: MKColors.onSurface,
            ),
          ),
          const Text(
            'Select index layers and scroll timeline to view ecological history',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 12,
              color: MKColors.outline,
            ),
          ),
          const SizedBox(height: 16),

          // Layer Toggle Buttons
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: MapOverlayType.values.map((type) {
              final isSelected = activeOverlay == type;
              return ChoiceChip(
                label: Text(
                  _getMapLayerName(type),
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.white : MKColors.onSurface,
                  ),
                ),
                selected: isSelected,
                selectedColor: MKColors.primary,
                backgroundColor: MKColors.background,
                onSelected: (val) {
                  if (val) {
                    ref.read(mapOverlayTypeProvider.notifier).state = type;
                  }
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 16),

          // Map View Container
          Container(
            height: 220,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: MKColors.borderGray),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: CustomPaint(
                      painter: _LandMapPainter(
                        isDark: false,
                        overlayType: activeOverlay,
                        historyProgress: (_satelliteHistoryYear - 2024) / 2.0,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.75),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Year: ${_satelliteHistoryYear.toInt()}',
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: MKColors.borderGray),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.zoom_in, size: 14, color: MKColors.onSurface),
                          SizedBox(width: 4),
                          Text(
                            'Zoom 18x',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: MKColors.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Timeline Slider
          Row(
            children: [
              const Icon(Icons.history_toggle_off_rounded, color: MKColors.outline, size: 20),
              const SizedBox(width: 8),
              const Text(
                'History Slider',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: MKColors.outline,
                ),
              ),
              const Spacer(),
              Text(
                '${_satelliteHistoryYear.toInt()}',
                style: const TextStyle(
                  fontFamily: 'Hanken Grotesk',
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: MKColors.primary,
                ),
              ),
            ],
          ),
          Slider(
            value: _satelliteHistoryYear,
            min: 2024,
            max: 2026,
            divisions: 2,
            activeColor: MKColors.primary,
            inactiveColor: MKColors.borderGray,
            onChanged: (val) {
              setState(() {
                _satelliteHistoryYear = val;
              });
            },
          ),
          const SizedBox(height: 12),
          const Divider(color: MKColors.borderGray),
          const SizedBox(height: 12),
          // Satellite details
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildSatelliteDetailItem('Crop Area', '${(land.areaHectares * 0.85).toStringAsFixed(1)} Ha (${land.primaryCrop})'),
              _buildSatelliteDetailItem('Tree Canopy', '${land.treeCoverPercentage}% Cover'),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildSatelliteDetailItem('Water Sources', '1 Active Pool / Tube-well'),
              _buildSatelliteDetailItem('Observation', 'June 20, 2026 (Sentinel-2)'),
            ],
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Opening full interactive GIS map interface...')),
              );
            },
            icon: const Icon(Icons.map_outlined, color: Colors.white, size: 18),
            label: const Text('Open Full GIS View / नक्शा देखें'),
            style: ElevatedButton.styleFrom(
              backgroundColor: MKColors.primary,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 44),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 0,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSatelliteDetailItem(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: const TextStyle(fontFamily: 'Inter', fontSize: 9, fontWeight: FontWeight.bold, color: MKColors.outline),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 13, fontWeight: FontWeight.bold, color: MKColors.onSurface),
          ),
        ],
      ),
    );
  }

  String _getMapLayerName(MapOverlayType type) {
    switch (type) {
      case MapOverlayType.satellite:
        return 'Satellite';
      case MapOverlayType.vegetationNDVI:
        return 'NDVI';
      case MapOverlayType.soilMoisture:
        return 'Moisture';
      case MapOverlayType.waterBodies:
        return 'Heat Density';
    }
  }

  // ── DIGITAL PASSPORT CARD ──
  Widget _buildDigitalPassport(LandHolding land) {
    return Container(
      key: _passportKey,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: MKColors.secondaryContainer, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Passport header with state insignia / pattern
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: const BoxDecoration(
              color: Color(0xFF1B2C47),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(26),
                topRight: Radius.circular(26),
              ),
            ),
            child: Row(
              children: [
                // Government Emblem Placeholder
                Container(
                  width: 38,
                  height: 38,
                  decoration: const BoxDecoration(
                    color: Colors.white24,
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Icon(Icons.gavel_rounded, color: Colors.amber, size: 20),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'GOVERNMENT OF INDIA',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                          color: Colors.white.withValues(alpha: 0.7),
                        ),
                      ),
                      const Text(
                        'E-Prakriti Passport Card',
                        style: TextStyle(
                          fontFamily: 'Hanken Grotesk',
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white12,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: const Text(
                    'DIGILOCKER SECURED',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Content Block
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildPassportField('FARMER NAME / किसान का नाम', land.ownerName),
                          const SizedBox(height: 12),
                          _buildPassportField('LAND ID / भूमि पहचान आईडी', 'MP-LND-${land.id}'),
                          const SizedBox(height: 12),
                          _buildPassportField('SURVEY / KHASRA / खसरा नंबर', 'Plot ${land.surveyNumber}'),
                          const SizedBox(height: 12),
                          _buildPassportField('LOCATION / स्थान', '${land.village}, ${land.district}, MP'),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    GestureDetector(
                      onTap: () => _showQrVerificationModal(context, land),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: MKColors.borderGray),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            SizedBox(
                              width: 80,
                              height: 80,
                              child: CustomPaint(
                                painter: _QrMockPainter(blocksCount: 10),
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Scan to Verify',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                                color: MKColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Divider(color: MKColors.borderGray),
                const SizedBox(height: 8),

                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isPassportExpanded = !_isPassportExpanded;
                    });
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _isPassportExpanded ? 'Hide Official Metadata' : 'View Official Metadata',
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: MKColors.primary,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        _isPassportExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                        color: MKColors.primary,
                        size: 16,
                      ),
                    ],
                  ),
                ),

                AnimatedCrossFade(
                  firstChild: const SizedBox.shrink(),
                  secondChild: Column(
                    children: [
                      const SizedBox(height: 16),
                      _buildDetailSpecRow('Total Area / कुल क्षेत्रफल', '${land.areaHectares} Ha'),
                      _buildDetailSpecRow('Land Type / भूमि प्रकार', 'Arable / Cropland (कृषि योग्य)'),
                      _buildDetailSpecRow('Irrigation / सिंचाई प्रकार', 'Drip & Tube-well (ड्रिप और नलकूप)'),
                      _buildDetailSpecRow('Current Crop / वर्तमान फसल', land.primaryCrop),
                      _buildDetailSpecRow('Ownership / स्वामित्व', 'Sole Owner (एकमात्र स्वामी)'),
                      _buildDetailSpecRow('Last Inspection / अंतिम निरीक्षण', 'June 18, 2026'),
                      _buildDetailSpecRow('Issuer Authority', 'Dept of Environmental Records, India'),
                      _buildDetailSpecRow('Digital Signature ID', 'DSIG-8273-MK-712'),
                      _buildDetailSpecRow('Soil Category', land.soilType),
                    ],
                  ),
                  crossFadeState: _isPassportExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                  duration: const Duration(milliseconds: 300),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPassportField(String title, String val) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 9,
            fontWeight: FontWeight.bold,
            color: MKColors.outline,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          val,
          style: const TextStyle(
            fontFamily: 'Hanken Grotesk',
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: MKColors.onSurface,
          ),
        ),
      ],
    );
  }

  Widget _buildDetailSpecRow(String left, String right) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            left,
            style: const TextStyle(fontFamily: 'Inter', fontSize: 12, color: MKColors.outline),
          ),
          Text(
            right,
            style: const TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 12, fontWeight: FontWeight.bold, color: MKColors.onSurface),
          ),
        ],
      ),
    );
  }

  void _showQrVerificationModal(BuildContext context, LandHolding land) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 5,
                decoration: BoxDecoration(
                  color: MKColors.borderGray,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Digital Verification Success',
                style: TextStyle(
                  fontFamily: 'Hanken Grotesk',
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: MKColors.onSurface,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Scan this code to verify ecological health certifications offline.',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12,
                  color: MKColors.outline,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Container(
                width: 180,
                height: 180,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: MKColors.borderGray),
                ),
                child: CustomPaint(
                  painter: _QrMockPainter(blocksCount: 14),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Prakriti Passport ID: MP-LND-${land.id}',
                style: const TextStyle(
                  fontFamily: 'Hanken Grotesk',
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: MKColors.onSurface,
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.done, color: Colors.white),
                label: const Text('Close Verification View'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: MKColors.primary,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 54),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ── STEP 7: GOVERNMENT BENEFITS ──
  Widget _buildGovernmentBenefitsSection(LandHolding land) {
    final schemes = [
      {
        'title': 'PM-KISAN Nidhi Benefit / पीएम किसान सम्मान निधि',
        'eligibility': 'Active (पात्र/सक्रिय)',
        'amount': '₹6,000 / Year',
        'status': 'Disbursed (3/3 Tranches paid)',
        'action': 'Aadhaar e-KYC Verified',
        'icon': Icons.account_balance_wallet_rounded,
        'color': MKColors.emeraldGreen
      },
      {
        'title': 'PM-PRANAM Organic Farming Subsidy / पीएम प्रणाम योजना',
        'eligibility': 'Eligible (Grade B+ Soil)',
        'amount': '₹5,000 / Hectare',
        'status': 'Not Applied (आवेदन नहीं किया)',
        'action': 'Tap to Apply Now / अभी आवेदन करें',
        'icon': Icons.eco_outlined,
        'color': Colors.orange[800]!
      },
      {
        'title': 'Sub-Mission on Agroforestry / कृषि वानिकी योजना',
        'eligibility': 'Eligible (Verified Khasra)',
        'amount': 'Free Saplings + ₹50 / Tree survival yearly',
        'status': 'Applied (In Progress)',
        'action': 'Physical audit pending on 24th June',
        'icon': Icons.park_outlined,
        'color': Colors.blue[800]!
      },
    ];

    return Container(
      key: _benefitsKey,
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: MKColors.borderGray),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Government Benefits & Schemes',
            style: TextStyle(
              fontFamily: 'Hanken Grotesk',
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: MKColors.onSurface,
            ),
          ),
          const Text(
            'Financial benefits linked to this land parcel',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 12,
              color: MKColors.outline,
            ),
          ),
          const SizedBox(height: 16),
          Column(
            children: schemes.map((sch) {
              final isApplied = sch['status'] == 'Disbursed (3/3 Tranches paid)' || sch['status'] == 'Applied (In Progress)';
              final isActionClickable = sch['status'] == 'Not Applied (आवेदन नहीं किया)';
              final schColor = sch['color'] as Color;

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: MKColors.background,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: MKColors.borderGray),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(sch['icon'] as IconData, color: schColor, size: 20),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            sch['title'] as String,
                            style: const TextStyle(
                              fontFamily: 'Hanken Grotesk',
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: MKColors.onSurface,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    _buildBenefitRow('Eligibility', sch['eligibility'] as String),
                    _buildBenefitRow('Benefit Amount', sch['amount'] as String),
                    _buildBenefitRow('Status', sch['status'] as String),
                    const SizedBox(height: 8),
                    InkWell(
                      onTap: isActionClickable
                          ? () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Successfully applied for ${sch['title']}')),
                              );
                            }
                          : null,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: isApplied ? schColor.withValues(alpha: 0.1) : schColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            sch['action'] as String,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: isApplied ? schColor : Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildBenefitRow(String left, String right) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            left,
            style: const TextStyle(fontFamily: 'Inter', fontSize: 11, color: MKColors.outline),
          ),
          Text(
            right,
            style: const TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 11, fontWeight: FontWeight.bold, color: MKColors.onSurface),
          ),
        ],
      ),
    );
  }

  // ── AI INSIGHTS ──
  Widget _buildAiInsights() {
    final List<Map<String, dynamic>> insights = [
      {
        'insight': 'Soil Organic Carbon increased by 8.4% compared to previous crop cycle.',
        'reason': 'Consistent adoption of organic compost and integration of crop residue mulch shielding.',
        'impact': 'Accrues an additional +4 estimated carbon credit tokens ready for registration.',
        'action': 'Maintain carbon density levels by utilizing shallow tilling practices.',
        'benefit': 'Sustains earthworm populations and preserves soil biological structure.',
        'icon': Icons.trending_up_rounded,
        'color': MKColors.emeraldGreen,
      },
      {
        'insight': 'Groundwater hydration metrics remain stable with lower water stress indexes.',
        'reason': 'Precision micro-irrigation schedules coupled with winter rain retention schemes.',
        'impact': 'Reduced pumping energy costs by 15% and secured soil hydration parameters.',
        'action': 'Schedule watering blocks based on live moisture indicators.',
        'benefit': 'Mitigates moisture stress events during upcoming summer windows.',
        'icon': Icons.check_circle_rounded,
        'color': MKColors.tertiary,
      },
    ];

    return Column(
      key: _insightsKey,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Proactive AI Insights',
          style: TextStyle(
            fontFamily: 'Hanken Grotesk',
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: MKColors.onSurface,
          ),
        ),
        const Text(
          'Derived via satellite and verified ecological data models',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 12,
            color: MKColors.outline,
          ),
        ),
        const SizedBox(height: 12),
        Column(
          children: insights.map((ins) {
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: MKColors.borderGray),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.01),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(ins['icon'], color: ins['color'], size: 22),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          ins['insight'],
                          style: const TextStyle(
                            fontFamily: 'Hanken Grotesk',
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: MKColors.onSurface,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Divider(color: MKColors.borderGray, height: 1),
                  const SizedBox(height: 12),
                  _buildInsightItem('Reason & Cause', ins['reason']),
                  _buildInsightItem('Impact / Valuation', ins['impact']),
                  _buildInsightItem('Recommended Next Step', ins['action']),
                  _buildInsightItem('Long-term Benefit', ins['benefit']),
                ],
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),
        const Text(
          'Consult environmental advisor on these issues:',
          style: TextStyle(fontFamily: 'Inter', fontSize: 12, fontWeight: FontWeight.bold, color: MKColors.outline),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _buildAiPassportChip(context, ref, 'Explain my soil report'),
            _buildAiPassportChip(context, ref, 'What fertilizer should I use?'),
            _buildAiPassportChip(context, ref, 'Is my land healthy?'),
            _buildAiPassportChip(context, ref, 'Why is my pH high?'),
            _buildAiPassportChip(context, ref, 'Which crop is suitable?'),
            _buildAiPassportChip(context, ref, 'What should I improve?'),
          ],
        ),
      ],
    );
  }

  Widget _buildAiPassportChip(BuildContext context, WidgetRef ref, String query) {
    return ActionChip(
      backgroundColor: MKColors.primary.withValues(alpha: 0.05),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      side: const BorderSide(color: MKColors.borderGray),
      label: Text(
        query,
        style: const TextStyle(fontFamily: 'Inter', fontSize: 11, fontWeight: FontWeight.bold, color: MKColors.primary),
      ),
      onPressed: () {
        ref.read(aiInitialQueryProvider.notifier).state = query;
        context.go(MKRoutes.aiAdvisor);
      },
    );
  }

  Widget _buildInsightItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 9,
              fontWeight: FontWeight.bold,
              color: MKColors.outline,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 12,
              color: MKColors.onSurface.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }

  // ── DOCUMENTS SECTION ──
  Widget _buildDocumentsSection(LandHolding land) {
    final docs = ref.watch(selectedLandDocumentsProvider);
    final categories = ['All', 'Soil Analysis', 'Carbon Credit', 'Verification Audit', 'Water Quality', 'Satellite Survey'];

    return Column(
      key: _docsKey,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Verified Ecological Documents',
          style: TextStyle(
            fontFamily: 'Hanken Grotesk',
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: MKColors.onSurface,
          ),
        ),
        const Text(
          'Official audit logs and certificates',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 12,
            color: MKColors.outline,
          ),
        ),
        const SizedBox(height: 12),

        // Search Bar
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: MKColors.borderGray),
          ),
          child: TextField(
            controller: _docSearchController,
            decoration: const InputDecoration(
              icon: Icon(Icons.search_rounded, color: MKColors.outline),
              border: InputBorder.none,
              hintText: 'Search documents by name/type...',
              hintStyle: TextStyle(fontFamily: 'Inter', fontSize: 13, color: MKColors.outline),
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Category Filter Chips
        SizedBox(
          height: 38,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: categories.length,
            itemBuilder: (context, idx) {
              final cat = categories[idx];
              final isSelected = _selectedDocCategory == cat;

              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: Text(
                    cat,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: isSelected ? Colors.white : MKColors.onSurface,
                    ),
                  ),
                  selected: isSelected,
                  selectedColor: MKColors.primary,
                  checkmarkColor: Colors.white,
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: MKColors.borderGray),
                  ),
                  onSelected: (val) {
                    setState(() {
                      _selectedDocCategory = cat;
                      ref.read(documentTypeFilterProvider.notifier).state = (cat == 'All') ? null : cat;
                    });
                  },
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),

        // Docs List
        docs.isEmpty
            ? Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: MKColors.borderGray),
                ),
                child: const Column(
                  children: [
                    Icon(Icons.folder_open_rounded, size: 38, color: MKColors.outline),
                    SizedBox(height: 8),
                    Text(
                      'No matching certificates found',
                      style: TextStyle(fontFamily: 'Inter', fontSize: 13, color: MKColors.outline),
                    ),
                  ],
                ),
              )
            : Column(
                children: docs.map((doc) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: MKColors.borderGray),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: MKColors.primary.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.picture_as_pdf_rounded,
                            color: MKColors.primary,
                            size: 26,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      doc.title,
                                      style: const TextStyle(
                                        fontFamily: 'Hanken Grotesk',
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: MKColors.onSurface,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: MKColors.emeraldGreen.withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(100),
                                    ),
                                    child: const Text(
                                      'VERIFIED',
                                      style: TextStyle(
                                        fontFamily: 'Inter',
                                        fontSize: 8,
                                        fontWeight: FontWeight.bold,
                                        color: MKColors.emeraldGreen,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${doc.type} • ${doc.fileSize}',
                                style: const TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 11,
                                  color: MKColors.outline,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.download_rounded, color: MKColors.primary),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Downloading ${doc.title}...')),
                            );
                          },
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
      ],
    );
  }

  // ── LAND HISTORY TIMELINE ──
  Widget _buildLandHistoryTimeline(LandHolding land) {
    final allEvents = ref.watch(timelineEventsProvider);
    final events = allEvents.where((e) => e.landId == land.id).toList();

    final years = ['All', '2026', '2025', '2024'];
    final seasons = ['All', 'Kharif', 'Rabi', 'Zaid'];

    final filteredEvents = events.where((e) {
      if (_selectedTimelineYear != 'All' && e.date.year.toString() != _selectedTimelineYear) {
        return false;
      }
      if (_selectedTimelineSeason != 'All') {
        final month = e.date.month;
        String season = 'Zaid';
        if (month >= 6 && month <= 10) {
          season = 'Kharif';
        } else if (month == 11 || month == 12 || month == 1 || month == 2) {
          season = 'Rabi';
        }
        if (season != _selectedTimelineSeason) {
          return false;
        }
      }
      return true;
    }).toList();

    // Group events by year
    final Map<int, List<LandJourneyEvent>> eventsByYear = {};
    for (var ev in filteredEvents) {
      final y = ev.date.year;
      eventsByYear.putIfAbsent(y, () => []).add(ev);
    }

    final sortedYears = eventsByYear.keys.toList()..sort((a, b) => b.compareTo(a));

    return Column(
      key: _timelineKey,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Chronological Land History',
          style: TextStyle(
            fontFamily: 'Hanken Grotesk',
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: MKColors.onSurface,
          ),
        ),
        const Text(
          'Official events timeline verified by authorities',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 12,
            color: MKColors.outline,
          ),
        ),
        const SizedBox(height: 16),

        // Timeline filters
        Row(
          children: [
            Expanded(
              child: DropdownButtonFormField<String>(
                initialValue: _selectedTimelineYear,
                decoration: const InputDecoration(
                  labelText: 'Year / वर्ष',
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                ),
                items: years.map((y) {
                  return DropdownMenuItem<String>(
                    value: y,
                    child: Text(y, style: const TextStyle(fontFamily: 'Inter', fontSize: 12)),
                  );
                }).toList(),
                onChanged: (val) {
                  setState(() {
                    _selectedTimelineYear = val!;
                  });
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: DropdownButtonFormField<String>(
                initialValue: _selectedTimelineSeason,
                decoration: const InputDecoration(
                  labelText: 'Season / मौसम',
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                ),
                items: seasons.map((s) {
                  return DropdownMenuItem<String>(
                    value: s,
                    child: Text(s, style: const TextStyle(fontFamily: 'Inter', fontSize: 12)),
                  );
                }).toList(),
                onChanged: (val) {
                  setState(() {
                    _selectedTimelineSeason = val!;
                  });
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        sortedYears.isEmpty
            ? const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Center(
                  child: Text(
                    'No matching records found for selected filters.',
                    style: TextStyle(fontFamily: 'Inter', fontSize: 13, color: MKColors.outline),
                  ),
                ),
              )
            : Column(
                children: sortedYears.map((year) {
                  final list = eventsByYear[year]!;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Year Indicator
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          color: MKColors.primary.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '$year',
                          style: const TextStyle(
                            fontFamily: 'Hanken Grotesk',
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: MKColors.primary,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // List under this year
                      ...list.asMap().entries.map((entry) {
                        final idx = entry.key;
                        final ev = entry.value;
                        final isLast = idx == list.length - 1;

                        return IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Column(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: _getCategoryColor(ev.category).withValues(alpha: 0.15),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      _getCategoryIcon(ev.category),
                                      color: _getCategoryColor(ev.category),
                                      size: 16,
                                    ),
                                  ),
                                  if (!isLast)
                                    Expanded(
                                      child: Container(
                                        width: 2,
                                        color: MKColors.borderGray,
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(bottom: 16),
                                  child: Container(
                                    padding: const EdgeInsets.all(14),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(color: MKColors.borderGray),
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              '${ev.date.day}/${ev.date.month}/${ev.date.year}',
                                              style: const TextStyle(
                                                fontFamily: 'Inter',
                                                fontSize: 11,
                                                color: MKColors.outline,
                                              ),
                                            ),
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                              decoration: BoxDecoration(
                                                color: ev.verificationStatus == 'Verified'
                                                    ? MKColors.emeraldGreen.withValues(alpha: 0.1)
                                                    : MKColors.secondary.withValues(alpha: 0.1),
                                                borderRadius: BorderRadius.circular(20),
                                              ),
                                              child: Text(
                                                ev.verificationStatus.toUpperCase(),
                                                style: TextStyle(
                                                  fontFamily: 'Inter',
                                                  fontSize: 8,
                                                  fontWeight: FontWeight.bold,
                                                  color: ev.verificationStatus == 'Verified'
                                                      ? MKColors.emeraldGreen
                                                      : MKColors.secondary,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          ev.title,
                                          style: const TextStyle(
                                            fontFamily: 'Hanken Grotesk',
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            color: MKColors.onSurface,
                                          ),
                                        ),
                                        Text(
                                          ev.titleHindi,
                                          style: const TextStyle(
                                            fontFamily: 'Inter',
                                            fontSize: 11,
                                            color: MKColors.primary,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          ev.description,
                                          style: TextStyle(
                                            fontFamily: 'Inter',
                                            fontSize: 12,
                                            color: MKColors.onSurface.withValues(alpha: 0.75),
                                            height: 1.3,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Row(
                                          children: [
                                            const Icon(Icons.badge_outlined, size: 12, color: MKColors.outline),
                                            const SizedBox(width: 4),
                                            Text(
                                              'Auditor: ${ev.officerName}',
                                              style: const TextStyle(
                                                fontFamily: 'Inter',
                                                fontSize: 10,
                                                color: MKColors.outline,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  );
                }).toList(),
              ),
      ],
    );
  }

  IconData _getCategoryIcon(String cat) {
    switch (cat) {
      case 'Plantation':
        return Icons.park_rounded;
      case 'Inspection':
        return Icons.science_rounded;
      case 'Verification':
        return Icons.satellite_alt_rounded;
      case 'Reward':
        return Icons.monetization_on_rounded;
      default:
        return Icons.star_rounded;
    }
  }

  Color _getCategoryColor(String cat) {
    switch (cat) {
      case 'Plantation':
        return MKColors.primary;
      case 'Inspection':
        return MKColors.secondary;
      case 'Verification':
        return MKColors.tertiary;
      case 'Reward':
        return MKColors.sunsetOrange;
      default:
        return MKColors.primary;
    }
  }
}

// ── CUSTOM SATELITE MAP PAINTER ──
class _HeroSatellitePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Draw base fields grid
    final bgPaint = Paint()..color = const Color(0xFFC3E0C5);
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), bgPaint);

    final forestPaint = Paint()..color = const Color(0xFF90C295);
    canvas.drawCircle(Offset(w * 0.1, h * 0.2), 70, forestPaint);
    canvas.drawCircle(Offset(w * 0.8, h * 0.9), 90, forestPaint);

    // Draw boundary overlay
    final path = Path()
      ..moveTo(w * 0.25, h * 0.3)
      ..lineTo(w * 0.75, h * 0.2)
      ..lineTo(w * 0.85, h * 0.75)
      ..lineTo(w * 0.45, h * 0.85)
      ..lineTo(w * 0.2, h * 0.6)
      ..close();

    final fillPaint = Paint()
      ..color = MKColors.primary.withValues(alpha: 0.18)
      ..style = PaintingStyle.fill;
    final strokePaint = Paint()
      ..color = MKColors.primary
      ..strokeWidth = 3.5
      ..style = PaintingStyle.stroke;

    canvas.drawPath(path, fillPaint);
    canvas.drawPath(path, strokePaint);

    // Draw boundary points
    final ptPaint = Paint()..color = Colors.white;
    final shadowPaint = Paint()..color = Colors.black26;
    final points = [
      Offset(w * 0.25, h * 0.3),
      Offset(w * 0.75, h * 0.2),
      Offset(w * 0.85, h * 0.75),
      Offset(w * 0.45, h * 0.85),
      Offset(w * 0.2, h * 0.6),
    ];
    for (var pt in points) {
      canvas.drawCircle(pt, 7, shadowPaint);
      canvas.drawCircle(pt, 5, ptPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _LandMapPainter extends CustomPainter {
  final bool isDark;
  final MapOverlayType overlayType;
  final double historyProgress; // 0.0 to 1.0 (2024 to 2026)

  _LandMapPainter({
    required this.isDark,
    required this.overlayType,
    required this.historyProgress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Background color
    final bgPaint = Paint();
    if (overlayType == MapOverlayType.satellite) {
      bgPaint.color = Color.lerp(const Color(0xFFDFEADF), const Color(0xFFC0DCC0), historyProgress)!;
    } else if (overlayType == MapOverlayType.vegetationNDVI) {
      bgPaint.color = Color.lerp(const Color(0xFFE8F5E9), const Color(0xFFC8E6C9), historyProgress)!;
    } else if (overlayType == MapOverlayType.soilMoisture) {
      bgPaint.color = Color.lerp(const Color(0xFFE3F2FD), const Color(0xFFBBDEFB), historyProgress)!;
    } else {
      bgPaint.color = Color.lerp(const Color(0xFFFFEBEE), const Color(0xFFFFCDD2), historyProgress)!;
    }
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), bgPaint);

    // Overlays based on type
    final overlayPaint = Paint()..style = PaintingStyle.fill;
    if (overlayType == MapOverlayType.vegetationNDVI) {
      overlayPaint.color = Colors.green[800]!.withValues(alpha: 0.3 + (0.2 * historyProgress));
      canvas.drawCircle(Offset(w * 0.35, h * 0.45), 55 + (20 * historyProgress), overlayPaint);
      canvas.drawCircle(Offset(w * 0.7, h * 0.55), 75 + (15 * historyProgress), overlayPaint);
    } else if (overlayType == MapOverlayType.soilMoisture) {
      overlayPaint.color = Colors.blue[600]!.withValues(alpha: 0.25 + (0.15 * historyProgress));
      canvas.drawCircle(Offset(w * 0.28, h * 0.65), 65 + (10 * historyProgress), overlayPaint);
      canvas.drawCircle(Offset(w * 0.75, h * 0.35), 45 + (15 * historyProgress), overlayPaint);
    } else if (overlayType == MapOverlayType.waterBodies) {
      // Heatmap view
      overlayPaint.color = Colors.orange[800]!.withValues(alpha: 0.4 - (0.2 * historyProgress));
      canvas.drawCircle(Offset(w * 0.5, h * 0.5), 80 - (20 * historyProgress), overlayPaint);
    }

    // Grid lines
    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.15)
      ..strokeWidth = 1.0;
    for (double i = 0; i < w; i += 30) {
      canvas.drawLine(Offset(i, 0), Offset(i, h), gridPaint);
    }
    for (double j = 0; j < h; j += 30) {
      canvas.drawLine(Offset(0, j), Offset(w, j), gridPaint);
    }

    // Boundary overlay
    final polyPath = Path()
      ..moveTo(w * 0.3, h * 0.25)
      ..lineTo(w * 0.75, h * 0.22)
      ..lineTo(w * 0.82, h * 0.68)
      ..lineTo(w * 0.42, h * 0.82)
      ..lineTo(w * 0.25, h * 0.55)
      ..close();

    final fillPaint = Paint()
      ..color = MKColors.primary.withValues(alpha: 0.1)
      ..style = PaintingStyle.fill;
    final strokePaint = Paint()
      ..color = MKColors.primary
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    canvas.drawPath(polyPath, fillPaint);
    canvas.drawPath(polyPath, strokePaint);

    // Boundary marker dots
    final dotPaint = Paint()..color = MKColors.primary;
    final points = [
      Offset(w * 0.3, h * 0.25),
      Offset(w * 0.75, h * 0.22),
      Offset(w * 0.82, h * 0.68),
      Offset(w * 0.42, h * 0.82),
      Offset(w * 0.25, h * 0.55),
    ];
    for (var pt in points) {
      canvas.drawCircle(pt, 5, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _LandMapPainter oldDelegate) {
    return oldDelegate.overlayType != overlayType ||
        oldDelegate.historyProgress != historyProgress;
  }
}

// ── QR CODE GENERATOR MOCK ──
class _QrMockPainter extends CustomPainter {
  final int blocksCount;

  _QrMockPainter({this.blocksCount = 8});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.black;
    final double blockW = size.width / blocksCount;
    final double blockH = size.height / blocksCount;

    _drawFinderPattern(canvas, 0, 0, blockW, blockH);
    _drawFinderPattern(canvas, (blocksCount - 3) * blockW, 0, blockW, blockH);
    _drawFinderPattern(canvas, 0, (blocksCount - 3) * blockH, blockW, blockH);

    final rand = Random(42);
    for (int r = 0; r < blocksCount; r++) {
      for (int c = 0; c < blocksCount; c++) {
        if ((r < 3 && c < 3) || (r < 3 && c >= blocksCount - 3) || (r >= blocksCount - 3 && c < 3)) {
          continue;
        }
        if (rand.nextBool()) {
          canvas.drawRect(
            Rect.fromLTWH(c * blockW, r * blockH, blockW, blockH),
            paint,
          );
        }
      }
    }
  }

  void _drawFinderPattern(Canvas canvas, double x, double y, double bw, double bh) {
    final paintBlack = Paint()..color = Colors.black;
    final paintWhite = Paint()..color = Colors.white;

    canvas.drawRect(Rect.fromLTWH(x, y, bw * 3, bh * 3), paintBlack);
    canvas.drawRect(Rect.fromLTWH(x + bw, y + bh, bw, bh), paintWhite);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
