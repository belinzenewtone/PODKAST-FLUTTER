import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:podcast_player/audio/contracts/audio_engine.dart';
import 'package:podcast_player/audio/models/playback_models.dart';
import 'package:podcast_player/data/datasources/rss_feed_fetcher.dart';
import 'package:podcast_player/core/widgets/podcast_artwork.dart';
import 'package:podcast_player/domain/models/podcast_models.dart';
import 'package:podcast_player/domain/repositories/repositories.dart';

enum SleepTimerMode { off, duration, endOfEpisode, endOfChapter }

final class SleepTimerState {
  const SleepTimerState.off() : mode = SleepTimerMode.off, remaining = null;

  const SleepTimerState.duration(Duration this.remaining)
    : mode = SleepTimerMode.duration;

  const SleepTimerState.endOfEpisode()
    : mode = SleepTimerMode.endOfEpisode,
      remaining = null;

  const SleepTimerState.endOfChapter()
    : mode = SleepTimerMode.endOfChapter,
      remaining = null;

  final SleepTimerMode mode;
  final Duration? remaining;

  bool get isActive => mode != SleepTimerMode.off;
}

/// Application-level playback coordinator.
///
/// Owns throttled progress persistence, completion & queue auto-advance,
/// sleep timer, offline file preference, and episode chapter loading.
final class PlaybackController {
  PlaybackController({
    required this._engine,
    required this._podcastRepo,
    required this._episodeRepo,
    required this._progressRepo,
    required this._queueRepo,
    required this._downloadRepo,
    required this._prefsRepo,
    this._fetcher,
    this.progressSaveInterval = const Duration(seconds: 15),
  }) {
    _playbackSub = _engine.playbackStream.listen(_onPlaybackSnapshot);
  }

  final AudioEngine _engine;
  final PodcastRepository _podcastRepo;
  final EpisodeRepository _episodeRepo;
  final PlaybackProgressRepository _progressRepo;
  final QueueRepository _queueRepo;
  final DownloadRepository _downloadRepo;
  final PreferencesRepository _prefsRepo;
  final RssFeedFetcher? _fetcher;
  final Duration progressSaveInterval;

  StreamSubscription<PlaybackSnapshot>? _playbackSub;
  StreamSubscription<List<EpisodeChapter>>? _chaptersSub;
  DateTime? _lastSavedAt;
  DateTime? _lastAutoSkipAt;
  String? _lastHandledCompletionEpisodeId;
  bool _handlingCompletion = false;
  Podcast? _activePodcast;
  List<EpisodeChapter> _activeChapters = const [];
  int? _sleepChapterIndex;

  SleepTimerState _sleepTimer = const SleepTimerState.off();
  Timer? _sleepTicker;
  final _sleepController = StreamController<SleepTimerState>.broadcast();

  SleepTimerState get sleepTimer => _sleepTimer;
  Stream<SleepTimerState> get sleepTimerStream => _sleepController.stream;

  bool _restoredOnStartup = false;

  /// Restores the most recently played episode (subscribed or unsubscribed)
  /// paused at its saved timestamp on app startup, matching KMP v1.1.1.
  Future<void> restoreLastPlayed() async {
    if (_restoredOnStartup) return;
    _restoredOnStartup = true;
    if (_engine.currentPlayback.episode != null) return;
    try {
      final history = await _progressRepo.getListeningHistory(limit: 5);
      if (history.isEmpty) return;
      final target = history.firstWhere(
        (h) => !h.isCompleted,
        orElse: () => history.first,
      );
      await playEpisodeById(target.episodeId, autoplay: false);
    } catch (_) {
      // Non-fatal: startup restore is best-effort.
    }
  }

  Future<void> playLiveStation({
    required String stationId,
    required String name,
    required String streamUrl,
    required String location,
    String? artworkUrl,
  }) async {
    unawaited(flushProgress());
    _activePodcast = null;
    _activeChapters = const [];
    _sleepChapterIndex = null;
    await _chaptersSub?.cancel();
    _chaptersSub = null;
    _lastHandledCompletionEpisodeId = null;
    await _engine.loadEpisode(
      PlayableEpisode(
        id: 'radio:$stationId',
        podcastId: 'radio',
        title: name,
        podcastTitle: location,
        audioUrl: streamUrl,
        artworkUrl: artworkUrl,
        isLive: true,
      ),
      autoplay: true,
    );
  }

  Future<void> playEpisodeById(
    String episodeId, {
    Duration? startAt,
    bool autoplay = true,
  }) async {
    final ep = await _episodeRepo.getEpisodeById(episodeId);
    if (ep == null) return;

    // Fetch metadata, preferences, saved progress, and download status in parallel
    // so episode switching feels instant with zero sequential DB stalls.
    final results = await Future.wait([
      _podcastRepo.getPodcastById(ep.podcastId),
      _prefsRepo.getPreferences(),
      startAt == null
          ? _progressRepo.getProgress(episodeId)
          : Future.value(null),
      _downloadRepo.getDownload(episodeId),
    ]);
    final podcast = results[0] as Podcast?;
    final prefs = results[1] as PlaybackPreferences;
    final saved = results[2] as PlaybackProgress?;
    final dl = results[3] as DownloadRecord?;

    // Save previous episode position and dequeue in background without blocking switch.
    unawaited(flushProgress());
    unawaited(_queueRepo.removeFromQueue(episodeId));

    // Determine initial resume position (respecting per-show skipIntroSeconds).
    Duration initialPos;
    if (startAt != null) {
      initialPos = startAt;
    } else if (saved != null &&
        !saved.isCompleted &&
        saved.positionMilliseconds > 0) {
      var ms = saved.positionMilliseconds;
      if (prefs.rewindOnResume && ms > 10000) {
        ms -= 3000;
      }
      initialPos = Duration(milliseconds: ms);
    } else if (podcast != null && podcast.skipIntroSeconds > 0) {
      final introDur = Duration(seconds: podcast.skipIntroSeconds);
      final epDur = ep.duration;
      initialPos = (epDur == null || introDur < epDur)
          ? introDur
          : Duration.zero;
    } else {
      initialPos = Duration.zero;
    }

    // Prefer downloaded local file if present and exists on disk.
    var audioUrl = ep.enclosureUrl;
    var videoUrl = ep.effectiveVideoUrl;
    if (!kIsWeb &&
        dl != null &&
        dl.status == DownloadStatus.completed &&
        dl.localPath != null &&
        File(dl.localPath!).existsSync()) {
      final fileUri = Uri.file(dl.localPath!).toString();
      audioUrl = fileUri;
      if (ep.hasVideo &&
          (ep.videoUrl == null || ep.videoUrl == ep.enclosureUrl)) {
        videoUrl = fileUri;
      }
    }

    _activePodcast = podcast;
    _activeChapters = const [];
    _sleepChapterIndex = null;
    await _chaptersSub?.cancel();
    _chaptersSub = _episodeRepo.watchChapters(ep.id).listen((chapters) {
      _activeChapters = chapters;
    });

    _lastHandledCompletionEpisodeId = null;
    final targetSpeed = (podcast?.customSpeed ?? prefs.playbackSpeed).clamp(
      0.5,
      3.0,
    );
    if ((_engine.currentPlayback.speed - targetSpeed).abs() > 0.01) {
      unawaited(_engine.setSpeed(targetSpeed));
    }

    final loadFuture = _engine.loadEpisode(
      PlayableEpisode(
        id: ep.id,
        podcastId: ep.podcastId,
        title: ep.title,
        podcastTitle: podcast?.title ?? 'Podcast',
        audioUrl: audioUrl,
        videoUrl: videoUrl,
        transcriptUrl: ep.transcriptUrl,
        transcriptMimeType: ep.transcriptMimeType,
        artworkUrl: resolveArtworkUrl(ep.artworkUrl, podcast?.artworkUrl),
        duration: ep.duration,
      ),
      initialPosition: initialPos,
      autoplay: autoplay,
    );

    // Record listening history in background.
    final now = DateTime.now().toUtc();
    unawaited(
      _progressRepo.saveProgress(
        PlaybackProgress(
          episodeId: ep.id,
          positionMilliseconds: initialPos.inMilliseconds,
          durationMilliseconds: ep.duration?.inMilliseconds,
          isCompleted: false,
          lastPlayedAt: now,
          updatedAt: now,
        ),
      ),
    );

    await loadFuture;

    // Lazily fetch Podcasting 2.0 chapters if available and not yet cached.
    if (ep.chaptersUrl != null && _fetcher != null) {
      final existingChapters = await _episodeRepo.getChapters(ep.id);
      if (existingChapters.isEmpty) {
        unawaited(() async {
          final fetched = await _fetcher.fetchChapters(
            episodeId: ep.id,
            chaptersUrl: ep.chaptersUrl!,
          );
          if (fetched.isNotEmpty) {
            await _episodeRepo.saveChapters(ep.id, fetched);
          }
        }());
      }
    }
  }

  Future<void> togglePlayPause() async {
    final status = _engine.currentPlayback.status;
    final isActive =
        status == PlaybackStatus.playing ||
        status == PlaybackStatus.buffering ||
        status == PlaybackStatus.loading;
    if (isActive) {
      await _engine.pause();
      await flushProgress();
    } else {
      await _engine.play();
    }
  }

  Future<void> seek(Duration position) async {
    await _engine.seek(position);
    await flushProgress();
  }

  Future<void> skipForward() async {
    final prefs = await _prefsRepo.getPreferences();
    await _engine.skipForward(Duration(seconds: prefs.skipForwardSeconds));
    await flushProgress();
  }

  Future<void> skipBackward() async {
    final prefs = await _prefsRepo.getPreferences();
    await _engine.skipBackward(Duration(seconds: prefs.skipBackwardSeconds));
    await flushProgress();
  }

  Future<void> setSpeed(double speed) async {
    final clamped = (speed * 20).round() / 20.0;
    final safe = clamped.clamp(0.5, 3.0);
    await _engine.setSpeed(safe);
    final prefs = await _prefsRepo.getPreferences();
    await _prefsRepo.savePreferences(prefs.copyWith(playbackSpeed: safe));
  }

  /// Refreshes cached per-show settings (speed / intro / outro) after editing.
  Future<void> refreshActiveShowSettings(String podcastId) async {
    if (_activePodcast?.id != podcastId) return;
    final updated = await _podcastRepo.getPodcastById(podcastId);
    _activePodcast = updated;
    if (updated?.customSpeed != null) {
      await _engine.setSpeed(updated!.customSpeed!.clamp(0.5, 3.0));
    }
  }

  /// Advances to the next queued episode, or falls back to the next episode
  /// in the current podcast when the queue is empty.
  Future<bool> playNextInQueue() async {
    final queue = await _queueRepo.getQueue();
    if (queue.isNotEmpty) {
      await playEpisodeById(queue.first.episodeId, autoplay: true);
      return true;
    }

    final current = _engine.currentPlayback.episode;
    if (current == null) return false;

    final showEpisodes = await _episodeRepo
        .watchEpisodesForPodcast(current.podcastId)
        .first;
    final idx = showEpisodes.indexWhere((e) => e.id == current.id);
    if (idx >= 0 && idx + 1 < showEpisodes.length) {
      await playEpisodeById(showEpisodes[idx + 1].id, autoplay: true);
      return true;
    }
    return false;
  }

  /// Restarts the current episode if past 5s; otherwise plays the previous
  /// episode in the current podcast (or most recently played from history).
  Future<bool> playPrevious() async {
    final snap = _engine.currentPlayback;
    final current = snap.episode;
    if (current == null) return false;

    if (snap.position > const Duration(seconds: 5)) {
      await seek(Duration.zero);
      return true;
    }

    final showEpisodes = await _episodeRepo
        .watchEpisodesForPodcast(current.podcastId)
        .first;
    final idx = showEpisodes.indexWhere((e) => e.id == current.id);
    if (idx > 0) {
      await playEpisodeById(showEpisodes[idx - 1].id, autoplay: true);
      return true;
    }

    final history = await _progressRepo.getListeningHistory(limit: 10);
    for (final item in history) {
      if (item.episodeId != current.id) {
        await playEpisodeById(item.episodeId, autoplay: true);
        return true;
      }
    }

    await seek(Duration.zero);
    return false;
  }

  void setSleepTimerDuration(Duration duration) {
    _sleepTicker?.cancel();
    _emitSleep(SleepTimerState.duration(duration));
    _sleepTicker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!_engine.currentPlayback.isPlaying) return;
      final rem = _sleepTimer.remaining;
      if (rem == null) return;
      final next = rem - const Duration(seconds: 1);
      if (next <= Duration.zero) {
        cancelSleepTimer();
        unawaited(_engine.pause());
        unawaited(flushProgress());
      } else {
        _emitSleep(SleepTimerState.duration(next));
      }
    });
  }

  void setSleepTimerEndOfEpisode() {
    _sleepTicker?.cancel();
    _sleepChapterIndex = null;
    _emitSleep(const SleepTimerState.endOfEpisode());
  }

  void setSleepTimerEndOfChapter() {
    _sleepTicker?.cancel();
    final pos = _engine.currentPlayback.position;
    _sleepChapterIndex = _chapterIndexAt(pos);
    _emitSleep(const SleepTimerState.endOfChapter());
  }

  void cancelSleepTimer() {
    _sleepTicker?.cancel();
    _sleepChapterIndex = null;
    _emitSleep(const SleepTimerState.off());
  }

  int _chapterIndexAt(Duration pos) {
    var active = -1;
    for (var i = 0; i < _activeChapters.length; i++) {
      if (_activeChapters[i].start <= pos) {
        active = i;
      } else {
        break;
      }
    }
    return active;
  }

  void _emitSleep(SleepTimerState next) {
    _sleepTimer = next;
    if (!_sleepController.isClosed) {
      _sleepController.add(next);
    }
  }

  Future<void> flushProgress() async {
    final snap = _engine.currentPlayback;
    final ep = snap.episode;
    if (ep == null || ep.isLive) return;

    final durMs = snap.duration?.inMilliseconds ?? ep.duration?.inMilliseconds;
    final posMs = snap.position.inMilliseconds;
    final completed =
        snap.status == PlaybackStatus.completed ||
        PlaybackProgress.shouldMarkCompleted(
          positionMs: posMs,
          durationMs: durMs,
        );
    final now = DateTime.now().toUtc();
    _lastSavedAt = now;
    await _progressRepo.saveProgress(
      PlaybackProgress(
        episodeId: ep.id,
        positionMilliseconds: posMs,
        durationMilliseconds: durMs,
        isCompleted: completed,
        lastPlayedAt: now,
        updatedAt: now,
      ),
    );
  }

  void _onPlaybackSnapshot(PlaybackSnapshot snap) {
    final ep = snap.episode;
    if (ep == null) return;
    if (ep.isLive) return;

    if (snap.status == PlaybackStatus.completed) {
      if (_lastHandledCompletionEpisodeId != ep.id && !_handlingCompletion) {
        _lastHandledCompletionEpisodeId = ep.id;
        unawaited(_handleEpisodeCompleted(ep.id));
      }
      return;
    }

    if (snap.status == PlaybackStatus.paused) {
      unawaited(flushProgress());
      return;
    }

    if (snap.isPlaying) {
      final now = DateTime.now().toUtc();
      if (_lastSavedAt == null ||
          now.difference(_lastSavedAt!) >= progressSaveInterval) {
        unawaited(flushProgress());
      }

      // 1. Sleep timer: End of current chapter.
      if (_sleepTimer.mode == SleepTimerMode.endOfChapter &&
          _activeChapters.isNotEmpty) {
        final currentIdx = _chapterIndexAt(snap.position);
        if (_sleepChapterIndex != null && currentIdx > _sleepChapterIndex!) {
          cancelSleepTimer();
          unawaited(_engine.pause());
          unawaited(flushProgress());
          return;
        }
      }

      // 2. Chapter checkboxes: Auto-skip chapters marked as skipped.
      if (_activeChapters.isNotEmpty &&
          (_lastAutoSkipAt == null ||
              now.difference(_lastAutoSkipAt!) >=
                  const Duration(milliseconds: 900))) {
        final idx = _chapterIndexAt(snap.position);
        if (idx >= 0 && _activeChapters[idx].isSkipped) {
          _lastAutoSkipAt = now;
          EpisodeChapter? nextEnabled;
          for (var j = idx + 1; j < _activeChapters.length; j++) {
            if (!_activeChapters[j].isSkipped) {
              nextEnabled = _activeChapters[j];
              break;
            }
          }
          if (nextEnabled != null) {
            unawaited(_engine.seek(nextEnabled.start));
          } else if (_lastHandledCompletionEpisodeId != ep.id &&
              !_handlingCompletion) {
            _lastHandledCompletionEpisodeId = ep.id;
            unawaited(_handleEpisodeCompleted(ep.id));
          }
          return;
        }
      }

      // 3. Per-show skip outro: advance cleanly when remaining <= skipOutroSeconds.
      final skipOutro = _activePodcast?.skipOutroSeconds ?? 0;
      final dur = snap.duration ?? ep.duration;
      if (skipOutro > 0 &&
          dur != null &&
          dur.inSeconds > skipOutro + 5 &&
          (dur - snap.position).inSeconds <= skipOutro &&
          _lastHandledCompletionEpisodeId != ep.id &&
          !_handlingCompletion) {
        _lastHandledCompletionEpisodeId = ep.id;
        unawaited(_handleEpisodeCompleted(ep.id));
        return;
      }
    }
  }

  Future<void> _handleEpisodeCompleted(String episodeId) async {
    _handlingCompletion = true;
    try {
      await _progressRepo.markCompleted(episodeId, isCompleted: true);

      final prefs = await _prefsRepo.getPreferences();
      if (prefs.deleteAfterPlayed) {
        final dl = await _downloadRepo.getDownload(episodeId);
        if (!kIsWeb && dl != null && dl.localPath != null) {
          final file = File(dl.localPath!);
          if (file.existsSync()) {
            try {
              file.deleteSync();
            } catch (_) {}
          }
          await _downloadRepo.deleteDownload(episodeId);
        }
      }

      if (_sleepTimer.mode == SleepTimerMode.endOfEpisode) {
        cancelSleepTimer();
        await _engine.pause();
        return;
      }

      final queue = await _queueRepo.getQueue();
      if (queue.isNotEmpty) {
        await playEpisodeById(queue.first.episodeId, autoplay: true);
      }
    } finally {
      _handlingCompletion = false;
    }
  }

  Future<void> dispose() async {
    _sleepTicker?.cancel();
    await flushProgress();
    await _chaptersSub?.cancel();
    await _playbackSub?.cancel();
    await _sleepController.close();
  }
}
