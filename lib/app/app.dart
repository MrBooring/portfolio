import 'package:material_ui/material_ui.dart';

import '../core/layout/responsive.dart';
import '../core/theme/app_theme.dart';
import '../data/portfolio_content.dart';
import 'portfolio_page.dart';

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '${PortfolioContent.name} | Software Engineer',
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
    );
  }
}
