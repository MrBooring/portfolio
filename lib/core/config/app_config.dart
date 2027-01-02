/// Settings that can differ between builds. Override any of them with
/// `--dart-define=NAME=value`. None are secrets: everything in a web app
/// can be read by its visitors.
abstract final class AppConfig {
  /// `false` serves the bundled JSON without calling Firestore.
  static const bool useFirestore =
      bool.fromEnvironment('USE_FIRESTORE', defaultValue: true);

  static const String contentDocument = String.fromEnvironment(
    'CONTENT_DOCUMENT',
    defaultValue: 'content/portfolio',
  );

  static const String firestoreHost = 'firestore.googleapis.com';

  /// How long to wait for Firestore before using the bundled content.
  static const Duration contentTimeout = Duration(seconds: 3);
}
