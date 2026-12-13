import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/github_project.dart';

class GitHubApiException implements Exception {
  final String message;

  const GitHubApiException(this.message);

  @override
  String toString() => message;
}

Future<List<GitHubProject>> fetchGitHubProjects(String username) async {
  final login = username.trim();

  if (login.isEmpty) {
    throw const GitHubApiException(
      'Renseigne ton nom d’utilisateur GitHub dans ton profil.',
    );
  }

  final client = http.Client();
  final projects = <GitHubProject>[];
  var page = 1;

  try {
    while (true) {
      final uri = Uri(
        scheme: 'https',
        host: 'api.github.com',
        pathSegments: ['users', login, 'repos'],
        queryParameters: {
          'per_page': '100',
          'page': '$page',
          'sort': 'updated',
          'direction': 'desc',
        },
      );

      final response = await client
          .get(
            uri,
            headers: {
              'Accept': 'application/vnd.github+json',
              'X-GitHub-Api-Version': '2026-03-10',
            },
          )
          .timeout(const Duration(seconds: 20));

      if (response.statusCode == 404) {
        throw const GitHubApiException(
          'Compte GitHub introuvable. Vérifie le nom d’utilisateur.',
        );
      }

      if (response.statusCode == 403 || response.statusCode == 429) {
        throw const GitHubApiException(
          'GitHub a limité ou refusé la requête. Réessaie plus tard.',
        );
      }

      if (response.statusCode != 200) {
        throw const GitHubApiException(
          'La récupération des projets a échoué. Réessaie plus tard.',
        );
      }

      final data = jsonDecode(utf8.decode(response.bodyBytes));

      if (data is! List) {
        throw const FormatException();
      }

      final pageProjects = data.map(
        (item) => GitHubProject.fromJson(item as Map<String, dynamic>),
      );

      projects.addAll(pageProjects);

      final pagination = response.headers['link'] ?? '';

      if (!pagination.contains('rel="next"')) {
        return projects;
      }

      page++;
    }
  } on TimeoutException {
    throw const GitHubApiException(
      'GitHub met trop de temps à répondre. Réessaie.',
    );
  } on http.ClientException {
    throw const GitHubApiException(
      'Impossible de joindre GitHub. Vérifie ta connexion Internet.',
    );
  } on FormatException {
    throw const GitHubApiException(
      'Les données reçues de GitHub sont inattendues.',
    );
  } on TypeError {
    throw const GitHubApiException(
      'Les données reçues de GitHub sont incomplètes ou inattendues.',
    );
  } finally {
    client.close();
  }
}
