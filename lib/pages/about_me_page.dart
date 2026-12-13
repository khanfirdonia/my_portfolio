import 'package:material_ui/material_ui.dart';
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

  Future<void> _open(BuildContext context, String address) async {
    var opened = false;

    try {
      final uri = Uri.tryParse(address);

      final validWebUrl =
          uri != null &&
          (uri.scheme == 'https' || uri.scheme == 'http') &&
          uri.host.isNotEmpty;

      final validEmail = uri != null && uri.scheme == 'mailto';

      if (uri != null && (validWebUrl || validEmail)) {
        opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } catch (_) {
      opened = false;
    }

    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Impossible d’ouvrir ce lien.')),
      );
    }
  }

  IconData _iconForLink(String name) {
    switch (name.trim().toLowerCase()) {
      case 'github':
        return Icons.code_rounded;
      case 'linkedin':
        return Icons.work_rounded;
      default:
        return Icons.link_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final links = student.socialLinks;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        title: Text(
          'About Me',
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
                top: 110,
                left: 40,
                child: TwinkleStar(size: 16, color: AppColors.planetBlue),
              ),
              const Positioned(
                top: 80,
                right: 50,
                child: TwinkleStar(
                  size: 20,
                  color: AppColors.planetViolet,
                  duration: Duration(milliseconds: 1900),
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
                    children: [
                      Hero(
                        tag: 'avatar-${student.id}',
                        child: StudentAvatar(
                          student: student,
                          color: planetColor,
                          size: 160,
                        ),
                      ),
                      const SizedBox(height: 16),
                      AppearAnimation(
                        child: Column(
                          children: [
                            Text(
                              student.name,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.w900,
                                color: AppColors.textOf(context),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              student.field,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textOf(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      AppearAnimation(
                        delay: const Duration(milliseconds: 150),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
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
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.format_quote_rounded,
                                    color: planetColor,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Qui suis-je ?',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w900,
                                      color: AppColors.textOf(context),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text(
                                student.bio,
                                style: TextStyle(
                                  fontSize: 15,
                                  height: 1.6,
                                  color: AppColors.textOf(context),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      AppearAnimation(
                        delay: const Duration(milliseconds: 300),
                        child: ContactTile(
                          icon: Icons.mail_rounded,
                          label: student.email,
                          color: AppColors.primary,
                          onTap: () => _open(
                            context,
                            Uri(
                              scheme: 'mailto',
                              path: student.email,
                            ).toString(),
                          ),
                        ),
                      ),
                      for (final link in links) ...[
                        const SizedBox(height: 12),
                        AppearAnimation(
                          child: ContactTile(
                            icon: _iconForLink(link.name),
                            label: '${link.name} · ${link.url}',
                            color: planetColor,
                            onTap: () => _open(context, link.url),
                          ),
                        ),
                      ],
                      if (links.isEmpty) ...[
                        const SizedBox(height: 16),
                        Text(
                          'Aucun lien social renseigné.',
                          style: TextStyle(color: AppColors.textOf(context)),
                        ),
                      ],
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
