import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';
import 'package:mitti_khata/shared/components/navigation/mk_app_bar.dart';
import 'package:mitti_khata/core/models/models.dart';
import 'farmer_profile_provider.dart';

/// Farmer Digital Identity Card Screen
/// The "Aadhaar of the Farm" — a premium government-grade digital ID.
class FarmerIdCardScreen extends ConsumerStatefulWidget {
  const FarmerIdCardScreen({super.key});

  @override
  ConsumerState<FarmerIdCardScreen> createState() => _FarmerIdCardScreenState();
}

class _FarmerIdCardScreenState extends ConsumerState<FarmerIdCardScreen>
    with TickerProviderStateMixin {
  late AnimationController _shimmerController;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(farmerProfileProvider);
    final screenWidth = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: const Color(0xFF0A1628),
      appBar: MKAppBar(
        title: 'Digital ID Card',
        subtitle: 'डिजिटल पहचान पत्र',
        showBackButton: true,
        backgroundColor: const Color(0xFF0A1628),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.share_rounded, color: Colors.white70),
            onPressed: () => _showAction(context, 'Share', 'Identity card shared via government portal.'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(MKSpacing.lg),
        child: Column(
          children: [
            // ── Main Card ──
            _buildMainCard(context, profile, screenWidth),

            const SizedBox(height: MKSpacing.xl),

            // ── Badges Row ──
            _buildBadgesSection(profile).animate().fadeIn(delay: 400.ms, duration: 500.ms),

            const SizedBox(height: MKSpacing.xl),

            // ── Actions ──
            _buildActions(context).animate().fadeIn(delay: 600.ms, duration: 400.ms),

            const SizedBox(height: MKSpacing.xl),

            // ── Gov Footer ──
            _buildGovFooter().animate().fadeIn(delay: 800.ms, duration: 400.ms),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildMainCard(BuildContext context, FarmerProfile profile, double screenWidth) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF1B4332),
            Color(0xFF2D6A4F),
            Color(0xFF1B4332),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2D6A4F).withValues(alpha: 0.5),
            blurRadius: 32,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Stack(
        children: [
          // ── Watermark pattern ──
          Positioned.fill(
            child: CustomPaint(
              painter: _HexWatermarkPainter(),
            ),
          ),
          // ── Content ──
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Header Row ──
                Row(
                  children: [
                    // Govt emblem placeholder
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white30, width: 1),
                      ),
                      child: const Icon(
                        Icons.account_balance_rounded,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: MKSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'GOVERNMENT OF MADHYA PRADESH',
                            style: MKTypography.textTheme.labelSmall?.copyWith(
                              color: Colors.white70,
                              letterSpacing: 0.8,
                              fontSize: 8,
                            ),
                          ),
                          Text(
                            'Mitti Khata — Farmer Identity',
                            style: MKTypography.textTheme.labelMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Verified badge
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF52B788).withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFF52B788), width: 1),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.verified_rounded, color: Color(0xFF52B788), size: 12),
                          const SizedBox(width: 3),
                          Text(
                            profile.verificationStatus.toUpperCase(),
                            style: const TextStyle(
                              color: Color(0xFF52B788),
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // ── Avatar + Identity ──
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Avatar
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF52B788), Color(0xFF40916C)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white30, width: 2),
                      ),
                      child: Center(
                        child: Text(
                          profile.photoInitials,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: MKSpacing.md),

                    // Name + details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            profile.fullNameHindi,
                            style: const TextStyle(
                              color: Colors.white60,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            profile.fullName,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            profile.occupation,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.6),
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 8),
                          _InfoChip(
                            icon: Icons.location_on_rounded,
                            text: '${profile.village}, ${profile.district}',
                          ),
                          const SizedBox(height: 4),
                          _InfoChip(
                            icon: Icons.phone_rounded,
                            text: profile.mobileNumber,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                const Divider(color: Colors.white12, height: 1),
                const SizedBox(height: 20),

                // ── Prakriti ID + Score ──
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'PRAKRITI ID',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.5),
                              fontSize: 9,
                              letterSpacing: 1.2,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            profile.praktitiId,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1,
                              fontFamily: 'monospace',
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Aadhaar ****${profile.aadhaarLastFour}  •  ${profile.state}',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.5),
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Score ring
                    _ScoreRing(score: profile.praktitiScore),
                  ],
                ),

                const SizedBox(height: 20),
                const Divider(color: Colors.white12, height: 1),
                const SizedBox(height: 16),

                // ── QR + Land Stats ──
                Row(
                  children: [
                    // QR code
                    Container(
                      width: 88,
                      height: 88,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: CustomPaint(
                        painter: _QrPainter(data: profile.praktitiId),
                      ),
                    ),
                    const SizedBox(width: MKSpacing.md),
                    Expanded(
                      child: Column(
                        children: [
                          const _StatRow(label: 'Total Plots', value: '2 खसरा'),
                          const SizedBox(height: 8),
                          const _StatRow(label: 'Land Area', value: '1.5 Hectares'),
                          const SizedBox(height: 8),
                          const _StatRow(label: 'Schemes', value: '3 Enrolled'),
                          const SizedBox(height: 8),
                          const _StatRow(label: 'Carbon Credits', value: '245 Units'),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),
                const Divider(color: Colors.white12, height: 1),
                const SizedBox(height: 12),

                // ── Issue date ──
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Issued: 15 Jan 2024',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.45),
                        fontSize: 10,
                      ),
                    ),
                    Text(
                      'Valid: Lifetime',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.45),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 500.ms)
        .slideY(begin: 0.1, end: 0, curve: Curves.easeOutCubic, duration: 500.ms);
  }

  Widget _buildBadgesSection(FarmerProfile profile) {
    final badges = [
      _Badge(
        icon: Icons.local_fire_department_rounded,
        label: 'Zero\nBurning',
        labelHindi: 'जीरो\nजलाना',
        isActive: profile.isZeroBurningPledge,
        activeColor: const Color(0xFFFF6B35),
      ),
      _Badge(
        icon: Icons.eco_rounded,
        label: 'Carbon\nChampion',
        labelHindi: 'कार्बन\nचैंपियन',
        isActive: profile.isCarbonChampion,
        activeColor: const Color(0xFF52B788),
      ),
      _Badge(
        icon: Icons.science_rounded,
        label: 'Soil Health\nCertified',
        labelHindi: 'मिट्टी\nप्रमाणित',
        isActive: profile.isSoilHealthCertified,
        activeColor: const Color(0xFFB5835A),
      ),
      _Badge(
        icon: Icons.account_balance_rounded,
        label: 'Scheme\nEnrolled',
        labelHindi: 'योजना\nनामांकित',
        isActive: profile.isSchemeEnrolled,
        activeColor: const Color(0xFF4ECDC4),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Government Badges • सरकारी बैज',
          style: MKTypography.sectionLabel.copyWith(color: Colors.white70),
        ),
        const SizedBox(height: MKSpacing.md),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: badges.map((b) => _buildBadge(b)).toList(),
        ),
      ],
    );
  }

  Widget _buildBadge(_Badge badge) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: badge.isActive
                ? badge.activeColor.withValues(alpha: 0.15)
                : Colors.white.withValues(alpha: 0.05),
            border: Border.all(
              color: badge.isActive ? badge.activeColor : Colors.white24,
              width: 2,
            ),
          ),
          child: Icon(
            badge.icon,
            color: badge.isActive ? badge.activeColor : Colors.white30,
            size: 28,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          badge.label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: badge.isActive ? Colors.white : Colors.white38,
            fontSize: 10,
            fontWeight: badge.isActive ? FontWeight.w700 : FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildActions(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _ActionButton(
                icon: Icons.share_rounded,
                label: 'Share Card',
                labelHindi: 'शेयर करें',
                color: const Color(0xFF52B788),
                onTap: () => _showAction(context, 'Share',
                    'Identity card shared via government portal.'),
              ),
            ),
            const SizedBox(width: MKSpacing.sm),
            Expanded(
              child: _ActionButton(
                icon: Icons.download_rounded,
                label: 'Download PDF',
                labelHindi: 'डाउनलोड',
                color: MKColors.tertiary,
                onTap: () => _showAction(context, 'Download',
                    'PDF generation queued. Will be sent to your mobile.'),
              ),
            ),
          ],
        ),
        const SizedBox(height: MKSpacing.sm),
        _ActionButton(
          icon: Icons.lock_rounded,
          label: 'Add to DigiLocker',
          labelHindi: 'डिजीलॉकर में जोड़ें',
          color: const Color(0xFF1565C0),
          onTap: () => _showAction(context, 'DigiLocker',
              'DigiLocker integration will be available in the next release.'),
          fullWidth: true,
        ),
      ],
    );
  }

  Widget _buildGovFooter() {
    return Container(
      padding: const EdgeInsets.all(MKSpacing.md),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
        border: Border.all(color: Colors.white12, width: 1),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline_rounded, color: Colors.white30, size: 16),
          const SizedBox(width: MKSpacing.sm),
          Expanded(
            child: Text(
              'This is a digital identity document issued under the Prakriti OS initiative. '
              'यह डिजिटल पहचान पत्र प्रकृति OS पहल के अंतर्गत जारी किया गया है।',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.45),
                fontSize: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAction(BuildContext context, String action, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Helper Widgets
// ─────────────────────────────────────────────

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String text;
  const _InfoChip({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.white38, size: 12),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.6),
              fontSize: 11,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _StatRow extends StatelessWidget {
  final String label;
  final String value;
  const _StatRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.5),
            fontSize: 11,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final String labelHindi;
  final Color color;
  final VoidCallback onTap;
  final bool fullWidth;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.labelHindi,
    required this.color,
    required this.onTap,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: fullWidth ? double.infinity : null,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(MKSpacing.radiusMd),
          border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
        ),
        child: Row(
          mainAxisAlignment: fullWidth ? MainAxisAlignment.center : MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: color,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  labelHindi,
                  style: TextStyle(
                    color: color.withValues(alpha: 0.7),
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Badge {
  final IconData icon;
  final String label;
  final String labelHindi;
  final bool isActive;
  final Color activeColor;
  const _Badge({
    required this.icon,
    required this.label,
    required this.labelHindi,
    required this.isActive,
    required this.activeColor,
  });
}

// ─────────────────────────────────────────────
// Score Ring Painter
// ─────────────────────────────────────────────

class _ScoreRing extends StatelessWidget {
  final int score;
  const _ScoreRing({required this.score});

  String get grade {
    if (score >= 90) return 'A+';
    if (score >= 75) return 'A';
    if (score >= 60) return 'B+';
    if (score >= 40) return 'B';
    return 'C';
  }

  Color get ringColor {
    if (score >= 75) return const Color(0xFF52B788);
    if (score >= 50) return const Color(0xFFFFB347);
    return const Color(0xFFFF6B6B);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 80,
      height: 80,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: const Size(80, 80),
            painter: _RingPainter(score / 100, ringColor),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$score',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                grade,
                style: TextStyle(
                  color: ringColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double progress;
  final Color color;
  const _RingPainter(this.progress, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 6;
    final bgPaint = Paint()
      ..color = Colors.white12
      ..strokeWidth = 6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final fgPaint = Paint()
      ..color = color
      ..strokeWidth = 6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, bgPaint);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      fgPaint,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.progress != progress;
}

// ─────────────────────────────────────────────
// QR Painter (grid-based mock)
// ─────────────────────────────────────────────

class _QrPainter extends CustomPainter {
  final String data;
  const _QrPainter({required this.data});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFF1B4332);
    final cellSize = size.width / 10;
    final rand = math.Random(data.hashCode);

    // Corner squares
    _drawCornerSquare(canvas, paint, 0, 0, cellSize * 3);
    _drawCornerSquare(canvas, paint, (10 - 3) * cellSize, 0, cellSize * 3);
    _drawCornerSquare(canvas, paint, 0, (10 - 3) * cellSize, cellSize * 3);

    // Random data cells
    for (int row = 0; row < 10; row++) {
      for (int col = 0; col < 10; col++) {
        if (_isCornerArea(row, col)) continue;
        if (rand.nextBool()) {
          canvas.drawRect(
            Rect.fromLTWH(col * cellSize + 1, row * cellSize + 1,
                cellSize - 2, cellSize - 2),
            paint,
          );
        }
      }
    }
  }

  void _drawCornerSquare(Canvas canvas, Paint paint, double x, double y, double size) {
    // Outer
    canvas.drawRect(Rect.fromLTWH(x, y, size, size), paint);
    // Inner white
    final whitePaint = Paint()..color = Colors.white;
    canvas.drawRect(Rect.fromLTWH(x + 2, y + 2, size - 4, size - 4), whitePaint);
    // Center dark
    canvas.drawRect(Rect.fromLTWH(x + 4, y + 4, size - 8, size - 8), paint);
  }

  bool _isCornerArea(int row, int col) {
    if (row < 4 && col < 4) return true;
    if (row < 4 && col > 5) return true;
    if (row > 5 && col < 4) return true;
    return false;
  }

  @override
  bool shouldRepaint(_QrPainter old) => old.data != data;
}

// ─────────────────────────────────────────────
// Hex Watermark Painter
// ─────────────────────────────────────────────

class _HexWatermarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.03)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;

    const r = 30.0;
    const w = r * 2;
    final h = math.sqrt(3) * r;

    for (double row = 0; row < size.height / h + 1; row++) {
      for (double col = 0; col < size.width / w + 1; col++) {
        final cx = col * w + (row.toInt().isOdd ? r : 0);
        final cy = row * h;
        _drawHex(canvas, cx, cy, r, paint);
      }
    }
  }

  void _drawHex(Canvas canvas, double cx, double cy, double r, Paint paint) {
    final path = Path();
    for (int i = 0; i < 6; i++) {
      final angle = math.pi / 3 * i - math.pi / 6;
      final x = cx + r * math.cos(angle);
      final y = cy + r * math.sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_HexWatermarkPainter old) => false;
}
