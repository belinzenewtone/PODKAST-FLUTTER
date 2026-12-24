import 'package:dio/dio.dart';
import 'package:podcast_player/data/datasources/rss_feed_fetcher.dart';
import 'package:podcast_player/data/opml/opml_service.dart';
import 'package:podcast_player/domain/models/podcast_models.dart';
import 'package:podcast_player/domain/repositories/repositories.dart';

final class OpmlImportReport {
  const OpmlImportReport({
    required this.importedCount,
    required this.failedCount,
  });

  final int importedCount;
  final int failedCount;
}

/// Coordinates adding RSS feeds, conditional refresh (ETag/304), and OPML import.
final class FeedSyncService {
  FeedSyncService({
    required this._fetcher,
    required this._podcastRepo,
    required this._opmlService,
  });

  final RssFeedFetcher _fetcher;
  final PodcastRepository _podcastRepo;
  final OpmlService _opmlService;

  Future<Podcast> addPodcastByUrl(
    String rawUrl, {
    CancelToken? cancelToken,
    bool subscribe = true,
  }) async {
    final result = await _fetcher.fetchFeed(rawUrl, cancelToken: cancelToken);
    return _podcastRepo.saveParsedFeed(
      result.feed!,
      etag: result.etag,
      lastModified: result.lastModified,
      subscribe: subscribe,
    );
  }

  /// Fetches and caches a podcast for browsing its details/episodes without
  /// subscribing yet (returns existing record immediately if already cached).
  Future<Podcast> previewPodcastByUrl(
    String rawUrl, {
    CancelToken? cancelToken,
  }) async {
    final existing = await _podcastRepo.getPodcastByFeedUrl(rawUrl);
    if (existing != null) return existing;
    return addPodcastByUrl(rawUrl, cancelToken: cancelToken, subscribe: false);
  }

  /// Returns `true` if updated, `false` if HTTP 304 Not Modified.
  Future<bool> refreshPodcast(String podcastId) async {
    final podcast = await _podcastRepo.getPodcastById(podcastId);
    if (podcast == null) return false;
    final result = await _fetcher.fetchFeed(
      podcast.feedUrl,
      etag: podcast.etag,
      lastModified: podcast.lastModified,
    );
    if (result.notModified || result.feed == null) return false;

    await _podcastRepo.saveParsedFeed(
      result.feed!,
      etag: result.etag,
      lastModified: result.lastModified,
      subscribe: false,
    );
    return true;
  }

  Future<int> refreshAllSubscribed() async {
    final shows = await _podcastRepo.getSubscribedPodcasts();
    var updated = 0;
    for (final show in shows) {
      try {
        if (await refreshPodcast(show.id)) updated++;
      } catch (_) {
        // Keep refreshing remaining feeds even if one publisher is unreachable.
      }
    }
    return updated;
  }

  Future<OpmlImportReport> importOpmlEntries(
    List<OpmlFeedEntry> entries,
  ) async {
    var imported = 0;
    var failed = 0;
    for (final entry in entries) {
      try {
        await addPodcastByUrl(entry.feedUrl);
        imported++;
      } catch (_) {
        failed++;
      }
    }
    return OpmlImportReport(importedCount: imported, failedCount: failed);
  }

  Future<String> exportSubscribedOpml() async {
    final shows = await _podcastRepo.getSubscribedPodcasts();
    return _opmlService.exportOpml(shows);
  }
}
