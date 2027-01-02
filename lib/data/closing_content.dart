/// Copy for the achievements, education and contact sections.
abstract final class ClosingContent {
  static const int slowMs = 1100;
  static const int fastMs = 120;
  static const String raceTitle = 'Web interaction delay, before and after';
  static const String raceCaption =
      'INP cut from about 1100ms to 120ms. Both lanes run in real time.';

  static const String latencyCaption =
      'Initial API and authentication latency, down from 583ms through '
      'in-memory JWT caching.';
  static const String sizeCaption =
      'Smaller application after refactoring three legacy modules.';
  static const String expoCaption =
      'Hemo QR was featured at India G20 MedTech Expo 2023.';
  static const String openSourceCaption =
      'Open-source UI theming fixes for light and dark mode, merged into '
      'Resonate by AOSSIE.';
  static const String openSourceUrl =
      'https://github.com/AOSSIE-Org/Resonate/pull/297';

  static const String degree = 'Bachelor of Computer Applications (BCA)';
  static const String college = 'S M Joshi College, Pune';
  static const String studyYears = '2022 – 2025';

  static const String contactTitle =
      "Have an interesting idea? Let's build something great.";
}
