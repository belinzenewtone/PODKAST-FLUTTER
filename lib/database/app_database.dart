import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:podcast_player/database/tables/tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    PodcastsTable,
    SubscriptionsTable,
    EpisodesTable,
    EpisodeChaptersTable,
    EpisodeBookmarksTable,
    PlaybackProgressTable,
    PlaybackQueueTable,
    DownloadsTable,
    AppPreferencesTable,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(
        executor ??
            driftDatabase(
              name: 'podcast_player',
              web: DriftWebOptions(
                sqlite3Wasm: Uri.parse('sqlite3.wasm'),
                driftWorker: Uri.parse('drift_worker.js'),
              ),
            ),
      );

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await customStatement(
        'CREATE INDEX IF NOT EXISTS idx_episodes_podcast_pub '
        'ON episodes (podcast_id, published_at DESC)',
      );
      await customStatement(
        'CREATE INDEX IF NOT EXISTS idx_queue_pos '
        'ON playback_queue (queue_position ASC)',
      );
      await customStatement(
        'CREATE INDEX IF NOT EXISTS idx_progress_last_played '
        'ON playback_progress (last_played_at DESC)',
      );
      await customStatement(
        'CREATE INDEX IF NOT EXISTS idx_bookmarks_episode '
        'ON episode_bookmarks (episode_id, position_ms ASC)',
      );
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(podcastsTable, podcastsTable.customSpeed);
        await m.addColumn(podcastsTable, podcastsTable.skipIntroSeconds);
        await m.addColumn(podcastsTable, podcastsTable.skipOutroSeconds);
        await m.addColumn(episodesTable, episodesTable.transcriptUrl);
        await m.addColumn(episodesTable, episodesTable.transcriptMimeType);
        await m.addColumn(episodesTable, episodesTable.videoUrl);
        await m.addColumn(episodesTable, episodesTable.isStarred);
        await m.addColumn(episodeChaptersTable, episodeChaptersTable.isSkipped);
        await m.createTable(episodeBookmarksTable);
        await customStatement(
          'CREATE INDEX IF NOT EXISTS idx_bookmarks_episode '
          'ON episode_bookmarks (episode_id, position_ms ASC)',
        );
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
