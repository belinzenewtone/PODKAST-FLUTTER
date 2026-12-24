import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:podcast_player/data/local/local_json_store.dart';

/// Local Discover search history, matching the KMP recent-search list.
class SearchHistoryNotifier extends Notifier<List<String>> {
  static const _store = LocalJsonStore('discover_search_history.json');
  static const maxHistory = 12;

  @override
  List<String> build() {
    Future.microtask(load);
    return const [];
  }

  Future<void> load() async {
    final map = await _store.readMap();
    final raw = map?['queries'];
    final queries = <String>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is String && item.trim().length >= 2) {
          queries.add(item.trim());
        }
      }
    }
    state = queries.take(maxHistory).toList();
  }

  Future<void> add(String rawQuery) async {
    final cleaned = rawQuery.trim();
    if (cleaned.length < 2) return;
    final next = <String>[
      cleaned,
      ...state.where((q) => q.toLowerCase() != cleaned.toLowerCase()),
    ].take(maxHistory).toList();
    state = next;
    await _store.writeMap({'queries': next});
  }

  Future<void> remove(String query) async {
    final next = state.where((q) => q != query).toList();
    state = next;
    await _store.writeMap({'queries': next});
  }

  Future<void> clear() async {
    state = const [];
    await _store.writeMap({'queries': <String>[]});
  }
}

final searchHistoryProvider =
    NotifierProvider<SearchHistoryNotifier, List<String>>(
      SearchHistoryNotifier.new,
    );
