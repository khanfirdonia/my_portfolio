class AcademicStep {
  final String period;      // ex : "2024 – Aujourd'hui"
  final String title;       // ex : "Licence Informatique"
  final String school;      // ex : "ISET Sousse"
  final String? detail;     // optionnel, ex : "Spécialité Développement Mobile"

  const AcademicStep({
    required this.period,
    required this.title,
    required this.school,
    this.detail,
  });
}