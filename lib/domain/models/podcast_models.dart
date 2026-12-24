/// Pure-Dart domain models for the podcast player.
///
/// Zero Flutter, Dio, Drift, or audio plugin imports.
library;

final class Podcast {
  const Podcast({
    required this.id,
    required this.feedUrl,
    required this.title,
    required this.description,
    required this.author,
    this.artworkUrl,
    this.websiteUrl,
    this.language,
    this.category,
    this.etag,
    this.lastModified,
    this.lastFetchedAt,
    this.customSpeed,
    this.skipIntroSeconds = 0,
    this.skipOutroSeconds = 0,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String feedUrl;
  final String title;
  final String description;
  final String author;
  final String? artworkUrl;
  final String? websiteUrl;
  final String? language;
  final String? category;
  final String? etag;
  final String? lastModified;
  final DateTime? lastFetchedAt;
  final double? customSpeed;
  final int skipIntroSeconds;
  final int skipOutroSeconds;
  final DateTime createdAt;
  final DateTime updatedAt;

  Podcast copyWith({
    String? title,
    String? description,
    String? author,
    String? artworkUrl,
    String? websiteUrl,
    String? language,
    String? category,
    String? etag,
    String? lastModified,
    DateTime? lastFetchedAt,
    double? customSpeed,
    bool clearCustomSpeed = false,
    int? skipIntroSeconds,
    int? skipOutroSeconds,
    DateTime? updatedAt,
  }) {
    return Podcast(
      id: id,
      feedUrl: feedUrl,
      title: title ?? this.title,
      description: description ?? this.description,
      author: author ?? this.author,
      artworkUrl: artworkUrl ?? this.artworkUrl,
      websiteUrl: websiteUrl ?? this.websiteUrl,
      language: language ?? this.language,
      category: category ?? this.category,
      etag: etag ?? this.etag,
      lastModified: lastModified ?? this.lastModified,
      lastFetchedAt: lastFetchedAt ?? this.lastFetchedAt,
      customSpeed: clearCustomSpeed ? null : (customSpeed ?? this.customSpeed),
      skipIntroSeconds: skipIntroSeconds ?? this.skipIntroSeconds,
      skipOutroSeconds: skipOutroSeconds ?? this.skipOutroSeconds,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

final class Episode {
  const Episode({
    required this.id,
    required this.podcastId,
    required this.stableIdentity,
    required this.title,
    required this.enclosureUrl,
    this.guid,
    this.description,
    this.htmlDescription,
    this.enclosureMimeType,
    this.enclosureLengthBytes,
    this.publishedAt,
    this.duration,
    this.artworkUrl,
    this.author,
    this.episodeNumber,
    this.seasonNumber,
    this.isExplicit,
    this.chaptersUrl,
    this.transcriptUrl,
    this.transcriptMimeType,
    this.videoUrl,
    this.isStarred = false,
    required this.firstSeenAt,
    required this.updatedAt,
  });

  final String id;
  final String podcastId;
  final String stableIdentity;
  final String? guid;
  final String title;
  final String? description;
  final String? htmlDescription;
  final String enclosureUrl;
  final String? enclosureMimeType;
  final int? enclosureLengthBytes;
  final DateTime? publishedAt;
  final Duration? duration;
  final String? artworkUrl;
  final String? author;
  final int? episodeNumber;
  final int? seasonNumber;
  final bool? isExplicit;
  final String? chaptersUrl;
  final String? transcriptUrl;
  final String? transcriptMimeType;
  final String? videoUrl;
  final bool isStarred;
  final DateTime firstSeenAt;
  final DateTime updatedAt;

  /// Effective video stream URL when the episode is a video podcast or has a
  /// Podcasting 2.0 video alternate enclosure.
  String? get effectiveVideoUrl {
    if (videoUrl != null && videoUrl!.isNotEmpty) return videoUrl;
    if (isVideoMedia(enclosureUrl, enclosureMimeType)) return enclosureUrl;
    return null;
  }

  bool get hasVideo => effectiveVideoUrl != null;

  static bool isVideoMedia(String url, String? mimeType) {
    final mime = mimeType?.toLowerCase().trim() ?? '';
    if (mime.startsWith('video/')) return true;
    final path = Uri.tryParse(url)?.path.toLowerCase() ?? url.toLowerCase();
    return path.endsWith('.mp4') ||
        path.endsWith('.m4v') ||
        path.endsWith('.mov') ||
        path.endsWith('.webm') ||
        path.endsWith('.m3u8');
  }
}

final class EpisodeChapter {
  const EpisodeChapter({
    required this.episodeId,
    required this.index,
    required this.start,
    required this.title,
    this.url,
    this.imageUrl,
    this.isSkipped = false,
  });

  final String episodeId;
  final int index;
  final Duration start;
  final String title;
  final String? url;
  final String? imageUrl;
  final bool isSkipped;

  EpisodeChapter copyWith({bool? isSkipped}) => EpisodeChapter(
    episodeId: episodeId,
    index: index,
    start: start,
    title: title,
    url: url,
    imageUrl: imageUrl,
    isSkipped: isSkipped ?? this.isSkipped,
  );
}

final class EpisodeBookmark {
  const EpisodeBookmark({
    required this.id,
    required this.episodeId,
    required this.position,
    this.note,
    required this.createdAt,
  });

  final int id;
  final String episodeId;
  final Duration position;
  final String? note;
  final DateTime createdAt;
}

final class TranscriptCue {
  const TranscriptCue({
    required this.start,
    required this.end,
    required this.text,
    this.speaker,
  });

  final Duration start;
  final Duration end;
  final String text;
  final String? speaker;
}

final class Subscription {
  const Subscription({
    required this.podcastId,
    required this.subscribedAt,
    this.notificationsEnabled = true,
    this.isArchived = false,
  });

  final String podcastId;
  final DateTime subscribedAt;
  final bool notificationsEnabled;
  final bool isArchived;
}

final class PlaybackProgress {
  const PlaybackProgress({
    required this.episodeId,
    required this.positionMilliseconds,
    this.durationMilliseconds,
    this.isCompleted = false,
    this.lastPlayedAt,
    required this.updatedAt,
  });

  final String episodeId;
  final int positionMilliseconds;
  final int? durationMilliseconds;
  final bool isCompleted;
  final DateTime? lastPlayedAt;
  final DateTime updatedAt;

  Duration get position => Duration(milliseconds: positionMilliseconds);
  Duration? get duration => durationMilliseconds != null
      ? Duration(milliseconds: durationMilliseconds!)
      : null;

  double get fraction {
    final d = durationMilliseconds;
    if (d == null || d <= 0) return 0;
    return (positionMilliseconds / d).clamp(0.0, 1.0);
  }

  /// Configurable completion threshold (default 95%).
  static bool shouldMarkCompleted({
    required int positionMs,
    required int? durationMs,
    double threshold = 0.95,
  }) {
    if (durationMs == null || durationMs <= 0) return false;
    return (positionMs / durationMs) >= threshold;
  }
}

final class PlaybackQueueItem {
  const PlaybackQueueItem({
    required this.episodeId,
    required this.position,
    required this.addedAt,
  });

  final String episodeId;
  final int position;
  final DateTime addedAt;
}

enum DownloadStatus { queued, downloading, completed, failed }

final class DownloadRecord {
  const DownloadRecord({
    required this.episodeId,
    required this.status,
    this.localPath,
    this.bytesDownloaded = 0,
    this.totalBytes,
    this.errorMessage,
    required this.updatedAt,
  });

  final String episodeId;
  final DownloadStatus status;
  final String? localPath;
  final int bytesDownloaded;
  final int? totalBytes;
  final String? errorMessage;
  final DateTime updatedAt;

  double get progress {
    if (status == DownloadStatus.completed) return 1.0;
    final total = totalBytes;
    if (total == null || total <= 0) return 0.0;
    return (bytesDownloaded / total).clamp(0.0, 1.0);
  }
}

enum LibrarySort { recentlyUpdated, titleAZ, mostUnplayed }

enum LibraryViewMode { grid, list }

enum AppThemePreference { system, light, dark }

final class PlaybackPreferences {
  const PlaybackPreferences({
    this.playbackSpeed = 1.0,
    this.skipBackwardSeconds = 15,
    this.skipForwardSeconds = 30,
    this.rewindOnResume = true,
    this.hidePlayed = false,
    this.wifiOnlyDownloads = true,
    this.autoDownload = false,
    this.deleteAfterPlayed = true,
    this.notificationsEnabled = true,
    this.themePreference = AppThemePreference.system,
    this.textScale = 1.0,
    this.reduceMotion = false,
    this.librarySort = LibrarySort.recentlyUpdated,
    this.libraryViewMode = LibraryViewMode.grid,
  });

  final double playbackSpeed;
  final int skipBackwardSeconds;
  final int skipForwardSeconds;
  final bool rewindOnResume;
  final bool hidePlayed;
  final bool wifiOnlyDownloads;
  final bool autoDownload;
  final bool deleteAfterPlayed;
  final bool notificationsEnabled;
  final AppThemePreference themePreference;
  final double textScale;
  final bool reduceMotion;
  final LibrarySort librarySort;
  final LibraryViewMode libraryViewMode;

  PlaybackPreferences copyWith({
    double? playbackSpeed,
    int? skipBackwardSeconds,
    int? skipForwardSeconds,
    bool? rewindOnResume,
    bool? hidePlayed,
    bool? wifiOnlyDownloads,
    bool? autoDownload,
    bool? deleteAfterPlayed,
    bool? notificationsEnabled,
    AppThemePreference? themePreference,
    double? textScale,
    bool? reduceMotion,
    LibrarySort? librarySort,
    LibraryViewMode? libraryViewMode,
  }) {
    return PlaybackPreferences(
      playbackSpeed: playbackSpeed ?? this.playbackSpeed,
      skipBackwardSeconds: skipBackwardSeconds ?? this.skipBackwardSeconds,
      skipForwardSeconds: skipForwardSeconds ?? this.skipForwardSeconds,
      rewindOnResume: rewindOnResume ?? this.rewindOnResume,
      hidePlayed: hidePlayed ?? this.hidePlayed,
      wifiOnlyDownloads: wifiOnlyDownloads ?? this.wifiOnlyDownloads,
      autoDownload: autoDownload ?? this.autoDownload,
      deleteAfterPlayed: deleteAfterPlayed ?? this.deleteAfterPlayed,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      themePreference: themePreference ?? this.themePreference,
      textScale: textScale ?? this.textScale,
      reduceMotion: reduceMotion ?? this.reduceMotion,
      librarySort: librarySort ?? this.librarySort,
      libraryViewMode: libraryViewMode ?? this.libraryViewMode,
    );
  }
}

/// Result of parsing a remote RSS feed before persistence.
final class ParsedFeed {
  const ParsedFeed({
    required this.feedUrl,
    required this.title,
    required this.description,
    required this.author,
    this.artworkUrl,
    this.websiteUrl,
    this.language,
    this.category,
    required this.episodes,
  });

  final String feedUrl;
  final String title;
  final String description;
  final String author;
  final String? artworkUrl;
  final String? websiteUrl;
  final String? language;
  final String? category;
  final List<ParsedEpisode> episodes;
}

final class ParsedEpisode {
  const ParsedEpisode({
    required this.stableIdentity,
    required this.title,
    required this.enclosureUrl,
    this.guid,
    this.description,
    this.htmlDescription,
    this.enclosureMimeType,
    this.enclosureLengthBytes,
    this.publishedAt,
    this.duration,
    this.artworkUrl,
    this.author,
    this.episodeNumber,
    this.seasonNumber,
    this.isExplicit,
    this.chaptersUrl,
    this.transcriptUrl,
    this.transcriptMimeType,
    this.videoUrl,
  });

  final String stableIdentity;
  final String? guid;
  final String title;
  final String? description;
  final String? htmlDescription;
  final String enclosureUrl;
  final String? enclosureMimeType;
  final int? enclosureLengthBytes;
  final DateTime? publishedAt;
  final Duration? duration;
  final String? artworkUrl;
  final String? author;
  final int? episodeNumber;
  final int? seasonNumber;
  final bool? isExplicit;
  final String? chaptersUrl;
  final String? transcriptUrl;
  final String? transcriptMimeType;
  final String? videoUrl;
}
