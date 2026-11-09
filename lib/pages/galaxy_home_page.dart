import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../data/students_data.dart';
import '../widgets/planet.dart';
import '../widgets/planet_card.dart';
import '../widgets/wave_background.dart';

class GalaxyHomePage extends StatelessWidget {
  const GalaxyHomePage({super.key});

  // Une couleur de planète par étudiante (même ordre que la liste students)
  static const List<Color> planetColors = [
    AppColors.planetBlue,
    AppColors.planetViolet,
  ];

  void _openUniverse(BuildContext context, int index) {
    // Temporaire : la vraie navigation arrive à l'étape 5
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Univers de ${students[index].name}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WaveBackground(
        child: SafeArea(
          child: Stack(
            children: [
              // Petites étoiles décoratives
              const Positioned(
                top: 150, left: 30,
                child: Icon(Icons.auto_awesome, size: 18, color: AppColors.planetViolet),
              ),
              const Positioned(
                top: 60, right: 40,
                child: Icon(Icons.auto_awesome, size: 22, color: AppColors.planetBlue),
              ),
              const Positioned(
                top: 330, right: 28,
                child: Icon(Icons.auto_awesome, size: 14, color: AppColors.planetBlue),
              ),

              // Contenu principal
              Positioned.fill(
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    const Planet(size: 80, color: AppColors.planetBlue),
                    const SizedBox(height: 12),
                    const Text(
                      'MyPortfolio\nUniverse',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 32,
                        height: 1.1,
                        fontWeight: FontWeight.w800,
                        color: AppColors.title,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Deux univers. Deux talents.',
                      style: TextStyle(fontSize: 15, color: AppColors.text),
                    ),
                    const SizedBox(height: 28),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Planet(size: 110, color: AppColors.planetBlue),
                        Planet(size: 95, color: AppColors.planetViolet),
                      ],
                    ),
                    const Spacer(),
                    const Text(
                      'Choisissez votre planète :',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColors.title,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Row(
                        children: [
                          Expanded(
                            child: PlanetCard(
                              name: students[0].name,
                              color: planetColors[0],
                              onTap: () => _openUniverse(context, 0),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: PlanetCard(
                              name: students[1].name,
                              color: planetColors[1],
                              onTap: () => _openUniverse(context, 1),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 48),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}