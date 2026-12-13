import 'package:material_ui/material_ui.dart';

import '../models/academic_step.dart';

class AcademicStepFormPage extends StatefulWidget {
  final AcademicStep? academicStep;
  final Color planetColor;

  const AcademicStepFormPage({
    super.key,
    this.academicStep,
    required this.planetColor,
  });

  @override
  State<AcademicStepFormPage> createState() => _AcademicStepFormPageState();
}

class _AcademicStepFormPageState extends State<AcademicStepFormPage> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _periodController;
  late final TextEditingController _titleController;
  late final TextEditingController _schoolController;
  late final TextEditingController _detailController;

  @override
  void initState() {
    super.initState();

    final step = widget.academicStep;

    _periodController = TextEditingController(text: step?.period ?? '');

    _titleController = TextEditingController(text: step?.title ?? '');

    _schoolController = TextEditingController(text: step?.school ?? '');

    _detailController = TextEditingController(text: step?.detail ?? '');
  }

  @override
  void dispose() {
    _periodController.dispose();
    _titleController.dispose();
    _schoolController.dispose();
    _detailController.dispose();

    super.dispose();
  }

  String? _requiredText(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Ce champ est obligatoire.';
    }

    return null;
  }

  InputDecoration _decoration(String label, {String? hint}) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  void _submit() {
    if (ModalRoute.of(context)?.isCurrent != true) {
      return;
    }

    if (_formKey.currentState?.validate() != true) {
      return;
    }

    FocusScope.of(context).unfocus();

    final detail = _detailController.text.trim();

    final academicStep = AcademicStep(
      period: _periodController.text.trim(),
      title: _titleController.text.trim(),
      school: _schoolController.text.trim(),
      detail: detail.isEmpty ? null : detail,
    );

    Navigator.of(context).pop<AcademicStep>(academicStep);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.academicStep != null;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          isEditing ? 'Modifier une formation' : 'Ajouter une formation',
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        iconTheme: IconThemeData(color: widget.planetColor),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Card(
                color: Theme.of(context).colorScheme.surface,
                surfaceTintColor: Colors.transparent,
                elevation: 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextFormField(
                          controller: _periodController,
                          decoration: _decoration(
                            'Période',
                            hint: 'Ex. : 2024 – Aujourd’hui',
                          ),
                          textInputAction: TextInputAction.next,
                          validator: _requiredText,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _titleController,
                          decoration: _decoration(
                            'Formation ou diplôme',
                            hint: 'Ex. : Licence en informatique',
                          ),
                          textCapitalization: TextCapitalization.sentences,
                          textInputAction: TextInputAction.next,
                          validator: _requiredText,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _schoolController,
                          decoration: _decoration(
                            'Établissement',
                            hint: 'Ex. : Institut International de Technologie',
                          ),
                          textCapitalization: TextCapitalization.words,
                          textInputAction: TextInputAction.next,
                          validator: _requiredText,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _detailController,
                          decoration: _decoration(
                            'Description (facultative)',
                            hint: 'Spécialité, matières ou réalisations…',
                          ),
                          textCapitalization: TextCapitalization.sentences,
                          keyboardType: TextInputType.multiline,
                          textInputAction: TextInputAction.newline,
                          minLines: 3,
                          maxLines: 6,
                        ),
                        const SizedBox(height: 24),
                        FilledButton.icon(
                          onPressed: _submit,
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
                          icon: const Icon(Icons.check_rounded),
                          label: const Text('Valider'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
