import 'package:material_ui/material_ui.dart';

import '../models/skill.dart';
import '../theme/app_colors.dart';

class SkillBar extends StatelessWidget {
  final Skill skill;
  final IconData icon;
  final Color color; // couleur de l'icône
  final List<Color> barColors; // dégradé de la barre
  final bool roundIcon; // icône ronde (perso) ou carrée (technique)

  const SkillBar({
    super.key,
    required this.skill,
    required this.icon,
    required this.color,
    required this.barColors,
    this.roundIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardOf(context),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppColors.textOf(context).withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          // ── Icône ──
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              shape: roundIcon ? BoxShape.circle : BoxShape.rectangle,
              borderRadius: roundIcon ? null : BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 14),

          // ── Nom, pourcentage et barre animés ──
          Expanded(
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: skill.level / 100),
              duration: const Duration(milliseconds: 1600),
              curve: Curves.easeOutCubic,
              builder: (context, value, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            skill.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textOf(context),
                            ),
                          ),
                        ),
                        Text(
                          '${(value * 100).round()} %',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w900,
                            color: AppColors.textOf(context),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Container(
                        height: 10,
                        color: AppColors.backgroundOf(context),
                        alignment: Alignment.centerLeft,
                        child: FractionallySizedBox(
                          widthFactor: value,
                          heightFactor: 1,
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(colors: barColors),
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
