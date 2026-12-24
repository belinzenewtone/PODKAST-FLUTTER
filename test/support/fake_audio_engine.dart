import 'dart:async';

import 'package:podcast_player/audio/contracts/audio_engine.dart';
import 'package:podcast_player/audio/models/playback_models.dart';

/// Deterministic in-memory [AudioEngine] for unit and widget tests.
final class FakeAudioEngine implements AudioEngine {
  final _playbackController = StreamController<PlaybackSnapshot>.broadcast();
  final _queueController = StreamController<QueueSnapshot>.broadcast();

  PlaybackSnapshot _playback = const PlaybackSnapshot();
  QueueSnapshot _queue = const QueueSnapshot();
  bool disposed = false;

  @override
  PlaybackSnapshot get currentPlayback => _playback;

  @override
  QueueSnapshot get currentQueue => _queue;

  @override
  Stream<PlaybackSnapshot> get playbackStream => _playbackController.stream;

  @override
  Stream<QueueSnapshot> get queueStream => _queueController.stream;

  void _emitPlayback(PlaybackSnapshot next) {
    _playback = next;
    _playbackController.add(next);
  }

  void _emitQueue(QueueSnapshot next) {
    _queue = next;
    _queueController.add(next);
  }

  @override
  Future<void> loadEpisode(
    PlayableEpisode episode, {
    Duration? initialPosition,
    bool autoplay = false,
  }) => setQueue(
    [episode],
    initialIndex: 0,
    initialPosition: initialPosition,
    autoplay: autoplay,
  );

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
    final idx = initialIndex.clamp(0, episodes.length - 1);
    _emitQueue(
      QueueSnapshot(items: List.unmodifiable(episodes), currentIndex: idx),
    );
    final ep = episodes[idx];
    _emitPlayback(
      PlaybackSnapshot(
        episode: ep,
        status: autoplay ? PlaybackStatus.playing : PlaybackStatus.paused,
        position: initialPosition ?? Duration.zero,
        duration: ep.duration ?? const Duration(minutes: 30),
        speed: _playback.speed,
      ),
    );
  }

  @override
  Future<void> play() async =>
      _emitPlayback(_playback.copyWith(status: PlaybackStatus.playing));

  @override
  Future<void> pause() async =>
      _emitPlayback(_playback.copyWith(status: PlaybackStatus.paused));

  @override
  Future<void> stop() async => _emitPlayback(
    PlaybackSnapshot(status: PlaybackStatus.idle, speed: _playback.speed),
  );

  @override
  Future<void> seek(Duration position) async {
    final max = _playback.duration ?? const Duration(hours: 1);
    var target = position;
    if (target < Duration.zero) target = Duration.zero;
    if (target > max) target = max;
    _emitPlayback(_playback.copyWith(position: target));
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
    final idx = _queue.currentIndex! + 1;
    _emitQueue(QueueSnapshot(items: _queue.items, currentIndex: idx));
    _emitPlayback(
      _playback.copyWith(episode: _queue.items[idx], position: Duration.zero),
    );
  }

  @override
  Future<void> skipToPrevious() async {
    if (!_queue.hasPrevious) return;
    final idx = _queue.currentIndex! - 1;
    _emitQueue(QueueSnapshot(items: _queue.items, currentIndex: idx));
    _emitPlayback(
      _playback.copyWith(episode: _queue.items[idx], position: Duration.zero),
    );
  }

  @override
  Future<void> setSpeed(double speed) async =>
      _emitPlayback(_playback.copyWith(speed: speed));

  @override
  Future<void> dispose() async {
    disposed = true;
    await _playbackController.close();
    await _queueController.close();
  }
}
