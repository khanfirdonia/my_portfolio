import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../data/students_data.dart' as initial_data;
import '../models/student.dart';

class PortfolioException implements Exception {
  final String message;

  const PortfolioException(this.message);

  @override
  String toString() => message;
}

class PortfolioService {
  static const FlutterSecureStorage _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(resetOnError: false),
  );

  static final Set<String> _pendingWrites = <String>{};

  const PortfolioService();

  String _keyFor(String studentId) {
    final knownProfile = initial_data.students.any(
      (student) => student.id == studentId,
    );

    if (!knownProfile) {
      throw const PortfolioException('Le profil étudiant est introuvable.');
    }

    return 'myportfolio_profile_$studentId';
  }

  Future<Student> loadStudent(Student initialStudent) async {
    final key = _keyFor(initialStudent.id);

    try {
      final savedData = await _storage.read(key: key);

      if (savedData == null) {
        return initialStudent;
      }

      final decodedData = jsonDecode(savedData);

      if (decodedData is! Map<String, dynamic>) {
        throw const FormatException();
      }

      final student = Student.fromJson(decodedData);

      if (student.id != initialStudent.id) {
        throw const FormatException();
      }

      if (student.photo == 'assets/images/donia.png') {
        return student.copyWith(photo: 'assets/images/donia.jpg');
      }

      return student;
    } on FormatException {
      throw const PortfolioException(
        'Les données enregistrées pour ce profil sont illisibles.',
      );
    } on TypeError {
      throw const PortfolioException(
        'Le format du profil enregistré est inattendu.',
      );
    } catch (_) {
      throw const PortfolioException(
        'Impossible de lire le portfolio enregistré.',
      );
    }
  }

  Future<List<Student>> loadStudents() async {
    final loadedStudents = <Student>[];

    for (final initialStudent in initial_data.students) {
      final student = await loadStudent(initialStudent);
      loadedStudents.add(student);
    }

    return loadedStudents;
  }

  Future<void> saveStudent(Student student) async {
    final key = _keyFor(student.id);

    if (!_pendingWrites.add(key)) {
      throw const PortfolioException(
        'Une sauvegarde est déjà en cours pour ce profil.',
      );
    }

    try {
      final encodedData = jsonEncode(student.toJson());

      await _storage.write(key: key, value: encodedData);
    } catch (_) {
      throw const PortfolioException(
        'La sauvegarde du portfolio a échoué. Réessaie.',
      );
    } finally {
      _pendingWrites.remove(key);
    }
  }
}
