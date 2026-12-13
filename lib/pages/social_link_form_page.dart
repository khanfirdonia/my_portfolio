import 'package:material_ui/material_ui.dart';

import '../models/social_link.dart';

class SocialLinkFormPage extends StatefulWidget {
  final SocialLink? link;
  final Color planetColor;

  const SocialLinkFormPage({super.key, this.link, required this.planetColor});

  @override
  State<SocialLinkFormPage> createState() => _SocialLinkFormPageState();
}

class _SocialLinkFormPageState extends State<SocialLinkFormPage> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _urlController;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(text: widget.link?.name ?? '');

    _urlController = TextEditingController(text: widget.link?.url ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _urlController.dispose();

    super.dispose();
  }

  String? _validateUrl(String? value) {
    final text = value?.trim() ?? '';
    final uri = Uri.tryParse(text);

    if (uri == null ||
        (uri.scheme != 'https' && uri.scheme != 'http') ||
        uri.host.isEmpty ||
        RegExp(r'\s').hasMatch(text)) {
      return 'Saisis une adresse complète : https://exemple.com';
    }

    return null;
  }

  void _submit() {
    if (ModalRoute.of(context)?.isCurrent != true) {
      return;
    }

    if (_formKey.currentState?.validate() != true) {
      return;
    }

    FocusScope.of(context).unfocus();

    final link = SocialLink(
      name: _nameController.text.trim(),
      url: _urlController.text.trim(),
    );

    Navigator.of(context).pop<SocialLink>(link);
  }

  InputDecoration _decoration(String label, String hint) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.link != null;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(isEditing ? 'Modifier un lien' : 'Ajouter un lien'),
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
                          controller: _nameController,
                          textCapitalization: TextCapitalization.words,
                          textInputAction: TextInputAction.next,
                          decoration: _decoration(
                            'Nom du lien',
                            'LinkedIn, GitHub, site personnel…',
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Renseigne le nom du lien.';
                            }

                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _urlController,
                          keyboardType: TextInputType.url,
                          textInputAction: TextInputAction.done,
                          autocorrect: false,
                          enableSuggestions: false,
                          decoration: _decoration(
                            'Adresse URL',
                            'https://exemple.com',
                          ),
                          validator: _validateUrl,
                          onFieldSubmitted: (_) => _submit(),
                        ),
                        const SizedBox(height: 24),
                        FilledButton.icon(
                          onPressed: _submit,
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFF86CFF5),
                            foregroundColor: Theme.of(context)
                                .colorScheme
                                .onPrimary,
                            padding: const EdgeInsets.all(16),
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
