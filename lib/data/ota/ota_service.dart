import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:podcast_player/app/providers.dart';

const kFlutterAppVersion = '1.1.1';

enum OtaPhase { idle, checking, upToDate, available, error }

final class OtaState {
  const OtaState({
    this.phase = OtaPhase.idle,
    this.latestVersion,
    this.notes,
    this.releaseUrl,
    this.message,
    this.isPrerelease = false,
  });

  final OtaPhase phase;
  final String? latestVersion;
  final String? notes;
  final String? releaseUrl;
  final String? message;
  final bool isPrerelease;
}

class OtaNotifier extends Notifier<OtaState> {
  Dio get _dio => ref.read(dioProvider);

  @override
  OtaState build() => const OtaState();

  Future<void> check({bool includePrereleases = false}) async {
    state = const OtaState(phase: OtaPhase.checking);
    try {
      Map<String, dynamic>? data;
      if (includePrereleases) {
        final response = await _dio.get<List<dynamic>>(
          'https://api.github.com/repos/belinzenewtone/PODKAST-RELEASES/releases?per_page=10',
        );
        final list = response.data ?? const [];
        for (final item in list) {
          if (item is Map && item['draft'] != true) {
            data = Map<String, dynamic>.from(item);
            break;
          }
        }
      } else {
        final response = await _dio.get<Map<String, dynamic>>(
          'https://api.github.com/repos/belinzenewtone/PODKAST-RELEASES/releases/latest',
        );
        if (response.statusCode == 404) {
          state = const OtaState(phase: OtaPhase.upToDate);
          return;
        }
        data = response.data;
      }

      if (data == null) {
        state = const OtaState(phase: OtaPhase.upToDate);
        return;
      }

      final tag = (data['tag_name'] as String? ?? '').replaceFirst(
        RegExp(r'^[vV]'),
        '',
      );
      final notes = data['body'] as String? ?? '';
      final releaseUrl = data['html_url'] as String?;
      final isPre = data['prerelease'] == true;
      if (tag.isEmpty || !_isNewer(tag, kFlutterAppVersion)) {
        state = OtaState(
          phase: OtaPhase.upToDate,
          latestVersion: tag,
          releaseUrl: releaseUrl,
          isPrerelease: isPre,
        );
        return;
      }
      state = OtaState(
        phase: OtaPhase.available,
        latestVersion: tag,
        notes: notes,
        releaseUrl: releaseUrl,
        isPrerelease: isPre,
      );
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        state = const OtaState(phase: OtaPhase.upToDate);
        return;
      }
      state = const OtaState(
        phase: OtaPhase.error,
        message: 'Could not check for updates.',
      );
    }
  }

  bool _isNewer(String remote, String local) {
    List<int> parts(String v) => v
        .split('-')[0]
        .split('.')
        .map((p) => int.tryParse(p.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0)
        .toList();
    final a = parts(remote);
    final b = parts(local);
    for (var i = 0; i < 3; i++) {
      final av = i < a.length ? a[i] : 0;
      final bv = i < b.length ? b[i] : 0;
      if (av != bv) return av > bv;
    }
    return false;
  }
}

final otaProvider = NotifierProvider<OtaNotifier, OtaState>(OtaNotifier.new);
