import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/shell/app_shell.dart';
import 'package:podcast_player/features/account/auth_screen.dart';
import 'package:podcast_player/features/discover/discover_screen.dart';
import 'package:podcast_player/features/downloads/downloads_screen.dart';
import 'package:podcast_player/features/radio/radio_screen.dart';
import 'package:podcast_player/features/episodes/episode_detail_screen.dart';
import 'package:podcast_player/features/history/history_screen.dart';
import 'package:podcast_player/features/home/home_screen.dart';
import 'package:podcast_player/features/library/library_screen.dart';
import 'package:podcast_player/features/player/now_playing_screen.dart';
import 'package:podcast_player/features/podcast_details/podcast_detail_screen.dart';
import 'package:podcast_player/features/queue/queue_screen.dart';
import 'package:podcast_player/features/settings/settings_screen.dart';

Route<void> buildNowPlayingRoute() {
  return PageRouteBuilder<void>(
    opaque: false,
    barrierColor: Colors.transparent,
    fullscreenDialog: true,
    transitionDuration: Duration.zero,
    reverseTransitionDuration: Duration.zero,
    pageBuilder: (ctx, _, _) =>
        NowPlayingView(onClose: () => Navigator.of(ctx).pop()),
  );
}

GoRouter buildAppRouter() {
  return GoRouter(
    initialLocation: '/home',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => AppShell(
          navigationShell: navigationShell,
          currentPath: state.uri.path,
        ),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (ctx, _) => HomeScreen(
                  onOpenNowPlaying: () => Navigator.of(
                    ctx,
                    rootNavigator: true,
                  ).push(buildNowPlayingRoute()),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/discover',
                builder: (_, _) => const DiscoverScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/radio',
                builder: (ctx, _) => RadioScreen(
                  onOpenNowPlaying: () => Navigator.of(
                    ctx,
                    rootNavigator: true,
                  ).push(buildNowPlayingRoute()),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/library',
                builder: (_, _) => const LibraryScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/queue', builder: (_, _) => const QueueScreen()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/downloads',
                builder: (_, _) => const DownloadsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/history',
                builder: (ctx, _) {
                  final isWide = MediaQuery.sizeOf(ctx).width >= 840;
                  return HistoryScreen(standalone: !isWide);
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/settings',
                builder: (ctx, _) {
                  final isWide = MediaQuery.sizeOf(ctx).width >= 840;
                  return SettingsScreen(standalone: !isWide);
                },
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/podcast/:id',
        builder: (_, state) =>
            PodcastDetailScreen(podcastId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/episode/:id',
        builder: (_, state) =>
            EpisodeDetailScreen(episodeId: state.pathParameters['id']!),
      ),
      GoRoute(path: '/auth', builder: (_, _) => const AuthScreen()),
      GoRoute(path: '/account', builder: (_, _) => const AccountScreen()),
    ],
  );
}
