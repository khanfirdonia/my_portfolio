class Skill {
  final String name;
  final int level;
  final bool isTechnical;

  const Skill({
    required this.name,
    required this.level,
    required this.isTechnical,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'level': level,
      'isTechnical': isTechnical,
    };
  }

  factory Skill.fromJson(Map<String, dynamic> json) {
    return Skill(
      name: json['name'] as String,
      level: json['level'] as int,
      isTechnical: json['isTechnical'] as bool,
    );
  }
}