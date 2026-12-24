import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:podcast_player/data/local/local_json_store.dart';

const kDiscoverTopics = [
  'Technology',
  'History',
  'Science',
  'Business',
  'Design',
  'News',
  'Comedy',
  'True Crime',
  'Health',
  'Finance',
  'Sports',
  'Philosophy',
  'Music',
  'Culture',
  'Fiction',
  'Education',
];

final class InterestsState {
  const InterestsState({
    this.topics = const [],
    this.onboardingDone = false,
    this.ready = false,
  });

  final List<String> topics;
  final bool onboardingDone;
  final bool ready;

  InterestsState copyWith({
    List<String>? topics,
    bool? onboardingDone,
    bool? ready,
  }) {
    return InterestsState(
      topics: topics ?? this.topics,
      onboardingDone: onboardingDone ?? this.onboardingDone,
      ready: ready ?? this.ready,
    );
  }
}

class InterestsNotifier extends Notifier<InterestsState> {
  static const _store = LocalJsonStore('interests.json');

  @override
  InterestsState build() {
    Future.microtask(load);
    return const InterestsState();
  }

  Future<void> load() async {
    final map = await _store.readMap();
    final topics = <String>[];
    final raw = map?['topics'];
    if (raw is List) {
      for (final item in raw) {
        if (item is String && kDiscoverTopics.contains(item)) topics.add(item);
      }
    }
    state = InterestsState(
      topics: topics,
      onboardingDone: map?['onboardingDone'] == true,
      ready: true,
    );
  }

  Future<void> skip() async {
    state = state.copyWith(onboardingDone: true, ready: true);
    await _persist();
  }

  Future<void> save(List<String> topics) async {
    state = InterestsState(
      topics: topics.where(kDiscoverTopics.contains).toList(),
      onboardingDone: true,
      ready: true,
    );
    await _persist();
  }

  Future<void> _persist() async {
    await _store.writeMap({
      'topics': state.topics,
      'onboardingDone': state.onboardingDone,
    });
  }
}

final interestsProvider = NotifierProvider<InterestsNotifier, InterestsState>(
  InterestsNotifier.new,
);
