import 'package:podcast_player/audio/models/playback_models.dart';

/// Application-owned audio playback contract.
///
/// The rest of the app depends only on this interface, never on a specific
/// audio plugin (`just_audio`, `media_kit`, etc.).
abstract interface class AudioEngine {
  PlaybackSnapshot get currentPlayback;
  QueueSnapshot get currentQueue;

  Stream<PlaybackSnapshot> get playbackStream;
  Stream<QueueSnapshot> get queueStream;

  Future<void> loadEpisode(
    PlayableEpisode episode, {
    Duration? initialPosition,
    bool autoplay = false,
  });

  Future<void> setQueue(
    List<PlayableEpisode> episodes, {
    int initialIndex = 0,
    Duration? initialPosition,
    bool autoplay = false,
  });

  Future<void> play();
  Future<void> pause();
  Future<void> stop();
  Future<void> seek(Duration position);
  Future<void> skipForward(Duration amount);
  Future<void> skipBackward(Duration amount);
  Future<void> skipToNext();
  Future<void> skipToPrevious();
  Future<void> setSpeed(double speed);
  Future<void> dispose();
}
