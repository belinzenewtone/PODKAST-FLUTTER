import 'package:podcast_player/core/errors/app_failure.dart';

/// Conservative HTTP/HTTPS URL validator & normalizer for podcast feeds.
///
/// Preserves meaningful query parameters and rejects non-HTTP(S) schemes.
final class FeedUrlValidator {
  const FeedUrlValidator._();

  /// Validates [raw] and returns a conservatively normalized [Uri].
  /// Throws [InvalidUrlFailure] on invalid input.
  static Uri validateAndNormalize(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      throw const InvalidUrlFailure('Please enter a podcast RSS feed URL.');
    }

    var candidate = trimmed;
    if (!candidate.contains('://')) {
      // Allow bare hostnames like "feeds.example.com/show.xml" by defaulting to https.
      if (RegExp(r'^[a-zA-Z0-9-]+(\.[a-zA-Z0-9-]+)+(/.*)?$')
          .hasMatch(candidate)) {
        candidate = 'https://$candidate';
      } else {
        throw const InvalidUrlFailure();
      }
    }

    final uri = Uri.tryParse(candidate);
    if (uri == null || !uri.hasScheme || !uri.hasAuthority) {
      throw const InvalidUrlFailure();
    }

    final scheme = uri.scheme.toLowerCase();
    if (scheme != 'http' && scheme != 'https') {
      throw const InvalidUrlFailure(
        'Only http and https feed addresses are supported.',
      );
    }

    final host = uri.host.toLowerCase();
    if (host.isEmpty || (!host.contains('.') && host != 'localhost')) {
      throw const InvalidUrlFailure();
    }

    // Remove fragment (never sent to server) and normalize scheme/host casing;
    // keep path and query parameters intact.
    return Uri(
      scheme: scheme,
      userInfo: uri.userInfo,
      host: host,
      port:
          uri.hasPort &&
              !((scheme == 'http' && uri.port == 80) ||
                  (scheme == 'https' && uri.port == 443))
          ? uri.port
          : null,
      path: uri.path,
      query: uri.hasQuery ? uri.query : null,
    );
  }

  /// Resolves a potentially relative URL (enclosure or artwork) against [baseFeedUri].
  static String? resolveUrl(String? rawUrl, Uri baseFeedUri) {
    if (rawUrl == null) return null;
    final trimmed = rawUrl.trim();
    if (trimmed.isEmpty) return null;

    final parsed = Uri.tryParse(trimmed);
    if (parsed == null) return null;

    final resolved = parsed.hasScheme ? parsed : baseFeedUri.resolveUri(parsed);
    final scheme = resolved.scheme.toLowerCase();
    if (scheme != 'http' && scheme != 'https') return null;
    return resolved.toString();
  }
}
