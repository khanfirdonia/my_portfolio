import 'package:flutter/material.dart';
import '../models/student.dart';
import '../theme/app_colors.dart';
import '../widgets/appear_animation.dart';
import '../widgets/timeline_item.dart';
import '../widgets/twinkle_star.dart';
import '../widgets/wave_background.dart';

class AcademicJourneyPage extends StatelessWidget {
  final Student student;
  final Color planetColor;

  const AcademicJourneyPage({
    super.key,
    required this.student,
    required this.planetColor,
  });

  @override
  Widget build(BuildContext context) {
    final steps = student.academicSteps;

    // Une couleur par point de la frise (on boucle si plus de 3 étapes)
    final List<Color> dotColors = [planetColor, AppColors.purple, AppColors.teal];

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        title: const Text(
          'Academic Journey',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w900,
            color: AppColors.title,
          ),
        ),
      ),
      body: WaveBackground(
        child: SafeArea(
          child: Stack(
            children: [
              const Positioned(
                top: 90, right: 40,
                child: TwinkleStar(size: 18, color: AppColors.planetViolet),
              ),
              const Positioned(
                bottom: 200, left: 24,
                child: TwinkleStar(
                  size: 14,
                  color: AppColors.planetBlue,
                  duration: Duration(milliseconds: 1700),
                ),
              ),

              // ── Toque de diplômé (décoration) ──
              Positioned(
                right: 24,
                bottom: 40,
                child: AppearAnimation(
                  delay: const Duration(milliseconds: 600),
                  child: Icon(
                    Icons.school_rounded,
                    size: 96,
                    color: planetColor.withValues(alpha: 0.35),
                  ),
                ),
              ),

              // ── Contenu ──
              Positioned.fill(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: kToolbarHeight + 8),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: AppearAnimation(
                        child: Text(
                          'Le parcours de ${student.name}  ·  ${steps.length} étape(s)',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColors.text,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.fromLTRB(20, 0, 24, 140),
                        itemCount: steps.length,
                        itemBuilder: (context, index) {
                          return AppearAnimation(
                            delay: Duration(milliseconds: 150 + index * 150),
                            child: TimelineItem(
                              step: steps[index],
                              color: dotColors[index % dotColors.length],
                              isFirst: index == 0,
                              isLast: index == steps.length - 1,
                            ),
                          );
                        },
                      ),
                    ),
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