import 'package:material_ui/material_ui.dart';

import '../models/skill.dart';
import '../models/student.dart';
import '../services/portfolio_service.dart';
import 'skill_form_page.dart';

class EditSkillsPage extends StatefulWidget {
  final Student student;
  final Color planetColor;

  const EditSkillsPage({
    super.key,
    required this.student,
    required this.planetColor,
  });

  @override
  State<EditSkillsPage> createState() => _EditSkillsPageState();
}

class _EditSkillsPageState extends State<EditSkillsPage> {
  final PortfolioService _portfolioService = const PortfolioService();

  late Future<Student> _studentFuture;

  List<Skill> _skills = <Skill>[];

  bool _hasChanges = false;
  bool _isSaving = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();

    _studentFuture = _loadStudent();
  }

  Future<Student> _loadStudent() async {
    final student = await _portfolioService.loadStudent(widget.student);

    if (mounted) {
      _skills = List<Skill>.of(student.skills);
      _hasChanges = false;
    }

    return student;
  }

  void _retryLoad() {
    setState(() {
      _errorMessage = null;
      _studentFuture = _loadStudent();
    });
  }

  Future<void> _openSkillForm({int? index}) async {
    if (_isSaving || ModalRoute.of(context)?.isCurrent != true) {
      return;
    }

    final initialSkill = index == null ? null : _skills[index];

    final skill = await Navigator.push<Skill>(
      context,
      MaterialPageRoute<Skill>(
        builder: (context) =>
            SkillFormPage(skill: initialSkill, planetColor: widget.planetColor),
      ),
    );

    if (!mounted || skill == null) {
      return;
    }

    if (ModalRoute.of(context)?.isCurrent != true) {
      return;
    }

    setState(() {
      if (index == null) {
        _skills.add(skill);
      } else {
        _skills[index] = skill;
      }

      _hasChanges = true;
      _errorMessage = null;
    });
  }

  Future<void> _deleteSkill(int index) async {
    if (_isSaving || ModalRoute.of(context)?.isCurrent != true) {
      return;
    }

    final skill = _skills[index];

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Supprimer une compétence'),
          content: Text('Retirer « ${skill.name} » de la liste ?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(false);
              },
              child: const Text('Annuler'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(true);
              },
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.error,
                foregroundColor: Theme.of(context).colorScheme.onError,
              ),
              child: const Text('Supprimer'),
            ),
          ],
        );
      },
    );

    if (!mounted || confirmed != true) {
      return;
    }

    if (ModalRoute.of(context)?.isCurrent != true) {
      return;
    }

    setState(() {
      _skills.removeAt(index);
      _hasChanges = true;
      _errorMessage = null;
    });
  }

  Future<void> _save(Student loadedStudent) async {
    if (_isSaving || !_hasChanges) {
      return;
    }

    if (ModalRoute.of(context)?.isCurrent != true) {
      return;
    }

    final skillsToSave = List<Skill>.of(_skills);

    setState(() {
      _isSaving = true;
      _errorMessage = null;
    });

    try {
      final currentStudent = await _portfolioService.loadStudent(loadedStudent);

      final updatedStudent = currentStudent.copyWith(skills: skillsToSave);

      await _portfolioService.saveStudent(updatedStudent);

      if (!mounted) {
        return;
      }

      if (ModalRoute.of(context)?.isCurrent != true) {
        return;
      }

      setState(() {
        _hasChanges = false;
      });

      Navigator.of(context).pop<Student>(updatedStudent);
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _errorMessage = error is PortfolioException
            ? error.message
            : 'Impossible d’enregistrer les compétences. Réessaie.';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Student>(
      future: _studentFuture,
      builder: (context, snapshot) {
        final ready =
            snapshot.connectionState == ConnectionState.done &&
            snapshot.hasData &&
            !snapshot.hasError;

        return PopScope<Student>(
          canPop: !_isSaving,
          child: Scaffold(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            appBar: AppBar(
              title: const Text('Modifier les compétences'),
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              foregroundColor: Theme.of(context).colorScheme.onSurface,
              leading: IconButton(
                tooltip: 'Retour',
                onPressed: _isSaving
                    ? null
                    : () => Navigator.of(context).maybePop<Student>(),
                icon: Icon(Icons.arrow_back_rounded, color: widget.planetColor),
              ),
              actions: [
                IconButton(
                  tooltip: 'Ajouter une compétence',
                  onPressed: ready && !_isSaving
                      ? () => _openSkillForm()
                      : null,
                  icon: const Icon(Icons.add_rounded),
                ),
              ],
            ),
            body: SafeArea(
              child: Column(
                children: [
                  if (_errorMessage != null)
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        _errorMessage!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ),
                  Expanded(child: _buildContent(snapshot)),
                ],
              ),
            ),
            bottomNavigationBar: ready
                ? SafeArea(
                    top: false,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: FilledButton.icon(
                        onPressed: _isSaving || !_hasChanges
                            ? null
                            : () => _save(snapshot.data!),
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF86CFF5),
                          foregroundColor: Theme.of(context)
                              .colorScheme
                              .onPrimary,
                          padding: const EdgeInsets.symmetric(
                            vertical: 16,
                            horizontal: 20,
                          ),
                        ),
                        icon: _isSaving
                            ? SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onPrimary,
                                ),
                              )
                            : const Icon(Icons.save_outlined),
                        label: Text(
                          _isSaving
                              ? 'Enregistrement…'
                              : 'Enregistrer les compétences',
                        ),
                      ),
                    ),
                  )
                : null,
          ),
        );
      },
    );
  }

  Widget _buildContent(AsyncSnapshot<Student> snapshot) {
    if (snapshot.connectionState != ConnectionState.done) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFF86CFF5)),
      );
    }

    if (snapshot.hasError) {
      final error = snapshot.error;

      final message = error is PortfolioException
          ? error.message
          : 'Impossible de charger les compétences.';

      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(message, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _retryLoad,
                child: const Text('Réessayer'),
              ),
            ],
          ),
        ),
      );
    }

    if (_skills.isEmpty) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Aucune compétence. Utilise le bouton + pour en ajouter une.',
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
          itemCount: _skills.length,
          separatorBuilder: (context, index) {
            return const SizedBox(height: 12);
          },
          itemBuilder: (context, index) {
            return _buildSkillCard(index);
          },
        ),
      ),
    );
  }

  Widget _buildSkillCard(int index) {
    final skill = _skills[index];
    final category = skill.isTechnical ? 'Technique' : 'Personnelle';

    return Card(
      color: Theme.of(context).colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ListTile(
        title: Text(
          skill.name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        subtitle: Text('$category · ${skill.level} %'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: 'Modifier',
              onPressed: _isSaving ? null : () => _openSkillForm(index: index),
              icon: const Icon(Icons.edit_outlined),
            ),
            IconButton(
              tooltip: 'Supprimer',
              color: Theme.of(context).colorScheme.error,
              onPressed: _isSaving ? null : () => _deleteSkill(index),
              icon: const Icon(Icons.delete_outline_rounded),
            ),
          ],
        ),
      ),
    );
  }
}
