import 'models/experience.dart';

/// All site copy. Widgets read from here so text changes never touch UI code.
abstract final class PortfolioContent {
  /// Served from the web folder. Has no phone number or address.
  static const String resumeFile = 'Siddhant_Vedpathak_Resume.pdf';

  static const String name = 'Siddhant Vedpathak';
  static const String title =
      'Software Engineer | Flutter & Mobile/Web Engineering';
  static const String headline =
      'Building high-performance digital experiences, one interaction at a time.';
  static const String summary =
      'Software engineer with 4+ years of experience building production-grade '
      'cross-platform applications, scalable architectures, and responsive '
      'digital experiences.';
  static const String email = 'sid.ved@outlook.com';
  static const String linkedInUrl =
      'https://www.linkedin.com/in/siddhant-vedpathak';
  static const String gitHubUrl = 'https://github.com/MrBooring';

  static const List<String> coreStack = [
    'Flutter',
    'Dart',
    'Riverpod',
    'MVVM',
    'REST APIs',
  ];

  static const String aboutTitle = 'Engineering that holds up in production';
  static const String aboutIntro =
      'I am a software engineer specializing in Flutter and cross-platform '
      'application development.';
  static const String aboutBody =
      'I enjoy building scalable applications, creating reusable UI components, '
      'optimizing application performance, and solving engineering challenges.';
  static const List<String> domains = [
    'Fintech',
    'Healthcare',
    'Wealth management',
    'Business applications',
  ];
  static const String backendNote =
      'Foundational knowledge of Java and Spring Boot, with an interest in '
      'backend engineering.';

  /// Newest first.
  static const List<Experience> experience = [
    Experience(
      headline: '1100 → 120ms',
      headlineCaption: 'Web interaction delay (INP)',
      problem: 'Investors needed one web platform to manage accounts, access statements and set preferences. Its interactions were slow to respond, with INP at about 1100ms.',
      story: 'I build features for the platform on a feature-based MVVM architecture with Flutter and Riverpod, and I worked on its web interaction performance, bringing INP down to about 120ms, an 89% improvement. I also contribute to security, authentication, environment configuration and CI/CD.',
      shortName: 'Mphasis',
      years: '2026 – now',
      company: 'Mphasis Limited',
      role: 'Software Engineer',
      period: 'Jan 2026 – Present',
      project: 'Client Portal',
      stack: ['Flutter', 'Riverpod', 'Dio', 'GoRouter'],
    ),
    Experience(
      headline: 'Razorpay',
      headlineCaption: 'Payment gateway integrated',
      problem: 'Businesses need to follow their money and their project work side by side. The app had to bring payments, order tracking and team collaboration into one place.',
      story: 'I developed the payment management, order tracking and collaboration features and integrated the Razorpay gateway, so payments happen in the same app that tracks the work.',
      shortName: 'Kranti',
      years: '2025 – 26',
      company: 'Kranti Dynamics',
      role: 'Flutter Developer',
      period: 'Jun 2025 – Jan 2026',
      project: 'PayTrakz',
      stack: ['Flutter', 'Razorpay'],
    ),
    Experience(
      headline: '12%',
      headlineCaption: 'Smaller application',
      problem: 'Three legacy modules were due for a rebuild. They needed to become modern Flutter components that would be easier to maintain.',
      story: 'I refactored all three, developed and debugged prototypes, and worked closely with the design and backend teams. Application size dropped by 12% and maintainability improved.',
      shortName: 'Kranti',
      years: '2024 – 25',
      company: 'Kranti Dynamics',
      role: 'Junior Flutter Developer Intern',
      period: 'Apr 2024 – May 2025',
      stack: ['Flutter'],
    ),
    Experience(
      headline: '15%',
      headlineCaption: 'Less development time',
      problem: 'New projects needed a reusable starting point, so that common front-end work would not have to be built again each time.',
      story: 'I spearheaded modular templates for future projects, which made the code reusable, cut development time by 15% and sped up front-end development cycles by 50%.',
      shortName: 'Pisyst',
      years: '2022 – 24',
      company: 'Pisyst India Pvt. Ltd',
      role: 'Full Stack Developer Intern',
      period: 'Aug 2022 – Mar 2024',
    ),
  ];
}
