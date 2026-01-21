import 'package:doc_bookr/screen/AppTheme/AppTheme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AnimatedGradientBackground extends StatelessWidget {
  final Widget child;

  const AnimatedGradientBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Base Gradient Layer
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xffE0F7FA), // Cyan 50
                Colors.white,
                Color(0xffE0F2F1), // Teal 50
              ],
            ),
          ),
        ),

        // Floating Cyan Orb 1 (Top Left)
        Positioned(
          top: -100,
          left: -50,
          child: Container(
            height: 350,
            width: 350,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Apptheme.accentBlue.withOpacity(0.12), // Cyan tint
              boxShadow: [
                BoxShadow(
                  color: Apptheme.accentBlue.withOpacity(0.12),
                  blurRadius: 100,
                  spreadRadius: 30,
                )
              ],
            ),
          )
              .animate(onPlay: (controller) => controller.repeat(reverse: true))
              .scale(
                  duration: 5.seconds,
                  begin: const Offset(1, 1),
                  end: const Offset(1.3, 1.3))
              .move(
                  duration: 7.seconds,
                  begin: const Offset(0, 0),
                  end: const Offset(30, 30)),
        ),

        // Floating Teal Orb 2 (Bottom Right)
        Positioned(
          bottom: -100,
          right: -50,
          child: Container(
            height: 400,
            width: 400,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Apptheme.primary.withOpacity(0.15), // Teal tint
              boxShadow: [
                BoxShadow(
                  color: Apptheme.primary.withOpacity(0.15),
                  blurRadius: 120,
                  spreadRadius: 40,
                )
              ],
            ),
          )
              .animate(onPlay: (controller) => controller.repeat(reverse: true))
              .scale(
                  duration: 6.seconds,
                  begin: const Offset(1, 1),
                  end: const Offset(1.4, 1.4))
              .move(
                  duration: 8.seconds,
                  begin: const Offset(0, 0),
                  end: const Offset(-30, -30)),
        ),

        // Content Layer
        child,
      ],
    );
  }
}
