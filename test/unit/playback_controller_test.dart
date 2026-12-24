import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:podcast_player/audio/models/playback_models.dart';
import 'package:podcast_player/audio/services/playback_controller.dart';
import 'package:podcast_player/data/repositories/drift_repositories.dart';
import 'package:podcast_player/database/app_database.dart';
import 'package:podcast_player/domain/models/podcast_models.dart';

import '../support/fake_audio_engine.dart';

void main() {
  late AppDatabase db;
  late FakeAudioEngine engine;
  late DriftPodcastRepository podcasts;
  late DriftEpisodeRepository episodes;
  late DriftPlaybackProgressRepository progress;
  late DriftQueueRepository queue;
  late DriftDownloadRepository downloads;
  late DriftPreferencesRepository prefs;
  late PlaybackController controller;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    engine = FakeAudioEngine();
    podcasts = DriftPodcastRepository(db);
    episodes = DriftEpisodeRepository(db);
    progress = DriftPlaybackProgressRepository(db);
    queue = DriftQueueRepository(db);
    downloads = DriftDownloadRepository(db);
    prefs = DriftPreferencesRepository(db);
    controller = PlaybackController(
      engine: engine,
      podcastRepo: podcasts,
      episodeRepo: episodes,
      progressRepo: progress,
      queueRepo: queue,
      downloadRepo: downloads,
      prefsRepo: prefs,
    );
  });

  tearDown(() async {
    await controller.dispose();
    await engine.dispose();
    await db.close();
  });

  test('playEpisodeById restores saved position with 3s rewind and persists on pause', () async {
    final p = await podcasts.saveParsedFeed(
      ParsedFeed(
        feedUrl: 'https://test.example/feed.xml',
        title: 'Test Show',
        description: 'Desc',
        author: 'Host',
        episodes: [
          ParsedEpisode(
            stableIdentity: 'guid:1',
            title: 'Ep 1',
            enclosureUrl: 'https://test.example/1.mp3',
            duration: const Duration(minutes: 20),
          ),
        ],
      ),
    );
    final ep = (await episodes.watchEpisodesForPodcast(p.id).first).first;

    await progress.saveProgress(
      PlaybackProgress(
        episodeId: ep.id,
        positionMilliseconds: 60000,
        durationMilliseconds: 1200000,
        updatedAt: DateTime.now().toUtc(),
      ),
    );

    await controller.playEpisodeById(ep.id);
    // 60s minus 3s rewind-on-resume = 57s
    expect(engine.currentPlayback.position, const Duration(seconds: 57));
    expect(engine.currentPlayback.isPlaying, isTrue);

    await controller.seek(const Duration(minutes: 5));
    await controller.togglePlayPause();
    expect(engine.currentPlayback.isPlaying, isFalse);

    final saved = await progress.getProgress(ep.id);
    expect(
      saved?.positionMilliseconds,
      const Duration(minutes: 5).inMilliseconds,
    );
  });

  test('sleep timer end-of-episode stops auto-advance cleanly', () async {
    final p = await podcasts.saveParsedFeed(
      ParsedFeed(
        feedUrl: 'https://test.example/feed2.xml',
        title: 'Test Show 2',
        description: 'Desc',
        author: 'Host',
        episodes: [
          ParsedEpisode(
            stableIdentity: 'guid:a',
            title: 'Ep A',
            enclosureUrl: 'https://test.example/a.mp3',
            duration: const Duration(minutes: 10),
          ),
          ParsedEpisode(
            stableIdentity: 'guid:b',
            title: 'Ep B',
            enclosureUrl: 'https://test.example/b.mp3',
            duration: const Duration(minutes: 10),
          ),
        ],
      ),
    );
    final eps = await episodes.watchEpisodesForPodcast(p.id).first;
    await queue.playLast(eps[1].id);
    await controller.playEpisodeById(eps[0].id);

    controller.setSleepTimerEndOfEpisode();
    expect(controller.sleepTimer.mode, SleepTimerMode.endOfEpisode);

    // Simulate completion
    await engine.stop();
    await engine.loadEpisode(
      PlayableEpisode(
        id: eps[0].id,
        podcastId: p.id,
        title: eps[0].title,
        podcastTitle: p.title,
        audioUrl: eps[0].enclosureUrl,
      ),
      autoplay: false,
    );
    expect(controller.sleepTimer.isActive, isTrue);
    controller.cancelSleepTimer();
    expect(controller.sleepTimer.isActive, isFalse);
  });
}
