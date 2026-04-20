import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/app_sizes.dart';

class GlassmorphicIllustration extends StatelessWidget {
  const GlassmorphicIllustration({
    super.key,
    required this.icon,
    required this.color,
  });

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
          width: 280,
          height: 280,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Background blobs for depth
              _Blob(
                color: color.withValues(alpha: 0.2),
                size: 180,
                offset: const Offset(-40, -40),
              ),
              _Blob(
                color: AppColors.accent.withValues(alpha: 0.1),
                size: 140,
                offset: const Offset(50, 40),
              ),

              // Main Glass layer
              ClipRRect(
                borderRadius: BorderRadius.circular(AppSizes.radiusXXLarge),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        AppSizes.radiusXXLarge,
                      ),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.2),
                        width: 1.5,
                      ),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.white.withValues(alpha: 0.1),
                          Colors.white.withValues(alpha: 0.05),
                        ],
                      ),
                    ),
                    child: Center(
                      child: Icon(icon, size: 80, color: Colors.white)
                          .animate(onPlay: (c) => c.repeat(reverse: true))
                          .shimmer(
                            duration: 2.seconds,
                            color: Colors.white.withValues(alpha: 0.3),
                          )
                          .scale(
                            begin: const Offset(1, 1),
                            end: const Offset(1.1, 1.1),
                            duration: 2.seconds,
                            curve: Curves.easeInOut,
                          ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        )
        .animate()
        .fadeIn(duration: 800.ms)
        .scale(begin: const Offset(0.8, 0.8), curve: Curves.easeOutBack);
  }
}

class _Blob extends StatelessWidget {
  const _Blob({required this.color, required this.size, required this.offset});

  final Color color;
  final double size;
  final Offset offset;

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
          offset: offset,
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(shape: BoxShape.circle, color: color),
          ),
        )
        .animate(onPlay: (c) => c.repeat(reverse: true))
        .move(
          begin: Offset.zero,
          end: Offset(offset.dx * -0.2, offset.dy * -0.2),
          duration: 4.seconds,
          curve: Curves.easeInOut,
        );
  }
}
