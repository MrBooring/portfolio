import 'package:material_ui/material_ui.dart';

import 'models/portfolio_data.dart';

/// Hands the loaded content to the widgets below it.
class ContentScope extends InheritedWidget {
  const ContentScope({super.key, required this.data, required super.child});

  final PortfolioData data;

  @override
  bool updateShouldNotify(ContentScope oldWidget) => oldWidget.data != data;
}

extension Content on BuildContext {
  PortfolioData get content =>
      dependOnInheritedWidgetOfExactType<ContentScope>()!.data;
}
