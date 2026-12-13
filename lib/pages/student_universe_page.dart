import 'package:material_ui/material_ui.dart';

import '../widgets/theme_toggle.dart';

import '../models/student.dart';
import '../theme/app_colors.dart';
import '../widgets/appear_animation.dart';
import '../widgets/planet.dart';
import '../widgets/section_card.dart';
import '../widgets/student_avatar.dart';
import '../widgets/twinkle_star.dart';
import '../widgets/wave_background.dart';
import 'about_me_page.dart';
import 'academic_journey_page.dart';
import 'skills_page.dart';
import 'project_lab_page.dart';

class StudentUniversePage extends StatelessWidget {
  final Student student;
  final Color planetColor;

  const StudentUniversePage({
    super.key,
    required this.student,
    required this.planetColor,
  });

  // Navigation vers les sections
  void _openAboutMe(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            AboutMePage(student: student, planetColor: planetColor),
      ),
    );
  }

  void _openAcademicJourney(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            AcademicJourneyPage(student: student, planetColor: planetColor),
      ),
    );
  }

  void _openSkills(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            SkillsPage(student: student, planetColor: planetColor),
      ),
    );
  }

  void _openProjectLab(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ProjectLabPage(student: student, planetColor: planetColor),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        centerTitle: false,
        titleSpacing: 12,
        title: Row(
          children: [
            Planet(size: 26, color: planetColor),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                'Student Universe',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: AppColors.textOf(context),
                ),
              ),
            ),
          ],
        ),
        actions: [
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu_rounded),
              tooltip: 'Menu',
              onPressed: () => Scaffold.of(context).openEndDrawer(),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      endDrawer: _buildDrawer(context),
      body: WaveBackground(
        child: SafeArea(
          child: Stack(
            children: [
              const Positioned(
                top: 70,
                right: 30,
                child: TwinkleStar(size: 16, color: AppColors.planetViolet),
              ),
              const Positioned(
                bottom: 140,
                left: 30,
                child: TwinkleStar(
                  size: 14,
                  color: AppColors.planetBlue,
                  duration: Duration(milliseconds: 1800),
                ),
              ),
              Positioned.fill(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    24,
                    kToolbarHeight + 8,
                    24,
                    32,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Avatar et informations du profil
                      Row(
                        children: [
                          Hero(
                            tag: 'avatar-${student.id}',
                            child: StudentAvatar(
                              student: student,
                              color: planetColor,
                              size: 84,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: AppearAnimation(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    student.name,
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w900,
                                      color: AppColors.textOf(context),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    student.field,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.textOf(context),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),

                      // Biographie
                      AppearAnimation(
                        delay: const Duration(milliseconds: 150),
                        child: Text(
                          student.bio,
                          style: TextStyle(
                            fontSize: 15,
                            height: 1.5,
                            color: AppColors.textOf(context),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Grille des quatre sections
                      AppearAnimation(
                        delay: const Duration(milliseconds: 300),
                        child: GridView.count(
                          crossAxisCount: 2,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          children: [
                            SectionCard(
                              label: 'About Me',
                              icon: Icons.person_rounded,
                              color: AppColors.primary,
                              onTap: () => _openAboutMe(context),
                            ),
                            SectionCard(
                              label: 'Academic\nJourney',
                              icon: Icons.school_rounded,
                              color: AppColors.textOf(context),
                              onTap: () => _openAcademicJourney(context),
                            ),
                            SectionCard(
                              label: 'Skills',
                              icon: Icons.star_rounded,
                              color: AppColors.purple,
                              onTap: () => _openSkills(context),
                            ),
                            SectionCard(
                              label: 'Project Lab',
                              icon: Icons.folder_rounded,
                              color: AppColors.barBlue,
                              onTap: () => _openProjectLab(context),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),

                      // Bouton de retour
                      AppearAnimation(
                        delay: const Duration(milliseconds: 450),
                        child: Center(
                          child: ElevatedButton.icon(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.arrow_back_rounded),
                            label: const Text(
                              'Retour',
                              style: TextStyle(fontWeight: FontWeight.w800),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.cardOf(context),
                              foregroundColor: AppColors.textOf(context),
                              elevation: 4,
                              shadowColor: AppColors.textOf(context)
                                  .withValues(alpha: 0.2),
                              shape: const StadiumBorder(),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 28,
                                vertical: 14,
                              ),
                            ),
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

  // Menu latéral
  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.backgroundOf(context),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  StudentAvatar(student: student, color: planetColor, size: 56),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      student.name,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: AppColors.textOf(context),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(),
            _drawerItem(
              context,
              Icons.person_rounded,
              'About Me',
              () => _openAboutMe(context),
            ),
            _drawerItem(
              context,
              Icons.school_rounded,
              'Academic Journey',
              () => _openAcademicJourney(context),
            ),
            _drawerItem(
              context,
              Icons.star_rounded,
              'Skills',
              () => _openSkills(context),
            ),
            _drawerItem(
              context,
              Icons.folder_rounded,
              'Project Lab',
              () => _openProjectLab(context),
            ),
            const ThemeSwitchTile(),
            const Spacer(),
            const Divider(),
            ListTile(
              leading: const Icon(
                Icons.public_rounded,
                color: AppColors.primary,
              ),
              title: Text(
                'Retour à la galaxie',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textOf(context),
                ),
              ),
              onTap: () =>
                  Navigator.popUntil(context, (route) => route.isFirst),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(
    BuildContext context,
    IconData icon,
    String label,
    VoidCallback action,
  ) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(
        label,
        style: TextStyle(
          fontWeight: FontWeight.w700,
          color: AppColors.textOf(context),
        ),
      ),
      onTap: () {
        Navigator.pop(context);
        action();
      },
    );
  }
}
