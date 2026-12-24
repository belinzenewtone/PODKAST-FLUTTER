import 'package:flutter_test/flutter_test.dart';
import 'package:podcast_player/core/errors/app_failure.dart';
import 'package:podcast_player/domain/value_objects/feed_url_validator.dart';

void main() {
  group('FeedUrlValidator', () {
    test('accepts and normalizes valid https and http URLs while preserving query params', () {
      final u1 = FeedUrlValidator.validateAndNormalize(
        '  HTTPS://Feeds.Example.COM:443/show.xml?token=AbC123#frag ',
      );
      expect(u1.toString(), 'https://feeds.example.com/show.xml?token=AbC123');

      final u2 = FeedUrlValidator.validateAndNormalize('feeds.example.com/rss');
      expect(u2.toString(), 'https://feeds.example.com/rss');
    });

    test('rejects empty, malformed, and non-http schemes', () {
      for (final bad in [
        '',
        '   ',
        'abc',
        'ftp://example.com/feed.xml',
        'javascript:alert(1)',
      ]) {
        expect(
          () => FeedUrlValidator.validateAndNormalize(bad),
          throwsA(isA<InvalidUrlFailure>()),
          reason: 'Expected $bad to throw InvalidUrlFailure',
        );
      }
    });

    test('resolves relative URLs against base feed URI', () {
      final base = Uri.parse('https://cdn.example.com/shows/feed.xml');
      expect(
        FeedUrlValidator.resolveUrl('/media/ep1.mp3', base),
        'https://cdn.example.com/media/ep1.mp3',
      );
      expect(
        FeedUrlValidator.resolveUrl('ep2.mp3', base),
        'https://cdn.example.com/shows/ep2.mp3',
      );
      expect(FeedUrlValidator.resolveUrl('javascript:void(0)', base), isNull);
    });
  });
}
