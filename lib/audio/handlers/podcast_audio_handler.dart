import 'dart:async';

import 'package:audio_service/audio_service.dart';
import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart';
import 'package:podcast_player/audio/contracts/audio_engine.dart';
import 'package:podcast_player/audio/models/playback_models.dart';

/// Mobile `audio_service` + `audio_session` bridge wrapping [AudioEngine].
///
/// Provides Android foreground-service background playback, notification controls,
/// headset media button handling, and speech audio focus interruptions.
final class PodcastAudioHandler extends BaseAudioHandler with SeekHandler {
  PodcastAudioHandler(this._engine) {
    _sub = _engine.playbackStream.listen(_syncState);
  }

  final AudioEngine _engine;
  StreamSubscription<PlaybackSnapshot>? _sub;
  String? _lastMediaId;
  Duration? _lastMediaDuration;
  PlaybackStatus? _lastStatus;
  bool? _lastPlaying;
  double? _lastSpeed;
  Duration _lastStatePos = Duration.zero;
  DateTime? _lastStateSentAt;

  static Future<PodcastAudioHandler?> initializeIfSupported(
    AudioEngine engine,
  ) async {
    if (kIsWeb) return null;
    final platform = defaultTargetPlatform;
    if (platform != TargetPlatform.android &&
        platform != TargetPlatform.iOS &&
        platform != TargetPlatform.macOS) {
      return null;
    }

    try {
      final session = await AudioSession.instance;
      await session.configure(const AudioSessionConfiguration.speech());
      var wasPlayingBeforeInterruption = false;
      session.interruptionEventStream.listen((event) {
        if (event.begin) {
          final status = engine.currentPlayback.status;
          wasPlayingBeforeInterruption =
              status == PlaybackStatus.playing ||
              status == PlaybackStatus.buffering;
          if (wasPlayingBeforeInterruption) {
            engine.pause();
          }
        } else {
          if (wasPlayingBeforeInterruption &&
              event.type == AudioInterruptionType.pause) {
            engine.play();
          }
          wasPlayingBeforeInterruption = false;
        }
      });
      session.becomingNoisyEventStream.listen((_) {
        if (engine.currentPlayback.isPlaying) {
          engine.pause();
        }
      });

      return await AudioService.init<PodcastAudioHandler>(
        builder: () => PodcastAudioHandler(engine),
        config: const AudioServiceConfig(
          androidNotificationChannelId: 'com.mypodcast.podcast_player.audio',
          androidNotificationChannelName: 'Podcast Playback',
          androidNotificationOngoing: true,
          androidStopForegroundOnPause: true,
        ),
      );
    } catch (_) {
      // Fall back gracefully if platform media service isn't available (e.g. tests).
      return null;
    }
  }

  void _syncState(PlaybackSnapshot snap) {
    final ep = snap.episode;
    final dur = snap.duration ?? ep?.duration;
    if (ep != null && (ep.id != _lastMediaId || dur != _lastMediaDuration)) {
      _lastMediaId = ep.id;
      _lastMediaDuration = dur;
      mediaItem.add(
        MediaItem(
          id: ep.id,
          album: ep.podcastTitle,
          artist: ep.podcastTitle,
          title: ep.title,
          duration: dur,
          artUri: ep.artworkUrl != null ? Uri.tryParse(ep.artworkUrl!) : null,
        ),
      );
    }

    // Only push MediaSession PlaybackState updates when state/speed changes or
    // position jumps meaningfully (avoids spamming Android MediaSession 11Hz).
    final now = DateTime.now();
    final stateChanged =
        snap.status != _lastStatus ||
        snap.isPlaying != _lastPlaying ||
        snap.speed != _lastSpeed;
    final posJump = (snap.position - _lastStatePos).abs() >
        const Duration(milliseconds: 1500);
    final periodicDue =
        _lastStateSentAt == null ||
        now.difference(_lastStateSentAt!) >= const Duration(seconds: 5);

    if (!stateChanged && !posJump && !periodicDue) return;

    _lastStatus = snap.status;
    _lastPlaying = snap.isPlaying;
    _lastSpeed = snap.speed;
    _lastStatePos = snap.position;
    _lastStateSentAt = now;

    playbackState.add(
      PlaybackState(
        controls: [
          MediaControl.rewind,
          snap.isPlaying ? MediaControl.pause : MediaControl.play,
          MediaControl.fastForward,
          MediaControl.skipToNext,
        ],
        androidCompactActionIndices: const [0, 1, 2],
        systemActions: const {
          MediaAction.seek,
          MediaAction.seekForward,
          MediaAction.seekBackward,
          MediaAction.skipToNext,
          MediaAction.skipToPrevious,
        },
        processingState: switch (snap.status) {
          PlaybackStatus.idle => AudioProcessingState.idle,
          PlaybackStatus.loading => AudioProcessingState.loading,
          PlaybackStatus.buffering => AudioProcessingState.buffering,
          PlaybackStatus.completed => AudioProcessingState.completed,
          PlaybackStatus.error => AudioProcessingState.error,
          PlaybackStatus.ready ||
          PlaybackStatus.playing ||
          PlaybackStatus.paused => AudioProcessingState.ready,
        },
        playing: snap.isPlaying,
        updatePosition: snap.position,
        bufferedPosition: snap.bufferedPosition,
        speed: snap.speed,
      ),
    );
  }

  @override
  Future<void> play() => _engine.play();

  @override
  Future<void> pause() => _engine.pause();

  @override
  Future<void> stop() => _engine.stop();

  @override
  Future<void> seek(Duration position) => _engine.seek(position);

  @override
  Future<void> fastForward() =>
      _engine.skipForward(const Duration(seconds: 30));

  @override
  Future<void> rewind() => _engine.skipBackward(const Duration(seconds: 15));

  @override
  Future<void> skipToNext() => _engine.skipToNext();

  @override
  Future<void> skipToPrevious() => _engine.skipToPrevious();

  @override
  Future<void> setSpeed(double speed) => _engine.setSpeed(speed);

  Future<void> dispose() async {
    await _sub?.cancel();
  }
}
