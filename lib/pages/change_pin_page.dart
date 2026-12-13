import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../services/pin_service.dart';

class ChangePinPage extends StatefulWidget {
  final String studentId;
  final Color planetColor;

  const ChangePinPage({
    super.key,
    required this.studentId,
    required this.planetColor,
  });

  @override
  State<ChangePinPage> createState() => _ChangePinPageState();
}

class _ChangePinPageState extends State<ChangePinPage> {
  final PinService _pinService = const PinService();
  final _formKey = GlobalKey<FormState>();

  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmationController = TextEditingController();

  bool _isSubmitting = false;
  String? _errorMessage;

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmationController.dispose();

    super.dispose();
  }

  Future<void> _submit() async {
    if (_isSubmitting || ModalRoute.of(context)?.isCurrent != true) {
      return;
    }

    if (_formKey.currentState?.validate() != true) {
      return;
    }

    FocusScope.of(context).unfocus();

    final currentPin = _currentController.text;
    final newPin = _newController.text;
    final confirmation = _confirmationController.text;

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    try {
      await _pinService.changePin(
        widget.studentId,
        currentPin: currentPin,
        newPin: newPin,
        confirmation: confirmation,
      );

      if (!mounted) {
        return;
      }

      if (ModalRoute.of(context)?.isCurrent != true) {
        return;
      }

      Navigator.of(context).pop<bool>(true);
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _errorMessage = error is PinException
            ? error.message
            : 'Impossible de modifier le PIN. Réessaie.';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  Widget _pinField(
    TextEditingController controller,
    String label, {
    bool confirmation = false,
  }) {
    return TextFormField(
      controller: controller,
      enabled: !_isSubmitting,
      obscureText: true,
      autocorrect: false,
      enableSuggestions: false,
      keyboardType: TextInputType.number,
      textInputAction: confirmation
          ? TextInputAction.done
          : TextInputAction.next,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(6),
      ],
      decoration: InputDecoration(
        labelText: label,
        helperText: '4 à 6 chiffres',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      validator: (value) {
        if (!_pinService.isValidPin(value ?? '')) {
          return 'Saisis un code de 4 à 6 chiffres.';
        }

        if (confirmation && value != _newController.text) {
          return 'Les deux nouveaux codes doivent être identiques.';
        }

        return null;
      },
      onFieldSubmitted: confirmation ? (_) => _submit() : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<bool>(
      canPop: !_isSubmitting,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          title: const Text('Modifier mon code PIN'),
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          foregroundColor: Theme.of(context).colorScheme.onSurface,
          leading: IconButton(
            tooltip: 'Retour',
            onPressed: _isSubmitting
                ? null
                : () => Navigator.of(context).maybePop<bool>(),
            icon: Icon(Icons.arrow_back_rounded, color: widget.planetColor),
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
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
                          Icon(
                            Icons.lock_reset_rounded,
                            size: 48,
                            color: widget.planetColor,
                          ),
                          const SizedBox(height: 24),
                          _pinField(_currentController, 'Code PIN actuel'),
                          const SizedBox(height: 16),
                          _pinField(_newController, 'Nouveau code PIN'),
                          const SizedBox(height: 16),
                          _pinField(
                            _confirmationController,
                            'Confirmer le nouveau code',
                            confirmation: true,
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
                            onPressed: _isSubmitting ? null : _submit,
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFF86CFF5),
                              foregroundColor: Theme.of(context)
                                  .colorScheme
                                  .onPrimary,
                              padding: const EdgeInsets.all(16),
                            ),
                            icon: _isSubmitting
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Icon(Icons.check_rounded),
                            label: Text(
                              _isSubmitting
                                  ? 'Enregistrement…'
                                  : 'Modifier le PIN',
                            ),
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
      ),
    );
  }
}
