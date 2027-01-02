import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'models/portfolio_data.dart';

/// Where the site's content comes from. Implement this to serve it from a
/// backend such as Appwrite or Firebase.
abstract interface class ContentRepository {
  Future<PortfolioData> load();
}

/// The copy bundled with the site.
class AssetContentRepository implements ContentRepository {
  const AssetContentRepository();

  static const String path = 'assets/content/portfolio.json';

  @override
  Future<PortfolioData> load() async {
    final source = await rootBundle.loadString(path);
    return PortfolioData.fromJson(jsonDecode(source) as Json);
  }
}

/// Tries [primary], and uses [fallback] if it fails or is too slow.
class FallbackContentRepository implements ContentRepository {
  const FallbackContentRepository(
    this.primary,
    this.fallback, {
    this.timeout = const Duration(seconds: 3),
  });

  final ContentRepository primary;
  final ContentRepository fallback;
  final Duration timeout;

  @override
  Future<PortfolioData> load() async {
    try {
      return await primary.load().timeout(timeout);
    } catch (error) {
      // Includes badly formed content, which must not blank the site.
      debugPrint('Using bundled content: $error');
      return fallback.load();
    }
  }
}
