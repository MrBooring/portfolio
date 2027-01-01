class Experience {
  const Experience({
    required this.company,
    required this.role,
    required this.period,
    required this.points,
    this.project,
    this.stack = const [],
  });

  final String company;
  final String role;
  final String period;
  final String? project;
  final List<String> points;
  final List<String> stack;
}
