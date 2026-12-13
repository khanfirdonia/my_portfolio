import 'academic_step.dart';
import 'skill.dart';
import 'social_link.dart';

class Student {
  final String id;
  final String name;
  final String field;
  final String bio;
  final String email;
  final String github;
  final String linkedin;
  final String? photo;

  final List<AcademicStep> academicSteps;
  final List<Skill> skills;
  final List<SocialLink>? _socialLinks;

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
    this._socialLinks,
  });

  List<Skill> get technicalSkills =>
      skills.where((skill) => skill.isTechnical).toList();

  List<Skill> get personalSkills =>
      skills.where((skill) => !skill.isTechnical).toList();

  List<SocialLink> get socialLinks {
    final savedLinks = _socialLinks;

    if (savedLinks != null) {
      return savedLinks;
    }

    final githubUsername = github.trim();
    final linkedinAddress = linkedin.trim();

    final linkedinHasHttpScheme =
        linkedinAddress.startsWith('https://') ||
        linkedinAddress.startsWith('http://');

    return [
      if (githubUsername.isNotEmpty)
        SocialLink(name: 'GitHub', url: 'https://github.com/$githubUsername'),
      if (linkedinAddress.isNotEmpty)
        SocialLink(
          name: 'LinkedIn',
          url: linkedinHasHttpScheme
              ? linkedinAddress
              : 'https://$linkedinAddress',
        ),
    ];
  }

  Student copyWith({
    String? name,
    String? field,
    String? bio,
    String? email,
    String? github,
    String? linkedin,
    String? photo,
    bool removePhoto = false,
    List<AcademicStep>? academicSteps,
    List<Skill>? skills,
    List<SocialLink>? socialLinks,
  }) {
    return Student(
      id: id,
      name: name ?? this.name,
      field: field ?? this.field,
      bio: bio ?? this.bio,
      email: email ?? this.email,
      github: github ?? this.github,
      linkedin: linkedin ?? this.linkedin,
      photo: removePhoto ? null : (photo ?? this.photo),
      academicSteps: academicSteps ?? this.academicSteps,
      skills: skills ?? this.skills,
      socialLinks: socialLinks ?? this.socialLinks,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'field': field,
      'bio': bio,
      'email': email,
      'github': github,
      'linkedin': linkedin,
      'photo': photo,
      'academicSteps': academicSteps.map((step) => step.toJson()).toList(),
      'skills': skills.map((skill) => skill.toJson()).toList(),
      'socialLinks': socialLinks.map((link) => link.toJson()).toList(),
    };
  }

  factory Student.fromJson(Map<String, dynamic> json) {
    final socialLinksJson = json['socialLinks'] as List<dynamic>?;

    return Student(
      id: json['id'] as String,
      name: json['name'] as String,
      field: json['field'] as String,
      bio: json['bio'] as String,
      email: json['email'] as String,
      github: json['github'] as String,
      linkedin: json['linkedin'] as String,
      photo: json['photo'] as String?,
      academicSteps: (json['academicSteps'] as List<dynamic>)
          .map((item) => AcademicStep.fromJson(item as Map<String, dynamic>))
          .toList(),
      skills: (json['skills'] as List<dynamic>)
          .map((item) => Skill.fromJson(item as Map<String, dynamic>))
          .toList(),
      socialLinks: socialLinksJson
          ?.map((item) => SocialLink.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }
}
