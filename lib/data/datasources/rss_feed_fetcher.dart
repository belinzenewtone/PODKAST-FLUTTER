import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:podcast_player/core/errors/app_failure.dart';
import 'package:podcast_player/data/rss/rss_feed_parser.dart';
import 'package:podcast_player/data/rss/transcript_parser.dart';
import 'package:podcast_player/domain/models/podcast_models.dart';
import 'package:podcast_player/domain/value_objects/feed_url_validator.dart';

final class FeedFetchResult {
  const FeedFetchResult.notModified()
    : notModified = true,
      feed = null,
      etag = null,
      lastModified = null;

  const FeedFetchResult.updated({
    required ParsedFeed this.feed,
    this.etag,
    this.lastModified,
  }) : notModified = false;

  final bool notModified;
  final ParsedFeed? feed;
  final String? etag;
  final String? lastModified;
}

/// Fetches public RSS feeds directly via [Dio] with timeouts, size limits,
/// conditional ETag/Last-Modified requests, and typed [AppFailure] mapping.
final class RssFeedFetcher {
  RssFeedFetcher({Dio? dio, this.parser = const RssFeedParser()})
    : _dio = dio ?? _createDefaultDio();

  final Dio _dio;
  final RssFeedParser parser;

  static const int maxFeedBytes = 10 * 1024 * 1024; // 10 MB

  static Dio _createDefaultDio() {
    return Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 25),
        sendTimeout: const Duration(seconds: 15),
        maxRedirects: 5,
        headers: const {
          'User-Agent': 'PodcastPlayer/0.1 (+open-rss)',
          'Accept':
              'application/rss+xml, application/xml, text/xml;q=0.9, */*;q=0.5',
        },
        validateStatus: (status) =>
            status != null &&
            (status == 304 || (status >= 200 && status < 300)),
      ),
    );
  }

  Future<FeedFetchResult> fetchFeed(
    String rawUrl, {
    String? etag,
    String? lastModified,
    CancelToken? cancelToken,
  }) async {
    final normalizedUri = FeedUrlValidator.validateAndNormalize(rawUrl);
    final headers = <String, Object>{};
    if (etag != null && etag.isNotEmpty) {
      headers['If-None-Match'] = etag;
    }
    if (lastModified != null && lastModified.isNotEmpty) {
      headers['If-Modified-Since'] = lastModified;
    }

    try {
      final response = await _dio.get<List<int>>(
        normalizedUri.toString(),
        options: Options(headers: headers, responseType: ResponseType.bytes),
        cancelToken: cancelToken,
      );

      if (response.statusCode == 304) {
        return const FeedFetchResult.notModified();
      }

      final bytes = response.data;
      if (bytes == null || bytes.isEmpty) {
        throw const MalformedXmlFailure('The server returned an empty feed.');
      }
      if (bytes.length > maxFeedBytes) {
        throw const UnsupportedFeedFormatFailure(
          'This feed exceeds the maximum supported size (10 MB).',
        );
      }

      final body = utf8.decode(bytes, allowMalformed: true);
      final finalUri = response.realUri.hasScheme
          ? response.realUri
          : normalizedUri;
      final parsed = parser.parse(xmlBody: body, finalFeedUri: finalUri);

      return FeedFetchResult.updated(
        feed: parsed,
        etag: response.headers.value('etag'),
        lastModified: response.headers.value('last-modified'),
      );
    } on AppFailure {
      rethrow;
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  /// Fetches and parses a Podcasting 2.0 JSON chapters file.
  Future<List<EpisodeChapter>> fetchChapters({
    required String episodeId,
    required String chaptersUrl,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.get<Object?>(
        chaptersUrl,
        options: Options(responseType: ResponseType.json),
        cancelToken: cancelToken,
      );
      final data = response.data;
      final map = data is String ? jsonDecode(data) : data;
      if (map is! Map<String, dynamic>) return const [];
      final list = map['chapters'];
      if (list is! List) return const [];

      final chapters = <EpisodeChapter>[];
      for (var i = 0; i < list.length; i++) {
        final item = list[i];
        if (item is! Map) continue;
        final startTime = item['startTime'];
        if (startTime is! num) continue;
        final title = (item['title'] as String?)?.trim();
        if (title == null || title.isEmpty) continue;
        chapters.add(
          EpisodeChapter(
            episodeId: episodeId,
            index: i,
            start: Duration(milliseconds: (startTime * 1000).round()),
            title: title,
            url: item['url'] as String?,
            imageUrl: item['img'] as String?,
          ),
        );
      }
      chapters.sort((a, b) => a.start.compareTo(b.start));
      return chapters;
    } catch (_) {
      return const [];
    }
  }

  /// Fetches and parses a Podcasting 2.0 transcript (JSON, WebVTT, or SRT).
  Future<List<TranscriptCue>> fetchTranscript({
    required String transcriptUrl,
    String? mimeType,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.get<String>(
        transcriptUrl,
        options: Options(responseType: ResponseType.plain),
        cancelToken: cancelToken,
      );
      final body = response.data;
      if (body == null || body.isEmpty) return const [];
      return TranscriptParser.parse(body: body, mimeType: mimeType);
    } catch (_) {
      return const [];
    }
  }

  AppFailure _mapDioException(DioException e) {
    final code = e.response?.statusCode;
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.sendTimeout) {
      return NetworkFailure(
        'The request timed out. Please check your connection and try again.',
        cause: e,
      );
    }
    if (e.type == DioExceptionType.connectionError) {
      return NetworkFailure(
        'Could not reach the network. Check your internet connection.',
        cause: e,
      );
    }
    if (code == 404 || code == 410) {
      return NetworkFailure(
        'Podcast feed not found (HTTP $code). Double-check the address.',
        cause: e,
      );
    }
    if (code != null && code >= 500) {
      return NetworkFailure(
        'The podcast server returned an error (HTTP $code). Try again later.',
        cause: e,
      );
    }
    return NetworkFailure(
      'Could not download the podcast feed. Please try again.',
      cause: e,
    );
  }
}
