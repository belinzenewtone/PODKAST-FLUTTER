import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:podcast_player/audio/adapters/just_audio_engine.dart';
import 'package:podcast_player/audio/contracts/audio_engine.dart';
import 'package:podcast_player/audio/models/playback_models.dart';
import 'package:podcast_player/audio/services/playback_controller.dart';
import 'package:podcast_player/data/datasources/rss_feed_fetcher.dart';
import 'package:podcast_player/data/discovery/podcast_discovery_service.dart';
import 'package:podcast_player/data/radio/radio_browser_service.dart';
import 'package:podcast_player/data/downloads/download_manager.dart';
import 'package:podcast_player/data/opml/opml_service.dart';
import 'package:podcast_player/data/repositories/drift_repositories.dart';
import 'package:podcast_player/data/services/feed_sync_service.dart';
import 'package:podcast_player/database/app_database.dart';
import 'package:podcast_player/domain/models/podcast_models.dart';
import 'package:podcast_player/domain/repositories/repositories.dart';

// --- Database & Repositories ---

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final podcastRepositoryProvider = Provider<PodcastRepository>(
  (ref) => DriftPodcastRepository(ref.watch(appDatabaseProvider)),
);

final episodeRepositoryProvider = Provider<EpisodeRepository>(
  (ref) => DriftEpisodeRepository(ref.watch(appDatabaseProvider)),
);

final progressRepositoryProvider = Provider<PlaybackProgressRepository>(
  (ref) => DriftPlaybackProgressRepository(ref.watch(appDatabaseProvider)),
);

final queueRepositoryProvider = Provider<QueueRepository>(
  (ref) => DriftQueueRepository(ref.watch(appDatabaseProvider)),
);

final downloadRepositoryProvider = Provider<DownloadRepository>(
  (ref) => DriftDownloadRepository(ref.watch(appDatabaseProvider)),
);

final preferencesRepositoryProvider = Provider<PreferencesRepository>(
  (ref) => DriftPreferencesRepository(ref.watch(appDatabaseProvider)),
);

// --- Network & Services ---

/// Shared HTTP client with connection pooling across feeds, discovery, radio,
/// downloads, accounts, and OTA checks.
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 25),
      headers: const {'User-Agent': 'PODKAST/1.1.1'},
    ),
  );
  ref.onDispose(dio.close);
  return dio;
});

final rssFeedFetcherProvider = Provider<RssFeedFetcher>(
  (ref) => RssFeedFetcher(dio: ref.watch(dioProvider)),
);

final opmlServiceProvider = Provider<OpmlService>((_) => const OpmlService());

final discoveryServiceProvider = Provider<PodcastDiscoveryService>(
  (ref) => PodcastDiscoveryService(dio: ref.watch(dioProvider)),
);

final radioBrowserServiceProvider = Provider<RadioBrowserService>(
  (ref) => RadioBrowserService(dio: ref.watch(dioProvider)),
);

/// Widget tests skip first-run interests so the shell can be exercised.
final skipInterestsOnboardingProvider = Provider<bool>((_) => false);

final feedSyncServiceProvider = Provider<FeedSyncService>(
  (ref) => FeedSyncService(
    fetcher: ref.watch(rssFeedFetcherProvider),
    podcastRepo: ref.watch(podcastRepositoryProvider),
    opmlService: ref.watch(opmlServiceProvider),
  ),
);

final downloadManagerProvider = Provider<DownloadManager>(
  (ref) => DownloadManager(
    downloadRepo: ref.watch(downloadRepositoryProvider),
    episodeRepo: ref.watch(episodeRepositoryProvider),
    progressRepo: ref.watch(progressRepositoryProvider),
    dio: ref.watch(dioProvider),
  ),
);

// --- Audio & Playback ---

final audioEngineProvider = Provider<AudioEngine>((ref) {
  final engine = JustAudioEngine();
  ref.onDispose(engine.dispose);
  return engine;
});

final playbackControllerProvider = Provider<PlaybackController>((ref) {
  final controller = PlaybackController(
    engine: ref.watch(audioEngineProvider),
    podcastRepo: ref.watch(podcastRepositoryProvider),
    episodeRepo: ref.watch(episodeRepositoryProvider),
    progressRepo: ref.watch(progressRepositoryProvider),
    queueRepo: ref.watch(queueRepositoryProvider),
    downloadRepo: ref.watch(downloadRepositoryProvider),
    prefsRepo: ref.watch(preferencesRepositoryProvider),
    fetcher: ref.watch(rssFeedFetcherProvider),
  );
  ref.onDispose(controller.dispose);
  return controller;
});

// --- Reactive Streams ---

final playbackSnapshotProvider = StreamProvider<PlaybackSnapshot>((ref) {
  final engine = ref.watch(audioEngineProvider);
  return engine.playbackStream;
});

final sleepTimerProvider = StreamProvider<SleepTimerState>((ref) {
  final ctrl = ref.watch(playbackControllerProvider);
  return ctrl.sleepTimerStream;
});

final subscribedPodcastsProvider = StreamProvider<List<Podcast>>(
  (ref) => ref.watch(podcastRepositoryProvider).watchSubscribedPodcasts(),
);

final recentEpisodesProvider = StreamProvider<List<Episode>>(
  (ref) => ref.watch(episodeRepositoryProvider).watchRecentSubscribedEpisodes(),
);

final podcastEpisodesProvider = StreamProvider.family<List<Episode>, String>(
  (ref, podcastId) =>
      ref.watch(episodeRepositoryProvider).watchEpisodesForPodcast(podcastId),
);

final allProgressProvider = StreamProvider<Map<String, PlaybackProgress>>(
  (ref) => ref.watch(progressRepositoryProvider).watchAllProgress(),
);

final queueItemsProvider = StreamProvider<List<PlaybackQueueItem>>(
  (ref) => ref.watch(queueRepositoryProvider).watchQueue(),
);

final downloadsMapProvider = StreamProvider<Map<String, DownloadRecord>>(
  (ref) => ref.watch(downloadRepositoryProvider).watchDownloads(),
);

final preferencesProvider = StreamProvider<PlaybackPreferences>(
  (ref) => ref.watch(preferencesRepositoryProvider).watchPreferences(),
);

final starredEpisodesProvider = StreamProvider<List<Episode>>(
  (ref) => ref.watch(episodeRepositoryProvider).watchStarredEpisodes(),
);

final allBookmarksProvider = StreamProvider<List<EpisodeBookmark>>(
  (ref) => ref.watch(episodeRepositoryProvider).watchAllBookmarks(),
);

final episodeChaptersProvider =
    StreamProvider.family<List<EpisodeChapter>, String>(
      (ref, episodeId) =>
          ref.watch(episodeRepositoryProvider).watchChapters(episodeId),
    );

final episodeBookmarksProvider =
    StreamProvider.family<List<EpisodeBookmark>, String>(
      (ref, episodeId) =>
          ref.watch(episodeRepositoryProvider).watchBookmarks(episodeId),
    );

final episodeTranscriptProvider =
    FutureProvider.family<
      List<TranscriptCue>,
      ({String url, String? mimeType})
    >((ref, args) async {
      return ref
          .watch(rssFeedFetcherProvider)
          .fetchTranscript(transcriptUrl: args.url, mimeType: args.mimeType);
    });

/// Single batched episode lookup keyed by comma-joined IDs (eliminates N+1
/// row-by-row FutureBuilder queries in Queue, History, and Downloads).
final episodesByIdsProvider =
    FutureProvider.family<Map<String, Episode>, String>((ref, key) async {
      if (key.isEmpty) return const {};
      return ref.watch(episodeRepositoryProvider).getEpisodesByIds(
            key.split(','),
          );
    });

/// Cached podcast + subscription pair for PodcastDetailScreen.
final podcastDetailProvider =
    FutureProvider.family<(Podcast?, Subscription?), String>((
      ref,
      podcastId,
    ) async {
      // Re-evaluate automatically when subscriptions change.
      ref.watch(subscribedPodcastsProvider);
      final repo = ref.watch(podcastRepositoryProvider);
      final res = await Future.wait([
        repo.getPodcastById(podcastId),
        repo.getSubscription(podcastId),
      ]);
      return (res[0] as Podcast?, res[1] as Subscription?);
    });

/// Cached episode + parent podcast + chapters bundle for EpisodeDetailScreen.
final episodeDetailProvider =
    FutureProvider.family<(Episode?, Podcast?, List<EpisodeChapter>), String>((
      ref,
      episodeId,
    ) async {
      final epRepo = ref.watch(episodeRepositoryProvider);
      final podRepo = ref.watch(podcastRepositoryProvider);
      final ep = await epRepo.getEpisodeById(episodeId);
      if (ep == null) return (null, null, const <EpisodeChapter>[]);
      final res = await Future.wait([
        podRepo.getPodcastById(ep.podcastId),
        epRepo.getChapters(episodeId),
      ]);
      return (ep, res[0] as Podcast?, res[1] as List<EpisodeChapter>);
    });

/// Batched recently-played unsubscribed episodes for HomeScreen (replaces
/// up to 16 per-rebuild FutureBuilder queries with 2 batched SQL queries).
final unsubscribedLastPlayedProvider =
    FutureProvider<List<(Episode, Podcast?)>>((ref) async {
      final progressMap = ref.watch(allProgressProvider).value ?? const {};
      final shows = ref.watch(subscribedPodcastsProvider).value ?? const [];
      final played =
          progressMap.values.where((p) => p.lastPlayedAt != null).toList()
            ..sort((a, b) => b.lastPlayedAt!.compareTo(a.lastPlayedAt!));
      if (played.isEmpty) return const [];

      final subscribedIds = {for (final s in shows) s.id};
      final recentIds = played.take(8).map((p) => p.episodeId).toList();
      final epsById = await ref
          .watch(episodeRepositoryProvider)
          .getEpisodesByIds(recentIds);
      final unsubEps = [
        for (final id in recentIds)
          if (epsById[id] != null &&
              (subscribedIds.isEmpty ||
                  !subscribedIds.contains(epsById[id]!.podcastId)))
            epsById[id]!,
      ].take(4).toList();
      if (unsubEps.isEmpty) return const [];

      final podsById = await ref
          .watch(podcastRepositoryProvider)
          .getPodcastsByIds(unsubEps.map((e) => e.podcastId));
      return [for (final ep in unsubEps) (ep, podsById[ep.podcastId])];
    });

/// User's preferred media presentation mode for video podcasts (YouTube Music-style).
enum MediaDisplayMode { audio, video }

class MediaDisplayModeNotifier extends Notifier<MediaDisplayMode> {
  @override
  MediaDisplayMode build() => MediaDisplayMode.audio;

  void setMode(MediaDisplayMode mode) => state = mode;
}

final mediaDisplayModeProvider =
    NotifierProvider<MediaDisplayModeNotifier, MediaDisplayMode>(
      MediaDisplayModeNotifier.new,
    );
