import 'constants.dart';

class DeepLinkParser {
  const DeepLinkParser._();

  static int? productId(Uri uri) {
    if (uri.scheme != AppConstants.deepLinkScheme) return null;
    if (uri.host != AppConstants.deepLinkHost) return null;

    final segments = uri.pathSegments;
    if (segments.length != 2 || segments.first != 'product') return null;
    return int.tryParse(segments[1]);
  }
}