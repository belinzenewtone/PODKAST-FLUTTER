import 'dart:async';

import 'package:just_audio/just_audio.dart' as ja;
import 'package:podcast_player/audio/contracts/audio_engine.dart';
import 'package:podcast_player/audio/models/playback_models.dart';
import 'package:podcast_player/core/errors/app_failure.dart';

/// `just_audio`-backed implementation of [AudioEngine].
///
/// Works on Android, macOS, and Windows (via `just_audio_windows`).
/// Keeps all `just_audio` types encapsulated inside this adapter.
final class JustAudioEngine implements AudioEngine {
  JustAudioEngine({ja.AudioPlayer? player})
    : _player = player ?? ja.AudioPlayer() {
    _bindStreams();
  }

  final ja.AudioPlayer _player;
  final StreamController<PlaybackSnapshot> _playbackController =
      StreamController<PlaybackSnapshot>.broadcast();
  final StreamController<QueueSnapshot> _queueController =
      StreamController<QueueSnapshot>.broadcast();

  final List<StreamSubscription<Object?>> _subscriptions = [];

  PlaybackSnapshot _playback = const PlaybackSnapshot();
  QueueSnapshot _queue = const QueueSnapshot();
  int _loadGeneration = 0;
  bool _disposed = false;
  DateTime? _lastPositionEmit;
  DateTime? _lastBufferEmit;
  static const _tickInterval = Duration(milliseconds: 90);

  @override
  PlaybackSnapshot get currentPlayback => _playback;

  @override
  QueueSnapshot get currentQueue => _queue;

  @override
  Stream<PlaybackSnapshot> get playbackStream => _playbackController.stream;

  @override
  Stream<QueueSnapshot> get queueStream => _queueController.stream;

  void _bindStreams() {
    _subscriptions.add(
      _player.playerStateStream.listen((state) {
        final mapped = _mapStatus(state);
        _emitPlayback(
          _playback.copyWith(
            status: mapped,
            clearFailure: mapped != PlaybackStatus.error,
          ),
        );
      }),
    );

    _subscriptions.add(
      _player.positionStream.listen((pos) {
        _playback = _playback.copyWith(position: pos);
        if (_playback.isPlaying && !_shouldEmitTick(_lastPositionEmit)) {
          return;
        }
        _lastPositionEmit = DateTime.now();
        _emitPlayback(_playback);
      }),
    );

    _subscriptions.add(
      _player.bufferedPositionStream.listen((buf) {
        _playback = _playback.copyWith(bufferedPosition: buf);
        if (_playback.isPlaying && !_shouldEmitTick(_lastBufferEmit)) {
          return;
        }
        _lastBufferEmit = DateTime.now();
        _emitPlayback(_playback);
      }),
    );

    _subscriptions.add(
      _player.durationStream.listen((dur) {
        if (dur != null) {
          _emitPlayback(_playback.copyWith(duration: dur));
        }
      }),
    );

    _subscriptions.add(
      _player.speedStream.listen((speed) {
        _emitPlayback(_playback.copyWith(speed: speed));
      }),
    );
  }

  PlaybackStatus _mapStatus(ja.PlayerState state) {
    return switch (state.processingState) {
      ja.ProcessingState.idle => PlaybackStatus.idle,
      ja.ProcessingState.loading => PlaybackStatus.loading,
      ja.ProcessingState.buffering =>
        state.playing ? PlaybackStatus.buffering : PlaybackStatus.paused,
      ja.ProcessingState.completed => PlaybackStatus.completed,
      ja.ProcessingState.ready =>
        state.playing ? PlaybackStatus.playing : PlaybackStatus.paused,
    };
  }

  bool _shouldEmitTick(DateTime? last) {
    if (last == null) return true;
    return DateTime.now().difference(last) >= _tickInterval;
  }

  void _emitPlayback(PlaybackSnapshot next) {
    if (_disposed) return;
    _playback = next;
    _playbackController.add(next);
  }

  void _emitQueue(QueueSnapshot next) {
    if (_disposed) return;
    _queue = next;
    _queueController.add(next);
  }

  @override
  Future<void> loadEpisode(
    PlayableEpisode episode, {
    Duration? initialPosition,
    bool autoplay = false,
  }) {
    return setQueue(
      [episode],
      initialIndex: 0,
      initialPosition: initialPosition,
      autoplay: autoplay,
    );
  }

  @override
  Future<void> setQueue(
    List<PlayableEpisode> episodes, {
    int initialIndex = 0,
    Duration? initialPosition,
    bool autoplay = false,
  }) async {
    if (episodes.isEmpty) {
      await stop();
      _emitQueue(const QueueSnapshot());
      return;
    }

    final clampedIndex = initialIndex.clamp(0, episodes.length - 1);
    _emitQueue(
      QueueSnapshot(
        items: List<PlayableEpisode>.unmodifiable(episodes),
        currentIndex: clampedIndex,
      ),
    );

    await _loadCurrentQueueItem(
      initialPosition: initialPosition,
      autoplay: autoplay,
    );
  }

  Future<void> _loadCurrentQueueItem({
    Duration? initialPosition,
    bool autoplay = false,
  }) async {
    final episode = _queue.currentEpisode;
    if (episode == null) return;

    final generation = ++_loadGeneration;
    _emitPlayback(
      PlaybackSnapshot(
        episode: episode,
        status: PlaybackStatus.loading,
        position: initialPosition ?? Duration.zero,
        duration: episode.duration,
        speed: _playback.speed,
      ),
    );

    final uri = Uri.tryParse(episode.audioUrl);
    if (uri == null || !uri.hasScheme) {
      final failure = const PlaybackFailure(
        PlaybackFailureKind.missingEnclosure,
        'Episode has an invalid or missing audio URL.',
      );
      _emitPlayback(
        _playback.copyWith(status: PlaybackStatus.error, failure: failure),
      );
      throw failure;
    }

    try {
      // Pause/stop any previous stream cleanly before switching sources so
      // old audio never overlaps or glitches during episode/station changes.
      if (_player.playing) {
        await _player.pause();
      }
      if (_disposed || generation != _loadGeneration) return;

      final duration = uri.scheme == 'file'
          ? await _player.setFilePath(
              uri.toFilePath(),
              initialPosition: initialPosition,
            )
          : await _player.setUrl(
              episode.audioUrl,
              initialPosition: initialPosition,
            );
      if (_disposed || generation != _loadGeneration) return;

      _emitPlayback(
        _playback.copyWith(
          episode: episode,
          duration: duration ?? episode.duration,
          status: autoplay ? PlaybackStatus.playing : PlaybackStatus.paused,
          clearFailure: true,
        ),
      );

      if (autoplay) {
        unawaited(_player.play().catchError((_) {}));
      }
    } on ja.PlayerException catch (e) {
      if (_disposed || generation != _loadGeneration) return;
      final failure = PlaybackFailure(
        PlaybackFailureKind.networkStream,
        e.message ?? 'Could not stream this episode.',
        cause: e,
      );
      _emitPlayback(
        _playback.copyWith(status: PlaybackStatus.error, failure: failure),
      );
      throw failure;
    } on ja.PlayerInterruptedException {
      // A newer load superseded this one; ignore stale interruption.
    } catch (e) {
      if (_disposed || generation != _loadGeneration) return;
      final failure = PlaybackFailure(
        PlaybackFailureKind.unknown,
        'Playback failed unexpectedly.',
        cause: e,
      );
      _emitPlayback(
        _playback.copyWith(status: PlaybackStatus.error, failure: failure),
      );
      throw failure;
    }
  }

  @override
  Future<void> play() async {
    if (_disposed) return;
    final state = _player.processingState;
    if (state == ja.ProcessingState.completed) {
      await _player.seek(Duration.zero);
    } else if (state == ja.ProcessingState.idle && _playback.episode != null) {
      // Recover cleanly if a live radio stream or audio source became idle.
      await _loadCurrentQueueItem(
        initialPosition: _playback.episode!.isLive ? null : _playback.position,
        autoplay: true,
      );
      return;
    }
    _emitPlayback(_playback.copyWith(status: PlaybackStatus.playing));
    unawaited(_player.play().catchError((_) {}));
  }

  @override
  Future<void> pause() async {
    if (_disposed) return;
    if (_playback.status != PlaybackStatus.idle &&
        _playback.status != PlaybackStatus.error) {
      _emitPlayback(_playback.copyWith(status: PlaybackStatus.paused));
    }
    await _player.pause();
  }

  @override
  Future<void> stop() async {
    if (_disposed) return;
    _loadGeneration++;
    await _player.pause();
    await _player.stop();
    _emitPlayback(
      PlaybackSnapshot(status: PlaybackStatus.idle, speed: _playback.speed),
    );
  }

  @override
  Future<void> seek(Duration position) async {
    if (_disposed) return;
    final maxDur = _playback.duration;
    var target = position;
    if (target < Duration.zero) target = Duration.zero;
    if (maxDur != null && target > maxDur) target = maxDur;
    await _player.seek(target);
  }

  @override
  Future<void> skipForward(Duration amount) =>
      seek(_playback.position + amount);

  @override
  Future<void> skipBackward(Duration amount) =>
      seek(_playback.position - amount);

  @override
  Future<void> skipToNext() async {
    if (!_queue.hasNext) return;
    _emitQueue(
      QueueSnapshot(
        items: _queue.items,
        currentIndex: _queue.currentIndex! + 1,
      ),
    );
    await _loadCurrentQueueItem(autoplay: _playback.isPlaying);
  }

  @override
  Future<void> skipToPrevious() async {
    if (_playback.position > const Duration(seconds: 5)) {
      await seek(Duration.zero);
      return;
    }
    if (!_queue.hasPrevious) {
      await seek(Duration.zero);
      return;
    }
    _emitQueue(
      QueueSnapshot(
        items: _queue.items,
        currentIndex: _queue.currentIndex! - 1,
      ),
    );
    await _loadCurrentQueueItem(autoplay: _playback.isPlaying);
  }

  @override
  Future<void> setSpeed(double speed) async {
    if (_disposed) return;
    final clamped = speed.clamp(0.5, 3.0);
    await _player.setSpeed(clamped);
    _emitPlayback(_playback.copyWith(speed: clamped));
  }

  @override
  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    for (final sub in _subscriptions) {
      await sub.cancel();
    }
    _subscriptions.clear();
    await _player.dispose();
    await _playbackController.close();
    await _queueController.close();
  }
}
