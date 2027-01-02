class Experience {
  const Experience({
    required this.company,
    required this.shortName,
    required this.years,
    required this.role,
    required this.period,
    required this.headline,
    required this.headlineCaption,
    required this.problem,
    required this.story,
    this.project,
    this.stack = const [],
  });

  final String company;

  /// Node labels on the pipeline.
  final String shortName;
  final String years;
  final String role;
  final String period;
  final String? project;
  /// The one figure or word that sums up the role.
  final String headline;
  final String headlineCaption;
  /// Problem statement, two or three lines.
  final String problem;

  /// What was done and what it changed, as one paragraph.
  final String story;
  final List<String> stack;
}
