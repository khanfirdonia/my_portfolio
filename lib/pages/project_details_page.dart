import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/github_project.dart';

class ProjectDetailsPage extends StatelessWidget {
  final GitHubProject project;
  final Color planetColor;

  const ProjectDetailsPage({
    super.key,
    required this.project,
    required this.planetColor,
  });

  Future<void> _openRepository(BuildContext context) async {
    var opened = false;

    try {
      opened = await launchUrl(
        Uri.parse(project.htmlUrl),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      opened = false;
    }

    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Impossible d’ouvrir ce dépôt GitHub.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final description = project.description?.trim();
    final date = project.updatedAt.toLocal();
    final updatedDate = '${date.day}/${date.month}/${date.year}';

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Détails du projet'),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        iconTheme: IconThemeData(color: planetColor),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 960),
              child: Card(
                color: Theme.of(context).colorScheme.surface,
                surfaceTintColor: Colors.transparent,
                elevation: 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        project.name,
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        description == null || description.isEmpty
                            ? 'Description non renseignée'
                            : description,
                        style: TextStyle(
                          fontSize: 16,
                          height: 1.6,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 24),
                      _infoRow(
                        context,
                        Icons.code_rounded,
                        project.language ?? 'Langage non renseigné',
                      ),
                      _infoRow(
                        context,
                        Icons.star_rounded,
                        '${project.stars} étoile(s) GitHub',
                      ),
                      _infoRow(
                        context,
                        Icons.update_rounded,
                        'Mis à jour le $updatedDate',
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Sujets GitHub',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (project.topics.isEmpty)
                        Text(
                          'Aucun sujet renseigné',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                        )
                      else
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          children: project.topics.map((topic) {
                            return Chip(
                              label: Text(topic),
                              labelStyle: TextStyle(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSecondary,
                              ),
                              backgroundColor: const Color(0xFFD8C7FF),
                              side: BorderSide.none,
                            );
                          }).toList(),
                        ),
                      const SizedBox(height: 24),
                      FilledButton.icon(
                        onPressed: () => _openRepository(context),
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF86CFF5),
                          foregroundColor: Theme.of(context)
                              .colorScheme
                              .onPrimary,
                        ),
                        icon: const Icon(Icons.open_in_new_rounded),
                        label: const Text('Voir sur GitHub'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoRow(BuildContext context, IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: planetColor, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 15,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
