import 'package:material_ui/material_ui.dart';

import '../models/student.dart';
import '../services/portfolio_service.dart';
import '../theme/app_colors.dart';
import '../widgets/app_button.dart';
import '../widgets/appear_animation.dart';
import '../widgets/planet.dart';
import '../widgets/student_avatar.dart';
import '../widgets/twinkle_star.dart';
import '../widgets/wave_background.dart';
import '../widgets/theme_toggle.dart';
import 'student_universe_page.dart';
import 'pin_page.dart';
import 'edit_portfolio_page.dart';

class ActionChoicePage extends StatefulWidget {
  final Student student;
  final Color planetColor;

  const ActionChoicePage({
    super.key,
    required this.student,
    required this.planetColor,
  });

  @override
  State<ActionChoicePage> createState() => _ActionChoicePageState();
}

class _ActionChoicePageState extends State<ActionChoicePage> {
  final PortfolioService _portfolioService = const PortfolioService();

  late Student _student;
  bool _openingEditor = false;

  @override
  void initState() {
    super.initState();

    _student = widget.student;
  }

  void _openUniverse() {
    if (_openingEditor) {
      return;
    }

    if (ModalRoute.of(context)?.isCurrent != true) {
      return;
    }

    final student = _student;

    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (context) => StudentUniversePage(
          student: student,
          planetColor: widget.planetColor,
        ),
      ),
    );
  }

  Future<void> _openEditor() async {
    if (_openingEditor) {
      return;
    }

    if (ModalRoute.of(context)?.isCurrent != true) {
      return;
    }

    final student = _student;

    setState(() {
      _openingEditor = true;
    });

    try {
      final validated = await Navigator.push<bool>(
        context,
        MaterialPageRoute<bool>(
          builder: (context) =>
              PinPage(student: student, planetColor: widget.planetColor),
        ),
      );

      if (!mounted || validated != true) {
        return;
      }

      if (ModalRoute.of(context)?.isCurrent != true) {
        return;
      }

      final updatedStudent = await Navigator.push<Student>(
        context,
        MaterialPageRoute<Student>(
          builder: (context) => EditPortfolioPage(
            student: student,
            planetColor: widget.planetColor,
          ),
        ),
      );

      if (!mounted) {
        return;
      }

      if (ModalRoute.of(context)?.isCurrent != true) {
        return;
      }

      final currentStudent =
          updatedStudent ?? await _portfolioService.loadStudent(student);

      if (!mounted) {
        return;
      }

      if (ModalRoute.of(context)?.isCurrent != true) {
        return;
      }

      setState(() {
        _student = currentStudent;
      });

      if (updatedStudent != null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Portfolio enregistré.')));
      }
    } catch (error) {
      if (!mounted) {
        return;
      }

      if (ModalRoute.of(context)?.isCurrent != true) {
        return;
      }

      final message = error is PortfolioException
          ? error.message
          : 'Impossible d’ouvrir l’éditeur. Réessaie.';

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    } finally {
      if (mounted) {
        setState(() {
          _openingEditor = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        actions: [
          const ThemeToggleButton(),
          IconButton(
            icon: const Icon(Icons.settings_rounded),
            tooltip: 'Réglages du portfolio',
            onPressed: _openingEditor ? null : _openEditor,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: WaveBackground(
        child: SafeArea(
          child: Stack(
            children: [
              const Positioned(
                top: 90,
                right: 40,
                child: TwinkleStar(size: 20, color: AppColors.planetViolet),
              ),
              const Positioned(
                top: 170,
                left: 36,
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

                      // Avatar et planète du profil
                      SizedBox(
                        width: 170,
                        height: 160,
                        child: Stack(
                          clipBehavior: Clip.none,
                          alignment: Alignment.center,
                          children: [
                            Hero(
                              tag: 'avatar-${_student.id}',
                              child: StudentAvatar(
                                student: _student,
                                color: widget.planetColor,
                                size: 140,
                              ),
                            ),
                            Positioned(
                              right: -30,
                              bottom: -6,
                              child: Hero(
                                tag: 'planet-${_student.id}',
                                child: Planet(
                                  size: 56,
                                  color: widget.planetColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Nom et spécialité
                      AppearAnimation(
                        delay: const Duration(milliseconds: 200),
                        child: Column(
                          children: [
                            Text(
                              _student.name,
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.w900,
                                color: AppColors.textOf(context),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _student.field,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textOf(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Carte de bienvenue
                      AppearAnimation(
                        delay: const Duration(milliseconds: 350),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            vertical: 22,
                            horizontal: 20,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.cardOf(context),
                            borderRadius: BorderRadius.circular(22),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.textOf(context)
                                    .withValues(alpha: 0.06),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.star_rounded,
                                color: AppColors.star,
                                size: 34,
                              ),
                              SizedBox(width: 12),
                              Flexible(
                                child: Text(
                                  'Bienvenue dans votre univers !',
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.textOf(context),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),

                      // Consultation libre du portfolio
                      AppearAnimation(
                        delay: const Duration(milliseconds: 500),
                        child: AppButton(
                          label: 'Explorer le portfolio',
                          icon: Icons.rocket_launch_rounded,
                          onPressed: _openUniverse,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Modification après validation du PIN
                      AppearAnimation(
                        delay: const Duration(milliseconds: 600),
                        child: AppButton(
                          label: _openingEditor
                              ? 'Ouverture…'
                              : 'Modifier mon portfolio',
                          icon: Icons.lock_rounded,
                          primary: false,
                          onPressed: _openEditor,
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
