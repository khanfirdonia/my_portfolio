class SocialLink {
  final String name;
  final String url;

  const SocialLink({required this.name, required this.url});

  Map<String, dynamic> toJson() {
    return {'name': name, 'url': url};
  }

  factory SocialLink.fromJson(Map<String, dynamic> json) {
    return SocialLink(name: json['name'] as String, url: json['url'] as String);
  }
}
