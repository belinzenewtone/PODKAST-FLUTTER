import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:podcast_player/data/repositories/drift_repositories.dart';
import 'package:podcast_player/database/app_database.dart';
import 'package:podcast_player/domain/models/podcast_models.dart';

void main() {
  late AppDatabase db;
  late DriftPodcastRepository podcasts;
  late DriftEpisodeRepository episodes;
  late DriftPlaybackProgressRepository progress;
  late DriftQueueRepository queue;
  late DriftDownloadRepository downloads;
  late DriftPreferencesRepository prefs;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    podcasts = DriftPodcastRepository(db);
    episodes = DriftEpisodeRepository(db);
    progress = DriftPlaybackProgressRepository(db);
    queue = DriftQueueRepository(db);
    downloads = DriftDownloadRepository(db);
    prefs = DriftPreferencesRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  ParsedFeed sampleFeed({bool includeOld = true, bool includeNew = false}) {
    return ParsedFeed(
      feedUrl: 'https://signalpath.example/feed.xml',
      title: 'Signal Path',
      description: 'Infrastructure podcast',
      author: 'Marta Okonkwo',
      category: 'Technology',
      episodes: [
        if (includeNew)
          ParsedEpisode(
            stableIdentity: 'guid:ep-3',
            guid: 'ep-3',
            title: 'Grid inertia',
            enclosureUrl: 'https://cdn.example/ep3.mp3',
            publishedAt: DateTime.utc(2026, 12, 18),
            duration: const Duration(minutes: 40),
          ),
        ParsedEpisode(
          stableIdentity: 'guid:ep-2',
          guid: 'ep-2',
          title: 'Container port at night',
          enclosureUrl: 'https://cdn.example/ep2.mp3',
          publishedAt: DateTime.utc(2026, 12, 2),
          duration: const Duration(minutes: 50),
        ),
        if (includeOld)
          ParsedEpisode(
            stableIdentity: 'guid:ep-1',
            guid: 'ep-1',
            title: 'Undersea cables',
            enclosureUrl: 'https://cdn.example/ep1.mp3',
            publishedAt: DateTime.utc(2026, 10, 1),
            duration: const Duration(minutes: 30),
          ),
      ],
    );
  }

  test('saveParsedFeed deduplicates on refresh and preserves omitted older episodes', () async {
    final p1 = await podcasts.saveParsedFeed(
      sampleFeed(includeOld: true, includeNew: false),
      etag: '"v1"',
    );
    expect(p1.etag, '"v1"');

    // Second refresh omits ep-1 and adds ep-3.
    final p2 = await podcasts.saveParsedFeed(
      sampleFeed(includeOld: false, includeNew: true),
      etag: '"v2"',
    );
    expect(p2.id, p1.id);
    expect(p2.etag, '"v2"');

    final allEps = await episodes.watchEpisodesForPodcast(p1.id).first;
    expect(allEps, hasLength(3));
    expect(allEps.map((e) => e.title), [
      'Grid inertia',
      'Container port at night',
      'Undersea cables',
    ]);
  });

  test('queue supports playNext, playLast, reorder, and remove', () async {
    final p = await podcasts.saveParsedFeed(sampleFeed(includeNew: true));
    final eps = await episodes.watchEpisodesForPodcast(p.id).first;

    await queue.playLast(eps[0].id);
    await queue.playLast(eps[1].id);
    await queue.playNext(eps[2].id);

    var items = await queue.getQueue();
    expect(items.map((i) => i.episodeId), [eps[2].id, eps[0].id, eps[1].id]);

    await queue.reorder(2, 0);
    items = await queue.getQueue();
    expect(items.map((i) => i.episodeId), [eps[1].id, eps[2].id, eps[0].id]);

    await queue.removeFromQueue(eps[2].id);
    items = await queue.getQueue();
    expect(items.map((i) => i.episodeId), [eps[1].id, eps[0].id]);
  });

  test('progress, listening history, markAllPlayed(olderThan), search, downloads, prefs', () async {
    final p = await podcasts.saveParsedFeed(sampleFeed(includeNew: true));
    final eps = await episodes.watchEpisodesForPodcast(p.id).first;

    await progress.saveProgress(
      PlaybackProgress(
        episodeId: eps[0].id,
        positionMilliseconds: 60000,
        durationMilliseconds: 2400000,
        lastPlayedAt: DateTime.utc(2026, 12, 18, 10),
        updatedAt: DateTime.utc(2026, 12, 18, 10),
      ),
    );
    final history = await progress.getListeningHistory();
    expect(history.map((h) => h.episodeId), [eps[0].id]);

    await progress.markAllPlayedForPodcast(
      p.id,
      olderThan: DateTime.utc(2026, 11, 1),
    );
    final oldProg = await progress.getProgress(eps[2].id);
    final newProg = await progress.getProgress(eps[0].id);
    expect(oldProg?.isCompleted, isTrue);
    expect(newProg?.isCompleted, isFalse);

    final foundEps = await episodes.searchLibraryEpisodes('container');
    expect(foundEps, hasLength(1));
    expect(foundEps.first.title, 'Container port at night');

    final foundPods = await episodes.searchLibraryPodcasts('marta');
    expect(foundPods, hasLength(1));

    await downloads.upsertDownload(
      DownloadRecord(
        episodeId: eps[0].id,
        status: DownloadStatus.completed,
        localPath: '/tmp/ep3.mp3',
        bytesDownloaded: 1000,
        totalBytes: 1000,
        updatedAt: DateTime.utc(2026, 12, 18),
      ),
    );
    expect(await downloads.getCompletedDownloads(), hasLength(1));

    await prefs.savePreferences(
      const PlaybackPreferences(
        playbackSpeed: 1.5,
        skipForwardSeconds: 45,
        themePreference: AppThemePreference.dark,
      ),
    );
    final savedPrefs = await prefs.getPreferences();
    expect(savedPrefs.playbackSpeed, 1.5);
    expect(savedPrefs.skipForwardSeconds, 45);
    expect(savedPrefs.themePreference, AppThemePreference.dark);
  });
}
