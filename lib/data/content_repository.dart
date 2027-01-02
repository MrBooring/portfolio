import 'dart:convert';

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
