import 'package:podcast_player/core/errors/app_failure.dart';
import 'package:podcast_player/domain/models/podcast_models.dart';
import 'package:podcast_player/domain/value_objects/feed_url_validator.dart';
import 'package:xml/xml.dart';

final class OpmlFeedEntry {
  const OpmlFeedEntry({required this.title, required this.feedUrl});

  final String title;
  final String feedUrl;
}

/// Imports and exports podcast subscriptions using standard OPML 2.0 XML.
final class OpmlService {
  const OpmlService();

  List<OpmlFeedEntry> parseOpml(String xmlContent) {
    final XmlDocument doc;
    try {
      doc = XmlDocument.parse(xmlContent.trim());
    } on XmlException catch (e) {
      throw MalformedXmlFailure('Could not read OPML file.', e);
    }

    final seen = <String>{};
    final entries = <OpmlFeedEntry>[];

    for (final outline in doc.findAllElements('outline')) {
      final rawUrl =
          outline.getAttribute('xmlUrl') ??
          outline.getAttribute('xmlurl') ??
          outline.getAttribute('url');
      if (rawUrl == null || rawUrl.trim().isEmpty) continue;

      try {
        final normalized = FeedUrlValidator.validateAndNormalize(rawUrl)
            .toString();
        if (!seen.add(normalized)) continue;
        final title =
            (outline.getAttribute('title') ??
                    outline.getAttribute('text') ??
                    normalized)
                .trim();
        entries.add(OpmlFeedEntry(title: title, feedUrl: normalized));
      } on InvalidUrlFailure {
        // Skip invalid entries cleanly rather than failing the whole import.
      }
    }
    return entries;
  }

  String exportOpml(List<Podcast> podcasts) {
    final builder = XmlBuilder();
    builder.processing('xml', 'version="1.0" encoding="UTF-8"');
    builder.element(
      'opml',
      attributes: {'version': '2.0'},
      nest: () {
        builder.element(
          'head',
          nest: () {
            builder.element('title', nest: 'Podcast Player Subscriptions');
            builder.element(
              'dateCreated',
              nest: DateTime.now().toUtc().toIso8601String(),
            );
          },
        );
        builder.element(
          'body',
          nest: () {
            builder.element(
              'outline',
              attributes: {'text': 'feeds', 'title': 'feeds'},
              nest: () {
                for (final p in podcasts) {
                  builder.element(
                    'outline',
                    attributes: {
                      'type': 'rss',
                      'text': p.title,
                      'title': p.title,
                      'xmlUrl': p.feedUrl,
                      if (p.websiteUrl != null) 'htmlUrl': p.websiteUrl!,
                    },
                  );
                }
              },
            );
          },
        );
      },
    );
    return builder.buildDocument().toXmlString(pretty: true);
  }
}
