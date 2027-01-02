import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'core/config/app_config.dart';
import 'data/content_repository.dart';
import 'data/firestore_content_repository.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  const bundled = AssetContentRepository();
  final ContentRepository repository = AppConfig.useFirestore
      ? FallbackContentRepository(
          FirestoreContentRepository(
            projectId: DefaultFirebaseOptions.web.projectId,
            apiKey: DefaultFirebaseOptions.web.apiKey,
          ),
          bundled,
        )
      : bundled;
  runApp(PortfolioApp(content: await repository.load()));
}
