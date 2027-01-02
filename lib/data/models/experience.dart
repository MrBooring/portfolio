class Experience {
  const Experience({
    required this.company,
    required this.shortName,
    required this.years,
    required this.role,
    required this.period,
    required this.points,
    required this.headline,
    required this.headlineCaption,
    required this.problem,
    required this.solution,
    required this.impact,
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
  final List<String> points;

  /// The one figure or word that sums up the role.
  final String headline;
  final String headlineCaption;
  final String problem;
  final String solution;
  final String impact;
  final List<String> stack;
}
