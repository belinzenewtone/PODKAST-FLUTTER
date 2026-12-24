import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/providers.dart';
import 'package:podcast_player/app/router.dart';
import 'package:podcast_player/app/theme/app_theme.dart';
import 'package:podcast_player/domain/models/podcast_models.dart';
import 'package:podcast_player/features/onboarding/interests_screen.dart';

class PodcastApp extends ConsumerStatefulWidget {
  const PodcastApp({super.key});

  @override
  ConsumerState<PodcastApp> createState() => _PodcastAppState();
}

class _PodcastAppState extends ConsumerState<PodcastApp> {
  late final GoRouter _router = buildAppRouter();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(playbackControllerProvider).restoreLastPlayed();
    });
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final prefs =
        ref.watch(preferencesProvider).value ?? const PlaybackPreferences();
    // Keep PlaybackController alive at the root across all screen navigation.
    ref.watch(playbackControllerProvider);

    final themeMode = switch (prefs.themePreference) {
      AppThemePreference.light => ThemeMode.light,
      AppThemePreference.dark => ThemeMode.dark,
      AppThemePreference.system => ThemeMode.system,
    };

    return MaterialApp.router(
      title: 'PODKAST',
      debugShowCheckedModeBanner: false,
      theme: buildLightTheme(),
      darkTheme: buildDarkTheme(),
      themeMode: themeMode,
      routerConfig: _router,
      builder: (context, child) {
        final mq = MediaQuery.of(context);
        return MediaQuery(
          data: mq.copyWith(
            textScaler: TextScaler.linear(prefs.textScale),
            disableAnimations: prefs.reduceMotion,
          ),
          child: InterestsGate(child: child ?? const SizedBox.shrink()),
        );
      },
    );
  }
}
