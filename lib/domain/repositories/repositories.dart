import 'package:podcast_player/domain/models/podcast_models.dart';

/// Domain repository contracts implemented by the Drift data layer.

abstract interface class PodcastRepository {
  Stream<List<Podcast>> watchSubscribedPodcasts();
  Future<List<Podcast>> getSubscribedPodcasts();
  Future<Podcast?> getPodcastById(String id);
  Future<Map<String, Podcast>> getPodcastsByIds(Iterable<String> ids);
  Future<Podcast?> getPodcastByFeedUrl(String feedUrl);
  Future<Subscription?> getSubscription(String podcastId);

  /// Saves or updates a parsed feed and its episodes in a single transaction,
  /// deduplicating by [Episode.stableIdentity] and preserving older episodes.
  Future<Podcast> saveParsedFeed(
    ParsedFeed feed, {
    String? etag,
    String? lastModified,
    bool subscribe = true,
  });

  Future<void> setSubscribed(String podcastId, {required bool subscribed});
  Future<void> setNotificationsEnabled(
    String podcastId, {
    required bool enabled,
  });
  Future<void> updateShowSettings(
    String podcastId, {
    double? customSpeed,
    bool clearCustomSpeed = false,
    int? skipIntroSeconds,
    int? skipOutroSeconds,
  });
  Future<void> deletePodcast(String podcastId);
}

abstract interface class EpisodeRepository {
  Stream<List<Episode>> watchEpisodesForPodcast(String podcastId);
  Stream<List<Episode>> watchRecentSubscribedEpisodes({int limit = 30});
  Stream<List<Episode>> watchStarredEpisodes();
  Future<Episode?> getEpisodeById(String id);
  Future<Map<String, Episode>> getEpisodesByIds(Iterable<String> ids);
  Future<void> setEpisodeStarred(String episodeId, {required bool isStarred});
  Future<List<Episode>> searchLibraryEpisodes(String query);
  Future<List<Podcast>> searchLibraryPodcasts(String query);
  Stream<List<EpisodeChapter>> watchChapters(String episodeId);
  Future<List<EpisodeChapter>> getChapters(String episodeId);
  Future<void> saveChapters(String episodeId, List<EpisodeChapter> chapters);
  Future<void> setChapterSkipped(
    String episodeId,
    int chapterIndex, {
    required bool isSkipped,
  });
  Stream<List<EpisodeBookmark>> watchBookmarks(String episodeId);
  Stream<List<EpisodeBookmark>> watchAllBookmarks();
  Future<EpisodeBookmark> addBookmark({
    required String episodeId,
    required Duration position,
    String? note,
  });
  Future<void> deleteBookmark(int bookmarkId);
}

abstract interface class PlaybackProgressRepository {
  Stream<Map<String, PlaybackProgress>> watchAllProgress();
  Stream<PlaybackProgress?> watchProgress(String episodeId);
  Future<PlaybackProgress?> getProgress(String episodeId);
  Future<List<PlaybackProgress>> getListeningHistory({int limit = 50});
  Future<void> saveProgress(PlaybackProgress progress);
  Future<void> markCompleted(String episodeId, {required bool isCompleted});
  Future<void> markAllPlayedForPodcast(String podcastId, {DateTime? olderThan});
}

abstract interface class QueueRepository {
  Stream<List<PlaybackQueueItem>> watchQueue();
  Future<List<PlaybackQueueItem>> getQueue();
  Future<void> setQueue(List<String> episodeIds);
  Future<void> playNext(String episodeId);
  Future<void> playLast(String episodeId);
  Future<void> removeFromQueue(String episodeId);
  Future<void> reorder(int oldIndex, int newIndex);
  Future<void> clearQueue();
}

abstract interface class DownloadRepository {
  Stream<Map<String, DownloadRecord>> watchDownloads();
  Future<DownloadRecord?> getDownload(String episodeId);
  Future<void> upsertDownload(DownloadRecord record);
  Future<void> deleteDownload(String episodeId);
  Future<List<DownloadRecord>> getCompletedDownloads();
}

abstract interface class PreferencesRepository {
  Stream<PlaybackPreferences> watchPreferences();
  Future<PlaybackPreferences> getPreferences();
  Future<void> savePreferences(PlaybackPreferences preferences);
}
