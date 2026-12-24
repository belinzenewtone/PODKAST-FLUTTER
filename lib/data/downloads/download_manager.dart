import 'dart:io';

import 'package:dio/dio.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:podcast_player/domain/models/podcast_models.dart';
import 'package:podcast_player/domain/repositories/repositories.dart';

/// Manages offline episode downloads to local storage with automatic retry,
/// redirect handling, atomic temp-file writes, progress, and cancellation.
final class DownloadManager {
  DownloadManager({
    required this._downloadRepo,
    required this._episodeRepo,
    required this._progressRepo,
    Dio? dio,
  }) : _dio =
           dio ??
           Dio(
             BaseOptions(
               connectTimeout: const Duration(seconds: 25),
               receiveTimeout: const Duration(minutes: 10),
               followRedirects: true,
               maxRedirects: 10,
               headers: const {
                 'User-Agent': 'PodcastPlayer/1.0 (+open-rss)',
                 'Accept': '*/*',
               },
             ),
           );

  final DownloadRepository _downloadRepo;
  final EpisodeRepository _episodeRepo;
  final PlaybackProgressRepository _progressRepo;
  final Dio _dio;

  final Map<String, CancelToken> _activeTokens = {};

  Future<Directory> _downloadsDir() async {
    final base = await getApplicationDocumentsDirectory();
    final dir = Directory(p.join(base.path, 'podcast_player_downloads'));
    if (!dir.existsSync()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  Future<void> downloadEpisode(String episodeId) async {
    if (_activeTokens.containsKey(episodeId)) return;
    final ep = await _episodeRepo.getEpisodeById(episodeId);
    if (ep == null) return;

    final dir = await _downloadsDir();
    final ext = _guessExtension(ep.enclosureUrl, ep.enclosureMimeType);
    final filePath = p.join(dir.path, '$episodeId$ext');
    final tempPath = '$filePath.part';
    final token = CancelToken();
    _activeTokens[episodeId] = token;

    await _downloadRepo.upsertDownload(
      DownloadRecord(
        episodeId: episodeId,
        status: DownloadStatus.downloading,
        localPath: filePath,
        bytesDownloaded: 0,
        totalBytes: ep.enclosureLengthBytes,
        updatedAt: DateTime.now().toUtc(),
      ),
    );

    var lastReport = DateTime.fromMillisecondsSinceEpoch(0);
    const maxAttempts = 3;

    try {
      for (var attempt = 1; attempt <= maxAttempts; attempt++) {
        _deleteFileQuietly(tempPath);
        try {
          await _dio.download(
            ep.enclosureUrl,
            tempPath,
            cancelToken: token,
            deleteOnError: true,
            onReceiveProgress: (received, total) {
              final now = DateTime.now();
              if (now.difference(lastReport) <
                      const Duration(milliseconds: 350) &&
                  (total <= 0 || received < total)) {
                return;
              }
              lastReport = now;
              _downloadRepo.upsertDownload(
                DownloadRecord(
                  episodeId: episodeId,
                  status: DownloadStatus.downloading,
                  localPath: filePath,
                  bytesDownloaded: received,
                  totalBytes: total > 0 ? total : ep.enclosureLengthBytes,
                  updatedAt: now.toUtc(),
                ),
              );
            },
          );

          // Atomically move completed .part file to final destination.
          final partFile = File(tempPath);
          if (!partFile.existsSync()) {
            throw DioException(
              requestOptions: RequestOptions(path: ep.enclosureUrl),
              message: 'Downloaded file missing',
            );
          }
          _deleteFileQuietly(filePath);
          await partFile.rename(filePath);

          final finalFile = File(filePath);
          final finalSize = finalFile.existsSync() ? finalFile.lengthSync() : 0;
          await _downloadRepo.upsertDownload(
            DownloadRecord(
              episodeId: episodeId,
              status: DownloadStatus.completed,
              localPath: filePath,
              bytesDownloaded: finalSize,
              totalBytes: finalSize,
              updatedAt: DateTime.now().toUtc(),
            ),
          );
          return;
        } on DioException catch (e) {
          _deleteFileQuietly(tempPath);
          if (CancelToken.isCancel(e)) {
            await _downloadRepo.deleteDownload(episodeId);
            return;
          }
          if (attempt < maxAttempts) {
            await Future<void>.delayed(Duration(milliseconds: 500 * attempt));
            continue;
          }
          await _downloadRepo.upsertDownload(
            DownloadRecord(
              episodeId: episodeId,
              status: DownloadStatus.failed,
              errorMessage: 'Download failed. Check your connection and retry.',
              updatedAt: DateTime.now().toUtc(),
            ),
          );
          return;
        }
      }
    } finally {
      _activeTokens.remove(episodeId);
    }
  }

  Future<void> cancelDownload(String episodeId) async {
    final token = _activeTokens.remove(episodeId);
    token?.cancel('User cancelled');
    final rec = await _downloadRepo.getDownload(episodeId);
    if (rec?.localPath != null) {
      _deleteFileQuietly(rec!.localPath!);
      _deleteFileQuietly('${rec.localPath!}.part');
    }
    await _downloadRepo.deleteDownload(episodeId);
  }

  Future<void> removeDownload(String episodeId) async {
    await cancelDownload(episodeId);
  }

  Future<int> deletePlayedDownloads() async {
    final completed = await _downloadRepo.getCompletedDownloads();
    var removed = 0;
    for (final dl in completed) {
      final prog = await _progressRepo.getProgress(dl.episodeId);
      if (prog != null && prog.isCompleted) {
        if (dl.localPath != null) _deleteFileQuietly(dl.localPath!);
        await _downloadRepo.deleteDownload(dl.episodeId);
        removed++;
      }
    }
    return removed;
  }

  static void _deleteFileQuietly(String path) {
    try {
      final f = File(path);
      if (f.existsSync()) f.deleteSync();
    } catch (_) {}
  }

  static String _guessExtension(String url, String? mime) {
    final lowerMime = (mime ?? '').toLowerCase();
    if (lowerMime.contains('mp4') ||
        lowerMime.contains('m4a') ||
        lowerMime.contains('aac')) {
      return '.m4a';
    }
    if (lowerMime.contains('ogg') || lowerMime.contains('opus')) return '.ogg';
    final uriExt = p.extension(Uri.tryParse(url)?.path ?? '').toLowerCase();
    if (const {
      '.mp3',
      '.m4a',
      '.aac',
      '.ogg',
      '.opus',
      '.wav',
    }.contains(uriExt)) {
      return uriExt;
    }
    return '.mp3';
  }
}
