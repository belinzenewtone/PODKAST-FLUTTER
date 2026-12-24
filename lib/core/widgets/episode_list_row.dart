import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/providers.dart';
import 'package:podcast_player/app/theme/app_motion.dart';
import 'package:podcast_player/core/utils/formatters.dart';
import 'package:podcast_player/core/widgets/app_toast.dart';
import 'package:podcast_player/core/widgets/editorial_controls.dart';
import 'package:podcast_player/app/theme/app_theme.dart';
import 'package:podcast_player/core/widgets/podcast_artwork.dart';
import 'package:podcast_player/domain/models/podcast_models.dart';

/// Shared episode action menu (Play, Play next, Play last, Download/Remove, Mark played).
Future<void> showEpisodeActionMenu(
  BuildContext context,
  WidgetRef ref,
  Episode episode, {
  VoidCallback? onOpenShow,
  VoidCallback? onOpenEpisode,
}) {
  final progress = ref.read(allProgressProvider).value?[episode.id];
  final download = ref.read(downloadsMapProvider).value?[episode.id];
  final isInQueue =
      ref
          .read(queueItemsProvider)
          .value
          ?.any((item) => item.episodeId == episode.id) ??
      false;
  final isDone = progress?.isCompleted ?? false;
  final ctrl = ref.read(playbackControllerProvider);
  final queue = ref.read(queueRepositoryProvider);
  final dlMgr = ref.read(downloadManagerProvider);

  return showModalBottomSheet<void>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (ctx) => SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  episode.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(ctx).textTheme.bodySmall?.copyWith(
                    color: Theme.of(ctx).colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.play_arrow_rounded),
              title: const Text('Play now'),
              onTap: () {
                Navigator.pop(ctx);
                ctrl.playEpisodeById(episode.id);
              },
            ),
            ListTile(
              leading: const Icon(Icons.playlist_play_rounded),
              title: const Text('Play next'),
              onTap: () async {
                Navigator.pop(ctx);
                await queue.playNext(episode.id);
                if (context.mounted) {
                  AppToast.show(
                    context,
                    'Will play next',
                    icon: Icons.playlist_play_rounded,
                  );
                }
              },
            ),
            ListTile(
              leading: Icon(
                isInQueue
                    ? Icons.playlist_remove_rounded
                    : Icons.add_to_queue_rounded,
                color: isInQueue ? Theme.of(ctx).colorScheme.primary : null,
              ),
              title: Text(isInQueue ? 'Remove from queue' : 'Add to queue'),
              onTap: () async {
                Navigator.pop(ctx);
                if (isInQueue) {
                  await queue.removeFromQueue(episode.id);
                  if (context.mounted) {
                    AppToast.show(
                      context,
                      'Removed from queue',
                      icon: Icons.playlist_remove_rounded,
                    );
                  }
                } else {
                  await queue.playLast(episode.id);
                  if (context.mounted) {
                    AppToast.show(
                      context,
                      'Added to queue',
                      icon: Icons.add_to_queue_rounded,
                    );
                  }
                }
              },
            ),
            if (download == null || download.status == DownloadStatus.failed)
              ListTile(
                leading: const Icon(Icons.download_rounded),
                title: Text(
                  download?.status == DownloadStatus.failed
                      ? 'Retry download'
                      : 'Download',
                ),
                onTap: () {
                  Navigator.pop(ctx);
                  dlMgr.downloadEpisode(episode.id);
                },
              )
            else if (download.status == DownloadStatus.completed)
              ListTile(
                leading: const Icon(Icons.delete_outline_rounded),
                title: const Text('Remove download'),
                onTap: () {
                  Navigator.pop(ctx);
                  dlMgr.removeDownload(episode.id);
                },
              )
            else
              ListTile(
                leading: const Icon(Icons.close_rounded),
                title: const Text('Cancel download'),
                onTap: () {
                  Navigator.pop(ctx);
                  dlMgr.cancelDownload(episode.id);
                },
              ),
            ListTile(
              leading: Icon(
                episode.isStarred
                    ? Icons.star_rounded
                    : Icons.star_outline_rounded,
                color: episode.isStarred
                    ? Theme.of(ctx).colorScheme.primary
                    : null,
              ),
              title: Text(episode.isStarred ? 'Remove star' : 'Star episode'),
              onTap: () async {
                Navigator.pop(ctx);
                await ref
                    .read(episodeRepositoryProvider)
                    .setEpisodeStarred(
                      episode.id,
                      isStarred: !episode.isStarred,
                    );
                if (context.mounted) {
                  AppToast.show(
                    context,
                    episode.isStarred ? 'Removed star' : 'Episode starred',
                    icon: Icons.star_rounded,
                  );
                }
              },
            ),
            ListTile(
              leading: Icon(isDone ? Icons.undo_rounded : Icons.check_rounded),
              title: Text(isDone ? 'Mark as unplayed' : 'Mark as played'),
              onTap: () {
                Navigator.pop(ctx);
                ref
                    .read(progressRepositoryProvider)
                    .markCompleted(episode.id, isCompleted: !isDone);
              },
            ),
            if (onOpenEpisode != null)
              ListTile(
                leading: const Icon(Icons.notes_rounded),
                title: const Text('Episode details & notes'),
                onTap: () {
                  Navigator.pop(ctx);
                  onOpenEpisode();
                },
              ),
            if (onOpenShow != null)
              ListTile(
                leading: const Icon(Icons.podcasts_rounded),
                title: const Text('Go to show'),
                onTap: () {
                  Navigator.pop(ctx);
                  onOpenShow();
                },
              ),
          ],
        ),
      ),
    ),
  );
}

/// Reusable compact episode tile with swipe gestures (right = Play next, left = Mark played).
class EpisodeListRow extends ConsumerWidget {
  const EpisodeListRow({
    super.key,
    required this.episode,
    required this.podcastTitle,
    this.podcastArtworkUrl,
    required this.onTap,
    this.onOpenShow,
    this.showArtwork = true,
    this.showExcerpt = false,
    this.extraMeta,
  });

  final Episode episode;
  final String podcastTitle;
  final String? podcastArtworkUrl;
  final VoidCallback onTap;
  final VoidCallback? onOpenShow;
  final bool showArtwork;
  final bool showExcerpt;
  final String? extraMeta;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isWide = MediaQuery.sizeOf(context).width >= 840;
    final hPad = isWide ? 32.0 : 20.0;
    // Narrow selectors so ONLY this row rebuilds when its own state changes —
    // zero 5Hz rebuilds from playback position ticks during scrolling!
    final progress = ref.watch(
      allProgressProvider.select((m) => m.value?[episode.id]),
    );
    final download = ref.watch(
      downloadsMapProvider.select((m) => m.value?[episode.id]),
    );
    final isPlayingThis = ref.watch(
      playbackSnapshotProvider.select(
        (s) =>
            s.value?.episode?.id == episode.id && (s.value?.isPlaying ?? false),
      ),
    );
    final isInQueue = ref.watch(
      queueItemsProvider.select(
        (q) => q.value?.any((item) => item.episodeId == episode.id) ?? false,
      ),
    );
    final isDone = progress?.isCompleted ?? false;
    final hasProgress = !isDone && (progress?.positionMilliseconds ?? 0) > 0;

    final statusText = isDone
        ? 'Played'
        : hasProgress
        ? (isWide
              ? formatTimeLeft(episode.duration, progress!.positionMilliseconds)
              : formatCompactTimeLeft(
                  episode.duration,
                  progress!.positionMilliseconds,
                ))
        : (isWide
              ? formatHumanLength(episode.duration)
              : formatCompactLength(episode.duration));

    final metaParts = [
      if (showArtwork && podcastTitle.isNotEmpty) podcastTitle,
      formatShortDate(episode.publishedAt),
      if (!showArtwork && statusText.isNotEmpty) statusText,
      if (extraMeta != null && extraMeta!.isNotEmpty) extraMeta!,
    ].where((s) => s.isNotEmpty).join(' · ');

    final excerpt = showExcerpt ? (episode.description?.trim() ?? '') : '';

    final row = InkWell(
      onTap: onTap,
      onLongPress: () => showEpisodeActionMenu(
        context,
        ref,
        episode,
        onOpenShow: onOpenShow,
        onOpenEpisode: onTap,
      ),
      onSecondaryTap: () => showEpisodeActionMenu(
        context,
        ref,
        episode,
        onOpenShow: onOpenShow,
        onOpenEpisode: onTap,
      ),
      child: Opacity(
        opacity: isDone ? 0.55 : 1.0,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(hPad, 14, hPad, 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (showArtwork) ...[
                    PodcastArtwork(
                      title: podcastTitle,
                      imageUrl: episode.artworkUrl,
                      fallbackImageUrl: podcastArtworkUrl,
                      size: AppTokens.rowArt,
                      borderRadius: 12,
                    ),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                metaParts,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            if (episode.hasVideo) ...[
                              const SizedBox(width: 6),
                              Icon(
                                Icons.videocam_outlined,
                                size: 15,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ],
                            AnimatedSwitcher(
                              duration: AppMotion.fade,
                              transitionBuilder: (child, anim) =>
                                  ScaleTransition(
                                    scale: anim,
                                    child: FadeTransition(
                                      opacity: anim,
                                      child: child,
                                    ),
                                  ),
                              child: isInQueue
                                  ? Padding(
                                      key: const ValueKey('queued'),
                                      padding: const EdgeInsets.only(left: 6),
                                      child: Icon(
                                        Icons.queue_music_rounded,
                                        size: 16,
                                        color: theme.colorScheme.primary,
                                      ),
                                    )
                                  : const SizedBox.shrink(
                                      key: ValueKey('not-queued'),
                                    ),
                            ),
                            AnimatedSwitcher(
                              duration: AppMotion.fade,
                              transitionBuilder: (child, anim) =>
                                  ScaleTransition(
                                    scale: anim,
                                    child: FadeTransition(
                                      opacity: anim,
                                      child: child,
                                    ),
                                  ),
                              child: episode.isStarred
                                  ? Padding(
                                      key: const ValueKey('starred'),
                                      padding: const EdgeInsets.only(left: 5),
                                      child: Icon(
                                        Icons.star_rounded,
                                        size: 15,
                                        color: theme.colorScheme.primary,
                                      ),
                                    )
                                  : const SizedBox.shrink(
                                      key: ValueKey('not-starred'),
                                    ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          episode.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            height: 1.28,
                          ),
                        ),
                        if (excerpt.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(
                            excerpt,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                              height: 1.38,
                            ),
                          ),
                        ],
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Flexible(
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: LayoutBuilder(
                                  builder: (context, constraints) {
                                    return InkWell(
                                      borderRadius: BorderRadius.circular(20),
                                      onTap: () {
                                        final ctrl = ref.read(
                                          playbackControllerProvider,
                                        );
                                        final curId = ref
                                            .read(audioEngineProvider)
                                            .currentPlayback
                                            .episode
                                            ?.id;
                                        if (curId == episode.id) {
                                          ctrl.togglePlayPause();
                                        } else {
                                          ctrl.playEpisodeById(episode.id);
                                        }
                                      },
                                      child: ConstrainedBox(
                                        constraints: BoxConstraints(
                                          maxWidth: constraints.maxWidth,
                                        ),
                                        child: AnimatedContainer(
                                          duration: AppMotion.fade,
                                          curve: AppMotion.move,
                                          height: 32,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              999,
                                            ),
                                            border: Border.all(
                                              color:
                                                  isPlayingThis || !showArtwork
                                                  ? theme.colorScheme.primary
                                                        .withValues(alpha: 0.24)
                                                  : theme.dividerColor,
                                            ),
                                            color: isPlayingThis || !showArtwork
                                                ? theme
                                                      .colorScheme
                                                      .primaryContainer
                                                : theme.colorScheme.surface,
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              AnimatedSwitcher(
                                                duration: AppMotion.fade,
                                                transitionBuilder:
                                                    (child, anim) =>
                                                        ScaleTransition(
                                                          scale: anim,
                                                          child: FadeTransition(
                                                            opacity: anim,
                                                            child: child,
                                                          ),
                                                        ),
                                                child: isPlayingThis
                                                    ? EditorialEqualizerIcon(
                                                        key: const ValueKey(
                                                          'eq',
                                                        ),
                                                        color: theme
                                                            .colorScheme
                                                            .primary,
                                                        size: 14,
                                                        playing: true,
                                                      )
                                                    : Icon(
                                                        Icons
                                                            .play_arrow_rounded,
                                                        key: const ValueKey(
                                                          'play',
                                                        ),
                                                        size: 16,
                                                        color: !showArtwork
                                                            ? theme
                                                                  .colorScheme
                                                                  .primary
                                                            : theme
                                                                  .colorScheme
                                                                  .onSurface,
                                                      ),
                                              ),
                                              const SizedBox(width: 4),
                                              Flexible(
                                                child: Text(
                                                  !showArtwork
                                                      ? (isPlayingThis
                                                            ? 'Pause'
                                                            : 'Play')
                                                      : (statusText.isNotEmpty
                                                            ? statusText
                                                            : 'Play'),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: theme
                                                      .textTheme
                                                      .labelMedium
                                                      ?.copyWith(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontFeatures: const [
                                                          FontFeature.tabularFigures(),
                                                        ],
                                                        color:
                                                            isPlayingThis ||
                                                                !showArtwork
                                                            ? theme
                                                                  .colorScheme
                                                                  .primary
                                                            : theme
                                                                  .colorScheme
                                                                  .onSurface,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                            if (hasProgress &&
                                episode.duration != null &&
                                isWide) ...[
                              const SizedBox(width: 10),
                              SizedBox(
                                width: 64,
                                child: LinearProgressIndicator(
                                  value: progress!.fraction,
                                  minHeight: 3,
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                            ],
                            _DownloadActionIcon(
                              episode: episode,
                              record: download,
                            ),
                            IconButton(
                              tooltip: 'More actions',
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints.tightFor(
                                width: AppTokens.iconButton,
                                height: AppTokens.iconButton,
                              ),
                              onPressed: () => showEpisodeActionMenu(
                                context,
                                ref,
                                episode,
                                onOpenShow: onOpenShow,
                                onOpenEpisode: onTap,
                              ),
                              icon: Icon(
                                Icons.more_horiz_rounded,
                                size: AppTokens.iconMd,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Divider(height: 1, indent: hPad, endIndent: hPad),
          ],
        ),
      ),
    );

    return RepaintBoundary(
      child: Dismissible(
        key: ValueKey('ep-swipe-${episode.id}'),
        confirmDismiss: (dir) async {
          if (dir == DismissDirection.startToEnd) {
            await ref.read(queueRepositoryProvider).playNext(episode.id);
            if (context.mounted) {
              AppToast.show(
                context,
                'Will play next',
                icon: Icons.playlist_play_rounded,
              );
            }
          } else {
            await ref
                .read(progressRepositoryProvider)
                .markCompleted(episode.id, isCompleted: !isDone);
            if (context.mounted) {
              AppToast.show(
                context,
                isDone ? 'Marked as unplayed' : 'Marked as played',
                icon: Icons.check_rounded,
              );
            }
          }
          return false; // Keep item in list after action.
        },
        background: Container(
          color: theme.colorScheme.primary,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            children: [
              Icon(
                Icons.playlist_play_rounded,
                color: theme.colorScheme.onPrimary,
              ),
              const SizedBox(width: 8),
              Text(
                'Play next',
                style: TextStyle(
                  color: theme.colorScheme.onPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        secondaryBackground: Container(
          color: theme.colorScheme.onSurface,
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                isDone ? 'Mark unplayed' : 'Mark played',
                style: TextStyle(
                  color: theme.colorScheme.surface,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.check_rounded, color: theme.colorScheme.surface),
            ],
          ),
        ),
        child: row,
      ),
    );
  }
}

class _DownloadActionIcon extends ConsumerWidget {
  const _DownloadActionIcon({required this.episode, required this.record});

  final Episode episode;
  final DownloadRecord? record;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dlMgr = ref.read(downloadManagerProvider);
    final theme = Theme.of(context);
    final r = record;

    if (r == null) {
      return IconButton(
        tooltip: 'Download',
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints.tightFor(
          width: AppTokens.iconButton,
          height: AppTokens.iconButton,
        ),
        onPressed: () => dlMgr.downloadEpisode(episode.id),
        icon: Icon(
          Icons.download_outlined,
          size: AppTokens.iconMd,
          color: theme.colorScheme.onSurfaceVariant,
        ),
      );
    }
    if (r.status == DownloadStatus.completed) {
      return IconButton(
        tooltip: 'Downloaded (tap to remove)',
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints.tightFor(
          width: AppTokens.iconButton,
          height: AppTokens.iconButton,
        ),
        onPressed: () => dlMgr.removeDownload(episode.id),
        icon: Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: theme.colorScheme.primary,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.check_rounded,
            size: 15,
            color: theme.colorScheme.onPrimary,
          ),
        ),
      );
    }
    if (r.status == DownloadStatus.failed) {
      return IconButton(
        tooltip: 'Download failed (tap to retry)',
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints.tightFor(
          width: AppTokens.iconButton,
          height: AppTokens.iconButton,
        ),
        onPressed: () => dlMgr.downloadEpisode(episode.id),
        icon: Icon(
          Icons.error_outline_rounded,
          size: 21,
          color: theme.colorScheme.error,
        ),
      );
    }
    final pct = (r.progress * 100).round().clamp(0, 99);
    return IconButton(
      tooltip: 'Cancel download',
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints.tightFor(
        width: AppTokens.iconButton,
        height: AppTokens.iconButton,
      ),
      onPressed: () => dlMgr.cancelDownload(episode.id),
      icon: SizedBox(
        width: 28,
        height: 28,
        child: Stack(
          alignment: Alignment.center,
          children: [
            CircularProgressIndicator(
              value: r.progress > 0 ? r.progress : null,
              strokeWidth: 2.2,
              backgroundColor: theme.dividerColor,
              color: theme.colorScheme.primary,
            ),
            if (r.progress > 0)
              Text(
                '$pct%',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.primary,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
