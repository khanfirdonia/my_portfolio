import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class PinException implements Exception {
  final String message;

  const PinException(this.message);

  @override
  String toString() => message;
}

class PinService {
  static const FlutterSecureStorage _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(resetOnError: false),
  );

  static final RegExp _pinPattern = RegExp(r'^[0-9]{4,6}$');

  static final Set<String> _pendingWrites = <String>{};

  const PinService();

  bool isValidPin(String pin) {
    return _pinPattern.hasMatch(pin);
  }

  String _keyFor(String studentId) {
    final id = studentId.trim();

    if (id.isEmpty) {
      throw const PinException('Le profil étudiant est invalide.');
    }

    return 'myportfolio_pin_$id';
  }

  Future<bool> hasPin(String studentId) async {
    final savedPin = await _storage.read(key: _keyFor(studentId));

    return savedPin != null;
  }

  Future<void> createPin(
    String studentId, {
    required String pin,
    required String confirmation,
  }) async {
    _validateNewPin(pin, confirmation);

    final key = _keyFor(studentId);

    await _withStudentWrite(key, () async {
      final existingPin = await _storage.read(key: key);

      if (existingPin != null) {
        throw const PinException('Un code PIN existe déjà pour ce profil.');
      }

      await _storage.write(key: key, value: pin);
    });
  }

  Future<bool> verifyPin(String studentId, String pin) async {
    final key = _keyFor(studentId);

    if (!isValidPin(pin)) {
      return false;
    }

    final savedPin = await _storage.read(key: key);

    return savedPin != null && savedPin == pin;
  }

  Future<void> changePin(
    String studentId, {
    required String currentPin,
    required String newPin,
    required String confirmation,
  }) async {
    _validateNewPin(newPin, confirmation);

    final key = _keyFor(studentId);

    await _withStudentWrite(key, () async {
      final savedPin = await _storage.read(key: key);

      if (savedPin == null || savedPin != currentPin) {
        throw const PinException('Le code PIN actuel est incorrect.');
      }

      await _storage.write(key: key, value: newPin);
    });
  }

  void _validateNewPin(String pin, String confirmation) {
    if (!isValidPin(pin)) {
      throw const PinException(
        'Le code PIN doit contenir entre 4 et 6 chiffres.',
      );
    }

    if (pin != confirmation) {
      throw const PinException('Les deux codes PIN doivent être identiques.');
    }
  }

  Future<void> _withStudentWrite(
    String key,
    Future<void> Function() action,
  ) async {
    if (!_pendingWrites.add(key)) {
      throw const PinException(
        'Une modification du PIN est déjà en cours pour ce profil.',
      );
    }

    try {
      await action();
    } finally {
      _pendingWrites.remove(key);
    }
  }
}
