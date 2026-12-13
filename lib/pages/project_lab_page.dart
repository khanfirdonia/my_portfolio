import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/github_project.dart';
import '../models/student.dart';
import '../services/github_api.dart';
import 'project_details_page.dart';

class ProjectLabPage extends StatefulWidget {
  final Student student;
  final Color planetColor;

  const ProjectLabPage({
    super.key,
    required this.student,
    required this.planetColor,
  });

  @override
  State<ProjectLabPage> createState() => _ProjectLabPageState();
}

class _ProjectLabPageState extends State<ProjectLabPage> {
  late Future<List<GitHubProject>> _projectsFuture;

  @override
  void initState() {
    super.initState();

    _projectsFuture = fetchGitHubProjects(widget.student.github);
  }

  @override
  void didUpdateWidget(covariant ProjectLabPage oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.student.github != widget.student.github) {
      _projectsFuture = fetchGitHubProjects(widget.student.github);
    }
  }

  void _reload() {
    setState(() {
      _projectsFuture = fetchGitHubProjects(widget.student.github);
    });
  }

  void _openProjectDetails(GitHubProject project) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProjectDetailsPage(
          project: project,
          planetColor: widget.planetColor,
        ),
      ),
    );
  }

  Future<void> _openRepository(GitHubProject project) async {
    var opened = false;

    try {
      opened = await launchUrl(
        Uri.parse(project.htmlUrl),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      opened = false;
    }

    if (!opened && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Impossible d’ouvrir ce dépôt GitHub.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<GitHubProject>>(
      future: _projectsFuture,
      builder: (context, snapshot) {
        final loading = snapshot.connectionState != ConnectionState.done;

        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: AppBar(
            title: const Text('Project Lab'),
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            foregroundColor: Theme.of(context).colorScheme.onSurface,
            iconTheme: IconThemeData(color: widget.planetColor),
            actions: [
              IconButton(
                tooltip: 'Actualiser les projets',
                onPressed: loading ? null : _reload,
                icon: const Icon(Icons.refresh_rounded),
              ),
            ],
          ),
          body: _buildContent(snapshot),
        );
      },
    );
  }

  Widget _buildContent(AsyncSnapshot<List<GitHubProject>> snapshot) {
    if (snapshot.connectionState != ConnectionState.done) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFF86CFF5)),
      );
    }

    if (snapshot.hasError) {
      final error = snapshot.error;
      final message = error is GitHubApiException
          ? error.message
          : 'Impossible de charger les projets. Réessaie.';

      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _reload,
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF86CFF5),
                  foregroundColor: Theme.of(context).colorScheme.onPrimary,
                ),
                child: const Text('Réessayer'),
              ),
            ],
          ),
        ),
      );
    }

    final projects = snapshot.data ?? const <GitHubProject>[];

    if (projects.isEmpty) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Ce compte GitHub ne contient aucun dépôt public.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
          ),
        ),
      );
    }

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 960),
        child: ListView.separated(
          padding: const EdgeInsets.all(20),
          itemCount: projects.length,
          separatorBuilder: (context, index) {
            return const SizedBox(height: 12);
          },
          itemBuilder: (context, index) {
            return _buildProjectCard(projects[index]);
          },
        ),
      ),
    );
  }

  Widget _buildProjectCard(GitHubProject project) {
    final date = project.updatedAt.toLocal();
    final updatedDate = '${date.day}/${date.month}/${date.year}';
    final description = project.description?.trim();

    return Card(
      color: Theme.of(context).colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              project.name,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              description == null || description.isEmpty
                  ? 'Description non renseignée'
                  : description,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurface,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 16,
              runSpacing: 8,
              children: [
                Text(project.language ?? 'Langage non renseigné'),
                Text('★ ${project.stars}'),
                Text('Mis à jour le $updatedDate'),
              ],
            ),
            if (project.topics.isNotEmpty) ...[
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: project.topics.map((topic) {
                  return Chip(
                    label: Text(topic),
                    backgroundColor: const Color(0xFFD8C7FF),
                    side: BorderSide.none,
                  );
                }).toList(),
              ),
            ],
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: Wrap(
                alignment: WrapAlignment.end,
                spacing: 8,
                runSpacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: () => _openProjectDetails(project),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Theme.of(context).colorScheme.onSurface,
                      side: const BorderSide(color: Color(0xFFD8C7FF)),
                    ),
                    icon: const Icon(Icons.visibility_outlined),
                    label: const Text('Voir les détails'),
                  ),
                  TextButton.icon(
                    onPressed: () => _openRepository(project),
                    style: TextButton.styleFrom(
                      foregroundColor: Theme.of(context).colorScheme.onSurface,
                    ),
                    icon: const Icon(Icons.open_in_new_rounded),
                    label: const Text('Voir sur GitHub'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
