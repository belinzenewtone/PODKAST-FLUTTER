import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/providers.dart';
import 'package:podcast_player/core/utils/formatters.dart';
import 'package:podcast_player/core/widgets/podcast_artwork.dart';
import 'package:podcast_player/features/player/player_sheets.dart';

/// Persistent 84px desktop bottom player bar.
class DesktopPlayerBar extends ConsumerWidget {
  const DesktopPlayerBar({
    super.key,
    required this.panelOpen,
    required this.onTogglePanel,
  });

  final bool panelOpen;
  final VoidCallback onTogglePanel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final engine = ref.watch(audioEngineProvider);
    final snap =
        ref.watch(playbackSnapshotProvider).value ?? engine.currentPlayback;
    final sleep =
        ref.watch(sleepTimerProvider).value ??
        ref.read(playbackControllerProvider).sleepTimer;
    final ctrl = ref.read(playbackControllerProvider);
    final ep = snap.episode;

    final dur = snap.duration ?? ep?.duration ?? Duration.zero;
    final maxMs = dur.inMilliseconds > 0 ? dur.inMilliseconds.toDouble() : 1.0;
    final posMs = snap.position.inMilliseconds.toDouble().clamp(0.0, maxMs);

    return Container(
      height: 84,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        border: Border(top: BorderSide(color: theme.dividerColor)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: InkWell(
              onTap: ep != null ? onTogglePanel : null,
              borderRadius: BorderRadius.circular(12),
              child: Row(
                children: [
                  PodcastArtwork(
                    title: ep?.podcastTitle ?? 'Podcast',
                    imageUrl: ep?.artworkUrl,
                    size: 54,
                    borderRadius: 10,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          ep?.title ?? 'Not playing',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          ep?.isLive == true
                              ? 'Live radio'
                              : (ep?.podcastTitle ??
                                    'Select an episode to start'),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 5,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      tooltip: 'Skip back',
                      onPressed: ep != null && ep.isLive != true
                          ? ctrl.skipBackward
                          : null,
                      icon: const Icon(Icons.replay_10_rounded, size: 22),
                    ),
                    const SizedBox(width: 4),
                    IconButton.filled(
                      tooltip: snap.isPlaying ? 'Pause' : 'Play',
                      onPressed: ep != null ? ctrl.togglePlayPause : null,
                      icon: Icon(
                        snap.isPlaying
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                      ),
                    ),
                    const SizedBox(width: 4),
                    IconButton(
                      tooltip: 'Skip forward',
                      onPressed: ep != null && ep.isLive != true
                          ? ctrl.skipForward
                          : null,
                      icon: const Icon(Icons.forward_30_rounded, size: 22),
                    ),
                    IconButton(
                      tooltip: 'Next episode',
                      onPressed: ep != null && ep.isLive != true
                          ? ctrl.playNextInQueue
                          : null,
                      icon: const Icon(Icons.skip_next_rounded, size: 22),
                    ),
                  ],
                ),
                SizedBox(
                  height: 22,
                  child: ep?.isLive == true
                      ? Center(
                          child: Text(
                            'LIVE',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.primary,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.2,
                            ),
                          ),
                        )
                      : Row(
                          children: [
                            Text(
                              formatDuration(snap.position),
                              style: theme.textTheme.labelSmall?.copyWith(
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                            ),
                            Expanded(
                              child: SliderTheme(
                                data: SliderTheme.of(context).copyWith(
                                  trackHeight: 3,
                                  thumbShape: const RoundSliderThumbShape(
                                    enabledThumbRadius: 6,
                                  ),
                                  overlayShape: const RoundSliderOverlayShape(
                                    overlayRadius: 12,
                                  ),
                                ),
                                child: Slider(
                                  value: posMs,
                                  max: maxMs,
                                  onChanged:
                                      ep != null && dur.inMilliseconds > 0
                                      ? (v) => ctrl.seek(
                                          Duration(milliseconds: v.round()),
                                        )
                                      : null,
                                ),
                              ),
                            ),
                            Text(
                              '-${formatDuration(dur - snap.position)}',
                              style: theme.textTheme.labelSmall?.copyWith(
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                            ),
                          ],
                        ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 3,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton(
                  onPressed: () => showSpeedSheet(context, ref),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(52, 32),
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                  ),
                  child: Text('${formatSpeed(snap.speed)}×'),
                ),
                const SizedBox(width: 4),
                IconButton(
                  tooltip: 'Sleep timer',
                  onPressed: () => showSleepTimerSheet(context, ref),
                  icon: Icon(
                    Icons.bedtime_outlined,
                    color: sleep.isActive ? theme.colorScheme.primary : null,
                  ),
                ),
                IconButton(
                  tooltip: 'Now Playing panel',
                  onPressed: onTogglePanel,
                  icon: Icon(
                    Icons.vertical_split_outlined,
                    color: panelOpen ? theme.colorScheme.primary : null,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
