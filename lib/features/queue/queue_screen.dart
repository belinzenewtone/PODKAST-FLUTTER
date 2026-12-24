import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/providers.dart';
import 'package:podcast_player/app/theme/app_theme.dart';
import 'package:podcast_player/core/utils/formatters.dart';
import 'package:podcast_player/core/widgets/editorial_controls.dart';
import 'package:podcast_player/core/widgets/podcast_artwork.dart';

class QueueScreen extends ConsumerWidget {
  const QueueScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isWide = context.isWide;
    final hPad = context.hPad;
    final queueItems = ref.watch(queueItemsProvider).value ?? const [];
    final queueKey = queueItems.map((e) => e.episodeId).join(',');
    final episodesById =
        ref.watch(episodesByIdsProvider(queueKey)).value ?? const {};
    final shows = ref.watch(subscribedPodcastsProvider).value ?? const [];
    final showById = {for (final s in shows) s.id: s};
    final snap = ref.watch(playbackSnapshotProvider).value;
    final queueRepo = ref.read(queueRepositoryProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EditorialPageHeader(
          subtitle: '${queueItems.length} up next',
          title: 'Queue',
          isWide: isWide,
          bottomPadding: 14,
          trailing: queueItems.isNotEmpty
              ? OutlinedButton(
                  onPressed: queueRepo.clearQueue,
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 34),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    visualDensity: VisualDensity.compact,
                  ),
                  child: const Text('Clear'),
                )
              : null,
        ),
        if (snap?.episode != null)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: hPad),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  PodcastArtwork(
                    title: snap!.episode!.podcastTitle,
                    imageUrl: snap.episode!.artworkUrl,
                    size: AppTokens.rowArt,
                    borderRadius: 12,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          snap.episode!.isLive
                              ? 'LIVE RADIO'
                              : snap.isPlaying
                              ? 'PLAYING NOW'
                              : 'PAUSED',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.0,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          snap.episode!.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            height: 1.25,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  EditorialEqualizerIcon(
                    color: theme.colorScheme.primary,
                    size: 18,
                    playing: snap.isPlaying,
                  ),
                ],
              ),
            ),
          ),
        EditorialSectionHeader(
          title: 'Up next',
          isWide: isWide,
          topPadding: 20,
          bottomPadding: 8,
          trailing: queueItems.length > 1
              ? Text(
                  'Drag to reorder',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontSize: 12,
                  ),
                )
              : null,
        ),
        if (queueItems.isEmpty)
          const Expanded(
            child: EmptyStateView(
              icon: Icons.queue_music_rounded,
              title: 'Nothing queued',
              message: 'Swipe an episode right, or use its menu, to line it up after this one.',
            ),
          )
        else
          Expanded(
            child: ReorderableListView.builder(
              padding: EdgeInsets.only(
                bottom: AppTokens.listBottomInset(isWide),
              ),
              buildDefaultDragHandles: false,
              itemCount: queueItems.length,
              onReorderItem: (oldIndex, newIndex) {
                queueRepo.reorder(oldIndex, newIndex);
              },
              itemBuilder: (_, i) {
                final item = queueItems[i];
                final ep = episodesById[item.episodeId];
                if (ep == null) {
                  return SizedBox.shrink(
                    key: ValueKey('queue-${item.episodeId}'),
                  );
                }
                return Column(
                  key: ValueKey('queue-${item.episodeId}'),
                  children: [
                    InkWell(
                      onTap: () => context.push('/episode/${ep.id}'),
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(
                          hPad - 8,
                          10,
                          hPad - 8,
                          10,
                        ),
                        child: Row(
                          children: [
                            ReorderableDragStartListener(
                              index: i,
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: Icon(
                                  Icons.drag_handle_rounded,
                                  size: 20,
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                            const SizedBox(width: 4),
                            PodcastArtwork(
                              title: showById[ep.podcastId]?.title ?? ep.title,
                              imageUrl: ep.artworkUrl,
                              fallbackImageUrl:
                                  showById[ep.podcastId]?.artworkUrl,
                              size: AppTokens.rowArt,
                              borderRadius: 10,
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    ep.title,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      height: 1.25,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    formatHumanLength(ep.duration),
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      fontSize: 12,
                                      fontFeatures: AppTokens.tabularFigures,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip: 'Remove from queue',
                              visualDensity: VisualDensity.compact,
                              onPressed: () =>
                                  queueRepo.removeFromQueue(ep.id),
                              icon: Icon(
                                Icons.close_rounded,
                                size: 18,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Divider(height: 1, indent: hPad, endIndent: hPad),
                  ],
                );
              },
            ),
          ),
      ],
    );
  }
}
