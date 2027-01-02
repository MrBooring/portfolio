/// Shape the particles form for a project.
enum ProjectMotif { scan, ledger, droplet, shield }

class ProjectLink {
  const ProjectLink(this.label, this.url);

  factory ProjectLink.fromJson(Map<String, dynamic> json) =>
      ProjectLink(json['label'] as String, json['url'] as String);

  final String label;
  final String url;
}

class Project {
  const Project({
    required this.name,
    required this.category,
    required this.summary,
    required this.highlights,
    this.stack = const [],
    this.links = const [],
    this.screenshots = const [],
    this.motif = ProjectMotif.ledger,
    this.note,
  });

  factory Project.fromJson(Map<String, dynamic> json) => Project(
        name: json['name'] as String,
        category: json['category'] as String,
        summary: json['summary'] as String,
        highlights: List<String>.from(json['highlights'] as List? ?? const []),
        stack: List<String>.from(json['stack'] as List? ?? const []),
        links: [
          for (final link in json['links'] as List? ?? const [])
            ProjectLink.fromJson(link as Map<String, dynamic>),
        ],
        screenshots:
            List<String>.from(json['screenshots'] as List? ?? const []),
        motif: ProjectMotif.values.byName(json['motif'] as String? ?? 'ledger'),
        note: json['note'] as String?,
      );

  final String name;
  final String category;
  final String summary;
  final List<String> highlights;
  final List<String> stack;
  final List<ProjectLink> links;

  /// Asset paths of portrait phone screens.
  final List<String> screenshots;
  final ProjectMotif motif;

  /// Short caveat shown with the artwork.
  final String? note;
}
