import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:podcast_player/core/errors/app_failure.dart';

final class DiscoveredPodcast {
  const DiscoveredPodcast({
    required this.title,
    required this.author,
    required this.feedUrl,
    this.artworkUrl,
    this.category,
    this.episodeCount,
  });

  final String title;
  final String author;
  final String feedUrl;
  final String? artworkUrl;
  final String? category;
  final int? episodeCount;
}

/// Searches public podcast directories with no account or backend required.
///
/// Uses the public iTunes Search API (open HTTPS JSON endpoint returning RSS feed URLs).
final class PodcastDiscoveryService {
  PodcastDiscoveryService({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 12),
              receiveTimeout: const Duration(seconds: 15),
              headers: const {'User-Agent': 'PodcastPlayer/0.1 (+open-rss)'},
            ),
          );

  final Dio _dio;

  Future<List<DiscoveredPodcast>> search(
    String query, {
    int limit = 25,
    CancelToken? cancelToken,
  }) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return const [];

    try {
      final response = await _dio.get<String>(
        'https://itunes.apple.com/search',
        queryParameters: {'media': 'podcast', 'term': trimmed, 'limit': limit},
        options: Options(responseType: ResponseType.plain),
        cancelToken: cancelToken,
      );

      final rawBody = response.data;
      if (rawBody == null || rawBody.isEmpty) return const [];
      final decoded = jsonDecode(rawBody);
      final results = decoded is Map<String, dynamic>
          ? decoded['results']
          : null;
      if (results is! List) return const [];

      final out = <DiscoveredPodcast>[];
      for (final raw in results) {
        if (raw is! Map) continue;
        final feedUrl = (raw['feedUrl'] as String?)?.trim();
        final title = (raw['collectionName'] as String?)?.trim();
        if (feedUrl == null ||
            feedUrl.isEmpty ||
            title == null ||
            title.isEmpty) {
          continue;
        }
        out.add(
          DiscoveredPodcast(
            title: title,
            author:
                (raw['artistName'] as String?)?.trim() ?? 'Unknown publisher',
            feedUrl: feedUrl,
            artworkUrl:
                (raw['artworkUrl600'] as String?) ??
                (raw['artworkUrl100'] as String?),
            category: (raw['primaryGenreName'] as String?)?.trim(),
            episodeCount: raw['trackCount'] as int?,
          ),
        );
      }
      return out;
    } on DioException catch (e) {
      throw NetworkFailure(
        'Could not search podcasts right now. Check your connection.',
        cause: e,
      );
    }
  }

  /// Interleaves the first few saved interests into one Discover feed.
  Future<List<DiscoveredPodcast>> searchForYou(
    List<String> topics, {
    int limit = 24,
  }) async {
    final selected = topics
        .map((t) => t.trim())
        .where((t) => t.isNotEmpty)
        .take(3)
        .toList();
    if (selected.isEmpty) return search('Technology', limit: limit);

    final perTopic = await Future.wait(
      selected.map((topic) async {
        try {
          return await search(topic);
        } catch (_) {
          return const <DiscoveredPodcast>[];
        }
      }),
    );

    final merged = <DiscoveredPodcast>[];
    final seen = <String>{};
    final maxLen = perTopic.fold<int>(
      0,
      (max, list) => list.length > max ? list.length : max,
    );
    for (var i = 0; i < maxLen; i++) {
      for (final list in perTopic) {
        if (i >= list.length) continue;
        final item = list[i];
        if (seen.add(item.feedUrl.toLowerCase())) merged.add(item);
        if (merged.length >= limit) return merged;
      }
    }
    return merged;
  }
}
