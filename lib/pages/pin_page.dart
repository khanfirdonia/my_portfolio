import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../models/student.dart';
import '../services/pin_service.dart';

class PinPage extends StatefulWidget {
  final Student student;
  final Color planetColor;

  const PinPage({super.key, required this.student, required this.planetColor});

  @override
  State<PinPage> createState() => _PinPageState();
}

class _PinPageState extends State<PinPage> {
  final PinService _pinService = const PinService();

  final _formKey = GlobalKey<FormState>();
  final _pinController = TextEditingController();
  final _confirmationController = TextEditingController();

  late Future<bool> _hasPinFuture;

  bool _isSubmitting = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();

    _hasPinFuture = _pinService.hasPin(widget.student.id);
  }

  @override
  void dispose() {
    _pinController.dispose();
    _confirmationController.dispose();

    super.dispose();
  }

  void _reloadStatus() {
    setState(() {
      _errorMessage = null;
      _hasPinFuture = _pinService.hasPin(widget.student.id);
    });
  }

  Future<void> _submit(bool hasPin) async {
    if (_isSubmitting) {
      return;
    }

    if (_formKey.currentState?.validate() != true) {
      return;
    }

    FocusScope.of(context).unfocus();

    final studentId = widget.student.id;
    final pin = _pinController.text;
    final confirmation = _confirmationController.text;

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    try {
      if (hasPin) {
        final correct = await _pinService.verifyPin(studentId, pin);

        if (!correct) {
          throw const PinException('Le code PIN saisi est incorrect.');
        }
      } else {
        await _pinService.createPin(
          studentId,
          pin: pin,
          confirmation: confirmation,
        );
      }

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
            : 'L’opération a échoué. Réessaie.';

        _hasPinFuture = _pinService.hasPin(studentId);
      });
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Code PIN'),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        iconTheme: IconThemeData(color: widget.planetColor),
      ),
      body: SafeArea(
        child: FutureBuilder<bool>(
          future: _hasPinFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(
                child: CircularProgressIndicator(color: Color(0xFF86CFF5)),
              );
            }

            if (snapshot.hasError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Impossible d’accéder au stockage protégé.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 16),
                      FilledButton(
                        onPressed: _isSubmitting ? null : _reloadStatus,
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
    );
  }

  Widget _buildForm(bool hasPin) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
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
                    Icon(
                      Icons.lock_outline_rounded,
                      size: 48,
                      color: widget.planetColor,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      hasPin
                          ? 'Déverrouiller le portfolio'
                          : 'Créer ton code PIN',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.student.name,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 24),
                    TextFormField(
                      controller: _pinController,
                      enabled: !_isSubmitting,
                      obscureText: true,
                      autocorrect: false,
                      enableSuggestions: false,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(6),
                      ],
                      decoration: InputDecoration(
                        labelText: hasPin ? 'Code PIN' : 'Nouveau code PIN',
                        helperText: '4 à 6 chiffres',
                        border: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                      ),
                      validator: (value) {
                        if (!_pinService.isValidPin(value ?? '')) {
                          return 'Saisis un code de 4 à 6 chiffres.';
                        }

                        return null;
                      },
                    ),
                    if (!hasPin) ...[
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _confirmationController,
                        enabled: !_isSubmitting,
                        obscureText: true,
                        autocorrect: false,
                        enableSuggestions: false,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(6),
                        ],
                        decoration: const InputDecoration(
                          labelText: 'Confirmer le code PIN',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                          ),
                        ),
                        validator: (value) {
                          if (value != _pinController.text) {
                            return 'Les deux codes doivent être identiques.';
                          }

                          return null;
                        },
                      ),
                    ],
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
                    FilledButton(
                      onPressed: _isSubmitting ? null : () => _submit(hasPin),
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
                      child: _isSubmitting
                          ? Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onPrimary,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  hasPin ? 'Vérification…' : 'Enregistrement…',
                                ),
                              ],
                            )
                          : Text(
                              hasPin ? 'Déverrouiller' : 'Créer le code PIN',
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
