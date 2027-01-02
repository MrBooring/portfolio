import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'data/content_repository.dart';
import 'data/firestore_content_repository.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final repository = FallbackContentRepository(
    FirestoreContentRepository(
      projectId: DefaultFirebaseOptions.web.projectId,
      apiKey: DefaultFirebaseOptions.web.apiKey,
    ),
    const AssetContentRepository(),
  );
  runApp(PortfolioApp(content: await repository.load()));
}
