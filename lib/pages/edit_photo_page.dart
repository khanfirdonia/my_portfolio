import 'package:material_ui/material_ui.dart';

import '../models/student.dart';
import '../services/portfolio_service.dart';
import '../services/profile_photo_service.dart';
import '../widgets/student_avatar.dart';

class EditPhotoPage extends StatefulWidget {
  final Student student;
  final Color planetColor;

  const EditPhotoPage({
    super.key,
    required this.student,
    required this.planetColor,
  });

  @override
  State<EditPhotoPage> createState() => _EditPhotoPageState();
}

class _EditPhotoPageState extends State<EditPhotoPage> {
  final PortfolioService _portfolioService = const PortfolioService();
  final ProfilePhotoService _photoService = ProfilePhotoService();

  late Future<Student> _studentFuture;

  String? _photo;
  String? _errorMessage;

  bool _hasChanges = false;
  bool _isPicking = false;
  bool _isSaving = false;

  bool get _busy => _isPicking || _isSaving;

  @override
  void initState() {
    super.initState();

    _studentFuture = _loadStudent();
  }

  Future<Student> _loadStudent() async {
    final student = await _portfolioService.loadStudent(widget.student);

    if (mounted) {
      _photo = student.photo;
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

  Future<void> _pickPhoto() async {
    if (_busy || ModalRoute.of(context)?.isCurrent != true) {
      return;
    }

    setState(() {
      _isPicking = true;
      _errorMessage = null;
    });

    try {
      final photo = await _photoService.pickPhoto();

      if (!mounted || photo == null) {
        return;
      }

      if (ModalRoute.of(context)?.isCurrent != true) {
        return;
      }

      setState(() {
        _photo = photo;
        _hasChanges = true;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _errorMessage = error is ProfilePhotoException
            ? error.message
            : 'Impossible de sélectionner cette photo.';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isPicking = false;
        });
      }
    }
  }

  void _removePhoto() {
    if (_busy || ModalRoute.of(context)?.isCurrent != true) {
      return;
    }

    setState(() {
      _photo = null;
      _hasChanges = true;
      _errorMessage = null;
    });
  }

  Future<void> _save() async {
    if (_busy || !_hasChanges) {
      return;
    }

    if (ModalRoute.of(context)?.isCurrent != true) {
      return;
    }

    final photoToSave = _photo;

    setState(() {
      _isSaving = true;
      _errorMessage = null;
    });

    try {
      final currentStudent = await _portfolioService.loadStudent(
        widget.student,
      );

      final updatedStudent = currentStudent.copyWith(
        photo: photoToSave,
        removePhoto: photoToSave == null,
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
            : 'Impossible d’enregistrer la photo. Réessaie.';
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
    return PopScope<Student>(
      canPop: !_busy,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          title: const Text('Modifier ma photo'),
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          foregroundColor: Theme.of(context).colorScheme.onSurface,
          leading: IconButton(
            tooltip: 'Retour',
            onPressed: _busy
                ? null
                : () => Navigator.of(context).maybePop<Student>(),
            icon: Icon(Icons.arrow_back_rounded, color: widget.planetColor),
          ),
        ),
        body: SafeArea(
          child: FutureBuilder<Student>(
            future: _studentFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const Center(
                  child: CircularProgressIndicator(color: Color(0xFF86CFF5)),
                );
              }

              if (snapshot.hasError) {
                final error = snapshot.error;

                final message = error is PortfolioException
                    ? error.message
                    : 'Impossible de charger la photo.';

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

              return _buildContent(snapshot.data!);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildContent(Student student) {
    final previewStudent = student.copyWith(
      photo: _photo,
      removePhoto: _photo == null,
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Card(
            color: Theme.of(context).colorScheme.surface,
            surfaceTintColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: StudentAvatar(
                      student: previewStudent,
                      color: widget.planetColor,
                      size: 160,
                    ),
                  ),
                  const SizedBox(height: 24),
                  OutlinedButton.icon(
                    onPressed: _busy ? null : _pickPhoto,
                    icon: const Icon(Icons.photo_library_outlined),
                    label: Text(
                      _isPicking
                          ? 'Ouverture de la galerie…'
                          : 'Choisir une photo',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton.icon(
                    onPressed: _busy || _photo == null ? null : _removePhoto,
                    style: TextButton.styleFrom(
                      foregroundColor: Theme.of(context).colorScheme.error,
                    ),
                    icon: const Icon(Icons.delete_outline_rounded),
                    label: const Text('Retirer la photo'),
                  ),
                  if (_errorMessage != null) ...[
                    const SizedBox(height: 16),
                    Text(
                      _errorMessage!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: _busy || !_hasChanges ? null : _save,
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF86CFF5),
                      foregroundColor: Theme.of(context).colorScheme.onPrimary,
                      padding: const EdgeInsets.all(16),
                    ),
                    icon: _isSaving
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.save_outlined),
                    label: Text(
                      _isSaving ? 'Enregistrement…' : 'Enregistrer la photo',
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
}
