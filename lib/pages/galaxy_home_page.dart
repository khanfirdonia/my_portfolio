import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../data/students_data.dart';
import '../widgets/appear_animation.dart';
import '../widgets/floating_planet.dart';
import '../widgets/planet_card.dart';
import '../widgets/twinkle_star.dart';
import '../widgets/wave_background.dart';
import 'action_choice_page.dart';

class GalaxyHomePage extends StatelessWidget {
  const GalaxyHomePage({super.key});

  static const List<Color> planetColors = [
    AppColors.planetBlue,
    AppColors.planetViolet,
  ];

  void _openUniverse(BuildContext context, int index) {
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 700),
        reverseTransitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (context, animation, secondaryAnimation) => ActionChoicePage(
          student: students[index],
          planetColor: planetColors[index],
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WaveBackground(
        child: SafeArea(
          child: Stack(
            children: [
              // ── Étoiles qui scintillent ──
              const Positioned(top: 40, left: 40,
                child: TwinkleStar(size: 16, color: AppColors.planetBlue)),
              const Positioned(top: 70, right: 36,
                child: TwinkleStar(size: 24, color: AppColors.planetBlue,
                  duration: Duration(milliseconds: 2000))),
              const Positioned(top: 200, left: 24,
                child: TwinkleStar(size: 18, color: AppColors.planetViolet,
                  duration: Duration(milliseconds: 1700))),
              const Positioned(top: 250, right: 30,
                child: TwinkleStar(size: 14, color: AppColors.planetViolet,
                  duration: Duration(milliseconds: 1300))),
              const Positioned(top: 520, left: 180,
                child: TwinkleStar(size: 12, color: AppColors.planetBlue,
                  duration: Duration(milliseconds: 1100))),
              const Positioned(bottom: 260, right: 50,
                child: TwinkleStar(size: 16, color: AppColors.planetBlue,
                  duration: Duration(milliseconds: 1900))),

              // ── Contenu ──
              Positioned.fill(
                child: Column(
                  children: [
                    const SizedBox(height: 8),
                    const AppearAnimation(
                      child: FloatingPlanet(
                        size: 90,
                        color: AppColors.planetBlue,
                        distance: 6,
                      ),
                    ),
                    const AppearAnimation(
                      delay: Duration(milliseconds: 150),
                      child: Column(
                        children: [
                          Text(
                            'MyPortfolio\nUniverse',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 34,
                              height: 1.1,
                              fontWeight: FontWeight.w900,
                              color: AppColors.title,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Deux univers. Deux talents.',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.text,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),

                    // ── Les deux grandes planètes sur leur nuage ──
                    AppearAnimation(
                      delay: const Duration(milliseconds: 300),
                      child: SizedBox(
                        height: 230,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Positioned(
                              left: -20,
                              right: -20,
                              bottom: 0,
                              height: 110,
                              child: DecoratedBox(
                                decoration: ShapeDecoration(
                                  color: AppColors.waveBlue.withValues(alpha: 0.35),
                                  shape: const OvalBorder(),
                                ),
                              ),
                            ),
                            const Positioned(
                              left: 0,
                              top: 30,
                              child: FloatingPlanet(
                                size: 140,
                                color: AppColors.planetBlue,
                              ),
                            ),
                            const Positioned(
                              right: 0,
                              top: 50,
                              child: FloatingPlanet(
                                size: 112,
                                color: AppColors.planetViolet,
                                duration: Duration(milliseconds: 3800),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Spacer(),

                    const AppearAnimation(
                      delay: Duration(milliseconds: 450),
                      child: Text(
                        'Choisissez votre planète :',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: AppColors.title,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    AppearAnimation(
                      delay: const Duration(milliseconds: 600),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Row(
                          children: [
                            Expanded(
                              child: PlanetCard(
                                name: students[0].name,
                                color: planetColors[0],
                                heroTag: 'planet-${students[0].id}',
                                onTap: () => _openUniverse(context, 0),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: PlanetCard(
                                name: students[1].name,
                                color: planetColors[1],
                                heroTag: 'planet-${students[1].id}',
                                onTap: () => _openUniverse(context, 1),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 56),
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