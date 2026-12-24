import 'package:flutter_test/flutter_test.dart';
import 'package:podcast_player/data/opml/opml_service.dart';
import 'package:podcast_player/domain/models/podcast_models.dart';

void main() {
  const service = OpmlService();

  test('exports and re-imports OPML subscriptions without duplicates', () {
    final now = DateTime.utc(2026, 12, 18);
    final shows = [
      Podcast(
        id: '1',
        feedUrl: 'https://signalpath.example/feed.xml',
        title: 'Signal Path',
        description: 'Infra',
        author: 'Marta',
        createdAt: now,
        updatedAt: now,
      ),
      Podcast(
        id: '2',
        feedUrl: 'https://margins.example/rss.xml',
        title: 'Margins',
        description: 'Essays',
        author: 'Daniel',
        createdAt: now,
        updatedAt: now,
      ),
    ];

    final xml = service.exportOpml(shows);
    final parsed = service.parseOpml(xml);

    expect(parsed, hasLength(2));
    expect(parsed[0].title, 'Signal Path');
    expect(parsed[0].feedUrl, 'https://signalpath.example/feed.xml');
    expect(parsed[1].feedUrl, 'https://margins.example/rss.xml');
  });

  test('skips invalid URLs and deduplicates identical feeds in OPML', () {
    const raw = '''
    <opml version="2.0">
      <body>
        <outline text="Good" xmlUrl="https://example.com/a.xml" />
        <outline text="Dup" xmlUrl="HTTPS://EXAMPLE.COM/a.xml" />
        <outline text="Bad" xmlUrl="javascript:alert(1)" />
      </body>
    </opml>
    ''';
    final parsed = service.parseOpml(raw);
    expect(parsed, hasLength(1));
    expect(parsed.first.feedUrl, 'https://example.com/a.xml');
  });
}
