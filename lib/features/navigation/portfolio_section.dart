/// Page sections in scroll order.
enum PortfolioSection {
  home('Home'),
  skills('Skills'),
  about('About'),
  experience('Experience'),
  projects('Projects'),
  contact('Contact');

  const PortfolioSection(this.label);

  final String label;
}
