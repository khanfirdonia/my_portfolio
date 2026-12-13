class AcademicStep {
  final String period;
  final String title;
  final String school;
  final String? detail;

  const AcademicStep({
    required this.period,
    required this.title,
    required this.school,
    this.detail,
  });

  Map<String, dynamic> toJson() {
    return {
      'period': period,
      'title': title,
      'school': school,
      'detail': detail,
    };
  }

  factory AcademicStep.fromJson(Map<String, dynamic> json) {
    return AcademicStep(
      period: json['period'] as String,
      title: json['title'] as String,
      school: json['school'] as String,
      detail: json['detail'] as String?,
    );
  }
}