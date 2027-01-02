import 'models/experience.dart';

/// All site copy. Widgets read from here so text changes never touch UI code.
abstract final class PortfolioContent {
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
      problem: 'Interactions in a wealth management web app were slow to respond, at about 1100ms INP.',
      solution: 'I worked on web interaction performance, while building account, statement and preference features on a feature-based MVVM architecture.',
      impact: 'INP fell to about 120ms, an 89% improvement.',
      shortName: 'Mphasis',
      years: '2026 – now',
      company: 'Mphasis Limited',
      role: 'Software Engineer',
      period: 'Jan 2026 – Present',
      project: 'Client Portal',
      points: [
        'Developing features for a wealth management platform that allows '
            'investors to manage accounts, access statements, and configure '
            'preferences.',
        'Implementing feature-based MVVM architecture.',
        'Improved web interaction performance, reducing INP from approximately '
            '1100ms to 120ms (89% improvement).',
        'Contributing to application security, authentication, environment '
            'configuration, and CI/CD improvements.',
      ],
      stack: ['Flutter', 'Riverpod', 'Dio', 'GoRouter'],
    ),
    Experience(
      headline: 'Razorpay',
      headlineCaption: 'Payment gateway integrated',
      problem: 'A business finance app had to bring payments, orders and teamwork together.',
      solution: 'I developed payment management, order tracking and collaboration features, and integrated the Razorpay gateway.',
      impact: 'Payments, orders and team collaboration are handled in one app.',
      shortName: 'Kranti',
      years: '2025 – 26',
      company: 'Kranti Dynamics',
      role: 'Flutter Developer',
      period: 'Jun 2025 – Jan 2026',
      project: 'PayTrakz',
      points: [
        'Contributed to a business finance and project-tracking application.',
        'Developed features supporting payment management, order tracking, and '
            'team collaboration.',
        'Integrated Razorpay payment gateway functionality.',
      ],
      stack: ['Flutter', 'Razorpay'],
    ),
    Experience(
      headline: '12%',
      headlineCaption: 'Smaller application',
      problem: 'Three legacy modules were due for a rebuild.',
      solution: 'I refactored them into modern Flutter components, working with the design and backend teams.',
      impact: 'Application size dropped by 12% and the code became easier to maintain.',
      shortName: 'Kranti',
      years: '2024 – 25',
      company: 'Kranti Dynamics',
      role: 'Junior Flutter Developer Intern',
      period: 'Apr 2024 – May 2025',
      points: [
        'Refactored three legacy modules into modern Flutter components.',
        'Reduced application size by 12%.',
        'Improved maintainability.',
        'Developed and debugged prototypes.',
        'Collaborated with design and backend teams.',
      ],
      stack: ['Flutter'],
    ),
    Experience(
      headline: '15%',
      headlineCaption: 'Less development time',
      problem: 'New projects needed a reusable starting point.',
      solution: 'I led the creation of modular templates for future projects.',
      impact: 'Development time fell by 15% and front-end cycles sped up by 50%.',
      shortName: 'Pisyst',
      years: '2022 – 24',
      company: 'Pisyst India Pvt. Ltd',
      role: 'Full Stack Developer Intern',
      period: 'Aug 2022 – Mar 2024',
      points: [
        'Spearheaded creation of modular templates for future projects, '
            'reducing development time by 15% and ensuring code reusability.',
        'Accelerated front-end development cycles by 50%.',
      ],
    ),
  ];
}
