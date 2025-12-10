import 'package:flutter/material.dart';

class BreathingCircleAnimation extends StatelessWidget {
  // This widget is controlled by an animation from its parent screen.
  final Animation<double> animation;

  const BreathingCircleAnimation({Key? key, required this.animation})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    // AnimatedBuilder efficiently rebuilds the widget when the animation value changes.
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        // We use a Tween to map the animation's 0.0-1.0 value to a visual scale.
        // The circle will scale from 60% of its size to 100%.
        final scale = 0.6 + (0.4 * animation.value);

        return Transform.scale(
          scale: scale,
          child: Container(
            width: 250,
            height: 250,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              // Use a radial gradient to create a soft, glowing effect.
              gradient: RadialGradient(
                colors: [
                  const Color(0xFF8B79DA).withOpacity(0.5),
                  const Color(0xFF8B79DA).withOpacity(0.0),
                ],
                stops: const [0.5, 1.0],
              ),
            ),
          ),
        );
      },
    );
  }
}