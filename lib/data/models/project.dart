/// Abstract artwork used when a project has no publishable screenshots.
enum ProjectMotif { scan, ledger, shield }

class ProjectLink {
  const ProjectLink(this.label, this.url);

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
