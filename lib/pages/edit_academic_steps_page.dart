import 'package:material_ui/material_ui.dart';

import '../models/academic_step.dart';
import '../models/student.dart';
import '../services/portfolio_service.dart';
import 'academic_step_form_page.dart';

class EditAcademicStepsPage extends StatefulWidget {
  final Student student;
  final Color planetColor;

  const EditAcademicStepsPage({
    super.key,
    required this.student,
    required this.planetColor,
  });

  @override
  State<EditAcademicStepsPage> createState() => _EditAcademicStepsPageState();
}

class _EditAcademicStepsPageState extends State<EditAcademicStepsPage> {
  final PortfolioService _portfolioService = const PortfolioService();

  late Future<Student> _studentFuture;

  List<AcademicStep> _steps = <AcademicStep>[];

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
      _steps = List<AcademicStep>.of(student.academicSteps);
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

  Future<void> _openForm({int? index}) async {
    if (_isSaving || ModalRoute.of(context)?.isCurrent != true) {
      return;
    }

    final initialStep = index == null ? null : _steps[index];

    final step = await Navigator.push<AcademicStep>(
      context,
      MaterialPageRoute<AcademicStep>(
        builder: (context) => AcademicStepFormPage(
          academicStep: initialStep,
          planetColor: widget.planetColor,
        ),
      ),
    );

    if (!mounted || step == null) {
      return;
    }

    if (ModalRoute.of(context)?.isCurrent != true) {
      return;
    }

    setState(() {
      if (index == null) {
        _steps.add(step);
      } else {
        _steps[index] = step;
      }

      _hasChanges = true;
      _errorMessage = null;
    });
  }

  Future<void> _deleteStep(int index) async {
    if (_isSaving || ModalRoute.of(context)?.isCurrent != true) {
      return;
    }

    final step = _steps[index];

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Supprimer une formation'),
          content: Text('Retirer « ${step.title} » de la liste ?'),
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
      _steps.removeAt(index);
      _hasChanges = true;
      _errorMessage = null;
    });
  }

  Future<void> _save() async {
    if (_isSaving || !_hasChanges) {
      return;
    }

    if (ModalRoute.of(context)?.isCurrent != true) {
      return;
    }

    final stepsToSave = List<AcademicStep>.of(_steps);

    setState(() {
      _isSaving = true;
      _errorMessage = null;
    });

    try {
      final currentStudent = await _portfolioService.loadStudent(
        widget.student,
      );

      final updatedStudent = currentStudent.copyWith(
        academicSteps: stepsToSave,
      );

      await _portfolioService.saveStudent(updatedStudent);

      if (!mounted) {
        return;
      }

      if (ModalRoute.of(context)?.isCurrent != true) {
        return;
      }

      Navigator.of(context).pop<Student>(updatedStudent);
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _errorMessage = error is PortfolioException
            ? error.message
            : 'Impossible d’enregistrer les formations. Réessaie.';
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
              title: const Text('Gérer les formations'),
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
                  tooltip: 'Ajouter une formation',
                  onPressed: ready && !_isSaving ? () => _openForm() : null,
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
                        onPressed: _isSaving || !_hasChanges ? null : _save,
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
                              : 'Enregistrer les formations',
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
          : 'Impossible de charger les formations.';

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

    if (_steps.isEmpty) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Aucune formation. Utilise le bouton + pour en ajouter une.',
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
          itemCount: _steps.length,
          separatorBuilder: (context, index) {
            return const SizedBox(height: 12);
          },
          itemBuilder: (context, index) {
            return _buildStepCard(index);
          },
        ),
      ),
    );
  }

  Widget _buildStepCard(int index) {
    final step = _steps[index];
    final detail = step.detail;

    return Card(
      color: Theme.of(context).colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              step.title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              step.period,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 4),
            Text(step.school),
            if (detail != null && detail.trim().isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(detail, maxLines: 3, overflow: TextOverflow.ellipsis),
            ],
            const SizedBox(height: 12),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: 8,
              children: [
                TextButton.icon(
                  onPressed: _isSaving ? null : () => _openForm(index: index),
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Modifier'),
                ),
                TextButton.icon(
                  onPressed: _isSaving ? null : () => _deleteStep(index),
                  style: TextButton.styleFrom(
                    foregroundColor: Theme.of(context).colorScheme.error,
                  ),
                  icon: const Icon(Icons.delete_outline_rounded),
                  label: const Text('Supprimer'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
