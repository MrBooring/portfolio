class Experience {
  const Experience({
    required this.company,
    required this.shortName,
    required this.years,
    required this.role,
    required this.period,
    required this.points,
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
  final List<String> stack;
}
