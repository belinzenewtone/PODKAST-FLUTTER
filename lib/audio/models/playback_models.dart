import 'package:podcast_player/core/errors/app_failure.dart';

/// Pure-Dart representation of an episode passed to [AudioEngine].
final class PlayableEpisode {
  const PlayableEpisode({
    required this.id,
    required this.podcastId,
    required this.title,
    required this.podcastTitle,
    required this.audioUrl,
    this.videoUrl,
    this.transcriptUrl,
    this.transcriptMimeType,
    this.artworkUrl,
    this.duration,
    this.isLive = false,
  });

  final String id;
  final String podcastId;
  final String title;
  final String podcastTitle;
  final String audioUrl;
  final String? videoUrl;
  final String? transcriptUrl;
  final String? transcriptMimeType;
  final String? artworkUrl;
  final Duration? duration;
  final bool isLive;

  bool get hasVideo => videoUrl != null && videoUrl!.isNotEmpty;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlayableEpisode &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          audioUrl == other.audioUrl;

  @override
  int get hashCode => Object.hash(id, audioUrl);
}

enum PlaybackStatus {
  idle,
  loading,
  buffering,
  ready,
  playing,
  paused,
  completed,
  error,
}

final class PlaybackSnapshot {
  const PlaybackSnapshot({
    this.episode,
    this.status = PlaybackStatus.idle,
    this.position = Duration.zero,
    this.bufferedPosition = Duration.zero,
    this.duration,
    this.speed = 1.0,
    this.failure,
  });

  final PlayableEpisode? episode;
  final PlaybackStatus status;
  final Duration position;
  final Duration bufferedPosition;
  final Duration? duration;
  final double speed;
  final PlaybackFailure? failure;

  bool get isPlaying => status == PlaybackStatus.playing;
  bool get isBusy =>
      status == PlaybackStatus.loading || status == PlaybackStatus.buffering;

  PlaybackSnapshot copyWith({
    PlayableEpisode? episode,
    bool clearEpisode = false,
    PlaybackStatus? status,
    Duration? position,
    Duration? bufferedPosition,
    Duration? duration,
    bool clearDuration = false,
    double? speed,
    PlaybackFailure? failure,
    bool clearFailure = false,
  }) {
    return PlaybackSnapshot(
      episode: clearEpisode ? null : (episode ?? this.episode),
      status: status ?? this.status,
      position: position ?? this.position,
      bufferedPosition: bufferedPosition ?? this.bufferedPosition,
      duration: clearDuration ? null : (duration ?? this.duration),
      speed: speed ?? this.speed,
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }
}

final class QueueSnapshot {
  const QueueSnapshot({this.items = const [], this.currentIndex});

  final List<PlayableEpisode> items;
  final int? currentIndex;

  PlayableEpisode? get currentEpisode {
    final idx = currentIndex;
    if (idx == null || idx < 0 || idx >= items.length) return null;
    return items[idx];
  }

  bool get hasNext => currentIndex != null && currentIndex! + 1 < items.length;

  bool get hasPrevious => currentIndex != null && currentIndex! > 0;
}
