import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/providers.dart';
import 'package:podcast_player/app/theme/app_theme.dart';
import 'package:podcast_player/core/utils/formatters.dart';
import 'package:podcast_player/core/widgets/app_toast.dart';
import 'package:podcast_player/core/widgets/editorial_controls.dart';
import 'package:podcast_player/core/widgets/episode_list_row.dart';
import 'package:podcast_player/core/widgets/podcast_artwork.dart';
import 'package:podcast_player/data/rss/rss_utils.dart';
import 'package:podcast_player/domain/models/podcast_models.dart';
import 'package:podcast_player/features/player/player_sheets.dart';

class EpisodeDetailScreen extends ConsumerWidget {
  const EpisodeDetailScreen({super.key, required this.episodeId});

  final String episodeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isWide = context.isWide;
    final hPad = context.hPad;
    final snap = ref.watch(playbackSnapshotProvider).value;
    final progress = ref.watch(allProgressProvider).value?[episodeId];
    final download = ref.watch(downloadsMapProvider).value?[episodeId];
    final isInQueue = ref.watch(
      queueItemsProvider.select(
        (q) => q.value?.any((item) => item.episodeId == episodeId) ?? false,
      ),
    );
    final isStarred = ref.watch(
      starredEpisodesProvider.select(
        (s) => s.value?.any((e) => e.id == episodeId) ?? false,
      ),
    );
    final detailAsync = ref.watch(episodeDetailProvider(episodeId));

    return detailAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Scaffold(
        body: EmptyStateView(
          icon: Icons.error_outline,
          title: 'Could not load episode',
          message: '$e',
        ),
      ),
      data: (res) {
        final (episode, podcast, chapters) = res;
        if (episode == null) {
          return const Scaffold(
            body: EmptyStateView(
              icon: Icons.error_outline,
              title: 'Episode not found',
              message: 'This episode is no longer in your local library.',
            ),
          );
        }

        final isPlayingThis =
            snap?.episode?.id == episode.id && (snap?.isPlaying ?? false);
        final ctrl = ref.read(playbackControllerProvider);
        final dlMgr = ref.read(downloadManagerProvider);

        return Scaffold(
          appBar: AppBar(
            actions: [
              IconButton(
                tooltip: 'More actions',
                onPressed: () => showEpisodeActionMenu(
                  context,
                  ref,
                  episode,
                  onOpenShow: podcast != null
                      ? () => context.push('/podcast/${podcast.id}')
                      : null,
                ),
                icon: const Icon(Icons.more_horiz_rounded),
              ),
            ],
          ),
          body: ListView(
            padding: EdgeInsets.fromLTRB(
              hPad,
              4,
              hPad,
              (isWide ? 48 : 56) + MediaQuery.paddingOf(context).bottom,
            ),
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  PodcastArtwork(
                    title: podcast?.title ?? episode.title,
                    imageUrl: episode.artworkUrl,
                    fallbackImageUrl: podcast?.artworkUrl,
                    size: isWide ? 84 : 56,
                    borderRadius: 14,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (podcast != null)
                          InkWell(
                            borderRadius: BorderRadius.circular(6),
                            onTap: () => context.push('/podcast/${podcast.id}'),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Flexible(
                                  child: Text(
                                    podcast.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.titleSmall?.copyWith(
                                      color: theme.colorScheme.primary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 2),
                                Icon(
                                  Icons.chevron_right_rounded,
                                  size: 16,
                                  color: theme.colorScheme.primary,
                                ),
                              ],
                            ),
                          ),
                        const SizedBox(height: 3),
                        Text(
                          [
                            formatShortDate(episode.publishedAt),
                            formatHumanLength(episode.duration),
                            if (progress != null &&
                                !progress.isCompleted &&
                                progress.positionMilliseconds > 0)
                              formatCompactTimeLeft(
                                episode.duration,
                                progress.positionMilliseconds,
                              ),
                            if (chapters.isNotEmpty)
                              '${chapters.length} chapters',
                          ].where((s) => s.isNotEmpty).join(' · '),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                episode.title,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontFamily: AppTokens.serifFamily,
                  fontSize: isWide ? 26 : 22.5,
                  height: 1.24,
                  letterSpacing: -0.3,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 44,
                      child: FilledButton.icon(
                        onPressed: () {
                          if (snap?.episode?.id == episode.id) {
                            ctrl.togglePlayPause();
                          } else {
                            ctrl.playEpisodeById(episode.id);
                          }
                        },
                        style: FilledButton.styleFrom(
                          shape: const StadiumBorder(),
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                        ),
                        icon: isPlayingThis
                            ? EditorialEqualizerIcon(
                                color: theme.colorScheme.onPrimary,
                                size: 15,
                                playing: true,
                              )
                            : const Icon(Icons.play_arrow_rounded, size: 20),
                        label: Text(
                          isPlayingThis
                              ? 'Pause'
                              : (progress != null &&
                                    !progress.isCompleted &&
                                    progress.positionMilliseconds > 0)
                              ? 'Resume'
                              : 'Play',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  _EpisodeActionCircle(
                    tooltip: switch (download?.status) {
                      DownloadStatus.completed => 'Remove download',
                      DownloadStatus.downloading => 'Cancel download',
                      DownloadStatus.queued => 'Queued for download',
                      _ => 'Download episode',
                    },
                    active: download?.status == DownloadStatus.completed,
                    onTap: () {
                      if (download?.status == DownloadStatus.completed) {
                        dlMgr.removeDownload(episode.id);
                        AppToast.show(context, 'Download removed');
                      } else if (download?.status ==
                              DownloadStatus.downloading ||
                          download?.status == DownloadStatus.queued) {
                        dlMgr.cancelDownload(episode.id);
                        AppToast.show(context, 'Download canceled');
                      } else {
                        dlMgr.downloadEpisode(episode.id);
                        AppToast.show(
                          context,
                          'Downloading episode',
                          icon: Icons.download_rounded,
                        );
                      }
                    },
                    child: download?.status == DownloadStatus.downloading
                        ? SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              value: download!.progress > 0
                                  ? download.progress
                                  : null,
                              strokeWidth: 2.2,
                              color: theme.colorScheme.primary,
                            ),
                          )
                        : Icon(
                            download?.status == DownloadStatus.completed
                                ? Icons.download_done_rounded
                                : Icons.download_outlined,
                            size: 20,
                            color: download?.status == DownloadStatus.completed
                                ? theme.colorScheme.primary
                                : theme.colorScheme.onSurface,
                          ),
                  ),
                  const SizedBox(width: 8),
                  _EpisodeActionCircle(
                    tooltip: isInQueue ? 'Remove from queue' : 'Add to queue',
                    active: isInQueue,
                    onTap: () async {
                      final queue = ref.read(queueRepositoryProvider);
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
                    child: Icon(
                      isInQueue
                          ? Icons.queue_music_rounded
                          : Icons.add_to_queue_rounded,
                      size: 20,
                      color: isInQueue
                          ? theme.colorScheme.primary
                          : theme.colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(width: 8),
                  _EpisodeActionCircle(
                    tooltip: isStarred ? 'Remove star' : 'Star episode',
                    active: isStarred,
                    onTap: () async {
                      await ref
                          .read(episodeRepositoryProvider)
                          .setEpisodeStarred(episode.id, isStarred: !isStarred);
                      if (context.mounted) {
                        AppToast.show(
                          context,
                          isStarred ? 'Removed star' : 'Episode starred',
                          icon: Icons.star_rounded,
                        );
                      }
                    },
                    child: Icon(
                      isStarred
                          ? Icons.star_rounded
                          : Icons.star_outline_rounded,
                      size: 20,
                      color: isStarred
                          ? theme.colorScheme.primary
                          : theme.colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
              if (episode.transcriptUrl != null) ...[
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerLeft,
                  child: EditorialFilterPill(
                    label: 'Read transcript',
                    selected: false,
                    icon: Icons.subtitles_outlined,
                    onTap: () => showTranscriptSheet(
                      context,
                      episodeId: episode.id,
                      transcriptUrl: episode.transcriptUrl!,
                      mimeType: episode.transcriptMimeType,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 20),
              const Divider(height: 1),
              if (chapters.isNotEmpty) ...[
                EditorialSectionHeader(
                  title: 'Chapters',
                  horizontalPadding: 0,
                  topPadding: 26,
                  bottomPadding: 8,
                ),
                for (var i = 0; i < chapters.length; i++) ...[
                  if (i > 0) const Divider(height: 1),
                  InkWell(
                    onTap: () => ctrl.playEpisodeById(
                      episode.id,
                      startAt: chapters[i].start,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 54,
                            child: Text(
                              formatDuration(chapters[i].start),
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontFeatures: AppTokens.tabularFigures,
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              chapters[i].title,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
              EditorialSectionHeader(
                title: 'Show notes',
                horizontalPadding: 0,
                topPadding: 26,
                bottomPadding: 10,
              ),
              _TimestampLinkedNotes(
                text: episode.description?.isNotEmpty == true
                    ? episode.description!
                    : HtmlSanitizer.toPlainText(episode.htmlDescription),
                onTapTimestamp: (pos) =>
                    ctrl.playEpisodeById(episode.id, startAt: pos),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Renders sanitized show notes with clickable `MM:SS` / `HH:MM:SS` timestamps.
class _TimestampLinkedNotes extends StatelessWidget {
  const _TimestampLinkedNotes({
    required this.text,
    required this.onTapTimestamp,
  });

  final String text;
  final void Function(Duration) onTapTimestamp;

  static final _tsRegex = RegExp(r'\b(?:(\d{1,2}):)?(\d{1,2}):(\d{2})\b');

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (text.trim().isEmpty) {
      return Text(
        'No show notes provided for this episode.',
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      );
    }

    final spans = <InlineSpan>[];
    var cursor = 0;
    for (final m in _tsRegex.allMatches(text)) {
      if (m.start > cursor) {
        spans.add(TextSpan(text: text.substring(cursor, m.start)));
      }
      final h = int.tryParse(m.group(1) ?? '0') ?? 0;
      final min = int.parse(m.group(2)!);
      final sec = int.parse(m.group(3)!);
      final dur = Duration(hours: h, minutes: min, seconds: sec);
      spans.add(
        TextSpan(
          text: m.group(0),
          style: TextStyle(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w600,
            decoration: TextDecoration.underline,
            decorationColor: theme.colorScheme.primary,
          ),
          recognizer: TapGestureRecognizer()..onTap = () => onTapTimestamp(dur),
        ),
      );
      cursor = m.end;
    }
    if (cursor < text.length) {
      spans.add(TextSpan(text: text.substring(cursor)));
    }

    return SelectableText.rich(
      TextSpan(
        style: theme.textTheme.bodyMedium?.copyWith(
          fontSize: 14.5,
          height: 1.62,
          color: theme.colorScheme.onSurface.withValues(alpha: 0.86),
        ),
        children: spans,
      ),
    );
  }
}

class _EpisodeActionCircle extends StatelessWidget {
  const _EpisodeActionCircle({
    required this.tooltip,
    required this.active,
    required this.onTap,
    required this.child,
  });

  final String tooltip;
  final bool active;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Tooltip(
      message: tooltip,
      child: Material(
        color: active
            ? theme.colorScheme.primaryContainer
            : theme.colorScheme.surface,
        shape: CircleBorder(
          side: BorderSide(
            color: active
                ? theme.colorScheme.primary.withValues(alpha: 0.35)
                : theme.dividerColor,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(width: 44, height: 44, child: Center(child: child)),
        ),
      ),
    );
  }
}
