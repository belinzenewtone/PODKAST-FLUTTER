import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/app.dart';
import 'package:podcast_player/app/providers.dart';
import 'package:podcast_player/database/app_database.dart';
import 'package:podcast_player/domain/models/podcast_models.dart';

import 'support/fake_audio_engine.dart';

Widget _buildTestApp({
  required AppDatabase db,
  required FakeAudioEngine engine,
  List<Podcast> podcasts = const [],
  List<Episode> recentEpisodes = const [],
}) {
  return ProviderScope(
    overrides: [
      appDatabaseProvider.overrideWithValue(db),
      audioEngineProvider.overrideWithValue(engine),
      subscribedPodcastsProvider.overrideWith((_) => Stream.value(podcasts)),
      recentEpisodesProvider.overrideWith((_) => Stream.value(recentEpisodes)),
      allProgressProvider.overrideWith((_) => Stream.value(const {})),
      queueItemsProvider.overrideWith((_) => Stream.value(const [])),
      downloadsMapProvider.overrideWith((_) => Stream.value(const {})),
      preferencesProvider.overrideWith(
        (_) => Stream.value(const PlaybackPreferences()),
      ),
      skipInterestsOnboardingProvider.overrideWithValue(true),
    ],
    child: const PodcastApp(),
  );
}

void main() {
  testWidgets(
    'Mobile layout shows onboarding when empty and navigates primary tabs',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final db = AppDatabase(NativeDatabase.memory());
      final fakeEngine = FakeAudioEngine();

      await tester.pumpWidget(_buildTestApp(db: db, engine: fakeEngine));
      await tester.pumpAndSettle();

      expect(find.text('Listen'), findsOneWidget);
      expect(find.text('Start your library'), findsOneWidget);

      await tester.tap(find.text('Library'));
      await tester.pumpAndSettle();
      expect(find.text('Your library is empty'), findsOneWidget);

      await tester.tap(find.text('Queue'));
      await tester.pumpAndSettle();
      expect(find.text('Nothing queued'), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      await fakeEngine.dispose();
      await db.close();
    },
  );

  testWidgets(
    'Desktop layout renders sidebar, persistent player bar, and populated library',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final db = AppDatabase(NativeDatabase.memory());
      final fakeEngine = FakeAudioEngine();
      final now = DateTime.utc(2026, 12, 16);
      final show = Podcast(
        id: 'p1',
        feedUrl: 'https://signalpath.example/feed.xml',
        title: 'Signal Path',
        description: 'Infrastructure podcast',
        author: 'Marta Okonkwo',
        createdAt: now,
        updatedAt: now,
      );
      final episode = Episode(
        id: 'e1',
        podcastId: 'p1',
        stableIdentity: 'guid:1',
        title: 'The last mile is the whole mile',
        enclosureUrl: 'https://signalpath.example/ep1.mp3',
        publishedAt: now,
        duration: const Duration(minutes: 45),
        firstSeenAt: now,
        updatedAt: now,
      );

      await tester.pumpWidget(
        _buildTestApp(
          db: db,
          engine: fakeEngine,
          podcasts: [show],
          recentEpisodes: [episode],
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Signal Path'), findsWidgets);
      expect(find.text('The last mile is the whole mile'), findsOneWidget);

      await tester.tap(find.text('Settings'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('KEYBOARD SHORTCUTS'),
        300,
        scrollable: find.byType(Scrollable).last,
      );
      expect(find.text('KEYBOARD SHORTCUTS'), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      await fakeEngine.dispose();
      await db.close();
    },
  );
}
