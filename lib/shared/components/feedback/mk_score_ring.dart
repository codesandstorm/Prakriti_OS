import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';
import 'package:mitti_khata/core/theme/typography_tokens.dart';

/// Mitti Khata Score Ring
/// Animated circular progress ring for Prakriti Score display.
/// Color grades automatically by score value.
class MKScoreRing extends StatelessWidget {
  final int score;
  final int maxScore;
  final double size;
  final double strokeWidth;
  final bool showLabel;
  final bool animate;
  final String? centerLabel;
  final TextStyle? scoreTextStyle;

  const MKScoreRing({
    super.key,
    required this.score,
    this.maxScore = 100,
    this.size = MKSpacing.scoreRingLarge,
    this.strokeWidth = 10.0,
    this.showLabel = true,
    this.animate = true,
    this.centerLabel,
    this.scoreTextStyle,
  });

  @override
  Widget build(BuildContext context) {
    final color = MKColors.scoreColor(score);
    final progress = score / maxScore;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background ring
          CustomPaint(
            size: Size(size, size),
            painter: _ScoreRingPainter(
              progress: 1.0,
              color: color.withValues(alpha: 0.12),
              strokeWidth: strokeWidth,
            ),
          ),

          // Foreground ring (animated)
          _AnimatedScoreArc(
            progress: progress,
            color: color,
            strokeWidth: strokeWidth,
            size: size,
            animate: animate,
          ),

          // Center content
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _AnimatedScoreNumber(
                score: score,
                color: color,
                textStyle: scoreTextStyle,
                animate: animate,
                size: size,
              ),
              if (showLabel) ...[
                const SizedBox(height: 2),
                Text(
                  centerLabel ?? '/ $maxScore',
                  style: MKTypography.textTheme.bodySmall?.copyWith(
                    color: MKColors.onSurfaceVariant,
                    fontSize: size * 0.1,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Animated Arc (progress)
// ─────────────────────────────────────────────
class _AnimatedScoreArc extends StatelessWidget {
  final double progress;
  final Color color;
  final double strokeWidth;
  final double size;
  final bool animate;

  const _AnimatedScoreArc({
    required this.progress,
    required this.color,
    required this.strokeWidth,
    required this.size,
    required this.animate,
  });

  @override
  Widget build(BuildContext context) {
    if (!animate) {
      return CustomPaint(
        size: Size(size, size),
        painter: _ScoreRingPainter(
          progress: progress,
          color: color,
          strokeWidth: strokeWidth,
        ),
      );
    }

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: progress),
      duration: const Duration(milliseconds: 1200),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return CustomPaint(
          size: Size(size, size),
          painter: _ScoreRingPainter(
            progress: value,
            color: color,
            strokeWidth: strokeWidth,
          ),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────
// Animated Number Counter
// ─────────────────────────────────────────────
class _AnimatedScoreNumber extends StatelessWidget {
  final int score;
  final Color color;
  final TextStyle? textStyle;
  final bool animate;
  final double size;

  const _AnimatedScoreNumber({
    required this.score,
    required this.color,
    this.textStyle,
    required this.animate,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    final fontSize = size * 0.32;
    final style = textStyle ??
        MKTypography.scoreHero.copyWith(
          color: color,
          fontSize: fontSize,
        );

    if (!animate) {
      return Text('$score', style: style);
    }

    return TweenAnimationBuilder<int>(
      tween: IntTween(begin: 0, end: score),
      duration: const Duration(milliseconds: 1000),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Text('$value', style: style);
      },
    );
  }
}

// ─────────────────────────────────────────────
// Score Ring Painter
// ─────────────────────────────────────────────
class _ScoreRingPainter extends CustomPainter {
  final double progress;
  final Color color;
  final double strokeWidth;

  const _ScoreRingPainter({
    required this.progress,
    required this.color,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Start from top (−90 degrees)
    const startAngle = -math.pi / 2;
    final sweepAngle = 2 * math.pi * progress;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(_ScoreRingPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}

// ─────────────────────────────────────────────
// Small Score Bar (horizontal progress)
// ─────────────────────────────────────────────
class MKScoreBar extends StatelessWidget {
  final String label;
  final int score;
  final int maxScore;
  final Color? color;

  const MKScoreBar({
    super.key,
    required this.label,
    required this.score,
    this.maxScore = 100,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final barColor = color ?? MKColors.scoreColor(score);
    final progress = score / maxScore;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: MKTypography.textTheme.bodyMedium,
            ),
            Text(
              '$score/$maxScore',
              style: MKTypography.textTheme.bodyMedium?.copyWith(
                color: barColor,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: MKSpacing.xs),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: progress),
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeOutCubic,
          builder: (context, value, _) {
            return LinearProgressIndicator(
              value: value,
              backgroundColor: barColor.withValues(alpha: 0.12),
              valueColor: AlwaysStoppedAnimation<Color>(barColor),
              minHeight: 8,
              borderRadius:
                  BorderRadius.circular(MKSpacing.radiusFull),
            );
          },
        ),
      ],
    );
  }
}
