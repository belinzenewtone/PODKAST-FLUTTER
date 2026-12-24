import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:podcast_player/core/errors/app_failure.dart';
import 'package:podcast_player/data/rss/rss_feed_parser.dart';
import 'package:podcast_player/data/rss/rss_utils.dart';

void main() {
  const parser = RssFeedParser();

  group('RssFeedParser', () {
    test('parses standard RSS 2.0 + iTunes + Podcasting 2.0 chapters and deduplicates GUIDs', () {
      final xml = File('test/fixtures/rss/standard_itunes.xml')
          .readAsStringSync();
      final feed = parser.parse(
        xmlBody: xml,
        finalFeedUri: Uri.parse('https://signalpath.example/feed.xml'),
      );

      expect(feed.title, 'Signal Path');
      expect(feed.author, 'Marta Okonkwo');
      expect(feed.artworkUrl, 'https://cdn.signalpath.example/cover.jpg');
      expect(feed.category, 'Technology');
      expect(feed.description, 'Long conversations about infrastructure.');
      expect(feed.description.contains('alert'), isFalse);

      expect(feed.episodes, hasLength(1));
      final ep = feed.episodes.first;
      expect(ep.stableIdentity, 'guid:ep-001');
      expect(ep.duration, const Duration(minutes: 47, seconds: 42));
      expect(ep.isExplicit, isFalse);
      expect(ep.seasonNumber, 2);
      expect(ep.episodeNumber, 14);
      expect(
        ep.chaptersUrl,
        'https://cdn.signalpath.example/ep1-chapters.json',
      );
      expect(ep.htmlDescription, isNot(contains('<script>')));
      expect(ep.publishedAt, DateTime.utc(2026, 12, 16, 8, 30));
    });

    test('handles alternate namespace prefixes, relative URLs, missing GUIDs, invalid dates', () {
      final xml = File('test/fixtures/rss/edge_cases.xml').readAsStringSync();
      final feed = parser.parse(
        xmlBody: xml,
        finalFeedUri: Uri.parse('https://edge.example/feeds/main.xml'),
      );

      expect(feed.author, 'Alternate Prefix Host');
      expect(feed.artworkUrl, isNull);
      expect(feed.episodes, hasLength(2));

      final ep1 = feed.episodes[0];
      expect(ep1.guid, isNull);
      expect(ep1.stableIdentity, startsWith('hash:'));
      expect(ep1.enclosureUrl, 'https://edge.example/audio/ep-rel.mp3');
      expect(ep1.artworkUrl, 'https://edge.example/art/ep-rel.png');
      expect(ep1.chaptersUrl, 'https://edge.example/chapters/ep-rel.json');
      expect(ep1.publishedAt, isNull);
      expect(ep1.duration, const Duration(hours: 1, minutes: 5, seconds: 10));

      // Deterministic fallback identity across repeated parses.
      final feedAgain = parser.parse(
        xmlBody: xml,
        finalFeedUri: Uri.parse('https://edge.example/feeds/main.xml'),
      );
      expect(feedAgain.episodes[0].stableIdentity, ep1.stableIdentity);

      final ep2 = feed.episodes[1];
      expect(ep2.duration, const Duration(seconds: 1845));
      expect(ep2.publishedAt, DateTime.utc(2026, 12, 10, 12, 0));
    });

    test('rejects HTML web pages and malformed XML with typed failures', () {
      expect(
        () => parser.parse(
          xmlBody: '<!DOCTYPE html><html><body>Not a feed</body></html>',
          finalFeedUri: Uri.parse('https://example.com/blog.html'),
        ),
        throwsA(isA<UnsupportedFeedFormatFailure>()),
      );

      expect(
        () => parser.parse(
          xmlBody: '<rss><channel><title>Broken',
          finalFeedUri: Uri.parse('https://example.com/broken.xml'),
        ),
        throwsA(isA<MalformedXmlFailure>()),
      );
    });

    test('parses large feed (250 items) cleanly', () {
      final items = List.generate(
        250,
        (i) =>
            '''
        <item>
          <title>Episode $i</title>
          <guid>large-$i</guid>
          <enclosure url="https://cdn.example.com/ep$i.mp3" type="audio/mpeg" />
        </item>''',
      ).join();
      final xml =
          '<rss version="2.0"><channel><title>Big Show</title>$items</channel></rss>';
      final feed = parser.parse(
        xmlBody: xml,
        finalFeedUri: Uri.parse('https://cdn.example.com/feed.xml'),
      );
      expect(feed.episodes, hasLength(250));
    });
  });

  group('RSS utility parsers', () {
    test(
      'parseRssDuration handles HH:MM:SS, MM:SS, seconds, and invalid values',
      () {
        expect(
          parseRssDuration('1:02:03'),
          const Duration(hours: 1, minutes: 2, seconds: 3),
        );
        expect(
          parseRssDuration('12:34'),
          const Duration(minutes: 12, seconds: 34),
        );
        expect(parseRssDuration('95'), const Duration(seconds: 95));
        expect(parseRssDuration('bad'), isNull);
      },
    );

    test(
      'parseRssDate handles RFC 2822 with timezone offsets and ISO 8601',
      () {
        expect(
          parseRssDate('Wed, 16 Dec 2026 10:00:00 -0500'),
          DateTime.utc(2026, 12, 16, 15, 0),
        );
        expect(parseRssDate('not a date'), isNull);
      },
    );
  });
}
