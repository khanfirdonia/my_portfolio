import 'package:material_ui/material_ui.dart';

import '../models/skill.dart';
import '../models/student.dart';
import '../theme/app_colors.dart';
import '../widgets/appear_animation.dart';
import '../widgets/skill_bar.dart';
import '../widgets/twinkle_star.dart';
import '../widgets/wave_background.dart';

class SkillsPage extends StatelessWidget {
  final Student student;
  final Color planetColor;

  const SkillsPage({
    super.key,
    required this.student,
    required this.planetColor,
  });

  // Icône selon le nom de la compétence
  static const Map<String, IconData> _icons = {
    'Flutter': Icons.flutter_dash,
    'Dart': Icons.code_rounded,
    'Firebase': Icons.local_fire_department_rounded,
    "Travail d'équipe": Icons.groups_rounded,
    'Créativité': Icons.lightbulb_rounded,
    'Résolution de problèmes': Icons.psychology_rounded,
  };

  IconData _iconFor(Skill skill) {
    return _icons[skill.name] ??
        (skill.isTechnical ? Icons.code_rounded : Icons.auto_awesome_rounded);
  }

  @override
  Widget build(BuildContext context) {
    final List<Skill> technical = student.technicalSkills;
    final List<Skill> personal = student.personalSkills;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        title: Text(
          'Skills',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w900,
            color: AppColors.textOf(context),
          ),
        ),
      ),
      body: WaveBackground(
        child: SafeArea(
          child: Stack(
            children: [
              const Positioned(
                top: 80,
                right: 40,
                child: TwinkleStar(size: 18, color: AppColors.planetViolet),
              ),
              const Positioned(
                bottom: 120,
                right: 60,
                child: TwinkleStar(
                  size: 14,
                  color: AppColors.planetBlue,
                  duration: Duration(milliseconds: 1700),
                ),
              ),
              Positioned.fill(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    24,
                    kToolbarHeight + 8,
                    24,
                    40,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── Compétences techniques ──
                      AppearAnimation(
                        child: _sectionTitle(
                          context,
                          'Compétences techniques',
                          technical.length,
                        ),
                      ),
                      const SizedBox(height: 14),
                      if (technical.isEmpty)
                        Text(
                          'Aucune compétence technique pour le moment.',
                          style: TextStyle(color: AppColors.textOf(context)),
                        ),
                      for (int i = 0; i < technical.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: AppearAnimation(
                            delay: Duration(milliseconds: 100 + i * 100),
                            child: SkillBar(
                              skill: technical[i],
                              icon: _iconFor(technical[i]),
                              color: AppColors.barBlue,
                              barColors: const [
                                AppColors.planetBlue,
                                AppColors.barBlue,
                              ],
                            ),
                          ),
                        ),
                      const SizedBox(height: 20),

                      // ── Compétences personnelles ──
                      AppearAnimation(
                        delay: const Duration(milliseconds: 300),
                        child: _sectionTitle(
                          context,
                          'Compétences personnelles',
                          personal.length,
                        ),
                      ),
                      const SizedBox(height: 14),
                      if (personal.isEmpty)
                        Text(
                          'Aucune compétence personnelle pour le moment.',
                          style: TextStyle(color: AppColors.textOf(context)),
                        ),
                      for (int i = 0; i < personal.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: AppearAnimation(
                            delay: Duration(milliseconds: 400 + i * 100),
                            child: SkillBar(
                              skill: personal[i],
                              icon: _iconFor(personal[i]),
                              color: AppColors.purple,
                              barColors: const [
                                AppColors.barLight,
                                AppColors.planetBlue,
                              ],
                              roundIcon: true,
                            ),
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

  // Titre de section avec un petit compteur
  Widget _sectionTitle(BuildContext context, String title, int count) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w900,
            color: AppColors.textOf(context),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: planetColor.withValues(alpha: 0.18),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            '$count',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: AppColors.textOf(context),
            ),
          ),
        ),
      ],
    );
  }
}
