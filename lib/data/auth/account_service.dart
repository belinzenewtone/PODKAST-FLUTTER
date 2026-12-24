import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:podcast_player/app/providers.dart';
import 'package:podcast_player/core/errors/app_failure.dart';
import 'package:podcast_player/data/local/local_json_store.dart';
import 'package:podcast_player/data/services/feed_sync_service.dart';
import 'package:podcast_player/domain/models/podcast_models.dart';
import 'package:podcast_player/domain/repositories/repositories.dart';

const kPodkastApiBaseUrl = 'https://podkast.belinze.site';

final class AccountSession {
  const AccountSession({
    required this.userId,
    required this.email,
    required this.displayName,
    required this.accessToken,
    required this.refreshToken,
    required this.expiresAtMillis,
    this.lastSyncMillis = 0,
    this.releaseChannel = 'stable',
  });

  final int userId;
  final String email;
  final String displayName;
  final String accessToken;
  final String refreshToken;
  final int expiresAtMillis;
  final int lastSyncMillis;
  final String releaseChannel;

  bool get isBetaChannel => releaseChannel.toLowerCase() == 'beta';

  AccountSession copyWith({
    int? lastSyncMillis,
    String? displayName,
    String? accessToken,
    String? refreshToken,
    int? expiresAtMillis,
    String? releaseChannel,
  }) {
    return AccountSession(
      userId: userId,
      email: email,
      displayName: displayName ?? this.displayName,
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
      expiresAtMillis: expiresAtMillis ?? this.expiresAtMillis,
      lastSyncMillis: lastSyncMillis ?? this.lastSyncMillis,
      releaseChannel: releaseChannel ?? this.releaseChannel,
    );
  }

  Map<String, dynamic> toJson() => {
    'userId': userId,
    'email': email,
    'displayName': displayName,
    'accessToken': accessToken,
    'refreshToken': refreshToken,
    'expiresAtMillis': expiresAtMillis,
    'lastSyncMillis': lastSyncMillis,
    'releaseChannel': releaseChannel,
  };

  factory AccountSession.fromJson(Map<String, dynamic> json) => AccountSession(
    userId: (json['userId'] as num?)?.toInt() ?? 0,
    email: json['email'] as String? ?? '',
    displayName: json['displayName'] as String? ?? '',
    accessToken: json['accessToken'] as String? ?? '',
    refreshToken: json['refreshToken'] as String? ?? '',
    expiresAtMillis: (json['expiresAtMillis'] as num?)?.toInt() ?? 0,
    lastSyncMillis: (json['lastSyncMillis'] as num?)?.toInt() ?? 0,
    releaseChannel: (json['releaseChannel'] as String?) ?? 'stable',
  );
}

enum AccountSyncStatus { idle, syncing, synced, error }

final class AccountState {
  const AccountState({
    this.session,
    this.syncStatus = AccountSyncStatus.idle,
    this.message,
    this.ready = false,
  });

  final AccountSession? session;
  final AccountSyncStatus syncStatus;
  final String? message;
  final bool ready;

  AccountState copyWith({
    AccountSession? session,
    bool clearSession = false,
    AccountSyncStatus? syncStatus,
    String? message,
    bool? ready,
  }) {
    return AccountState(
      session: clearSession ? null : (session ?? this.session),
      syncStatus: syncStatus ?? this.syncStatus,
      message: message,
      ready: ready ?? this.ready,
    );
  }
}

class AccountNotifier extends Notifier<AccountState> {
  static const _store = LocalJsonStore('account_session.json');
  Dio get _dio => ref.read(dioProvider);

  @override
  AccountState build() {
    Future.microtask(load);
    return const AccountState();
  }

  Future<void> load() async {
    final map = await _store.readMap();
    if (map == null || (map['accessToken'] as String?)?.isEmpty != false) {
      state = const AccountState(ready: true);
      return;
    }
    state = AccountState(session: AccountSession.fromJson(map), ready: true);
  }

  Future<String?> register({
    required String email,
    required String password,
    required String displayName,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '$kPodkastApiBaseUrl/v1/auth/register',
        data: {
          'email': email,
          'password': password,
          'displayName': displayName,
          'deviceName': 'Podcasts Flutter',
        },
      );
      return _asMap(response.data)?['email'] as String? ?? email;
    } on DioException catch (e) {
      throw NetworkFailure(_apiMessage(e), cause: e);
    }
  }

  Future<void> verifyEmail({
    required String email,
    required String code,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '$kPodkastApiBaseUrl/v1/auth/verify-email',
        data: {'email': email, 'code': code, 'deviceName': 'Podcasts Flutter'},
      );
      await _saveAuth(response.data);
    } on DioException catch (e) {
      throw NetworkFailure(_apiMessage(e), cause: e);
    }
  }

  Future<void> resendVerification(String email) async {
    try {
      await _dio.post<Map<String, dynamic>>(
        '$kPodkastApiBaseUrl/v1/auth/resend-verification',
        data: {'email': email},
      );
    } on DioException catch (e) {
      throw NetworkFailure(_apiMessage(e), cause: e);
    }
  }

  Future<void> login({required String email, required String password}) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '$kPodkastApiBaseUrl/v1/auth/login',
        data: {
          'email': email,
          'password': password,
          'deviceName': 'Podcasts Flutter',
        },
      );
      await _saveAuth(response.data);
    } on DioException catch (e) {
      final data = _asMap(e.response?.data);
      if (e.response?.statusCode == 403 && data?['verificationRequired'] == true) {
        throw VerificationRequiredFailure(
          data?['email'] as String? ?? email,
          _apiMessage(e),
        );
      }
      throw NetworkFailure(_apiMessage(e), cause: e);
    }
  }

  Future<void> requestPasswordReset(String email) async {
    try {
      await _dio.post<Map<String, dynamic>>(
        '$kPodkastApiBaseUrl/v1/auth/password-reset/request',
        data: {'email': email},
      );
    } on DioException catch (e) {
      throw NetworkFailure(_apiMessage(e), cause: e);
    }
  }

  Future<void> verifyPasswordReset({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    try {
      await _dio.post<Map<String, dynamic>>(
        '$kPodkastApiBaseUrl/v1/auth/password-reset/verify',
        data: {'email': email, 'code': code, 'newPassword': newPassword},
      );
    } on DioException catch (e) {
      throw NetworkFailure(_apiMessage(e), cause: e);
    }
  }

  Future<void> updateDisplayName(String displayName) async {
    final session = await ensureFreshSession();
    try {
      final response = await _dio.patch<Map<String, dynamic>>(
        '$kPodkastApiBaseUrl/v1/account/profile',
        data: {'displayName': displayName},
        options: Options(
          headers: {'Authorization': 'Bearer ${session.accessToken}'},
        ),
      );
      final name =
          _asMap(response.data)?['displayName'] as String? ?? displayName;
      final next = session.copyWith(displayName: name);
      await _store.writeMap(next.toJson());
      state = state.copyWith(session: next, ready: true);
    } on DioException catch (e) {
      throw NetworkFailure(_apiMessage(e), cause: e);
    }
  }

  Future<void> logout() async {
    final session = state.session;
    if (session != null) {
      try {
        await _dio.post<void>(
          '$kPodkastApiBaseUrl/v1/auth/logout',
          data: {'refreshToken': session.refreshToken},
        );
      } catch (_) {}
    }
    await _store.writeMap({});
    state = const AccountState(ready: true);
  }

  Future<AccountSession> ensureFreshSession() async {
    final session = state.session;
    if (session == null) {
      throw const NetworkFailure('Sign in to sync.');
    }
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    if (session.expiresAtMillis > now + 60 * 1000) return session;
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '$kPodkastApiBaseUrl/v1/auth/refresh',
        data: {
          'refreshToken': session.refreshToken,
          'deviceName': 'Podcasts Flutter',
        },
      );
      await _saveAuth(response.data, keepLastSync: session.lastSyncMillis);
      return state.session!;
    } on DioException catch (e) {
      throw NetworkFailure(_apiMessage(e), cause: e);
    }
  }

  Future<void> syncLibrary({
    required PodcastRepository podcasts,
    required EpisodeRepository episodes,
    required PlaybackProgressRepository progress,
    required QueueRepository queue,
    FeedSyncService? feeds,
  }) async {
    if (state.session == null) return;
    state = state.copyWith(syncStatus: AccountSyncStatus.syncing);
    try {
      var session = await ensureFreshSession();
      final now = DateTime.now().toUtc().millisecondsSinceEpoch;
      final subscribed = await podcasts.getSubscribedPodcasts();
      final podcastById = {for (final p in subscribed) p.id: p};
      final episodesById = <String, (String, Episode)>{};
      final episodeByFeedGuid = <String, Episode>{};

      Future<void> indexPodcast(Podcast pod) async {
        final list = await episodes.watchEpisodesForPodcast(pod.id).first;
        for (final ep in list) {
          episodesById[ep.id] = (pod.feedUrl, ep);
          episodeByFeedGuid['${pod.feedUrl}|${_syncKey(ep)}'] = ep;
        }
      }

      for (final pod in subscribed) {
        await indexPodcast(pod);
      }

      final allProgress = await progress.watchAllProgress().first;
      final starredIds = (await episodes.watchStarredEpisodes().first)
          .map((e) => e.id)
          .toSet();
      final relevantIds = {...allProgress.keys, ...starredIds};

      final progressDtos = <Map<String, dynamic>>[];
      for (final epId in relevantIds) {
        var pair = episodesById[epId];
        if (pair == null) {
          final ep = await episodes.getEpisodeById(epId);
          if (ep == null) continue;
          final pod =
              podcastById[ep.podcastId] ??
              await podcasts.getPodcastById(ep.podcastId);
          if (pod == null) continue;
          pair = (pod.feedUrl, ep);
        }
        final (feedUrl, ep) = pair;
        final prog = allProgress[epId];
        progressDtos.add({
          'feedUrl': feedUrl,
          'episodeGuid': _syncKey(ep),
          'positionMillis': prog?.positionMilliseconds ?? 0,
          'durationMillis':
              prog?.durationMilliseconds ??
              ep.duration?.inMilliseconds ??
              0,
          'isCompleted': prog?.isCompleted == true,
          'isStarred': ep.isStarred || starredIds.contains(epId),
          'updatedAtMillis':
              prog?.updatedAt.toUtc().millisecondsSinceEpoch ?? now,
        });
      }

      final localBookmarks = await episodes.watchAllBookmarks().first;
      final bookmarkDtos = <Map<String, dynamic>>[];
      for (final bm in localBookmarks) {
        var pair = episodesById[bm.episodeId];
        if (pair == null) {
          final ep = await episodes.getEpisodeById(bm.episodeId);
          if (ep == null) continue;
          final pod = await podcasts.getPodcastById(ep.podcastId);
          if (pod == null) continue;
          pair = (pod.feedUrl, ep);
        }
        final (feedUrl, ep) = pair;
        final epKey = _syncKey(ep);
        bookmarkDtos.add({
          'uid':
              '${feedUrl.hashCode}_${epKey.hashCode}_${bm.position.inMilliseconds}',
          'feedUrl': feedUrl,
          'episodeGuid': epKey,
          'positionMillis': bm.position.inMilliseconds,
          'note': bm.note ?? '',
          'isDeleted': false,
          'createdAtMillis': bm.createdAt.toUtc().millisecondsSinceEpoch,
          'updatedAtMillis': bm.createdAt.toUtc().millisecondsSinceEpoch,
        });
      }

      final localQueue = await queue.getQueue();
      final queueDtos = <Map<String, dynamic>>[];
      for (final item in localQueue) {
        var pair = episodesById[item.episodeId];
        if (pair == null) {
          final ep = await episodes.getEpisodeById(item.episodeId);
          if (ep == null) continue;
          final pod = await podcasts.getPodcastById(ep.podcastId);
          if (pod == null) continue;
          pair = (pod.feedUrl, ep);
        }
        queueDtos.add({
          'feedUrl': pair.$1,
          'episodeGuid': _syncKey(pair.$2),
        });
      }

      final response = await _dio.post<Map<String, dynamic>>(
        '$kPodkastApiBaseUrl/v1/sync',
        data: {
          'sinceMillis': session.lastSyncMillis,
          'subscriptions': [
            for (final show in subscribed)
              {
                'feedUrl': show.feedUrl,
                'title': show.title,
                'author': show.author,
                'artworkUrl': show.artworkUrl,
                'isDeleted': false,
                'customSpeed': show.customSpeed,
                'skipIntroSeconds': show.skipIntroSeconds,
                'skipOutroSeconds': show.skipOutroSeconds,
                'updatedAtMillis': show.updatedAt.toUtc().millisecondsSinceEpoch,
              },
          ],
          'progress': progressDtos,
          'bookmarks': bookmarkDtos,
          'queue': queueDtos.isNotEmpty ? queueDtos : null,
        },
        options: Options(
          headers: {'Authorization': 'Bearer ${session.accessToken}'},
        ),
      );

      final payload = _asMap(response.data) ?? const <String, dynamic>{};

      final remoteSubs = payload['subscriptions'];
      if (remoteSubs is List) {
        for (final item in remoteSubs) {
          final map = _asMap(item);
          if (map == null) continue;
          final feedUrl = (map['feedUrl'] as String?)?.trim();
          if (feedUrl == null || feedUrl.isEmpty) continue;
          final existing = await podcasts.getPodcastByFeedUrl(feedUrl);
          if (map['isDeleted'] == true) {
            if (existing != null) {
              await podcasts.setSubscribed(existing.id, subscribed: false);
            }
            continue;
          }
          Podcast? pod = existing;
          if (pod == null && feeds != null) {
            try {
              pod = await feeds.addPodcastByUrl(feedUrl);
            } catch (_) {}
          } else if (pod != null) {
            final sub = await podcasts.getSubscription(pod.id);
            if (sub == null || sub.isArchived) {
              await podcasts.setSubscribed(pod.id, subscribed: true);
            }
          }
          if (pod != null) {
            await podcasts.updateShowSettings(
              pod.id,
              customSpeed: (map['customSpeed'] as num?)?.toDouble(),
              clearCustomSpeed: map['customSpeed'] == null,
              skipIntroSeconds: (map['skipIntroSeconds'] as num?)?.toInt() ?? 0,
              skipOutroSeconds: (map['skipOutroSeconds'] as num?)?.toInt() ?? 0,
            );
            await indexPodcast(pod);
          }
        }
      }

      final remoteProgress = payload['progress'];
      if (remoteProgress is List) {
        for (final item in remoteProgress) {
          final map = _asMap(item);
          if (map == null) continue;
          final feedUrl = map['feedUrl'] as String? ?? '';
          final guid = map['episodeGuid'] as String? ?? '';
          final ep = episodeByFeedGuid['$feedUrl|$guid'];
          if (ep == null) continue;
          final local = await progress.getProgress(ep.id);
          final remoteUpdated = (map['updatedAtMillis'] as num?)?.toInt() ?? 0;
          if (local == null ||
              remoteUpdated >= local.updatedAt.toUtc().millisecondsSinceEpoch) {
            final durationMs =
                (map['durationMillis'] as num?)?.toInt() ??
                ep.duration?.inMilliseconds ??
                0;
            await progress.saveProgress(
              PlaybackProgress(
                episodeId: ep.id,
                positionMilliseconds:
                    (map['positionMillis'] as num?)?.toInt() ?? 0,
                durationMilliseconds: durationMs,
                isCompleted: map['isCompleted'] == true,
                lastPlayedAt: DateTime.fromMillisecondsSinceEpoch(
                  remoteUpdated,
                  isUtc: true,
                ),
                updatedAt: DateTime.fromMillisecondsSinceEpoch(
                  remoteUpdated,
                  isUtc: true,
                ),
              ),
            );
          }
          final starred = map['isStarred'] == true;
          if (ep.isStarred != starred) {
            await episodes.setEpisodeStarred(ep.id, isStarred: starred);
          }
        }
      }

      final remoteBookmarks = payload['bookmarks'];
      if (remoteBookmarks is List) {
        for (final item in remoteBookmarks) {
          final map = _asMap(item);
          if (map == null || map['isDeleted'] == true) continue;
          final feedUrl = map['feedUrl'] as String? ?? '';
          final guid = map['episodeGuid'] as String? ?? '';
          final ep = episodeByFeedGuid['$feedUrl|$guid'];
          if (ep == null) continue;
          final existing = await episodes.watchBookmarks(ep.id).first;
          final position = (map['positionMillis'] as num?)?.toInt() ?? 0;
          if (existing.every((b) => b.position.inMilliseconds != position)) {
            final note = (map['note'] as String?)?.trim();
            await episodes.addBookmark(
              episodeId: ep.id,
              position: Duration(milliseconds: position),
              note: (note == null || note.isEmpty) ? null : note,
            );
          }
        }
      }

      final remoteQueue = payload['queue'];
      if (localQueue.isEmpty && remoteQueue is List && remoteQueue.isNotEmpty) {
        final resolved = <String>[];
        for (final item in remoteQueue) {
          final map = _asMap(item);
          if (map == null) continue;
          final feedUrl = map['feedUrl'] as String? ?? '';
          final guid = map['episodeGuid'] as String? ?? '';
          final ep = episodeByFeedGuid['$feedUrl|$guid'];
          if (ep != null) resolved.add(ep.id);
        }
        if (resolved.isNotEmpty) {
          await queue.setQueue(resolved);
        }
      }

      final syncedAt =
          (payload['serverTimeMillis'] as num?)?.toInt() ?? now;
      session = (state.session ?? session).copyWith(lastSyncMillis: syncedAt);
      await _store.writeMap(session.toJson());
      state = AccountState(
        session: session,
        syncStatus: AccountSyncStatus.synced,
        ready: true,
      );
    } on DioException catch (e) {
      state = state.copyWith(
        syncStatus: AccountSyncStatus.error,
        message: _apiMessage(e),
      );
    } on AppFailure catch (e) {
      state = state.copyWith(
        syncStatus: AccountSyncStatus.error,
        message: e.message,
      );
    } catch (_) {
      state = state.copyWith(
        syncStatus: AccountSyncStatus.error,
        message: 'Sync paused',
      );
    }
  }

  Future<void> _saveAuth(
    Map<String, dynamic>? data, {
    int? keepLastSync,
  }) async {
    if (data == null) {
      throw const NetworkFailure('Sign-in did not return a session.');
    }
    final user = data['user'];
    if (user is! Map) {
      throw const NetworkFailure('Sign-in did not return a session.');
    }
    final session = AccountSession(
      userId: (user['id'] as num?)?.toInt() ?? 0,
      email: user['email'] as String? ?? '',
      displayName: user['displayName'] as String? ?? '',
      accessToken: data['accessToken'] as String? ?? '',
      refreshToken: data['refreshToken'] as String? ?? '',
      expiresAtMillis: (data['expiresAtMillis'] as num?)?.toInt() ?? 0,
      lastSyncMillis: keepLastSync ?? 0,
      releaseChannel: (user['releaseChannel'] as String?) ?? 'stable',
    );
    await _store.writeMap(session.toJson());
    state = AccountState(session: session, ready: true);
  }

  String _syncKey(Episode ep) {
    final guid = ep.guid?.trim();
    if (guid != null && guid.isNotEmpty) return guid;
    return ep.enclosureUrl;
  }

  Map<String, dynamic>? _asMap(dynamic value) {
    if (value is Map<String, dynamic>) return value;
    if (value is Map) return Map<String, dynamic>.from(value);
    return null;
  }

  String _apiMessage(DioException e) {
    final data = _asMap(e.response?.data);
    if (data?['error'] is String) return data!['error'] as String;
    if (data?['message'] is String) return data!['message'] as String;
    if (e.type == DioExceptionType.connectionError) {
      return 'Could not reach the sync server.';
    }
    return 'Request failed. Try again.';
  }
}

final accountProvider = NotifierProvider<AccountNotifier, AccountState>(
  AccountNotifier.new,
);
