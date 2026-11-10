import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/student.dart';
import '../theme/app_colors.dart';
import '../widgets/appear_animation.dart';
import '../widgets/contact_tile.dart';
import '../widgets/student_avatar.dart';
import '../widgets/twinkle_star.dart';
import '../widgets/wave_background.dart';

class AboutMePage extends StatelessWidget {
  final Student student;
  final Color planetColor;

  const AboutMePage({
    super.key,
    required this.student,
    required this.planetColor,
  });

  // Ouvre un lien (web ou mail). Affiche un message si ça échoue.
  Future<void> _open(BuildContext context, String link) async {
    bool opened = false;
    try {
      opened = await launchUrl(
        Uri.parse(link),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      opened = false;
    }

    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Impossible d'ouvrir ce lien")),
      );
    }
  }

  // "linkedin.com/in/x" -> "https://linkedin.com/in/x"
  String _withHttps(String address) {
    return address.startsWith('http') ? address : 'https://$address';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        title: const Text(
          'About Me',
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
                top: 110, left: 40,
                child: TwinkleStar(size: 16, color: AppColors.planetBlue),
              ),
              const Positioned(
                top: 80, right: 50,
                child: TwinkleStar(
                  size: 20,
                  color: AppColors.planetViolet,
                  duration: Duration(milliseconds: 1900),
                ),
              ),
              Positioned.fill(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, kToolbarHeight + 8, 24, 32),
                  child: Column(
                    children: [
                      // ── Grand avatar (Hero) ──
                      Hero(
                        tag: 'avatar-${student.id}',
                        child: StudentAvatar(
                          student: student,
                          color: planetColor,
                          size: 160,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // ── Nom et filière ──
                      AppearAnimation(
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
                      const SizedBox(height: 24),

                      // ── Bio ──
                      AppearAnimation(
                        delay: const Duration(milliseconds: 150),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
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
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.format_quote_rounded, color: planetColor),
                                  const SizedBox(width: 8),
                                  const Text(
                                    'Qui suis-je ?',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w900,
                                      color: AppColors.title,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text(
                                student.bio,
                                style: const TextStyle(
                                  fontSize: 15,
                                  height: 1.6,
                                  color: AppColors.text,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // ── Contacts ──
                      AppearAnimation(
                        delay: const Duration(milliseconds: 300),
                        child: ContactTile(
                          icon: Icons.mail_rounded,
                          label: student.email,
                          color: AppColors.primary,
                          onTap: () => _open(context, 'mailto:${student.email}'),
                        ),
                      ),
                      const SizedBox(height: 12),
                      AppearAnimation(
                        delay: const Duration(milliseconds: 380),
                        child: ContactTile(
                          icon: Icons.code_rounded,
                          label: 'github.com/${student.github}',
                          color: AppColors.title,
                          onTap: () => _open(context, 'https://github.com/${student.github}'),
                        ),
                      ),
                      const SizedBox(height: 12),
                      AppearAnimation(
                        delay: const Duration(milliseconds: 460),
                        child: ContactTile(
                          icon: Icons.work_rounded,
                          label: student.linkedin,
                          color: AppColors.barBlue,
                          onTap: () => _open(context, _withHttps(student.linkedin)),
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