import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:podcast_player/core/errors/app_failure.dart';
import 'package:podcast_player/data/rss/rss_utils.dart';
import 'package:podcast_player/domain/models/podcast_models.dart';
import 'package:podcast_player/domain/value_objects/feed_url_validator.dart';
import 'package:xml/xml.dart';

/// Namespace-URI-aware RSS 2.0 podcast parser with iTunes & Podcasting 2.0 support.
///
/// Matches extensions by namespace URI + local name rather than hardcoded prefixes.
final class RssFeedParser {
  const RssFeedParser();

  static const _itunesNs = 'http://www.itunes.com/dtds/podcast-1.0.dtd';
  static const _contentNs = 'http://purl.org/rss/1.0/modules/content/';
  static const _podcastNs = 'https://podcastindex.org/namespace/1.0';

  ParsedFeed parse({required String xmlBody, required Uri finalFeedUri}) {
    final trimmed = xmlBody.trimLeft();
    if (trimmed.isEmpty) {
      throw const MalformedXmlFailure('The feed response was empty.');
    }

    // Reject HTML documents early with a helpful error.
    final lowerHead = trimmed
        .substring(0, trimmed.length < 256 ? trimmed.length : 256)
        .toLowerCase();
    if (lowerHead.startsWith('<!doctype html') ||
        lowerHead.startsWith('<html')) {
      throw const UnsupportedFeedFormatFailure(
        'This address is a web page, not a podcast RSS feed.',
      );
    }

    final XmlDocument doc;
    try {
      doc = XmlDocument.parse(trimmed);
    } on XmlException catch (e) {
      throw MalformedXmlFailure('Could not parse RSS XML.', e);
    }

    final root = doc.rootElement;
    if (root.name.local.toLowerCase() != 'rss') {
      throw const UnsupportedFeedFormatFailure(
        'Only RSS 2.0 podcast feeds are supported.',
      );
    }

    final channel = _firstChild(root, 'channel');
    if (channel == null) {
      throw const UnsupportedFeedFormatFailure(
        'RSS feed is missing a <channel> element.',
      );
    }

    final title = _childText(channel, 'title')?.trim();
    if (title == null || title.isEmpty) {
      throw const UnsupportedFeedFormatFailure(
        'RSS feed is missing a podcast title.',
      );
    }

    final rawDesc =
        _childText(channel, 'description') ??
        _childTextNs(channel, 'summary', _itunesNs) ??
        '';
    final description = HtmlSanitizer.toPlainText(rawDesc);

    final author =
        (_childTextNs(channel, 'author', _itunesNs) ??
                _childText(channel, 'managingEditor') ??
                '')
            .trim();

    final websiteUrl = FeedUrlValidator.resolveUrl(
      _childText(channel, 'link'),
      finalFeedUri,
    );

    final artworkUrl = _extractArtwork(channel, finalFeedUri);
    final language = _childText(channel, 'language')?.trim();
    final category = _firstChildNs(
      channel,
      'category',
      _itunesNs,
    )?.getAttribute('text')?.trim();

    final seenIdentities = <String>{};
    final episodes = <ParsedEpisode>[];

    for (final item in _children(channel, 'item')) {
      final parsed = _parseItem(item, finalFeedUri, fallbackAuthor: author);
      if (parsed == null) continue;
      if (seenIdentities.add(parsed.stableIdentity)) {
        episodes.add(parsed);
      }
    }

    return ParsedFeed(
      feedUrl: finalFeedUri.toString(),
      title: title,
      description: description,
      author: author.isEmpty ? 'Unknown publisher' : author,
      artworkUrl: artworkUrl,
      websiteUrl: websiteUrl,
      language: language,
      category: category,
      episodes: episodes,
    );
  }

  ParsedEpisode? _parseItem(
    XmlElement item,
    Uri baseUri, {
    required String fallbackAuthor,
  }) {
    final enclosure = _firstChild(item, 'enclosure');
    final rawEnclosureUrl = enclosure?.getAttribute('url');
    final enclosureUrl = FeedUrlValidator.resolveUrl(rawEnclosureUrl, baseUri);
    if (enclosureUrl == null) {
      // Skip items without a valid audio enclosure.
      return null;
    }

    final title = (_childText(item, 'title') ?? '').trim();
    final safeTitle = title.isEmpty ? 'Untitled episode' : title;

    final guid = _childText(item, 'guid')?.trim();
    final publishedAt = parseRssDate(_childText(item, 'pubDate'));

    final stableIdentity = _computeStableIdentity(
      guid: guid,
      enclosureUrl: enclosureUrl,
      publishedAt: publishedAt,
    );

    final contentEncoded = _childTextNs(item, 'encoded', _contentNs);
    final rawDesc = _childText(item, 'description');
    final itunesSummary = _childTextNs(item, 'summary', _itunesNs);
    final htmlSource = contentEncoded ?? rawDesc ?? itunesSummary;

    final mimeType = enclosure?.getAttribute('type')?.trim();
    final lengthBytes = int.tryParse(enclosure?.getAttribute('length') ?? '');
    final duration = parseRssDuration(
      _childTextNs(item, 'duration', _itunesNs),
    );
    final artworkUrl = _extractArtwork(item, baseUri);
    final author =
        (_childTextNs(item, 'author', _itunesNs) ??
                _childText(item, 'author') ??
                fallbackAuthor)
            .trim();

    final episodeNumber = int.tryParse(
      (_childTextNs(item, 'episode', _itunesNs) ?? '').trim(),
    );
    final seasonNumber = int.tryParse(
      (_childTextNs(item, 'season', _itunesNs) ?? '').trim(),
    );
    final isExplicit = _parseExplicit(
      _childTextNs(item, 'explicit', _itunesNs),
    );
    final chaptersUrl = FeedUrlValidator.resolveUrl(
      _firstChildNs(item, 'chapters', _podcastNs)?.getAttribute('url'),
      baseUri,
    );

    // Podcasting 2.0 <podcast:transcript> — prefer JSON, then VTT, then SRT.
    final (transcriptUrl, transcriptMimeType) = _extractTranscript(
      item,
      baseUri,
    );

    // Detect video URL either from primary enclosure or <podcast:alternateEnclosure>.
    final videoUrl = _extractVideoUrl(
      item,
      baseUri,
      primaryUrl: enclosureUrl,
      primaryMimeType: mimeType,
    );

    return ParsedEpisode(
      stableIdentity: stableIdentity,
      guid: (guid != null && guid.isNotEmpty) ? guid : null,
      title: safeTitle,
      description: HtmlSanitizer.toPlainText(
        rawDesc ?? itunesSummary ?? contentEncoded,
      ),
      htmlDescription: HtmlSanitizer.sanitizeHtml(htmlSource),
      enclosureUrl: enclosureUrl,
      enclosureMimeType: (mimeType != null && mimeType.isNotEmpty)
          ? mimeType
          : null,
      enclosureLengthBytes: lengthBytes,
      publishedAt: publishedAt,
      duration: duration,
      artworkUrl: artworkUrl,
      author: author.isEmpty ? null : author,
      episodeNumber: episodeNumber,
      seasonNumber: seasonNumber,
      isExplicit: isExplicit,
      chaptersUrl: chaptersUrl,
      transcriptUrl: transcriptUrl,
      transcriptMimeType: transcriptMimeType,
      videoUrl: videoUrl,
    );
  }

  static String _computeStableIdentity({
    required String? guid,
    required String enclosureUrl,
    required DateTime? publishedAt,
  }) {
    if (guid != null && guid.isNotEmpty) {
      return 'guid:$guid';
    }
    final seed =
        '$enclosureUrl|${publishedAt?.toUtc().toIso8601String() ?? ''}';
    final digest = sha256.convert(utf8.encode(seed)).toString();
    return 'hash:$digest';
  }

  static (String?, String?) _extractTranscript(XmlElement item, Uri baseUri) {
    final candidates = item.childElements.where(
      (e) =>
          e.name.local.toLowerCase() == 'transcript' &&
          e.name.namespaceUri == _podcastNs,
    );
    String? bestUrl;
    String? bestMime;
    var bestScore = -1;
    for (final el in candidates) {
      final url = FeedUrlValidator.resolveUrl(el.getAttribute('url'), baseUri);
      if (url == null) continue;
      final mime = (el.getAttribute('type') ?? '').trim().toLowerCase();
      final score = switch (mime) {
        'application/json' => 4,
        'text/vtt' => 3,
        'application/srt' || 'application/x-subrip' || 'text/srt' => 2,
        _ => mime.contains('vtt') || mime.contains('srt') ? 1 : 0,
      };
      if (score > bestScore) {
        bestScore = score;
        bestUrl = url;
        bestMime = mime.isEmpty ? null : mime;
      }
    }
    return (bestUrl, bestMime);
  }

  static String? _extractVideoUrl(
    XmlElement item,
    Uri baseUri, {
    required String primaryUrl,
    required String? primaryMimeType,
  }) {
    // Check Podcasting 2.0 <podcast:alternateEnclosure type="video/...">
    for (final el in item.childElements) {
      if (el.name.local.toLowerCase() == 'alternateenclosure' &&
          el.name.namespaceUri == _podcastNs) {
        final type = (el.getAttribute('type') ?? '').trim().toLowerCase();
        if (type.startsWith('video/')) {
          for (final src in el.childElements) {
            if (src.name.local.toLowerCase() == 'source' &&
                src.name.namespaceUri == _podcastNs) {
              final uri = FeedUrlValidator.resolveUrl(
                src.getAttribute('uri'),
                baseUri,
              );
              if (uri != null) return uri;
            }
          }
        }
      }
    }
    if (Episode.isVideoMedia(primaryUrl, primaryMimeType)) {
      return primaryUrl;
    }
    return null;
  }

  static String? _extractArtwork(XmlElement parent, Uri baseUri) {
    final itunesImg = _firstChildNs(parent, 'image', _itunesNs);
    final itunesHref = itunesImg?.getAttribute('href');
    if (itunesHref != null && itunesHref.trim().isNotEmpty) {
      return FeedUrlValidator.resolveUrl(itunesHref, baseUri);
    }
    final rssImage = _firstChild(parent, 'image');
    final rssUrl = rssImage != null ? _childText(rssImage, 'url') : null;
    return FeedUrlValidator.resolveUrl(rssUrl, baseUri);
  }

  static bool? _parseExplicit(String? raw) {
    if (raw == null) return null;
    return switch (raw.trim().toLowerCase()) {
      'yes' || 'true' || 'explicit' => true,
      'no' || 'false' || 'clean' => false,
      _ => null,
    };
  }

  static Iterable<XmlElement> _children(XmlElement parent, String localName) {
    return parent.childElements.where(
      (e) => e.name.local.toLowerCase() == localName.toLowerCase(),
    );
  }

  static XmlElement? _firstChild(XmlElement parent, String localName) {
    for (final e in parent.childElements) {
      if (e.name.local.toLowerCase() == localName.toLowerCase() &&
          (e.name.namespaceUri == null || e.name.namespaceUri!.isEmpty)) {
        return e;
      }
    }
    return null;
  }

  static XmlElement? _firstChildNs(
    XmlElement parent,
    String localName,
    String namespaceUri,
  ) {
    for (final e in parent.childElements) {
      if (e.name.local.toLowerCase() == localName.toLowerCase() &&
          e.name.namespaceUri == namespaceUri) {
        return e;
      }
    }
    return null;
  }

  static String? _childText(XmlElement parent, String localName) =>
      _firstChild(parent, localName)?.innerText;

  static String? _childTextNs(
    XmlElement parent,
    String localName,
    String namespaceUri,
  ) => _firstChildNs(parent, localName, namespaceUri)?.innerText;
}
