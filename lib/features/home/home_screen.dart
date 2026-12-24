import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/providers.dart';
import 'package:podcast_player/app/theme/app_theme.dart';
import 'package:podcast_player/core/widgets/app_brand_mark.dart';
import 'package:podcast_player/core/widgets/editorial_controls.dart';
import 'package:podcast_player/core/widgets/episode_list_row.dart';
import 'package:podcast_player/core/widgets/podcast_artwork.dart';
import 'package:podcast_player/domain/models/podcast_models.dart';
import 'package:podcast_player/features/subscriptions/add_podcast_sheet.dart';

enum _HomeFilter { all, unplayed, downloaded }

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key, required this.onOpenNowPlaying});

  final VoidCallback onOpenNowPlaying;

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  _HomeFilter _filter = _HomeFilter.all;

  String _greeting() {
    final h = DateTime.now().hour;
    if (h < 12) return 'Good morning';
    if (h < 18) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isWide = MediaQuery.sizeOf(context).width >= 840;
    final hPad = isWide ? AppTokens.desktopGutter : AppTokens.mobileGutter;
    final showsAsync = ref.watch(subscribedPodcastsProvider);
    final recentAsync = ref.watch(recentEpisodesProvider);
    final progressMap = ref.watch(allProgressProvider).value ?? const {};
    final downloadsMap = ref.watch(downloadsMapProvider).value ?? const {};
    final hasActiveEpisode = ref.watch(
      playbackSnapshotProvider.select((s) => s.value?.episode != null),
    );
    final activePlayingPodcastId = ref.watch(
      playbackSnapshotProvider.select(
        (s) => (s.value?.isPlaying ?? false) ? s.value?.episode?.podcastId : null,
      ),
    );

    return showsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => EmptyStateView(
        icon: Icons.error_outline,
        title: 'Could not load your library',
        message: '$e',
      ),
      data: (shows) {
        final showById = {for (final s in shows) s.id: s};

        return ListView(
          scrollCacheExtent: const ScrollCacheExtent.pixels(600),
          padding: EdgeInsets.only(bottom: AppTokens.listBottomInset(isWide)),
          children: [
            EditorialPageHeader(
              subtitle: _greeting(),
              title: 'Listen',
              isWide: isWide,
              bottomPadding: 8,
              trailing: !isWide
                  ? Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        EditorialCircleIconButton(
                          tooltip: 'History',
                          icon: Icons.history_rounded,
                          onPressed: () => context.push('/history'),
                        ),
                        const SizedBox(width: 8),
                        EditorialCircleIconButton(
                          tooltip: 'Settings',
                          icon: Icons.tune_rounded,
                          onPressed: () => context.push('/settings'),
                        ),
                      ],
                    )
                  : null,
            ),
            if (hasActiveEpisode) ...[
              EditorialSectionHeader(
                title: 'Continue',
                isWide: isWide,
                topPadding: 14,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: hPad),
                child: _ContinuePlayingCard(
                  onOpenNowPlaying: widget.onOpenNowPlaying,
                ),
              ),
            ],
            _UnsubscribedLastPlayedSection(isWide: isWide),
            if (shows.isEmpty)
              _OnboardingEmpty(
                onSearch: () => context.go('/discover'),
                onOpml: () => showOpmlImportSheet(context),
                onRss: () => showAddRssSheet(context),
              )
            else ...[
              EditorialSectionHeader(
                title: 'Your shows',
                isWide: isWide,
                trailing: GestureDetector(
                  onTap: () => context.go('/library'),
                  child: Text(
                    'See all',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: isWide ? 214 : 186,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: hPad),
                  itemCount: shows.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 14),
                  itemBuilder: (_, i) {
                    final show = shows[i];
                    final artSize = isWide ? 140.0 : 114.0;
                    final isPlayingShow = activePlayingPodcastId == show.id;
                    return InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => context.push('/podcast/${show.id}'),
                      child: SizedBox(
                        width: artSize,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Stack(
                              children: [
                                PodcastArtwork(
                                  title: show.title,
                                  imageUrl: show.artworkUrl,
                                  size: artSize,
                                  borderRadius: 16,
                                ),
                                if (isPlayingShow)
                                  Positioned(
                                    right: 8,
                                    bottom: 8,
                                    child: Container(
                                      width: 26,
                                      height: 26,
                                      decoration: BoxDecoration(
                                        color: theme.colorScheme.primary,
                                        shape: BoxShape.circle,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withValues(
                                              alpha: 0.35,
                                            ),
                                            blurRadius: 6,
                                            offset: const Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      alignment: Alignment.center,
                                      child: EditorialEqualizerIcon(
                                        color: theme.colorScheme.onPrimary,
                                        size: 13,
                                        playing: true,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              show.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                height: 1.25,
                                color: isPlayingShow
                                    ? theme.colorScheme.primary
                                    : null,
                              ),
                            ),
                            Text(
                              show.author,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              EditorialSectionHeader(
                title: 'New episodes',
                isWide: isWide,
                topPadding: 20,
                bottomPadding: 10,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: hPad),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final entry in const [
                      (_HomeFilter.all, 'All'),
                      (_HomeFilter.unplayed, 'Unplayed'),
                      (_HomeFilter.downloaded, 'Downloaded'),
                    ])
                      EditorialFilterPill(
                        label: entry.$2,
                        selected: _filter == entry.$1,
                        onTap: () => setState(() => _filter = entry.$1),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              ...recentAsync.when(
                loading: () => const [
                  Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                ],
                error: (e, _) => [
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text('Could not load episodes: $e'),
                  ),
                ],
                data: (episodes) {
                  final filtered = episodes.where((e) {
                    final prog = progressMap[e.id];
                    final dl = downloadsMap[e.id];
                    return switch (_filter) {
                      _HomeFilter.all => true,
                      _HomeFilter.unplayed => !(prog?.isCompleted ?? false),
                      _HomeFilter.downloaded =>
                        dl?.status == DownloadStatus.completed,
                    };
                  }).toList();

                  if (filtered.isEmpty) {
                    return const [
                      EmptyStateView(
                        icon: Icons.check_circle_outline,
                        title: 'Nothing here',
                        message: 'No episodes match this filter right now.',
                      ),
                    ];
                  }

                  return filtered.map((ep) {
                    final show = showById[ep.podcastId];
                    return EpisodeListRow(
                      episode: ep,
                      podcastTitle: show?.title ?? 'Podcast',
                      podcastArtworkUrl: show?.artworkUrl,
                      onTap: () => context.push('/episode/${ep.id}'),
                      onOpenShow: show != null
                          ? () => context.push('/podcast/${show.id}')
                          : null,
                    );
                  }).toList();
                },
              ),
            ],
          ],
        );
      },
    );
  }
}

class _UnsubscribedLastPlayedSection extends ConsumerWidget {
  const _UnsubscribedLastPlayedSection({required this.isWide});

  final bool isWide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(unsubscribedLastPlayedProvider).value;
    if (items == null || items.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        EditorialSectionHeader(
          title: 'Last played',
          isWide: isWide,
          topPadding: 18,
          bottomPadding: 6,
        ),
        for (final (ep, pod) in items)
          EpisodeListRow(
            episode: ep,
            podcastTitle: pod?.title ?? 'Podcast',
            podcastArtworkUrl: pod?.artworkUrl,
            onTap: () => context.push('/episode/${ep.id}'),
            onOpenShow: pod != null
                ? () => context.push('/podcast/${pod.id}')
                : null,
          ),
      ],
    );
  }
}

class _ContinuePlayingCard extends ConsumerWidget {
  const _ContinuePlayingCard({required this.onOpenNowPlaying});

  final VoidCallback onOpenNowPlaying;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final engine = ref.watch(audioEngineProvider);
    final snap =
        ref.watch(playbackSnapshotProvider).value ?? engine.currentPlayback;
    final ep = snap.episode;
    if (ep == null) return const SizedBox.shrink();

    final live = ep.isLive;
    final dur = snap.duration ?? ep.duration;
    final frac = (dur != null && dur.inMilliseconds > 0)
        ? (snap.position.inMilliseconds / dur.inMilliseconds).clamp(0.0, 1.0)
        : 0.0;
    final pct = (frac * 100).round();

    return RepaintBoundary(
      child: EditorialHairlineCard(
        borderRadius: AppTokens.heroCardRadius,
        padding: const EdgeInsets.all(14),
        onTap: onOpenNowPlaying,
        child: Row(
          children: [
            PodcastArtwork(
              title: ep.podcastTitle,
              imageUrl: ep.artworkUrl,
              size: 76,
              borderRadius: 14,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ep.podcastTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    ep.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      height: 1.24,
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (live)
                    Text(
                      'LIVE',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                      ),
                    )
                  else
                    Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(2),
                            child: LinearProgressIndicator(
                              value: frac,
                              minHeight: 3.5,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '$pct%',
                          style: theme.textTheme.labelSmall?.copyWith(
                            letterSpacing: 0,
                            fontWeight: FontWeight.w600,
                            fontFeatures: AppTokens.tabularFigures,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            EditorialCircleIconButton(
              filled: true,
              size: 44,
              iconSize: 22,
              tooltip: snap.isPlaying ? 'Pause' : 'Play',
              icon: snap.isPlaying
                  ? Icons.pause_rounded
                  : Icons.play_arrow_rounded,
              onPressed: ref.read(playbackControllerProvider).togglePlayPause,
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingEmpty extends StatelessWidget {
  const _OnboardingEmpty({
    required this.onSearch,
    required this.onOpml,
    required this.onRss,
  });

  final VoidCallback onSearch;
  final VoidCallback onOpml;
  final VoidCallback onRss;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 18),
              child: Column(
                children: [
                  const AppBrandMark(size: 58, cornerRadius: 16),
                  const SizedBox(height: 14),
                  Text('Start your library', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 6),
                  Text(
                    'Everything is stored on this device. Sign-in is optional.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            _OnboardingCard(
              icon: Icons.search_rounded,
              title: 'Search for a podcast',
              subtitle: 'Browse shows by topic or host',
              onTap: onSearch,
            ),
            const SizedBox(height: 10),
            _OnboardingCard(
              icon: Icons.description_outlined,
              title: 'Import from another app',
              subtitle: 'Paste an OPML file from Pocket Casts, Overcast, or AntennaPod',
              onTap: onOpml,
            ),
            const SizedBox(height: 10),
            _OnboardingCard(
              icon: Icons.rss_feed_rounded,
              title: 'Paste an RSS address',
              subtitle: 'For private or independent podcast feeds',
              onTap: onRss,
            ),
            const SizedBox(height: 18),
            Text(
              'Direct streaming from publisher RSS feeds.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingCard extends StatelessWidget {
  const _OnboardingCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return EditorialHairlineCard(
      borderRadius: 16,
      onTap: onTap,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Icon(icon, color: theme.colorScheme.primary, size: 22),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
        trailing: Icon(
          Icons.chevron_right_rounded,
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
