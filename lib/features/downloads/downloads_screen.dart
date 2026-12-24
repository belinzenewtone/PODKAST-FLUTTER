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
import 'package:podcast_player/domain/models/podcast_models.dart';

class DownloadsBody extends ConsumerWidget {
  const DownloadsBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isWide = MediaQuery.sizeOf(context).width >= 840;
    final hPad = isWide ? AppTokens.desktopGutter : AppTokens.mobileGutter;
    final downloadsMap = ref.watch(downloadsMapProvider).value ?? const {};
    final shows = ref.watch(subscribedPodcastsProvider).value ?? const [];
    final showById = {for (final s in shows) s.id: s};
    final records = downloadsMap.values.toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

    final completedBytes = records
        .where((r) => r.status == DownloadStatus.completed)
        .fold<int>(0, (sum, r) => sum + r.bytesDownloaded);
    final completedCount = records
        .where((r) => r.status == DownloadStatus.completed)
        .length;

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 8),
          child: EditorialHairlineCard(
            borderRadius: 18,
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        formatBytes(completedBytes),
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontFeatures: AppTokens.tabularFigures,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$completedCount episode${completedCount == 1 ? '' : 's'} on this device',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 36),
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                  ),
                  onPressed: () async {
                    final removed = await ref
                        .read(downloadManagerProvider)
                        .deletePlayedDownloads();
                    if (context.mounted) {
                      AppToast.show(
                        context,
                        removed > 0
                            ? 'Deleted $removed played download${removed == 1 ? '' : 's'}'
                            : 'No played downloads to delete',
                        icon: Icons.delete_outline_rounded,
                      );
                    }
                  },
                  child: const Text('Delete played'),
                ),
              ],
            ),
          ),
        ),
        if (records.isEmpty)
          const Expanded(
            child: EmptyStateView(
              icon: Icons.download_outlined,
              title: 'No downloads yet',
              message: 'Tap the download icon on any episode to listen without a connection.',
            ),
          )
        else
          Expanded(
            child: Builder(
              builder: (context) {
                final dlKey = records.map((r) => r.episodeId).join(',');
                final episodesById =
                    ref.watch(episodesByIdsProvider(dlKey)).value ?? const {};
                return ListView.builder(
                  padding: EdgeInsets.only(
                    bottom: AppTokens.listBottomInset(isWide),
                  ),
                  itemCount: records.length,
                  itemBuilder: (_, i) {
                    final rec = records[i];
                    final ep = episodesById[rec.episodeId];
                    if (ep == null) return const SizedBox.shrink();
                    final show = showById[ep.podcastId];
                    final sizeLabel = rec.bytesDownloaded > 0
                        ? formatBytes(rec.bytesDownloaded)
                        : null;
                    return EpisodeListRow(
                      episode: ep,
                      podcastTitle: show?.title ?? 'Downloaded',
                      podcastArtworkUrl: show?.artworkUrl,
                      extraMeta: sizeLabel,
                      onTap: () => context.push('/episode/${ep.id}'),
                      onOpenShow: show != null
                          ? () => context.push('/podcast/${show.id}')
                          : null,
                    );
                  },
                );
              },
            ),
          ),
      ],
    );
  }
}

class DownloadsScreen extends StatelessWidget {
  const DownloadsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 840;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EditorialPageHeader(
          subtitle: 'Available offline',
          title: 'Downloads',
          isWide: isWide,
          bottomPadding: 8,
        ),
        const Expanded(child: DownloadsBody()),
      ],
    );
  }
}
