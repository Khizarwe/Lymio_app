import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/theme/app_colors.dart';

/// A premium, animated background with blurry moving blobs (Mesh Gradient effect).
class MeshBackground extends StatelessWidget {
  const MeshBackground({super.key, this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Solid background base
        Container(color: AppColors.background),

        // Animated blobs
        const Positioned.fill(child: _MeshBlobs()),

        // Global blur layer for the blobs
        Positioned.fill(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 80, sigmaY: 80),
            child: Container(color: Colors.transparent),
          ),
        ),

        // Optional child content
        if (child != null) child!,
      ],
    );
  }
}

class _MeshBlobs extends StatelessWidget {
  const _MeshBlobs();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _Blob(
          color: AppColors.primary.withValues(alpha: 0.3),
          size: 400,
          begin: const Offset(-0.8, -0.3),
          end: const Offset(0.8, 0.4),
          duration: 15.seconds,
        ),
        _Blob(
          color: AppColors.accent.withValues(alpha: 0.25),
          size: 350,
          begin: const Offset(0.7, -0.5),
          end: const Offset(-0.7, 0.6),
          duration: 18.seconds,
        ),
        _Blob(
          color: AppColors.primaryDark.withValues(alpha: 0.4),
          size: 500,
          begin: const Offset(-0.3, 0.7),
          end: const Offset(0.4, -0.4),
          duration: 20.seconds,
        ),
      ],
    );
  }
}

class _Blob extends StatelessWidget {
  const _Blob({
    required this.color,
    required this.size,
    required this.begin,
    required this.end,
    required this.duration,
  });

  final Color color;
  final double size;
  final Offset begin;
  final Offset end;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    return Container()
        .animate(onPlay: (controller) => controller.repeat(reverse: true))
        .custom(
          duration: duration,
          curve: Curves.easeInOutSine,
          builder: (context, value, child) {
            final offset = Offset.lerp(begin, end, value)!;
            return Align(
              alignment: Alignment(offset.dx, offset.dy),
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(shape: BoxShape.circle, color: color),
              ),
            );
          },
        );
  }
}
