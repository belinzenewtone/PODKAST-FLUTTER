import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/providers.dart';
import 'package:podcast_player/app/theme/app_theme.dart';
import 'package:podcast_player/core/utils/formatters.dart';
import 'package:podcast_player/core/widgets/editorial_controls.dart';
import 'package:podcast_player/core/widgets/podcast_artwork.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key, this.standalone = false});

  final bool standalone;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isWide = context.isWide;
    final hPad = context.hPad;
    final progressMap = ref.watch(allProgressProvider).value ?? const {};
    final shows = ref.watch(subscribedPodcastsProvider).value ?? const [];
    final showById = {for (final s in shows) s.id: s};
    final played =
        progressMap.values.where((p) => p.lastPlayedAt != null).toList()
          ..sort((a, b) => b.lastPlayedAt!.compareTo(a.lastPlayedAt!));
    final historyKey = played.map((p) => p.episodeId).join(',');
    final episodesById =
        ref.watch(episodesByIdsProvider(historyKey)).value ?? const {};

    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EditorialPageHeader(
          title: 'History',
          isWide: isWide,
          topPadding: isWide ? 28 : (standalone ? 4 : 16),
          bottomPadding: 12,
        ),
        if (played.isEmpty)
          const Expanded(
            child: EmptyStateView(
              icon: Icons.history_rounded,
              title: 'Nothing played yet',
              message: 'Episodes you listen to will appear here. This list never leaves your device.',
            ),
          )
        else
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.only(
                bottom: AppTokens.listBottomInset(isWide),
              ),
              itemCount: played.length + 1,
              itemBuilder: (_, i) {
                if (i == played.length) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 22),
                    child: Center(
                      child: Text(
                        'History stays on this device.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  );
                }

                final prog = played[i];
                final ep = episodesById[prog.episodeId];
                if (ep == null) return const SizedBox.shrink();
                final show = showById[ep.podcastId];
                final isDone = prog.isCompleted;
                final frac = prog.fraction.clamp(0.0, 1.0);

                return Column(
                  children: [
                    InkWell(
                      onTap: () => context.push('/episode/${ep.id}'),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: hPad,
                          vertical: 12,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            PodcastArtwork(
                              title: show?.title ?? ep.title,
                              imageUrl: ep.artworkUrl,
                              fallbackImageUrl: show?.artworkUrl,
                              size: AppTokens.rowArt,
                              borderRadius: 10,
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (show != null)
                                    Text(
                                      show.title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: theme.textTheme.bodySmall
                                          ?.copyWith(fontSize: 12),
                                    ),
                                  Text(
                                    ep.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    isDone
                                        ? 'Completed'
                                        : '${formatDuration(prog.position)} of ${formatDuration(ep.duration)}',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      fontSize: 12,
                                      fontFeatures: AppTokens.tabularFigures,
                                    ),
                                  ),
                                  if (!isDone && frac > 0) ...[
                                    const SizedBox(height: 6),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(2),
                                      child: LinearProgressIndicator(
                                        value: frac,
                                        minHeight: 2.5,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            if (isDone) ...[
                              const SizedBox(width: 12),
                              Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  color:
                                      theme.colorScheme.surfaceContainerHighest,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.check_rounded,
                                  size: 14,
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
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

    if (standalone) {
      return Scaffold(appBar: AppBar(), body: body);
    }
    return body;
  }
}
