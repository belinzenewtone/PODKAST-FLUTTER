import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:podcast_player/data/local/local_json_store.dart';
import 'package:podcast_player/data/radio/radio_models.dart';

final class RadioLibraryState {
  const RadioLibraryState({
    this.favorites = const [],
    this.countryCode = 'KE',
    this.ready = false,
  });

  final List<RadioStation> favorites;
  final String countryCode;
  final bool ready;

  bool isFavorite(String uuid) => favorites.any((s) => s.stationUuid == uuid);

  RadioLibraryState copyWith({
    List<RadioStation>? favorites,
    String? countryCode,
    bool? ready,
  }) {
    return RadioLibraryState(
      favorites: favorites ?? this.favorites,
      countryCode: countryCode ?? this.countryCode,
      ready: ready ?? this.ready,
    );
  }
}

class RadioLibraryNotifier extends Notifier<RadioLibraryState> {
  static const _store = LocalJsonStore('radio_library.json');

  @override
  RadioLibraryState build() {
    Future.microtask(load);
    return const RadioLibraryState();
  }

  Future<void> load() async {
    final map = await _store.readMap();
    final favs = <RadioStation>[];
    final raw = map?['favorites'];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map<String, dynamic>) {
          favs.add(RadioStation.fromJson(item));
        } else if (item is Map) {
          favs.add(RadioStation.fromJson(Map<String, dynamic>.from(item)));
        }
      }
    }
    state = RadioLibraryState(
      favorites: favs,
      countryCode: (map?['countryCode'] as String?)?.toUpperCase() ?? 'KE',
      ready: true,
    );
  }

  Future<void> setCountry(String code) async {
    final clean = code.trim().toUpperCase().isEmpty
        ? 'ALL'
        : code.trim().toUpperCase();
    state = state.copyWith(countryCode: clean);
    await _persist();
  }

  Future<bool> toggleFavorite(RadioStation station) async {
    final exists = state.isFavorite(station.stationUuid);
    final next = exists
        ? state.favorites
              .where((s) => s.stationUuid != station.stationUuid)
              .toList()
        : [...state.favorites, station];
    state = state.copyWith(favorites: next);
    await _persist();
    return !exists;
  }

  Future<void> _persist() async {
    await _store.writeMap({
      'countryCode': state.countryCode,
      'favorites': state.favorites.map((s) => s.toJson()).toList(),
    });
  }
}

final radioLibraryProvider =
    NotifierProvider<RadioLibraryNotifier, RadioLibraryState>(
      RadioLibraryNotifier.new,
    );
