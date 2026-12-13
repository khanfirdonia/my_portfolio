import 'package:material_ui/material_ui.dart';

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

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Card(
            color: AppColors.cardOf(context),
            surfaceTintColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.school_outlined, size: 56, color: planetColor),
                  const SizedBox(height: 16),
                  Text(
                    'Aucune formation',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textOf(context),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Le parcours académique n’a pas encore été renseigné.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      height: 1.5,
                      color: AppColors.textOf(context),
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

  @override
  Widget build(BuildContext context) {
    final steps = student.academicSteps;

    final dotColors = [planetColor, AppColors.lilac, AppColors.teal];

    final countLabel = steps.length == 1 ? 'formation' : 'formations';

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        title: Text(
          'Academic Journey',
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
                top: 90,
                right: 40,
                child: TwinkleStar(size: 18, color: AppColors.planetViolet),
              ),
              const Positioned(
                bottom: 200,
                left: 24,
                child: TwinkleStar(
                  size: 14,
                  color: AppColors.planetBlue,
                  duration: Duration(milliseconds: 1700),
                ),
              ),
              Positioned(
                right: 24,
                bottom: 40,
                child: AppearAnimation(
                  delay: const Duration(milliseconds: 600),
                  child: Icon(
                    Icons.school_rounded,
                    size: 96,
                    color: planetColor.withValues(alpha: 0.25),
                  ),
                ),
              ),
              Positioned.fill(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: kToolbarHeight + 8),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: AppearAnimation(
                        child: Text(
                          'Le parcours de ${student.name}'
                          ' · ${steps.length} $countLabel',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textOf(context),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Expanded(
                      child: steps.isEmpty
                          ? _buildEmptyState(context)
                          : ListView.builder(
                              padding: const EdgeInsets.fromLTRB(
                                20,
                                0,
                                24,
                                140,
                              ),
                              itemCount: steps.length,
                              itemBuilder: (context, index) {
                                final animationIndex = index < 5 ? index : 5;

                                return AppearAnimation(
                                  delay: Duration(
                                    milliseconds: 150 + animationIndex * 100,
                                  ),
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
