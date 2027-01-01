/// Page sections in scroll order.
enum PortfolioSection {
  home('Home'),
  about('About'),
  experience('Experience'),
  projects('Projects'),
  skills('Skills'),
  contact('Contact');

  const PortfolioSection(this.label);

  final String label;
}
