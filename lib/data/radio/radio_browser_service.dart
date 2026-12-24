import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:podcast_player/core/errors/app_failure.dart';
import 'package:podcast_player/data/radio/radio_models.dart';

/// Public Radio Browser directory used by the KMP PODKAST app.
final class RadioBrowserService {
  RadioBrowserService({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 12),
              receiveTimeout: const Duration(seconds: 15),
              headers: const {
                'User-Agent': 'PODKAST/1.1 (https://podkast.belinze.site)',
                'Accept': 'application/json',
              },
            ),
          );

  final Dio _dio;
  int _preferredMirrorIndex = 0;
  List<RadioCountry>? _cachedCountries;

  static const _mirrors = [
    'https://de1.api.radio-browser.info',
    'https://nl1.api.radio-browser.info',
    'https://at1.api.radio-browser.info',
  ];

  Future<List<dynamic>> _getJsonArray(
    String path, {
    Map<String, String> params = const {},
  }) async {
    Object? lastError;
    for (var offset = 0; offset < _mirrors.length; offset++) {
      final idx = (_preferredMirrorIndex + offset) % _mirrors.length;
      try {
        final response = await _dio.get<String>(
          '${_mirrors[idx]}$path',
          queryParameters: params,
          options: Options(responseType: ResponseType.plain),
        );
        final body = response.data;
        if (response.statusCode == 200 && body != null && body.isNotEmpty) {
          _preferredMirrorIndex = idx;
          final decoded = jsonDecode(body);
          if (decoded is List) return decoded;
        }
      } catch (e) {
        lastError = e;
      }
    }
    throw NetworkFailure(
      'Could not load radio stations. Check your connection.',
      cause: lastError,
    );
  }

  Future<List<RadioCountry>> fetchCountries() async {
    final cached = _cachedCountries;
    if (cached != null) return cached;
    final arr = await _getJsonArray(
      '/json/countries',
      params: const {
        'hidebroken': 'true',
        'order': 'stationcount',
        'reverse': 'true',
      },
    );
    final parsed = <RadioCountry>[];
    final seen = <String>{};
    for (final raw in arr) {
      if (raw is! Map) continue;
      final code = (raw['iso_3166_1'] as String?)?.trim().toUpperCase() ?? '';
      final name = (raw['name'] as String?)?.trim() ?? '';
      final count = (raw['stationcount'] as num?)?.toInt() ?? 0;
      if (code.length != 2 || name.isEmpty || count <= 0 || !seen.add(code)) {
        continue;
      }
      parsed.add(RadioCountry(code: code, name: name, stationCount: count));
    }
    parsed.sort((a, b) => b.stationCount.compareTo(a.stationCount));
    _cachedCountries = parsed;
    return parsed;
  }

  Future<List<RadioStation>> fetchStationsByCountry(
    String countryCode, {
    int limit = 60,
  }) async {
    final code = countryCode.trim().toUpperCase();
    final path = code.isEmpty || code == 'ALL'
        ? '/json/stations/topclick/$limit'
        : '/json/stations/bycountrycodeexact/$code';
    return _parseStations(
      await _getJsonArray(
        path,
        params: {
          'hidebroken': 'true',
          'order': 'clickcount',
          'reverse': 'true',
          'limit': '$limit',
        },
      ),
    );
  }

  Future<List<RadioStation>> searchStations(
    String query, {
    String? countryCode,
    int limit = 50,
  }) async {
    final q = query.trim();
    if (q.isEmpty) {
      return fetchStationsByCountry(countryCode ?? 'ALL', limit: limit);
    }
    final cc = countryCode?.trim().toUpperCase() ?? '';
    return _parseStations(
      await _getJsonArray(
        '/json/stations/search',
        params: {
          'name': q,
          'hidebroken': 'true',
          'order': 'clickcount',
          'reverse': 'true',
          'limit': '$limit',
          if (cc.length == 2 && cc != 'ALL') 'countrycode': cc,
        },
      ),
    );
  }

  List<RadioStation> _parseStations(List<dynamic> arr) {
    final seenUrls = <String>{};
    final out = <RadioStation>[];
    for (final raw in arr) {
      if (raw is! Map) continue;
      final uuid = (raw['stationuuid'] as String?)?.trim() ?? '';
      final name = (raw['name'] as String?)?.trim() ?? '';
      final resolved = (raw['url_resolved'] as String?)?.trim() ?? '';
      final url = resolved.isNotEmpty
          ? resolved
          : ((raw['url'] as String?)?.trim() ?? '');
      final lastOk = (raw['lastcheckok'] as num?)?.toInt() ?? 1;
      if (uuid.isEmpty || name.isEmpty || url.isEmpty || lastOk == 0) continue;
      final lower = url.toLowerCase();
      if (!lower.startsWith('http://') && !lower.startsWith('https://')) {
        continue;
      }
      if (!seenUrls.add(lower)) continue;
      final favicon = (raw['favicon'] as String?)?.trim();
      final cc = (raw['countrycode'] as String?)?.trim().toUpperCase() ?? '';
      final country = (raw['country'] as String?)?.trim() ?? '';
      out.add(
        RadioStation(
          stationUuid: uuid,
          name: name,
          streamUrl: url,
          faviconUrl:
              favicon != null &&
                  (favicon.startsWith('http://') ||
                      favicon.startsWith('https://'))
              ? favicon
              : null,
          countryCode: cc,
          countryName: country.isEmpty ? cc : country,
          city: (raw['state'] as String?)?.trim() ?? '',
          codec: (raw['codec'] as String?)?.trim() ?? '',
          bitrate: (raw['bitrate'] as num?)?.toInt() ?? 0,
        ),
      );
    }
    return out;
  }
}
