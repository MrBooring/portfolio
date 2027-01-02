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

  factory Experience.fromJson(Map<String, dynamic> json) => Experience(
        company: json['company'] as String,
        shortName: json['shortName'] as String,
        years: json['years'] as String,
        role: json['role'] as String,
        period: json['period'] as String,
        headline: json['headline'] as String,
        headlineCaption: json['headlineCaption'] as String,
        problem: json['problem'] as String,
        story: json['story'] as String,
        project: json['project'] as String?,
        stack: List<String>.from(json['stack'] as List? ?? const []),
      );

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
