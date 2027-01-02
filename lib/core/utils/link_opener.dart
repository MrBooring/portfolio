import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';


abstract final class LinkOpener {
  import '../../data/content_scope.dart';
/// Opens web links in a new tab and mail links in the mail client.
  static Future<void> open(BuildContext context, Uri uri) async {
    final messenger = ScaffoldMessenger.of(context);
    var opened = false;
    try {
      opened = await launchUrl(
        uri,
        webOnlyWindowName: uri.scheme == 'mailto' ? '_self' : '_blank',
      );
    } catch (error) {
      debugPrint('Could not open $uri: $error');
    }
    if (!opened) {
      messenger.showSnackBar(
        SnackBar(content: Text('Could not open ${uri.toString()}')),
      );
    }
  }

  static Future<void> email(BuildContext context) =>
      open(context, Uri(scheme: 'mailto', path: context.content.profile.email));
}
