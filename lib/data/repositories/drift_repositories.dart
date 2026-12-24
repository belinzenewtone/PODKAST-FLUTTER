import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';
import 'package:podcast_player/database/app_database.dart';
import 'package:podcast_player/domain/models/podcast_models.dart';
import 'package:podcast_player/domain/repositories/repositories.dart';

String _stableId(String seed) =>
    sha256.convert(utf8.encode(seed)).toString().substring(0, 24);

Podcast _mapPodcast(PodcastsTableData row) => Podcast(
  id: row.id,
  feedUrl: row.feedUrl,
  title: row.title,
  description: row.description,
  author: row.author,
  artworkUrl: row.artworkUrl,
  websiteUrl: row.websiteUrl,
  language: row.language,
  category: row.category,
  etag: row.etag,
  lastModified: row.lastModified,
  lastFetchedAt: row.lastFetchedAt,
  customSpeed: row.customSpeed,
  skipIntroSeconds: row.skipIntroSeconds,
  skipOutroSeconds: row.skipOutroSeconds,
  createdAt: row.createdAt,
  updatedAt: row.updatedAt,
);

Episode _mapEpisode(EpisodesTableData row) => Episode(
  id: row.id,
  podcastId: row.podcastId,
  stableIdentity: row.stableIdentity,
  guid: row.guid,
  title: row.title,
  description: row.description,
  htmlDescription: row.htmlDescription,
  enclosureUrl: row.enclosureUrl,
  enclosureMimeType: row.enclosureMimeType,
  enclosureLengthBytes: row.enclosureLengthBytes,
  publishedAt: row.publishedAt,
  duration: row.durationMs != null
      ? Duration(milliseconds: row.durationMs!)
      : null,
  artworkUrl: row.artworkUrl,
  author: row.author,
  episodeNumber: row.episodeNumber,
  seasonNumber: row.seasonNumber,
  isExplicit: row.isExplicit,
  chaptersUrl: row.chaptersUrl,
  transcriptUrl: row.transcriptUrl,
  transcriptMimeType: row.transcriptMimeType,
  videoUrl: row.videoUrl,
  isStarred: row.isStarred,
  firstSeenAt: row.firstSeenAt,
  updatedAt: row.updatedAt,
);

final class DriftPodcastRepository implements PodcastRepository {
  DriftPodcastRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Podcast>> watchSubscribedPodcasts() {
    final query =
        _db.select(_db.podcastsTable).join([
            innerJoin(
              _db.subscriptionsTable,
              _db.subscriptionsTable.podcastId.equalsExp(_db.podcastsTable.id),
            ),
          ])
          ..where(_db.subscriptionsTable.isArchived.equals(false))
          ..orderBy([OrderingTerm.desc(_db.podcastsTable.updatedAt)]);

    return query.watch().map(
      (rows) =>
          rows.map((r) => _mapPodcast(r.readTable(_db.podcastsTable))).toList(),
    );
  }

  @override
  Future<List<Podcast>> getSubscribedPodcasts() async {
    final query = _db.select(_db.podcastsTable).join([
      innerJoin(
        _db.subscriptionsTable,
        _db.subscriptionsTable.podcastId.equalsExp(_db.podcastsTable.id),
      ),
    ])..where(_db.subscriptionsTable.isArchived.equals(false));
    final rows = await query.get();
    return rows
        .map((r) => _mapPodcast(r.readTable(_db.podcastsTable)))
        .toList();
  }

  @override
  Future<Podcast?> getPodcastById(String id) async {
    final row = await (_db.select(
      _db.podcastsTable,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    return row != null ? _mapPodcast(row) : null;
  }

  @override
  Future<Map<String, Podcast>> getPodcastsByIds(Iterable<String> ids) async {
    final unique = ids.toSet().toList();
    if (unique.isEmpty) return const {};
    final rows = await (_db.select(
      _db.podcastsTable,
    )..where((t) => t.id.isIn(unique))).get();
    return {for (final r in rows) r.id: _mapPodcast(r)};
  }

  @override
  Future<Podcast?> getPodcastByFeedUrl(String feedUrl) async {
    final row = await (_db.select(
      _db.podcastsTable,
    )..where((t) => t.feedUrl.equals(feedUrl))).getSingleOrNull();
    return row != null ? _mapPodcast(row) : null;
  }

  @override
  Future<Subscription?> getSubscription(String podcastId) async {
    final row = await (_db.select(
      _db.subscriptionsTable,
    )..where((t) => t.podcastId.equals(podcastId))).getSingleOrNull();
    if (row == null) return null;
    return Subscription(
      podcastId: row.podcastId,
      subscribedAt: row.subscribedAt,
      notificationsEnabled: row.notificationsEnabled,
      isArchived: row.isArchived,
    );
  }

  @override
  Future<Podcast> saveParsedFeed(
    ParsedFeed feed, {
    String? etag,
    String? lastModified,
    bool subscribe = true,
  }) async {
    final now = DateTime.now().toUtc();
    return _db.transaction(() async {
      final existing = await (_db.select(
        _db.podcastsTable,
      )..where((t) => t.feedUrl.equals(feed.feedUrl))).getSingleOrNull();

      final podcastId = existing?.id ?? _stableId('podcast:${feed.feedUrl}');
      final createdAt = existing?.createdAt ?? now;

      await _db
          .into(_db.podcastsTable)
          .insertOnConflictUpdate(
            PodcastsTableCompanion(
              id: Value(podcastId),
              feedUrl: Value(feed.feedUrl),
              title: Value(feed.title),
              description: Value(feed.description),
              author: Value(feed.author),
              artworkUrl: Value(feed.artworkUrl),
              websiteUrl: Value(feed.websiteUrl),
              language: Value(feed.language),
              category: Value(feed.category),
              etag: Value(etag ?? existing?.etag),
              lastModified: Value(lastModified ?? existing?.lastModified),
              lastFetchedAt: Value(now),
              customSpeed: Value(existing?.customSpeed),
              skipIntroSeconds: Value(existing?.skipIntroSeconds ?? 0),
              skipOutroSeconds: Value(existing?.skipOutroSeconds ?? 0),
              createdAt: Value(createdAt),
              updatedAt: Value(now),
            ),
          );

      if (subscribe) {
        await _db
            .into(_db.subscriptionsTable)
            .insert(
              SubscriptionsTableCompanion(
                podcastId: Value(podcastId),
                subscribedAt: Value(now),
                notificationsEnabled: const Value(true),
                isArchived: const Value(false),
              ),
              mode: InsertMode.insertOrIgnore,
            );
      }

      // Existing episodes by stableIdentity so we preserve IDs and firstSeenAt,
      // and never delete older episodes omitted from later feed refreshes.
      final existingEps = await (_db.select(
        _db.episodesTable,
      )..where((t) => t.podcastId.equals(podcastId))).get();
      final byIdentity = {for (final ep in existingEps) ep.stableIdentity: ep};

      for (final parsed in feed.episodes) {
        final prev = byIdentity[parsed.stableIdentity];
        final epId =
            prev?.id ?? _stableId('ep:$podcastId:${parsed.stableIdentity}');
        await _db
            .into(_db.episodesTable)
            .insertOnConflictUpdate(
              EpisodesTableCompanion(
                id: Value(epId),
                podcastId: Value(podcastId),
                guid: Value(parsed.guid),
                stableIdentity: Value(parsed.stableIdentity),
                title: Value(parsed.title),
                description: Value(parsed.description),
                htmlDescription: Value(parsed.htmlDescription),
                enclosureUrl: Value(parsed.enclosureUrl),
                enclosureMimeType: Value(parsed.enclosureMimeType),
                enclosureLengthBytes: Value(parsed.enclosureLengthBytes),
                publishedAt: Value(parsed.publishedAt),
                durationMs: Value(parsed.duration?.inMilliseconds),
                artworkUrl: Value(parsed.artworkUrl),
                author: Value(parsed.author),
                episodeNumber: Value(parsed.episodeNumber),
                seasonNumber: Value(parsed.seasonNumber),
                isExplicit: Value(parsed.isExplicit),
                chaptersUrl: Value(parsed.chaptersUrl),
                transcriptUrl: Value(parsed.transcriptUrl),
                transcriptMimeType: Value(parsed.transcriptMimeType),
                videoUrl: Value(parsed.videoUrl),
                isStarred: Value(prev?.isStarred ?? false),
                firstSeenAt: Value(prev?.firstSeenAt ?? now),
                updatedAt: Value(now),
              ),
            );
      }

      final saved = await (_db.select(
        _db.podcastsTable,
      )..where((t) => t.id.equals(podcastId))).getSingle();
      return _mapPodcast(saved);
    });
  }

  @override
  Future<void> setSubscribed(
    String podcastId, {
    required bool subscribed,
  }) async {
    if (subscribed) {
      await _db
          .into(_db.subscriptionsTable)
          .insert(
            SubscriptionsTableCompanion(
              podcastId: Value(podcastId),
              subscribedAt: Value(DateTime.now().toUtc()),
            ),
            mode: InsertMode.insertOrIgnore,
          );
    } else {
      await (_db.delete(
        _db.subscriptionsTable,
      )..where((t) => t.podcastId.equals(podcastId))).go();
    }
  }

  @override
  Future<void> setNotificationsEnabled(
    String podcastId, {
    required bool enabled,
  }) async {
    await (_db.update(
      _db.subscriptionsTable,
    )..where((t) => t.podcastId.equals(podcastId))).write(
      SubscriptionsTableCompanion(notificationsEnabled: Value(enabled)),
    );
  }

  @override
  Future<void> updateShowSettings(
    String podcastId, {
    double? customSpeed,
    bool clearCustomSpeed = false,
    int? skipIntroSeconds,
    int? skipOutroSeconds,
  }) async {
    await (_db.update(
      _db.podcastsTable,
    )..where((t) => t.id.equals(podcastId))).write(
      PodcastsTableCompanion(
        customSpeed: clearCustomSpeed
            ? const Value(null)
            : (customSpeed != null ? Value(customSpeed) : const Value.absent()),
        skipIntroSeconds: skipIntroSeconds != null
            ? Value(skipIntroSeconds.clamp(0, 600))
            : const Value.absent(),
        skipOutroSeconds: skipOutroSeconds != null
            ? Value(skipOutroSeconds.clamp(0, 600))
            : const Value.absent(),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  @override
  Future<void> deletePodcast(String podcastId) async {
    await (_db.delete(
      _db.podcastsTable,
    )..where((t) => t.id.equals(podcastId))).go();
  }
}

final class DriftEpisodeRepository implements EpisodeRepository {
  DriftEpisodeRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Episode>> watchEpisodesForPodcast(String podcastId) {
    return (_db.select(_db.episodesTable)
          ..where((t) => t.podcastId.equals(podcastId))
          ..orderBy([(t) => OrderingTerm.desc(t.publishedAt)]))
        .watch()
        .map((rows) => rows.map(_mapEpisode).toList());
  }

  @override
  Stream<List<Episode>> watchRecentSubscribedEpisodes({int limit = 30}) {
    final query =
        _db.select(_db.episodesTable).join([
            innerJoin(
              _db.subscriptionsTable,
              _db.subscriptionsTable.podcastId.equalsExp(
                _db.episodesTable.podcastId,
              ),
            ),
          ])
          ..where(_db.subscriptionsTable.isArchived.equals(false))
          ..orderBy([OrderingTerm.desc(_db.episodesTable.publishedAt)])
          ..limit(limit);

    return query.watch().map(
      (rows) =>
          rows.map((r) => _mapEpisode(r.readTable(_db.episodesTable))).toList(),
    );
  }

  @override
  Stream<List<Episode>> watchStarredEpisodes() {
    return (_db.select(_db.episodesTable)
          ..where((t) => t.isStarred.equals(true))
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .watch()
        .map((rows) => rows.map(_mapEpisode).toList());
  }

  @override
  Future<Episode?> getEpisodeById(String id) async {
    final row = await (_db.select(
      _db.episodesTable,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    return row != null ? _mapEpisode(row) : null;
  }

  @override
  Future<Map<String, Episode>> getEpisodesByIds(Iterable<String> ids) async {
    final unique = ids.toSet().toList();
    if (unique.isEmpty) return const {};
    final rows = await (_db.select(
      _db.episodesTable,
    )..where((t) => t.id.isIn(unique))).get();
    return {for (final r in rows) r.id: _mapEpisode(r)};
  }

  @override
  Future<void> setEpisodeStarred(
    String episodeId, {
    required bool isStarred,
  }) async {
    await (_db.update(
      _db.episodesTable,
    )..where((t) => t.id.equals(episodeId))).write(
      EpisodesTableCompanion(
        isStarred: Value(isStarred),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  @override
  Future<List<Episode>> searchLibraryEpisodes(String query) async {
    final q = '%${query.trim().toLowerCase()}%';
    if (query.trim().isEmpty) return const [];
    final rows =
        await (_db.select(_db.episodesTable)
              ..where(
                (t) => t.title.lower().like(q) | t.description.lower().like(q),
              )
              ..orderBy([(t) => OrderingTerm.desc(t.publishedAt)])
              ..limit(40))
            .get();
    return rows.map(_mapEpisode).toList();
  }

  @override
  Future<List<Podcast>> searchLibraryPodcasts(String query) async {
    final q = '%${query.trim().toLowerCase()}%';
    if (query.trim().isEmpty) return const [];
    final joined =
        _db.select(_db.podcastsTable).join([
          innerJoin(
            _db.subscriptionsTable,
            _db.subscriptionsTable.podcastId.equalsExp(_db.podcastsTable.id),
          ),
        ])..where(
          _db.podcastsTable.title.lower().like(q) |
              _db.podcastsTable.author.lower().like(q),
        );
    final rows = await joined.get();
    return rows
        .map((r) => _mapPodcast(r.readTable(_db.podcastsTable)))
        .toList();
  }

  EpisodeChapter _mapChapter(EpisodeChaptersTableData r) => EpisodeChapter(
    episodeId: r.episodeId,
    index: r.positionIndex,
    start: Duration(milliseconds: r.startMs),
    title: r.title,
    url: r.url,
    imageUrl: r.imageUrl,
    isSkipped: r.isSkipped,
  );

  @override
  Stream<List<EpisodeChapter>> watchChapters(String episodeId) {
    return (_db.select(_db.episodeChaptersTable)
          ..where((t) => t.episodeId.equals(episodeId))
          ..orderBy([(t) => OrderingTerm.asc(t.positionIndex)]))
        .watch()
        .map((rows) => rows.map(_mapChapter).toList());
  }

  @override
  Future<List<EpisodeChapter>> getChapters(String episodeId) async {
    final rows =
        await (_db.select(_db.episodeChaptersTable)
              ..where((t) => t.episodeId.equals(episodeId))
              ..orderBy([(t) => OrderingTerm.asc(t.positionIndex)]))
            .get();
    return rows.map(_mapChapter).toList();
  }

  @override
  Future<void> saveChapters(
    String episodeId,
    List<EpisodeChapter> chapters,
  ) async {
    await _db.transaction(() async {
      await (_db.delete(
        _db.episodeChaptersTable,
      )..where((t) => t.episodeId.equals(episodeId))).go();
      for (final ch in chapters) {
        await _db
            .into(_db.episodeChaptersTable)
            .insert(
              EpisodeChaptersTableCompanion(
                episodeId: Value(episodeId),
                positionIndex: Value(ch.index),
                startMs: Value(ch.start.inMilliseconds),
                title: Value(ch.title),
                url: Value(ch.url),
                imageUrl: Value(ch.imageUrl),
                isSkipped: Value(ch.isSkipped),
              ),
            );
      }
    });
  }

  @override
  Future<void> setChapterSkipped(
    String episodeId,
    int chapterIndex, {
    required bool isSkipped,
  }) async {
    await (_db.update(_db.episodeChaptersTable)..where(
          (t) =>
              t.episodeId.equals(episodeId) &
              t.positionIndex.equals(chapterIndex),
        ))
        .write(EpisodeChaptersTableCompanion(isSkipped: Value(isSkipped)));
  }

  EpisodeBookmark _mapBookmark(EpisodeBookmarksTableData r) => EpisodeBookmark(
    id: r.id,
    episodeId: r.episodeId,
    position: Duration(milliseconds: r.positionMs),
    note: r.note,
    createdAt: r.createdAt,
  );

  @override
  Stream<List<EpisodeBookmark>> watchBookmarks(String episodeId) {
    return (_db.select(_db.episodeBookmarksTable)
          ..where((t) => t.episodeId.equals(episodeId))
          ..orderBy([(t) => OrderingTerm.asc(t.positionMs)]))
        .watch()
        .map((rows) => rows.map(_mapBookmark).toList());
  }

  @override
  Stream<List<EpisodeBookmark>> watchAllBookmarks() {
    return (_db.select(_db.episodeBookmarksTable)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch()
        .map((rows) => rows.map(_mapBookmark).toList());
  }

  @override
  Future<EpisodeBookmark> addBookmark({
    required String episodeId,
    required Duration position,
    String? note,
  }) async {
    final now = DateTime.now().toUtc();
    final trimmed = note?.trim();
    final id = await _db
        .into(_db.episodeBookmarksTable)
        .insert(
          EpisodeBookmarksTableCompanion(
            episodeId: Value(episodeId),
            positionMs: Value(position.inMilliseconds),
            note: Value(
              (trimmed != null && trimmed.isNotEmpty) ? trimmed : null,
            ),
            createdAt: Value(now),
          ),
        );
    return EpisodeBookmark(
      id: id,
      episodeId: episodeId,
      position: position,
      note: (trimmed != null && trimmed.isNotEmpty) ? trimmed : null,
      createdAt: now,
    );
  }

  @override
  Future<void> deleteBookmark(int bookmarkId) async {
    await (_db.delete(
      _db.episodeBookmarksTable,
    )..where((t) => t.id.equals(bookmarkId))).go();
  }
}

final class DriftPlaybackProgressRepository
    implements PlaybackProgressRepository {
  DriftPlaybackProgressRepository(this._db);

  final AppDatabase _db;

  PlaybackProgress _map(PlaybackProgressTableData r) => PlaybackProgress(
    episodeId: r.episodeId,
    positionMilliseconds: r.positionMs,
    durationMilliseconds: r.durationMs,
    isCompleted: r.isCompleted,
    lastPlayedAt: r.lastPlayedAt,
    updatedAt: r.updatedAt,
  );

  @override
  Stream<Map<String, PlaybackProgress>> watchAllProgress() {
    return _db
        .select(_db.playbackProgressTable)
        .watch()
        .map((rows) => {for (final r in rows) r.episodeId: _map(r)});
  }

  @override
  Stream<PlaybackProgress?> watchProgress(String episodeId) {
    return (_db.select(_db.playbackProgressTable)
          ..where((t) => t.episodeId.equals(episodeId)))
        .watchSingleOrNull()
        .map((r) => r != null ? _map(r) : null);
  }

  @override
  Future<PlaybackProgress?> getProgress(String episodeId) async {
    final row = await (_db.select(
      _db.playbackProgressTable,
    )..where((t) => t.episodeId.equals(episodeId))).getSingleOrNull();
    return row != null ? _map(row) : null;
  }

  @override
  Future<List<PlaybackProgress>> getListeningHistory({int limit = 50}) async {
    final rows =
        await (_db.select(_db.playbackProgressTable)
              ..where((t) => t.lastPlayedAt.isNotNull())
              ..orderBy([(t) => OrderingTerm.desc(t.lastPlayedAt)])
              ..limit(limit))
            .get();
    return rows.map(_map).toList();
  }

  @override
  Future<void> saveProgress(PlaybackProgress progress) async {
    await _db
        .into(_db.playbackProgressTable)
        .insertOnConflictUpdate(
          PlaybackProgressTableCompanion(
            episodeId: Value(progress.episodeId),
            positionMs: Value(progress.positionMilliseconds),
            durationMs: Value(progress.durationMilliseconds),
            isCompleted: Value(progress.isCompleted),
            lastPlayedAt: Value(progress.lastPlayedAt),
            updatedAt: Value(progress.updatedAt),
          ),
        );
  }

  @override
  Future<void> markCompleted(
    String episodeId, {
    required bool isCompleted,
  }) async {
    final now = DateTime.now().toUtc();
    final existing = await getProgress(episodeId);
    final ep = await (_db.select(
      _db.episodesTable,
    )..where((t) => t.id.equals(episodeId))).getSingleOrNull();
    final durMs = existing?.durationMilliseconds ?? ep?.durationMs;
    await saveProgress(
      PlaybackProgress(
        episodeId: episodeId,
        positionMilliseconds: isCompleted ? (durMs ?? 0) : 0,
        durationMilliseconds: durMs,
        isCompleted: isCompleted,
        lastPlayedAt: isCompleted
            ? (existing?.lastPlayedAt ?? now)
            : existing?.lastPlayedAt,
        updatedAt: now,
      ),
    );
  }

  @override
  Future<void> markAllPlayedForPodcast(
    String podcastId, {
    DateTime? olderThan,
  }) async {
    final now = DateTime.now().toUtc();
    await _db.transaction(() async {
      final query = _db.select(_db.episodesTable)
        ..where((t) => t.podcastId.equals(podcastId));
      if (olderThan != null) {
        query.where((t) => t.publishedAt.isSmallerThanValue(olderThan));
      }
      final eps = await query.get();
      for (final ep in eps) {
        await _db
            .into(_db.playbackProgressTable)
            .insertOnConflictUpdate(
              PlaybackProgressTableCompanion(
                episodeId: Value(ep.id),
                positionMs: Value(ep.durationMs ?? 0),
                durationMs: Value(ep.durationMs),
                isCompleted: const Value(true),
                updatedAt: Value(now),
              ),
            );
      }
    });
  }
}

final class DriftQueueRepository implements QueueRepository {
  DriftQueueRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<PlaybackQueueItem>> watchQueue() {
    return (_db.select(
      _db.playbackQueueTable,
    )..orderBy([(t) => OrderingTerm.asc(t.queuePosition)])).watch().map(
      (rows) => rows
          .map(
            (r) => PlaybackQueueItem(
              episodeId: r.episodeId,
              position: r.queuePosition,
              addedAt: r.addedAt,
            ),
          )
          .toList(),
    );
  }

  @override
  Future<List<PlaybackQueueItem>> getQueue() async {
    final rows = await (_db.select(
      _db.playbackQueueTable,
    )..orderBy([(t) => OrderingTerm.asc(t.queuePosition)])).get();
    return rows
        .map(
          (r) => PlaybackQueueItem(
            episodeId: r.episodeId,
            position: r.queuePosition,
            addedAt: r.addedAt,
          ),
        )
        .toList();
  }

  @override
  Future<void> setQueue(List<String> episodeIds) async {
    final now = DateTime.now().toUtc();
    await _db.transaction(() async {
      await _db.delete(_db.playbackQueueTable).go();
      for (var i = 0; i < episodeIds.length; i++) {
        await _db
            .into(_db.playbackQueueTable)
            .insert(
              PlaybackQueueTableCompanion(
                episodeId: Value(episodeIds[i]),
                queuePosition: Value(i),
                addedAt: Value(now),
              ),
            );
      }
    });
  }

  @override
  Future<void> playNext(String episodeId) async {
    final current = (await getQueue()).map((e) => e.episodeId).toList();
    current.remove(episodeId);
    current.insert(0, episodeId);
    await setQueue(current);
  }

  @override
  Future<void> playLast(String episodeId) async {
    final current = (await getQueue()).map((e) => e.episodeId).toList();
    current.remove(episodeId);
    current.add(episodeId);
    await setQueue(current);
  }

  @override
  Future<void> removeFromQueue(String episodeId) async {
    final current = (await getQueue()).map((e) => e.episodeId).toList();
    current.remove(episodeId);
    await setQueue(current);
  }

  @override
  Future<void> reorder(int oldIndex, int newIndex) async {
    final current = (await getQueue()).map((e) => e.episodeId).toList();
    if (oldIndex < 0 || oldIndex >= current.length) return;
    final item = current.removeAt(oldIndex);
    final clamped = newIndex.clamp(0, current.length);
    current.insert(clamped, item);
    await setQueue(current);
  }

  @override
  Future<void> clearQueue() async {
    await _db.delete(_db.playbackQueueTable).go();
  }
}

final class DriftDownloadRepository implements DownloadRepository {
  DriftDownloadRepository(this._db);

  final AppDatabase _db;

  DownloadRecord _map(DownloadsTableData r) => DownloadRecord(
    episodeId: r.episodeId,
    status: DownloadStatus.values.firstWhere(
      (s) => s.name == r.status,
      orElse: () => DownloadStatus.failed,
    ),
    localPath: r.localPath,
    bytesDownloaded: r.bytesDownloaded,
    totalBytes: r.totalBytes,
    errorMessage: r.errorMessage,
    updatedAt: r.updatedAt,
  );

  @override
  Stream<Map<String, DownloadRecord>> watchDownloads() {
    return _db
        .select(_db.downloadsTable)
        .watch()
        .map((rows) => {for (final r in rows) r.episodeId: _map(r)});
  }

  @override
  Future<DownloadRecord?> getDownload(String episodeId) async {
    final row = await (_db.select(
      _db.downloadsTable,
    )..where((t) => t.episodeId.equals(episodeId))).getSingleOrNull();
    return row != null ? _map(row) : null;
  }

  @override
  Future<void> upsertDownload(DownloadRecord record) async {
    await _db
        .into(_db.downloadsTable)
        .insertOnConflictUpdate(
          DownloadsTableCompanion(
            episodeId: Value(record.episodeId),
            status: Value(record.status.name),
            localPath: Value(record.localPath),
            bytesDownloaded: Value(record.bytesDownloaded),
            totalBytes: Value(record.totalBytes),
            errorMessage: Value(record.errorMessage),
            updatedAt: Value(record.updatedAt),
          ),
        );
  }

  @override
  Future<void> deleteDownload(String episodeId) async {
    await (_db.delete(
      _db.downloadsTable,
    )..where((t) => t.episodeId.equals(episodeId))).go();
  }

  @override
  Future<List<DownloadRecord>> getCompletedDownloads() async {
    final rows = await (_db.select(
      _db.downloadsTable,
    )..where((t) => t.status.equals(DownloadStatus.completed.name))).get();
    return rows.map(_map).toList();
  }
}

final class DriftPreferencesRepository implements PreferencesRepository {
  DriftPreferencesRepository(this._db);

  final AppDatabase _db;
  static const _rowId = 1;

  PlaybackPreferences _map(AppPreferencesTableData? r) {
    if (r == null) return const PlaybackPreferences();
    return PlaybackPreferences(
      playbackSpeed: r.playbackSpeed,
      skipBackwardSeconds: r.skipBackwardSec,
      skipForwardSeconds: r.skipForwardSec,
      rewindOnResume: r.rewindOnResume,
      hidePlayed: r.hidePlayed,
      wifiOnlyDownloads: r.wifiOnlyDownloads,
      autoDownload: r.autoDownload,
      deleteAfterPlayed: r.deleteAfterPlayed,
      notificationsEnabled: r.notificationsEnabled,
      themePreference: AppThemePreference.values.firstWhere(
        (t) => t.name == r.themePreference,
        orElse: () => AppThemePreference.system,
      ),
      textScale: r.textScale,
      reduceMotion: r.reduceMotion,
      librarySort: LibrarySort.values.firstWhere(
        (s) => s.name == r.librarySort,
        orElse: () => LibrarySort.recentlyUpdated,
      ),
      libraryViewMode: LibraryViewMode.values.firstWhere(
        (v) => v.name == r.libraryViewMode,
        orElse: () => LibraryViewMode.grid,
      ),
    );
  }

  @override
  Stream<PlaybackPreferences> watchPreferences() {
    return (_db.select(
      _db.appPreferencesTable,
    )..where((t) => t.id.equals(_rowId))).watchSingleOrNull().map(_map);
  }

  @override
  Future<PlaybackPreferences> getPreferences() async {
    final row = await (_db.select(
      _db.appPreferencesTable,
    )..where((t) => t.id.equals(_rowId))).getSingleOrNull();
    return _map(row);
  }

  @override
  Future<void> savePreferences(PlaybackPreferences p) async {
    await _db
        .into(_db.appPreferencesTable)
        .insertOnConflictUpdate(
          AppPreferencesTableCompanion(
            id: const Value(_rowId),
            playbackSpeed: Value(p.playbackSpeed),
            skipBackwardSec: Value(p.skipBackwardSeconds),
            skipForwardSec: Value(p.skipForwardSeconds),
            rewindOnResume: Value(p.rewindOnResume),
            hidePlayed: Value(p.hidePlayed),
            wifiOnlyDownloads: Value(p.wifiOnlyDownloads),
            autoDownload: Value(p.autoDownload),
            deleteAfterPlayed: Value(p.deleteAfterPlayed),
            notificationsEnabled: Value(p.notificationsEnabled),
            themePreference: Value(p.themePreference.name),
            textScale: Value(p.textScale),
            reduceMotion: Value(p.reduceMotion),
            librarySort: Value(p.librarySort.name),
            libraryViewMode: Value(p.libraryViewMode.name),
          ),
        );
  }
}
