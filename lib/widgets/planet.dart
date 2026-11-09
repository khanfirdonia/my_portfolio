import 'package:flutter/material.dart';

class Planet extends StatelessWidget {
  final double size;     // diamètre de la planète
  final Color color;     // couleur principale
  final bool hasRing;    // avec ou sans anneau

  const Planet({
    super.key,
    required this.size,
    required this.color,
    this.hasRing = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size * 1.6,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // La planète
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                center: const Alignment(-0.4, -0.4),
                colors: [
                  Colors.white,
                  Color.lerp(color, Colors.white, 0.4)!,
                  color,
                  Color.lerp(color, Colors.black, 0.2)!,
                ],
                stops: const [0.0, 0.25, 0.6, 1.0],
              ),
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.4),
                  blurRadius: size * 0.3,
                  offset: Offset(0, size * 0.12),
                ),
              ],
            ),
          ),
          // L'anneau
          if (hasRing)
            Transform.rotate(
              angle: -0.3,
              child: Container(
                width: size * 1.55,
                height: size * 0.32,
                decoration: ShapeDecoration(
                  shape: OvalBorder(
                    side: BorderSide(
                      color: Color.lerp(color, Colors.white, 0.3)!,
                      width: size * 0.04,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}