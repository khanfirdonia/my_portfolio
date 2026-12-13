import 'package:material_ui/material_ui.dart';

import '../models/skill.dart';

class SkillFormPage extends StatefulWidget {
  final Skill? skill;
  final Color planetColor;

  const SkillFormPage({super.key, this.skill, required this.planetColor});

  @override
  State<SkillFormPage> createState() => _SkillFormPageState();
}

class _SkillFormPageState extends State<SkillFormPage> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late int _level;
  late bool _isTechnical;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(text: widget.skill?.name ?? '');

    _level = (widget.skill?.level ?? 0).clamp(0, 100).toInt();
    _isTechnical = widget.skill?.isTechnical ?? true;
  }

  @override
  void dispose() {
    _nameController.dispose();

    super.dispose();
  }

  void _submit() {
    if (ModalRoute.of(context)?.isCurrent != true) {
      return;
    }

    if (_formKey.currentState?.validate() != true) {
      return;
    }

    FocusScope.of(context).unfocus();

    final skill = Skill(
      name: _nameController.text.trim(),
      level: _level,
      isTechnical: _isTechnical,
    );

    Navigator.of(context).pop<Skill>(skill);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.skill != null;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          isEditing ? 'Modifier une compétence' : 'Ajouter une compétence',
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextFormField(
                          controller: _nameController,
                          decoration: const InputDecoration(
                            labelText: 'Nom de la compétence',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(12),
                              ),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Renseigne le nom de la compétence.';
                            }

                            return null;
                          },
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Niveau $_level %',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                        ),
                        Slider(
                          value: _level.toDouble(),
                          min: 0,
                          max: 100,
                          divisions: 100,
                          label: '$_level %',
                          activeColor: widget.planetColor,
                          onChanged: (value) {
                            setState(() {
                              _level = value.round();
                            });
                          },
                        ),
                        const SizedBox(height: 16),
                        DropdownButtonFormField<bool>(
                          initialValue: _isTechnical,
                          isExpanded: true,
                          decoration: const InputDecoration(
                            labelText: 'Catégorie',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(12),
                              ),
                            ),
                          ),
                          items: const [
                            DropdownMenuItem<bool>(
                              value: true,
                              child: Text('Technique'),
                            ),
                            DropdownMenuItem<bool>(
                              value: false,
                              child: Text('Personnelle'),
                            ),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                _isTechnical = value;
                              });
                            }
                          },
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
