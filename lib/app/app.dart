import 'package:material_ui/material_ui.dart';

import '../core/layout/responsive.dart';
import '../core/theme/app_theme.dart';
import '../data/content_scope.dart';
import '../data/models/portfolio_data.dart';
import 'portfolio_page.dart';

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key, required this.content});

  final PortfolioData content;

  @override
  Widget build(BuildContext context) {
    return ContentScope(
      data: content,
      child: MaterialApp(
        title: '${content.profile.name} | Software Engineer',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark(),
        // Re-scale display type for the current width.
        builder: (context, child) => Theme(
          data: AppTheme.dark(
            textScale: context.responsive(
              mobile: 0.72,
              tablet: 0.86,
              desktop: 1.0,
            ),
          ),
          child: child!,
        ),
        home: const PortfolioPage(),
      ),
    );
  }
}
