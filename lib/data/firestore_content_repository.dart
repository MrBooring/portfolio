import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/config/app_config.dart';
import 'content_repository.dart';
import 'models/portfolio_data.dart';

/// Reads the content from Firestore over its REST API.
///
/// The document `content/portfolio` holds the whole JSON file in one string
/// field named `json`, so a visit costs one read and an edit is one paste.
class FirestoreContentRepository implements ContentRepository {
  const FirestoreContentRepository({
    required this.projectId,
    required this.apiKey,
    this.client,
  });

  final String projectId;

  /// Identifies the project. It is public; security rules guard the data.
  final String apiKey;

  /// Replaced in tests.
  final http.Client? client;

  @override
  Future<PortfolioData> load() async {
    final uri = Uri.https(
      AppConfig.firestoreHost,
      '/v1/projects/$projectId/databases/(default)/documents/'
          '${AppConfig.contentDocument}',
      {'key': apiKey},
    );
    final response = await (client?.get(uri) ?? http.get(uri));
    if (response.statusCode != 200) {
      throw http.ClientException('Firestore ${response.statusCode}', uri);
    }
    final document = jsonDecode(utf8.decode(response.bodyBytes)) as Json;
    final field = (document['fields'] as Json)['json'] as Json;
    return PortfolioData.fromJson(
      jsonDecode(field['stringValue'] as String) as Json,
    );
  }
}
