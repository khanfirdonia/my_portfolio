import 'package:flutter/material.dart';
import '../models/student.dart';
import '../theme/app_colors.dart';
import '../widgets/app_button.dart';
import '../widgets/appear_animation.dart';
import '../widgets/planet.dart';
import '../widgets/student_avatar.dart';
import '../widgets/twinkle_star.dart';
import '../widgets/wave_background.dart';
import 'student_universe_page.dart';

class ActionChoicePage extends StatelessWidget {
  final Student student;
  final Color planetColor;

  const ActionChoicePage({
    super.key,
    required this.student,
    required this.planetColor,
  });

  void _showSoon(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_rounded),
            tooltip: 'Paramètres',
            onPressed: () => _showSoon(context, 'Paramètres : bientôt disponible'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: WaveBackground(
        child: SafeArea(
          child: Stack(
            children: [
              const Positioned(
                top: 90, right: 40,
                child: TwinkleStar(size: 20, color: AppColors.planetViolet),
              ),
              const Positioned(
                top: 170, left: 36,
                child: TwinkleStar(
                  size: 14,
                  color: AppColors.planetBlue,
                  duration: Duration(milliseconds: 1800),
                ),
              ),
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      const SizedBox(height: 56),

                      // ── Avatar (Hero) + planète qui arrive en vol (Hero) ──
                      SizedBox(
                        width: 170,
                        height: 160,
                        child: Stack(
                          clipBehavior: Clip.none,
                          alignment: Alignment.center,
                          children: [
                            Hero(
                              tag: 'avatar-${student.id}',
                              child: StudentAvatar(
                                student: student,
                                color: planetColor,
                                size: 140,
                              ),
                            ),
                            Positioned(
                              right: -30,
                              bottom: -6,
                              child: Hero(
                                tag: 'planet-${student.id}',
                                child: Planet(size: 56, color: planetColor),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // ── Nom et filière ──
                      AppearAnimation(
                        delay: const Duration(milliseconds: 200),
                        child: Column(
                          children: [
                            Text(
                              student.name,
                              style: const TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.w900,
                                color: AppColors.title,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              student.field,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppColors.text,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),

                      // ── Carte "Bienvenue" ──
                      AppearAnimation(
                        delay: const Duration(milliseconds: 350),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 20),
                          decoration: BoxDecoration(
                            color: AppColors.card,
                            borderRadius: BorderRadius.circular(22),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.title.withValues(alpha: 0.06),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.star_rounded, color: AppColors.star, size: 34),
                              SizedBox(width: 12),
                              Flexible(
                                child: Text(
                                  'Bienvenue dans votre univers !',
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.title,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),

                      // ── Bouton Explorer → Student Universe ──
                      AppearAnimation(
                        delay: const Duration(milliseconds: 500),
                        child: AppButton(
                          label: 'Explorer le portfolio',
                          icon: Icons.rocket_launch_rounded,
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => StudentUniversePage(
                                student: student,
                                planetColor: planetColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // ── Bouton Modifier → écran PIN (partie de Donia) ──
                      AppearAnimation(
                        delay: const Duration(milliseconds: 600),
                        child: AppButton(
                          label: 'Modifier mon portfolio',
                          icon: Icons.lock_rounded,
                          primary: false,
                          onPressed: () => _showSoon(context, 'Code PIN : partie de Donia'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}