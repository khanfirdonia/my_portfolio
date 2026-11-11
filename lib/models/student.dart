import 'skill.dart';
import 'academic_step.dart';

class Student {
  final String id;
  final String name;
  final String field;
  final String bio;
  final String email;
  final String github;
  final String linkedin;
  final String? photo;      // chemin de la photo (optionnel)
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
    this.photo,
    required this.academicSteps,
    required this.skills,
  });

  List<Skill> get technicalSkills =>
      skills.where((s) => s.isTechnical).toList();

  List<Skill> get personalSkills =>
      skills.where((s) => !s.isTechnical).toList();
}