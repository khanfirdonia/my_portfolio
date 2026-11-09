import 'skill.dart';
import 'academic_step.dart';

class Student {
  final String id;          // identifiant unique : "nour", "binome"
  final String name;
  final String field;       // filière, ex : "Étudiante en Informatique"
  final String bio;
  final String email;
  final String github;      // nom d'utilisateur GitHub (utilisé par l'API)
  final String linkedin;
  final List<AcademicStep> academicSteps;
  final List<Skill> skills;

  const Student({
    required this.id,
    required this.name,
    required this.field,
    required this.bio,
    required this.email,
    required this.github,
    required this.linkedin,
    required this.academicSteps,
    required this.skills,
  });

  // Getters : des "raccourcis" calculés à partir des données
  List<Skill> get technicalSkills =>
      skills.where((s) => s.isTechnical).toList();

  List<Skill> get personalSkills =>
      skills.where((s) => !s.isTechnical).toList();
}