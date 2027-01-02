import 'models/project.dart';

/// Project and skill copy that appears in the Projects section.
abstract final class ProjectContent {
  static const String _images = 'assets/images/projects';
  static const String _play = 'https://play.google.com/store/apps/details?id=';

  static const List<Project> featured = [
    Project(
      name: 'Hemo QR',
      category: 'Healthcare technology',
      summary: 'Smartphone haemoglobin screening: scan a test strip with the '
          'camera and read the result.',
      highlights: [
        'Integrated camera functionality for rapid screening.',
        'Delivered real-time screening results.',
        'Featured at India G20 MedTech Expo 2023.',
      ],
      stack: ['Flutter'],
      links: [
        ProjectLink('Google Play', '${_play}com.smartqr.hemoqr'),
        ProjectLink('Project link', 'https://bit.ly/hemoqr'),
      ],
      motif: ProjectMotif.scan,
    ),
    Project(
      name: 'PayTrakz',
      category: 'Business finance',
      summary: 'Expense and project tracking for businesses and professionals.',
      highlights: [
        'Payment management.',
        'Order tracking.',
        'Team collaboration.',
        'Razorpay integration.',
      ],
      stack: ['Flutter', 'Razorpay'],
      links: [
        ProjectLink('Google Play', '${_play}com.infobytestechnosys.paytrakz'),
      ],
      motif: ProjectMotif.ledger,
    ),
    Project(
      name: 'Oil Edge',
      category: 'B2B bidding and distribution · MVP',
      summary: 'I identified the business opportunity and onboarded the client '
          'by turning their requirements into a proposed software solution.',
      highlights: [
        'Bidding and negotiation between buyers and sellers.',
        'Price visibility across oil products.',
        'Order, delivery and payment details.',
      ],
      motif: ProjectMotif.droplet,
      screenshots: [
        '$_images/oil_edge_home.jpg',
        '$_images/oil_edge_bid.jpg',
      ],
      note: 'Screens from the MVP concept, with sample data.',
    ),
    Project(
      name: 'Client Portal',
      category: 'Wealth management',
      summary: 'A platform where investors manage their accounts.',
      highlights: [
        'Account management and statement access.',
        'User preferences.',
        'Feature-based architecture.',
        'Performance optimization.',
      ],
      stack: ['Flutter', 'Riverpod', 'Dio', 'GoRouter'],
      motif: ProjectMotif.shield,
      note: 'Confidential work, so no screenshots.',
    ),
  ];

  static const List<Project> more = [
    Project(
      name: 'PrePapQR',
      category: 'Health',
      summary: 'Companion app for a paper-sensor vaginal pH test kit.',
      highlights: [],
      links: [ProjectLink('Google Play', '${_play}com.smartqr.prepapqr')],
    ),
    Project(
      name: 'Vital Stats',
      category: 'Health companion',
      summary: 'Tracks exercise, water, calories and sleep, stored locally.',
      highlights: [],
      stack: ['Flutter', 'GetX', 'sqflite'],
      links: [
        ProjectLink('GitHub', 'https://github.com/MrBooring/Vital_Stats'),
      ],
      screenshots: [
        '$_images/vital_stats_intro.jpg',
        '$_images/vital_stats_home.jpg',
      ],
    ),
    Project(
      name: 'Sign Language Translator',
      category: 'Accessibility',
      summary: 'Turns English text or speech into hand-sign demonstrations.',
      highlights: [],
      stack: ['Flutter', 'GetX', 'Speech to text'],
      links: [
        ProjectLink(
          'GitHub',
          'https://github.com/MrBooring/Eng-to-Hand-Sign-Langwage-Translator',
        ),
      ],
    ),
    Project(
      name: 'Fanbuku',
      category: 'Fantasy sports · no longer online',
      summary: 'Basketball fantasy game with PayPal payments, push '
          'notifications and Firebase.',
      highlights: [],
      stack: ['Flutter', 'GetX', 'Firebase'],
    ),
  ];
}
