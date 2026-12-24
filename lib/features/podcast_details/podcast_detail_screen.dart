import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/providers.dart';
import 'package:podcast_player/app/theme/app_motion.dart';
import 'package:podcast_player/app/theme/app_theme.dart';
import 'package:podcast_player/core/widgets/app_toast.dart';
import 'package:podcast_player/core/widgets/editorial_controls.dart';
import 'package:podcast_player/core/widgets/episode_list_row.dart';
import 'package:podcast_player/core/widgets/podcast_artwork.dart';
import 'package:podcast_player/domain/models/podcast_models.dart';
import 'package:podcast_player/features/player/player_sheets.dart';

class PodcastDetailScreen extends ConsumerStatefulWidget {
  const PodcastDetailScreen({super.key, required this.podcastId});

  final String podcastId;

  @override
  ConsumerState<PodcastDetailScreen> createState() =>
      _PodcastDetailScreenState();
}

class _PodcastDetailScreenState extends ConsumerState<PodcastDetailScreen> {
  bool _descExpanded = false;
  bool _newestFirst = true;
  bool _refreshing = false;

  Future<void> _refresh() async {
    if (_refreshing) return;
    setState(() => _refreshing = true);
    try {
      final updated = await ref
          .read(feedSyncServiceProvider)
          .refreshPodcast(widget.podcastId);
      if (mounted) {
        AppToast.show(
          context,
          updated ? 'Feed refreshed' : 'Already up to date',
          icon: Icons.refresh_rounded,
        );
      }
    } catch (e) {
      if (mounted) {
        AppToast.show(
          context,
          'Refresh failed',
          icon: Icons.error_outline_rounded,
          isError: true,
        );
      }
    } finally {
      if (mounted) setState(() => _refreshing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isWide = MediaQuery.sizeOf(context).width >= 840;
    final hPad = isWide ? AppTokens.desktopGutter : AppTokens.mobileGutter;
    final episodesAsync = ref.watch(podcastEpisodesProvider(widget.podcastId));
    final progressMap = ref.watch(allProgressProvider).value ?? const {};
    final prefs =
        ref.watch(preferencesProvider).value ?? const PlaybackPreferences();

    final detailAsync = ref.watch(podcastDetailProvider(widget.podcastId));
    return detailAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Scaffold(
        body: EmptyStateView(
          icon: Icons.error_outline,
          title: 'Could not load podcast',
          message: '$e',
        ),
      ),
      data: (pair) {
        final podcast = pair.$1;
        final sub = pair.$2;
        if (podcast == null) {
          return const Scaffold(
            body: EmptyStateView(
              icon: Icons.podcasts_outlined,
              title: 'Podcast not found',
              message: 'This podcast may have been removed from your library.',
            ),
          );
        }

        final isSubscribed = sub != null && !sub.isArchived;
        final hasCustomSettings =
            podcast.customSpeed != null ||
            podcast.skipIntroSeconds > 0 ||
            podcast.skipOutroSeconds > 0;

        return Scaffold(
          appBar: AppBar(
            actions: [
              IconButton(
                tooltip: 'Show settings (speed, skip intro/outro)',
                onPressed: () => showShowSettingsSheet(
                  context,
                  ref,
                  podcast: podcast,
                  onSaved: () => setState(() {}),
                ),
                icon: Icon(
                  Icons.tune_rounded,
                  color: hasCustomSettings ? theme.colorScheme.primary : null,
                ),
              ),
              IconButton(
                tooltip: 'Refresh feed',
                onPressed: _refreshing ? null : _refresh,
                icon: _refreshing
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.refresh_rounded),
              ),
              PopupMenuButton<String>(
                onSelected: (action) async {
                  final progRepo = ref.read(progressRepositoryProvider);
                  final podRepo = ref.read(podcastRepositoryProvider);
                  if (action == 'mark_all') {
                    await progRepo.markAllPlayedForPodcast(podcast.id);
                    if (context.mounted) {
                      AppToast.show(
                        context,
                        'All episodes marked as played',
                        icon: Icons.check_rounded,
                      );
                    }
                  } else if (action == 'mark_30d') {
                    await progRepo.markAllPlayedForPodcast(
                      podcast.id,
                      olderThan: DateTime.now().toUtc().subtract(
                        const Duration(days: 30),
                      ),
                    );
                    if (context.mounted) {
                      AppToast.show(
                        context,
                        'Older episodes marked as played',
                        icon: Icons.check_rounded,
                      );
                    }
                  } else if (action == 'unsubscribe') {
                    await podRepo.deletePodcast(podcast.id);
                    if (context.mounted) context.pop();
                  }
                },
                itemBuilder: (_) => [
                  const PopupMenuItem(
                    value: 'mark_all',
                    child: Text('Mark all as played'),
                  ),
                  const PopupMenuItem(
                    value: 'mark_30d',
                    child: Text('Mark played older than 30 days'),
                  ),
                  if (isSubscribed)
                    const PopupMenuItem(
                      value: 'unsubscribe',
                      child: Text('Unsubscribe & remove local data'),
                    ),
                ],
              ),
            ],
          ),
          body: SafeArea(
            top: false,
            child: episodesAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('Error: $e')),
            data: (allEpisodes) {
              var list = [...allEpisodes];
              if (prefs.hidePlayed) {
                list = list
                    .where((e) => !(progressMap[e.id]?.isCompleted ?? false))
                    .toList();
              }
              list.sort((a, b) {
                final da = a.publishedAt ?? a.firstSeenAt;
                final db = b.publishedAt ?? b.firstSeenAt;
                return _newestFirst ? db.compareTo(da) : da.compareTo(db);
              });

              return CustomScrollView(
                scrollCacheExtent: const ScrollCacheExtent.pixels(600),
                slivers: [
                  SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: EdgeInsets.fromLTRB(hPad, 8, hPad, 0),
                          child: isWide
                              ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    PodcastArtwork(
                                      title: podcast.title,
                                      imageUrl: podcast.artworkUrl,
                                      size: 180,
                                      borderRadius: 20,
                                    ),
                                    const SizedBox(width: 24),
                                    Expanded(
                                      child: _ShowMeta(
                                        podcast: podcast,
                                        isSubscribed: isSubscribed,
                                        latestEpisode: allEpisodes.isNotEmpty
                                            ? allEpisodes.first
                                            : null,
                                        alignCenter: false,
                                        onChanged: () => setState(() {}),
                                      ),
                                    ),
                                  ],
                                )
                              : Column(
                                  children: [
                                    PodcastArtwork(
                                      title: podcast.title,
                                      imageUrl: podcast.artworkUrl,
                                      size: 168,
                                      borderRadius: 20,
                                    ),
                                    const SizedBox(height: 16),
                                    _ShowMeta(
                                      podcast: podcast,
                                      isSubscribed: isSubscribed,
                                      latestEpisode: allEpisodes.isNotEmpty
                                          ? allEpisodes.first
                                          : null,
                                      alignCenter: true,
                                      onChanged: () => setState(() {}),
                                    ),
                                  ],
                                ),
                        ),
                        if (podcast.description.isNotEmpty) ...[
                          Padding(
                            padding: EdgeInsets.fromLTRB(hPad, 18, hPad, 0),
                            child: ExpandingCopy(
                              text: podcast.description,
                              expanded: _descExpanded,
                              textAlign: isWide
                                  ? TextAlign.start
                                  : TextAlign.center,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                                height: 1.48,
                              ),
                            ),
                          ),
                          if (podcast.description.length > 140 ||
                              podcast.description.contains('\n'))
                            Align(
                              alignment: isWide
                                  ? Alignment.centerLeft
                                  : Alignment.center,
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: hPad),
                                child: TextButton(
                                  style: TextButton.styleFrom(
                                    visualDensity: VisualDensity.compact,
                                  ),
                                  onPressed: () => setState(
                                    () => _descExpanded = !_descExpanded,
                                  ),
                                  child: Text(_descExpanded ? 'Less' : 'More'),
                                ),
                              ),
                            ),
                        ],
                        Padding(
                          padding: EdgeInsets.fromLTRB(hPad, 16, hPad, 14),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              EditorialFilterPill(
                                label: 'Hide played',
                                selected: prefs.hidePlayed,
                                onTap: () => ref
                                    .read(preferencesRepositoryProvider)
                                    .savePreferences(
                                      prefs.copyWith(
                                        hidePlayed: !prefs.hidePlayed,
                                      ),
                                    ),
                              ),
                              EditorialSegmentedControl<bool>(
                                compact: true,
                                segments: const [
                                  EditorialSegment(
                                    value: true,
                                    label: 'Newest',
                                  ),
                                  EditorialSegment(
                                    value: false,
                                    label: 'Oldest',
                                  ),
                                ],
                                selected: _newestFirst,
                                onChanged: (v) =>
                                    setState(() => _newestFirst = v),
                              ),
                            ],
                          ),
                        ),
                        Divider(height: 1, indent: hPad, endIndent: hPad),
                      ],
                    ),
                  ),
                  if (list.isEmpty)
                    const SliverFillRemaining(
                      hasScrollBody: false,
                      child: EmptyStateView(
                        icon: Icons.check_circle_outline,
                        title: 'All caught up',
                        message: 'Every episode is marked played. Turn off “Hide played” to see them.',
                      ),
                    )
                  else
                    SliverPadding(
                      padding: EdgeInsets.only(
                        bottom: isWide
                            ? 40
                            : 24 + MediaQuery.paddingOf(context).bottom,
                      ),
                      sliver: SliverList.builder(
                        itemCount: list.length,
                        itemBuilder: (_, i) {
                          final ep = list[i];
                          return EpisodeListRow(
                            episode: ep,
                            podcastTitle: podcast.title,
                            podcastArtworkUrl: podcast.artworkUrl,
                            showArtwork: false,
                            showExcerpt: true,
                            onTap: () => context.push('/episode/${ep.id}'),
                          );
                        },
                      ),
                    ),
                ],
              );
            },
            ),
          ),
        );
      },
    );
  }
}

class _ShowMeta extends ConsumerWidget {
  const _ShowMeta({
    required this.podcast,
    required this.isSubscribed,
    required this.latestEpisode,
    required this.alignCenter,
    required this.onChanged,
  });

  final Podcast podcast;
  final bool isSubscribed;
  final Episode? latestEpisode;
  final bool alignCenter;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: alignCenter
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Text(
          podcast.title,
          textAlign: alignCenter ? TextAlign.center : TextAlign.start,
          style: theme.textTheme.headlineMedium,
        ),
        const SizedBox(height: 4),
        Text(
          [
            podcast.author,
            if (podcast.category != null) podcast.category!,
          ].join(' · '),
          textAlign: alignCenter ? TextAlign.center : TextAlign.start,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 10,
          runSpacing: 8,
          alignment: alignCenter ? WrapAlignment.center : WrapAlignment.start,
          children: [
            isSubscribed
                ? OutlinedButton.icon(
                    onPressed: () async {
                      await ref
                          .read(podcastRepositoryProvider)
                          .setSubscribed(podcast.id, subscribed: false);
                      onChanged();
                    },
                    icon: const Icon(Icons.check_rounded, size: 17),
                    label: const Text('Subscribed'),
                  )
                : FilledButton.icon(
                    onPressed: () async {
                      await ref
                          .read(podcastRepositoryProvider)
                          .setSubscribed(podcast.id, subscribed: true);
                      onChanged();
                    },
                    icon: const Icon(Icons.add_rounded, size: 17),
                    label: const Text('Subscribe'),
                  ),
            if (latestEpisode != null)
              OutlinedButton.icon(
                onPressed: () async {
                  await ref
                      .read(queueRepositoryProvider)
                      .playNext(latestEpisode!.id);
                  if (context.mounted) {
                    AppToast.show(
                      context,
                      'Latest episode will play next',
                      icon: Icons.playlist_play_rounded,
                    );
                  }
                },
                icon: const Icon(Icons.playlist_play_rounded, size: 18),
                label: const Text('Play latest next'),
              ),
          ],
        ),
      ],
    );
  }
}
