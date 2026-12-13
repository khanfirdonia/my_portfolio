class GitHubProject {
  final int id;
  final String name;
  final String? description;
  final String? language;
  final List<String> topics;
  final DateTime updatedAt;
  final int stars;
  final String htmlUrl;

  const GitHubProject({
    required this.id,
    required this.name,
    this.description,
    this.language,
    required this.topics,
    required this.updatedAt,
    required this.stars,
    required this.htmlUrl,
  });
  factory GitHubProject.fromJson(Map<String, dynamic> json) {
    return GitHubProject(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String?,
      language: json['language'] as String?,
      topics: List<String>.from(json['topics'] ?? []),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      stars: json['stargazers_count'] as int,
      htmlUrl: json['html_url'] as String,
    );
  }
}
