import 'package:drift/drift.dart';

class PodcastsTable extends Table {
  @override
  String get tableName => 'podcasts';

  TextColumn get id => text()();
  TextColumn get feedUrl => text().unique()();
  TextColumn get title => text()();
  TextColumn get description => text()();
  TextColumn get author => text()();
  TextColumn get artworkUrl => text().nullable()();
  TextColumn get websiteUrl => text().nullable()();
  TextColumn get language => text().nullable()();
  TextColumn get category => text().nullable()();
  TextColumn get etag => text().nullable()();
  TextColumn get lastModified => text().nullable()();
  DateTimeColumn get lastFetchedAt => dateTime().nullable()();
  RealColumn get customSpeed => real().nullable()();
  IntColumn get skipIntroSeconds => integer().withDefault(const Constant(0))();
  IntColumn get skipOutroSeconds => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class SubscriptionsTable extends Table {
  @override
  String get tableName => 'subscriptions';

  TextColumn get podcastId =>
      text().references(PodcastsTable, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get subscribedAt => dateTime()();
  BoolColumn get notificationsEnabled =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {podcastId};
}

class EpisodesTable extends Table {
  @override
  String get tableName => 'episodes';

  TextColumn get id => text()();
  TextColumn get podcastId =>
      text().references(PodcastsTable, #id, onDelete: KeyAction.cascade)();
  TextColumn get guid => text().nullable()();
  TextColumn get stableIdentity => text()();
  TextColumn get title => text()();
  TextColumn get description => text().nullable()();
  TextColumn get htmlDescription => text().nullable()();
  TextColumn get enclosureUrl => text()();
  TextColumn get enclosureMimeType => text().nullable()();
  IntColumn get enclosureLengthBytes => integer().nullable()();
  DateTimeColumn get publishedAt => dateTime().nullable()();
  IntColumn get durationMs => integer().nullable()();
  TextColumn get artworkUrl => text().nullable()();
  TextColumn get author => text().nullable()();
  IntColumn get episodeNumber => integer().nullable()();
  IntColumn get seasonNumber => integer().nullable()();
  BoolColumn get isExplicit => boolean().nullable()();
  TextColumn get chaptersUrl => text().nullable()();
  TextColumn get transcriptUrl => text().nullable()();
  TextColumn get transcriptMimeType => text().nullable()();
  TextColumn get videoUrl => text().nullable()();
  BoolColumn get isStarred => boolean().withDefault(const Constant(false))();
  DateTimeColumn get firstSeenAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {podcastId, stableIdentity},
  ];
}

class EpisodeChaptersTable extends Table {
  @override
  String get tableName => 'episode_chapters';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get episodeId =>
      text().references(EpisodesTable, #id, onDelete: KeyAction.cascade)();
  IntColumn get positionIndex => integer()();
  IntColumn get startMs => integer()();
  TextColumn get title => text()();
  TextColumn get url => text().nullable()();
  TextColumn get imageUrl => text().nullable()();
  BoolColumn get isSkipped => boolean().withDefault(const Constant(false))();
}

class EpisodeBookmarksTable extends Table {
  @override
  String get tableName => 'episode_bookmarks';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get episodeId =>
      text().references(EpisodesTable, #id, onDelete: KeyAction.cascade)();
  IntColumn get positionMs => integer()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}

class PlaybackProgressTable extends Table {
  @override
  String get tableName => 'playback_progress';

  TextColumn get episodeId =>
      text().references(EpisodesTable, #id, onDelete: KeyAction.cascade)();
  IntColumn get positionMs => integer().withDefault(const Constant(0))();
  IntColumn get durationMs => integer().nullable()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get lastPlayedAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {episodeId};
}

class PlaybackQueueTable extends Table {
  @override
  String get tableName => 'playback_queue';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get episodeId =>
      text().references(EpisodesTable, #id, onDelete: KeyAction.cascade)();
  IntColumn get queuePosition => integer()();
  DateTimeColumn get addedAt => dateTime()();
}

class DownloadsTable extends Table {
  @override
  String get tableName => 'downloads';

  TextColumn get episodeId =>
      text().references(EpisodesTable, #id, onDelete: KeyAction.cascade)();
  TextColumn get status => text()();
  TextColumn get localPath => text().nullable()();
  IntColumn get bytesDownloaded => integer().withDefault(const Constant(0))();
  IntColumn get totalBytes => integer().nullable()();
  TextColumn get errorMessage => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {episodeId};
}

class AppPreferencesTable extends Table {
  @override
  String get tableName => 'app_preferences';

  IntColumn get id => integer()();
  RealColumn get playbackSpeed => real().withDefault(const Constant(1.0))();
  IntColumn get skipBackwardSec => integer().withDefault(const Constant(15))();
  IntColumn get skipForwardSec => integer().withDefault(const Constant(30))();
  BoolColumn get rewindOnResume =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get hidePlayed => boolean().withDefault(const Constant(false))();
  BoolColumn get wifiOnlyDownloads =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get autoDownload => boolean().withDefault(const Constant(false))();
  BoolColumn get deleteAfterPlayed =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get notificationsEnabled =>
      boolean().withDefault(const Constant(true))();
  TextColumn get themePreference =>
      text().withDefault(const Constant('system'))();
  RealColumn get textScale => real().withDefault(const Constant(1.0))();
  BoolColumn get reduceMotion => boolean().withDefault(const Constant(false))();
  TextColumn get librarySort =>
      text().withDefault(const Constant('recentlyUpdated'))();
  TextColumn get libraryViewMode =>
      text().withDefault(const Constant('grid'))();

  @override
  Set<Column> get primaryKey => {id};
}
