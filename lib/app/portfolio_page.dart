import 'package:material_ui/material_ui.dart';

import '../core/theme/app_decorations.dart';
import '../features/preview/foundation_preview.dart';

/// The single scrolling page. Sections are added here phase by phase.
class PortfolioPage extends StatelessWidget {
  const PortfolioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: AppDecorations.ambient(Theme.of(context).colorScheme),
        child: const SizedBox.expand(
          child: SelectionArea(
            child: SingleChildScrollView(
              child: SafeArea(child: FoundationPreview()),
            ),
          ),
        ),
      ),
    );
  }
}
