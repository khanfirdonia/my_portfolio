import 'package:material_ui/material_ui.dart';

import '../models/social_link.dart';
import '../models/student.dart';
import '../services/portfolio_service.dart';
import 'change_pin_page.dart';
import 'edit_academic_steps_page.dart';
import 'edit_photo_page.dart';
import 'edit_skills_page.dart';
import 'edit_social_links_page.dart';

class EditPortfolioPage extends StatefulWidget {
  final Student student;
  final Color planetColor;

  const EditPortfolioPage({
    super.key,
    required this.student,
    required this.planetColor,
  });

  @override
  State<EditPortfolioPage> createState() => _EditPortfolioPageState();
}

class _EditPortfolioPageState extends State<EditPortfolioPage> {
  final PortfolioService _portfolioService = const PortfolioService();
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _fieldController = TextEditingController();
  final _bioController = TextEditingController();
  final _emailController = TextEditingController();
  final _githubController = TextEditingController();

  late Future<Student> _studentFuture;

  bool _isSaving = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();

    _studentFuture = _loadStudent();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _fieldController.dispose();
    _bioController.dispose();
    _emailController.dispose();
    _githubController.dispose();

    super.dispose();
  }

  Future<Student> _loadStudent() async {
    final student = await _portfolioService.loadStudent(widget.student);

    if (mounted) {
      _nameController.text = student.name;
      _fieldController.text = student.field;
      _bioController.text = student.bio;
      _emailController.text = student.email;
      _githubController.text = student.github;
    }

    return student;
  }

  void _retryLoad() {
    setState(() {
      _errorMessage = null;
      _studentFuture = _loadStudent();
    });
  }

  Future<void> _openSection(Widget page, String successMessage) async {
    if (_isSaving || ModalRoute.of(context)?.isCurrent != true) {
      return;
    }

    FocusScope.of(context).unfocus();

    final updatedStudent = await Navigator.push<Student>(
      context,
      MaterialPageRoute<Student>(builder: (context) => page),
    );

    if (!mounted || updatedStudent == null) {
      return;
    }

    if (ModalRoute.of(context)?.isCurrent != true) {
      return;
    }

    setState(() {
      _errorMessage = null;
      _studentFuture = Future<Student>.value(updatedStudent);
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(successMessage)));
  }

  Future<void> _openChangePin() async {
    if (_isSaving || ModalRoute.of(context)?.isCurrent != true) {
      return;
    }

    FocusScope.of(context).unfocus();

    final changed = await Navigator.push<bool>(
      context,
      MaterialPageRoute<bool>(
        builder: (context) => ChangePinPage(
          studentId: widget.student.id,
          planetColor: widget.planetColor,
        ),
      ),
    );

    if (!mounted || changed != true) {
      return;
    }

    if (ModalRoute.of(context)?.isCurrent != true) {
      return;
    }

    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Code PIN modifié.')));
  }

  String? _requiredText(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Ce champ est obligatoire.';
    }

    return null;
  }

  String? _validateGithub(String? value) {
    final username = value?.trim() ?? '';

    final validCharacters = RegExp(r'^[A-Za-z0-9]+(?:-[A-Za-z0-9]+)*$')
        .hasMatch(username);

    if (!validCharacters) {
      return 'Saisis le nom d’utilisateur GitHub, sans adresse URL.';
    }

    return null;
  }

  InputDecoration _decoration(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  Future<void> _save(Student loadedStudent) async {
    if (_isSaving || ModalRoute.of(context)?.isCurrent != true) {
      return;
    }

    if (_formKey.currentState?.validate() != true) {
      return;
    }

    FocusScope.of(context).unfocus();

    final name = _nameController.text.trim();
    final field = _fieldController.text.trim();
    final bio = _bioController.text.trim();
    final email = _emailController.text.trim();
    final github = _githubController.text.trim();

    setState(() {
      _isSaving = true;
      _errorMessage = null;
    });

    try {
      final currentStudent = await _portfolioService.loadStudent(loadedStudent);

      final previousGithubUrl =
          'https://github.com/${currentStudent.github.trim()}';

      final links = currentStudent.socialLinks.map((link) {
        if (github != currentStudent.github.trim() &&
            link.url == previousGithubUrl) {
          return SocialLink(name: link.name, url: 'https://github.com/$github');
        }

        return link;
      }).toList();

      final updatedStudent = currentStudent.copyWith(
        name: name,
        field: field,
        bio: bio,
        email: email,
        github: github,
        socialLinks: links,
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
            : 'Impossible d’enregistrer le portfolio. Réessaie.';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  Widget _sectionButton(String label, IconData icon, VoidCallback onPressed) {
    return OutlinedButton.icon(
      onPressed: _isSaving ? null : onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        side: const BorderSide(color: Color(0xFFD8C7FF)),
      ),
      icon: Icon(icon),
      label: Text(label),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<Student>(
      canPop: !_isSaving,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          title: const Text('Modifier mon portfolio'),
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          foregroundColor: Theme.of(context).colorScheme.onSurface,
          leading: IconButton(
            tooltip: 'Retour',
            onPressed: _isSaving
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
                    : 'Impossible de charger ce portfolio.';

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

              return _buildForm(snapshot.data!);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildForm(Student student) {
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
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _sectionButton(
                      'Modifier ma photo',
                      Icons.photo_camera_outlined,
                      () => _openSection(
                        EditPhotoPage(
                          student: student,
                          planetColor: widget.planetColor,
                        ),
                        'Photo enregistrée.',
                      ),
                    ),
                    const SizedBox(height: 24),
                    TextFormField(
                      controller: _nameController,
                      enabled: !_isSaving,
                      textCapitalization: TextCapitalization.words,
                      decoration: _decoration('Nom complet'),
                      validator: _requiredText,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _fieldController,
                      enabled: !_isSaving,
                      decoration: _decoration('Spécialité'),
                      validator: _requiredText,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _bioController,
                      enabled: !_isSaving,
                      textCapitalization: TextCapitalization.sentences,
                      minLines: 3,
                      maxLines: 6,
                      decoration: _decoration('Biographie'),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _emailController,
                      enabled: !_isSaving,
                      keyboardType: TextInputType.emailAddress,
                      autocorrect: false,
                      enableSuggestions: false,
                      decoration: _decoration('Adresse e-mail'),
                      validator: (value) {
                        final email = value?.trim() ?? '';

                        if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                            .hasMatch(email)) {
                          return 'Saisis une adresse e-mail valide.';
                        }

                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _githubController,
                      enabled: !_isSaving,
                      autocorrect: false,
                      enableSuggestions: false,
                      decoration: _decoration('Nom d’utilisateur GitHub')
                          .copyWith(helperText: 'Exemple : khanfirdonia'),
                      validator: _validateGithub,
                    ),
                    const SizedBox(height: 24),
                    _sectionButton(
                      'Gérer les compétences',
                      Icons.star_outline,
                      () => _openSection(
                        EditSkillsPage(
                          student: student,
                          planetColor: widget.planetColor,
                        ),
                        'Compétences enregistrées.',
                      ),
                    ),
                    const SizedBox(height: 12),
                    _sectionButton(
                      'Gérer les formations',
                      Icons.school_outlined,
                      () => _openSection(
                        EditAcademicStepsPage(
                          student: student,
                          planetColor: widget.planetColor,
                        ),
                        'Formations enregistrées.',
                      ),
                    ),
                    const SizedBox(height: 12),
                    _sectionButton(
                      'Gérer les liens sociaux',
                      Icons.link_rounded,
                      () => _openSection(
                        EditSocialLinksPage(
                          student: student,
                          planetColor: widget.planetColor,
                        ),
                        'Liens sociaux enregistrés.',
                      ),
                    ),
                    const SizedBox(height: 12),
                    _sectionButton(
                      'Modifier mon code PIN',
                      Icons.lock_reset_rounded,
                      _openChangePin,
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
                      onPressed: _isSaving ? null : () => _save(student),
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF86CFF5),
                        foregroundColor: Theme.of(context)
                            .colorScheme
                            .onPrimary,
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
                        _isSaving ? 'Enregistrement…' : 'Enregistrer le profil',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
