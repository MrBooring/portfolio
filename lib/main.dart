import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'data/content_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Swap this for a backend repository to serve content from an API.
  const ContentRepository repository = AssetContentRepository();
  runApp(PortfolioApp(content: await repository.load()));
}
