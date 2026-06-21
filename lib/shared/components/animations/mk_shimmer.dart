import 'package:flutter/material.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/theme/spacing_tokens.dart';

/// Mitti Khata Shimmer Loading Effect
class MKShimmer extends StatefulWidget {
  final Widget child;
  final bool isLoading;

  const MKShimmer({
    super.key,
    required this.child,
    this.isLoading = true,
  });

  @override
  State<MKShimmer> createState() => _MKShimmerState();
}

class _MKShimmerState extends State<MKShimmer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();

    _animation = Tween<double>(begin: -2, end: 2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.linear),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isLoading) return widget.child;

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return ShaderMask(
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment(_animation.value, 0),
              end: Alignment(_animation.value + 1, 0),
              colors: const [
                MKColors.shimmerBase,
                MKColors.shimmerHighlight,
                MKColors.shimmerBase,
              ],
              stops: const [0.0, 0.5, 1.0],
            ).createShader(bounds);
          },
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

/// Shimmer placeholder box
class MKShimmerBox extends StatelessWidget {
  final double width;
  final double height;
  final double borderRadius;

  const MKShimmerBox({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius = MKSpacing.radiusSm,
  });

  @override
  Widget build(BuildContext context) {
    return MKShimmer(
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: MKColors.shimmerBase,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}

/// Shimmer circle
class MKShimmerCircle extends StatelessWidget {
  final double size;

  const MKShimmerCircle({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return MKShimmer(
      child: Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(
          color: MKColors.shimmerBase,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
