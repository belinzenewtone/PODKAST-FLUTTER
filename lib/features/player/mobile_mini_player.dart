import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/providers.dart';
import 'package:podcast_player/app/theme/app_motion.dart';
import 'package:podcast_player/audio/models/playback_models.dart';
import 'package:podcast_player/core/utils/formatters.dart';
import 'package:podcast_player/core/widgets/app_toast.dart';
import 'package:podcast_player/core/widgets/editorial_controls.dart';
import 'package:podcast_player/core/widgets/podcast_artwork.dart';

/// Hybrid Docked Slim Bar ↔ Compact Round Pill:
/// - Resting: flush 56dp docked bar above the NavigationBar, swipe sideways to dismiss.
/// - Scrolling down: crossfades into a compact bottom-right pill (round
///   artwork + circular progress ring + Play/Pause) so you can pause/resume in
///   retracted mode while getting full screen space.
/// - Auto-hides smoothly when the keyboard opens or on Settings.
class MobileMiniPlayer extends ConsumerStatefulWidget {
  const MobileMiniPlayer({
    super.key,
    required this.onTap,
    this.compact = false,
    this.hidden = false,
    this.onExpand,
  });

  final VoidCallback onTap;
  final bool compact;
  final bool hidden;
  final VoidCallback? onExpand;

  @override
  ConsumerState<MobileMiniPlayer> createState() => _MobileMiniPlayerState();
}

class _MobileMiniPlayerState extends ConsumerState<MobileMiniPlayer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _morph;
  late final CurvedAnimation _morphCurve;

  @override
  void initState() {
    super.initState();
    _morph = AnimationController(
      vsync: this,
      duration: AppMotion.morph,
      value: widget.compact ? 1 : 0,
    );
    _morphCurve = CurvedAnimation(
      parent: _morph,
      curve: AppMotion.enter,
      reverseCurve: AppMotion.exit,
    );
    _morph.addStatusListener(_onMorphStatus);
  }

  void _onMorphStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed ||
        status == AnimationStatus.dismissed) {
      if (mounted) setState(() {});
    }
  }

  @override
  void didUpdateWidget(covariant MobileMiniPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.compact == oldWidget.compact) return;
    if (AppMotion.reduce(context)) {
      _morph.value = widget.compact ? 1 : 0;
      return;
    }
    if (widget.compact) {
      _morph.forward();
    } else {
      _morph.reverse();
    }
  }

  @override
  void dispose() {
    _morph.removeStatusListener(_onMorphStatus);
    _morphCurve.dispose();
    _morph.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final engine = ref.watch(audioEngineProvider);
    final ep = ref.watch(
      playbackSnapshotProvider.select(
        (s) => (s.value ?? engine.currentPlayback).episode,
      ),
    );
    final isPlaying = ref.watch(
      playbackSnapshotProvider.select(
        (s) => (s.value ?? engine.currentPlayback).isPlaying,
      ),
    );
    final view = View.of(context);
    final keyboardOpen = view.viewInsets.bottom / view.devicePixelRatio > 40;
    final visible = ep != null && !widget.hidden && !keyboardOpen;
    final ctrl = ref.read(playbackControllerProvider);
    final reduce = AppMotion.reduce(context);
    final settledCompact =
        widget.compact && !_morph.isAnimating && _morph.value >= 1;

    return RepaintBoundary(
      child: AnimatedSlide(
        offset: visible ? Offset.zero : const Offset(0, 1.3),
        duration: AppMotion.maybe(context, AppMotion.morph),
        curve: AppMotion.enter,
        child: AnimatedOpacity(
          opacity: visible ? 1.0 : 0.0,
          duration: AppMotion.maybe(context, AppMotion.close),
          curve: AppMotion.enter,
          child: ep == null
              ? const SizedBox.shrink()
              : Align(
                  alignment: Alignment.bottomRight,
                  child: Dismissible(
                    key: ValueKey('mini-dismiss-${ep.id}'),
                    direction: DismissDirection.horizontal,
                    onDismissed: (_) {
                      engine.stop();
                      AppToast.show(
                        context,
                        'Player dismissed',
                        icon: Icons.close_rounded,
                      );
                    },
                    background: const SizedBox.shrink(),
                    child: SizedBox(
                      width: settledCompact
                          ? 118
                          : MediaQuery.sizeOf(context).width,
                      height: 66,
                      child: AnimatedBuilder(
                        animation: _morphCurve,
                        builder: (context, _) {
                          final t = reduce
                              ? (widget.compact ? 1.0 : 0.0)
                              : _morphCurve.value;
                          return Stack(
                            alignment: Alignment.bottomRight,
                            children: [
                              if (t < 0.999)
                                IgnorePointer(
                                  ignoring: t > 0.45,
                                  child: Opacity(
                                    opacity: (1 - t).clamp(0.0, 1.0),
                                    child: Transform.translate(
                                      offset: Offset(0, 8 * t),
                                      child: _DockedBarChrome(
                                        theme: theme,
                                        onTap: widget.onTap,
                                        child: _DockedBarContent(
                                          episode: ep,
                                          isPlaying: isPlaying,
                                          onTogglePlay: ctrl.togglePlayPause,
                                          onSkipForward: ctrl.skipForward,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              if (t > 0.001)
                                IgnorePointer(
                                  ignoring: t < 0.45,
                                  child: Opacity(
                                    opacity: t.clamp(0.0, 1.0),
                                    child: Transform.translate(
                                      offset: Offset(10 * (1 - t), 8 * (1 - t)),
                                      child: Transform.scale(
                                        scale: 0.92 + (0.08 * t),
                                        alignment: Alignment.bottomRight,
                                        child: Padding(
                                          padding: const EdgeInsets.fromLTRB(
                                            0,
                                            0,
                                            14,
                                            10,
                                          ),
                                          child: _CompactPillChrome(
                                            theme: theme,
                                            onTap:
                                                widget.onExpand ?? widget.onTap,
                                            child: _CompactPillContent(
                                              episode: ep,
                                              isPlaying: isPlaying,
                                              onTogglePlay:
                                                  ctrl.togglePlayPause,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}

class _DockedBarChrome extends StatelessWidget {
  const _DockedBarChrome({
    required this.theme,
    required this.onTap,
    required this.child,
  });

  final ThemeData theme;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: theme.colorScheme.surface,
      child: InkWell(
        onTap: onTap,
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: theme.dividerColor)),
          ),
          child: SizedBox(
            width: MediaQuery.sizeOf(context).width,
            height: 56,
            child: child,
          ),
        ),
      ),
    );
  }
}

class _CompactPillChrome extends StatelessWidget {
  const _CompactPillChrome({
    required this.theme,
    required this.onTap,
    required this.child,
  });

  final ThemeData theme;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: theme.colorScheme.surface,
      elevation: 8,
      shadowColor: Colors.black.withValues(alpha: 0.28),
      shape: StadiumBorder(side: BorderSide(color: theme.dividerColor)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        customBorder: const StadiumBorder(),
        child: SizedBox(width: 104, height: 52, child: child),
      ),
    );
  }
}

class _CompactPillContent extends StatelessWidget {
  const _CompactPillContent({
    required this.episode,
    required this.isPlaying,
    required this.onTogglePlay,
  });

  final PlayableEpisode episode;
  final bool isPlaying;
  final VoidCallback onTogglePlay;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          PodcastArtwork(
            title: episode.podcastTitle,
            imageUrl: episode.artworkUrl,
            size: 36,
            borderRadius: 18,
          ),
          _CircularProgressPlayButton(
            isPlaying: isPlaying,
            onPressed: onTogglePlay,
          ),
        ],
      ),
    );
  }
}

class _CircularProgressPlayButton extends ConsumerWidget {
  const _CircularProgressPlayButton({
    required this.isPlaying,
    required this.onPressed,
  });

  final bool isPlaying;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final engine = ref.watch(audioEngineProvider);
    final snap =
        ref.watch(playbackSnapshotProvider).value ?? engine.currentPlayback;
    final dur = snap.duration ?? snap.episode?.duration ?? Duration.zero;
    final progress = dur.inMilliseconds > 0
        ? (snap.position.inMilliseconds / dur.inMilliseconds).clamp(0.0, 1.0)
        : 0.0;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onPressed,
      child: SizedBox(
        width: 38,
        height: 38,
        child: Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 34,
              height: 34,
              child: CircularProgressIndicator(
                value: progress,
                strokeWidth: 2.2,
                backgroundColor: theme.dividerColor,
                color: theme.colorScheme.primary,
              ),
            ),
            EditorialScaleFadeSwitcher(
              child: Icon(
                isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                key: ValueKey(isPlaying),
                size: 20,
                color: theme.colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DockedBarContent extends StatelessWidget {
  const _DockedBarContent({
    required this.episode,
    required this.isPlaying,
    required this.onTogglePlay,
    required this.onSkipForward,
  });

  final PlayableEpisode episode;
  final bool isPlaying;
  final VoidCallback onTogglePlay;
  final VoidCallback onSkipForward;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 6, 0),
            child: Row(
              children: [
                PodcastArtwork(
                  title: episode.podcastTitle,
                  imageUrl: episode.artworkUrl,
                  size: 38,
                  borderRadius: 8,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        episode.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 1),
                      _MiniPlayerSubtitle(podcastTitle: episode.podcastTitle),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: isPlaying ? 'Pause' : 'Play',
                  visualDensity: VisualDensity.compact,
                  onPressed: onTogglePlay,
                  icon: EditorialScaleFadeSwitcher(
                    child: Icon(
                      isPlaying
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                      key: ValueKey(isPlaying),
                    ),
                  ),
                ),
                if (!episode.isLive)
                  IconButton(
                    tooltip: 'Skip forward',
                    visualDensity: VisualDensity.compact,
                    onPressed: onSkipForward,
                    icon: const Icon(Icons.forward_30_rounded, size: 22),
                  ),
              ],
            ),
          ),
        ),
        const _MiniPlayerProgressBar(),
      ],
    );
  }
}

class _MiniPlayerSubtitle extends ConsumerWidget {
  const _MiniPlayerSubtitle({required this.podcastTitle});

  final String podcastTitle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final engine = ref.watch(audioEngineProvider);
    final snap =
        ref.watch(playbackSnapshotProvider).value ?? engine.currentPlayback;
    if (snap.episode?.isLive == true) {
      return Text(
        'Live radio',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
          fontSize: 12,
        ),
      );
    }
    final dur = snap.duration ?? snap.episode?.duration ?? Duration.zero;
    final left = dur > snap.position ? dur - snap.position : Duration.zero;
    final sub = dur.inMilliseconds > 0
        ? '$podcastTitle · ${formatDuration(left)} left'
        : podcastTitle;
    return Text(
      sub,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: theme.textTheme.bodySmall?.copyWith(
        color: theme.colorScheme.onSurfaceVariant,
        fontSize: 12,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    );
  }
}

class _MiniPlayerProgressBar extends ConsumerWidget {
  const _MiniPlayerProgressBar();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final engine = ref.watch(audioEngineProvider);
    final snap =
        ref.watch(playbackSnapshotProvider).value ?? engine.currentPlayback;
    final dur = snap.duration ?? snap.episode?.duration ?? Duration.zero;
    final progress = dur.inMilliseconds > 0
        ? (snap.position.inMilliseconds / dur.inMilliseconds).clamp(0.0, 1.0)
        : 0.0;
    return LinearProgressIndicator(value: progress, minHeight: 2);
  }
}
