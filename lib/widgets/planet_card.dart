import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'planet.dart';

class PlanetCard extends StatefulWidget {
  final String name;
  final Color color;
  final VoidCallback onTap;

  const PlanetCard({
    super.key,
    required this.name,
    required this.color,
    required this.onTap,
  });

  @override
  State<PlanetCard> createState() => _PlanetCardState();
}

class PlanetCard extends StatefulWidget {
  final String name;
  final Color color;
  final String heroTag;      // ← nouveau
  final VoidCallback onTap;

  const PlanetCard({
    super.key,
    required this.name,
    required this.color,
    required this.heroTag,   // ← nouveau
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _pressed ? 0.94 : 1.0,
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeOut,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: widget.color.withValues(alpha: 0.25),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(24),
            onTap: widget.onTap,
            onHighlightChanged: (isPressed) {
              setState(() => _pressed = isPressed);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                    Hero(tag: widget.heroTag,
                    child: Planet(size: 56, color: widget.color),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    widget.name,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: AppColors.title,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}