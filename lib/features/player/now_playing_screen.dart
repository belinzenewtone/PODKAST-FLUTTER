import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/providers.dart';
import 'package:podcast_player/app/theme/app_motion.dart';
import 'package:podcast_player/app/theme/app_theme.dart';
import 'package:podcast_player/audio/models/playback_models.dart';
import 'package:podcast_player/audio/services/playback_controller.dart';
import 'package:podcast_player/core/utils/artwork_palette.dart';
import 'package:podcast_player/core/utils/formatters.dart';
import 'package:podcast_player/core/widgets/app_toast.dart';
import 'package:podcast_player/core/widgets/podcast_artwork.dart';
import 'package:podcast_player/data/radio/radio_library.dart';
import 'package:podcast_player/data/radio/radio_models.dart';
import 'package:podcast_player/features/player/player_sheets.dart';
import 'package:podcast_player/features/player/video_surface.dart';
export 'desktop_player_bar.dart';
export 'mobile_mini_player.dart';

/// Full-screen modal Now Playing view (mobile) and 380px side panel (desktop).
///
/// Uses an [AnimationController]-driven compositor transform for 120fps
/// swipe-down retraction (50% threshold) and isolates position ticks so the
/// album art and chapters never rebuild on playback timer ticks.
class NowPlayingView extends ConsumerStatefulWidget {
  const NowPlayingView({
    super.key,
    required this.onClose,
    this.isDesktopPanel = false,
  });

  final VoidCallback onClose;
  final bool isDesktopPanel;

  @override
  ConsumerState<NowPlayingView> createState() => _NowPlayingViewState();
}

class _NowPlayingViewState extends ConsumerState<NowPlayingView>
    with SingleTickerProviderStateMixin {
  /// 0.0 = fully open, 1.0 = fully retracted off bottom.
  late final AnimationController _sheetCtrl;
  int _slideDirection = 1;
  bool _closing = false;
  bool _opened = false;
  String? _paletteUrl;
  ArtworkPalette? _palette;

  void _syncPalette(String? artworkUrl) {
    if (_paletteUrl == artworkUrl) return;
    _paletteUrl = artworkUrl;
    final hit = ArtworkPalette.cached(artworkUrl);
    if (hit != null || artworkUrl == null || artworkUrl.isEmpty) {
      _palette = hit;
      return;
    }
    ArtworkPalette.extract(artworkUrl).then((extracted) {
      if (mounted && _paletteUrl == artworkUrl && extracted != null) {
        setState(() => _palette = extracted);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _sheetCtrl = AnimationController(
      vsync: this,
      value: widget.isDesktopPanel ? 0.0 : 1.0,
      duration: AppMotion.open,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_opened || widget.isDesktopPanel) return;
    _opened = true;
    if (AppMotion.reduce(context)) {
      _sheetCtrl.value = 0.0;
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _closing) return;
      _sheetCtrl.animateTo(
        0.0,
        duration: AppMotion.open,
        curve: AppMotion.enter,
      );
    });
  }

  @override
  void dispose() {
    _sheetCtrl.dispose();
    super.dispose();
  }

  Future<void> _retractAndClose() async {
    if (_closing) return;
    _closing = true;
    if (widget.isDesktopPanel) {
      widget.onClose();
      return;
    }
    if (AppMotion.reduce(context)) {
      _sheetCtrl.value = 1.0;
      if (mounted) widget.onClose();
      return;
    }
    final remaining = (1.0 - _sheetCtrl.value).clamp(0.2, 1.0);
    await _sheetCtrl.animateTo(
      1.0,
      duration: Duration(
        milliseconds: (AppMotion.close.inMilliseconds * remaining)
            .round()
            .clamp(180, AppMotion.close.inMilliseconds),
      ),
      curve: AppMotion.move,
    );
    if (mounted) widget.onClose();
  }

  void _onVerticalDragUpdate(DragUpdateDetails details) {
    if (widget.isDesktopPanel || _closing) return;
    final screenH = MediaQuery.sizeOf(context).height;
    if (screenH <= 0) return;
    _sheetCtrl.value = (_sheetCtrl.value + details.delta.dy / screenH).clamp(
      0.0,
      1.0,
    );
  }

  void _onVerticalDragEnd(DragEndDetails details) {
    if (widget.isDesktopPanel || _closing) return;
    // Retract ONLY if swiped halfway (50%+) down; otherwise glide back to full.
    if (_sheetCtrl.value >= 0.50) {
      _retractAndClose();
    } else {
      if (AppMotion.reduce(context)) {
        _sheetCtrl.value = 0.0;
        return;
      }
      final frac = _sheetCtrl.value.clamp(0.2, 1.0);
      _sheetCtrl.animateTo(
        0.0,
        duration: Duration(
          milliseconds: (AppMotion.open.inMilliseconds * frac).round().clamp(
            200,
            AppMotion.open.inMilliseconds,
          ),
        ),
        curve: AppMotion.move,
      );
    }
  }

  Future<void> _stepRadioStation(PlayableEpisode ep, int delta) async {
    final code = ref.read(radioLibraryProvider).countryCode;
    try {
      final list = await ref
          .read(radioBrowserServiceProvider)
          .fetchStationsByCountry(code);
      if (list.isEmpty || !mounted) return;
      final uuid = ep.id.startsWith('radio:') ? ep.id.substring(6) : ep.id;
      final idx = list.indexWhere((s) => s.stationUuid == uuid);
      final nextIdx = idx < 0
          ? 0
          : (idx + delta + list.length) % list.length;
      final target = list[nextIdx];
      setState(() => _slideDirection = delta >= 0 ? 1 : -1);
      await ref
          .read(playbackControllerProvider)
          .playLiveStation(
            stationId: target.stationUuid,
            name: target.name,
            streamUrl: target.streamUrl,
            location: target.locationLine,
            artworkUrl: target.faviconUrl,
          );
      if (mounted) {
        AppToast.show(context, 'Tuned to ${target.name}');
      }
    } catch (_) {
      if (mounted) {
        AppToast.show(context, 'Could not switch station', isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final engine = ref.watch(audioEngineProvider);

    // Watch ONLY episode & playing/speed state here â€” NOT position ticks!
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
    final speed = ref.watch(
      playbackSnapshotProvider.select(
        (s) => (s.value ?? engine.currentPlayback).speed,
      ),
    );
    final sleep =
        ref.watch(sleepTimerProvider).value ??
        ref.read(playbackControllerProvider).sleepTimer;
    final mediaMode = ref.watch(mediaDisplayModeProvider);
    final ctrl = ref.read(playbackControllerProvider);

    _syncPalette(ep?.artworkUrl);
    final isDark = theme.brightness == Brightness.dark;
    final topTint = _palette != null
        ? (isDark ? _palette!.darkSurfaceTint : _palette!.lightSurfaceTint)
        : theme.scaffoldBackgroundColor;
    final showVideo =
        (ep?.hasVideo ?? false) && mediaMode == MediaDisplayMode.video;

    final inner = ep == null
        ? Scaffold(
            appBar: AppBar(
              leading: IconButton(
                onPressed: _retractAndClose,
                icon: const Icon(Icons.close),
              ),
              title: const Text('Now playing'),
            ),
            body: const EmptyStateView(
              icon: Icons.headphones_outlined,
              title: 'Nothing playing',
              message: 'Pick an episode from your library or Discover.',
            ),
          )
        : AnimatedContainer(
            duration: AppMotion.maybe(
              context,
              AppMotion.expand,
            ),
            curve: AppMotion.move,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0.0, 0.55, 1.0],
                colors: [
                  topTint,
                  theme.scaffoldBackgroundColor,
                  theme.scaffoldBackgroundColor,
                ],
              ),
            ),
            child: Scaffold(
              backgroundColor: Colors.transparent,
              appBar: AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                scrolledUnderElevation: 0,
                leading: IconButton(
                  tooltip: 'Close',
                  onPressed: _retractAndClose,
                  icon: Icon(
                    widget.isDesktopPanel
                        ? Icons.close_rounded
                        : Icons.keyboard_arrow_down_rounded,
                  ),
                ),
                centerTitle: true,
                title: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (!widget.isDesktopPanel)
                      Container(
                        width: 36,
                        height: 4,
                        margin: const EdgeInsets.only(bottom: 6),
                        decoration: BoxDecoration(
                          color: theme.dividerColor,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    if (ep.isLive)
                      Text(
                        'LIVE RADIO',
                        style: theme.textTheme.labelSmall?.copyWith(
                          letterSpacing: 1.0,
                          fontWeight: FontWeight.w700,
                        ),
                      )
                    else if (ep.hasVideo)
                      AudioVideoModeToggle(
                        mode: mediaMode,
                        onChanged: (m) => ref
                            .read(mediaDisplayModeProvider.notifier)
                            .setMode(m),
                      )
                    else
                      Text(
                        'NOW PLAYING',
                        style: theme.textTheme.labelSmall?.copyWith(
                          letterSpacing: 1.0,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                  ],
                ),
                actions: [
                  if (ep.isLive)
                    _SaveStationAction(episode: ep)
                  else
                    _StarEpisodeAction(episodeId: ep.id),
                ],
              ),
              body: ListView(
                physics: widget.isDesktopPanel
                    ? null
                    : const ClampingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
                children: [
                  Center(
                    child: AnimatedSwitcher(
                      duration: AppMotion.expand,
                      switchInCurve: AppMotion.enter,
                      switchOutCurve: AppMotion.exit,
                      child: showVideo
                          ? PodcastVideoSurface(
                              key: ValueKey('np-vid-${ep.id}'),
                              episode: ep,
                              height: widget.isDesktopPanel ? 210 : 240,
                            )
                          : _ArtworkHero(
                              key: const ValueKey('np-art-mode'),
                              episode: ep,
                              isPlaying: isPlaying,
                              size: widget.isDesktopPanel
                                  ? 230
                                  : (MediaQuery.sizeOf(context).width - 48)
                                        .clamp(240.0, 328.0),
                              slideDirection: _slideDirection,
                            ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  AnimatedSwitcher(
                    duration: AppMotion.expand,
                    switchInCurve: AppMotion.enter,
                    switchOutCurve: AppMotion.exit,
                    transitionBuilder: (child, anim) {
                      final isIncoming =
                          child.key == ValueKey('np-meta-${ep.id}');
                      final beginDx = isIncoming
                          ? 0.08 * _slideDirection
                          : -0.08 * _slideDirection;
                      return FadeTransition(
                        opacity: anim,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: Offset(beginDx, 0),
                            end: Offset.zero,
                          ).animate(anim),
                          child: child,
                        ),
                      );
                    },
                    child: SizedBox(
                      key: ValueKey('np-meta-${ep.id}'),
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: ep.isLive
                            ? CrossAxisAlignment.center
                            : CrossAxisAlignment.start,
                        children: [
                          Text(
                            ep.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            textAlign: ep.isLive
                                ? TextAlign.center
                                : TextAlign.start,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontFamily: AppTokens.serifFamily,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            ep.podcastTitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: ep.isLive
                                ? TextAlign.center
                                : TextAlign.start,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (!widget.isDesktopPanel) ...[
                    const SizedBox(height: 20),
                    const _SeekBarSection(),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: ep.isLive
                          ? MainAxisAlignment.spaceEvenly
                          : MainAxisAlignment.spaceBetween,
                      children: [
                        if (ep.isLive)
                          IconButton(
                            tooltip: 'Previous station',
                            iconSize: 28,
                            onPressed: () => _stepRadioStation(ep, -1),
                            icon: const Icon(Icons.skip_previous_rounded),
                          ),
                        if (!ep.isLive)
                          IconButton(
                            tooltip: 'Previous',
                            iconSize: 26,
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(
                              minWidth: 44,
                              minHeight: 44,
                            ),
                            onPressed: () async {
                              setState(() => _slideDirection = -1);
                              final moved = await ctrl.playPrevious();
                              if (!moved && context.mounted) {
                                AppToast.show(context, 'Start of episode');
                              }
                            },
                            icon: const Icon(Icons.skip_previous_rounded),
                          ),
                        if (!ep.isLive)
                          IconButton(
                            tooltip: 'Skip back',
                            iconSize: 30,
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(
                              minWidth: 48,
                              minHeight: 48,
                            ),
                            onPressed: ctrl.skipBackward,
                            icon: const Icon(Icons.replay_10_rounded),
                          ),
                        SizedBox(
                          width: 68,
                          height: 68,
                          child: IconButton.filled(
                            tooltip: isPlaying ? 'Pause' : 'Play',
                            iconSize: 36,
                            padding: EdgeInsets.zero,
                            onPressed: ctrl.togglePlayPause,
                            icon: AnimatedSwitcher(
                              duration: AppMotion.fade,
                              transitionBuilder: (child, anim) =>
                                  ScaleTransition(
                                    scale: anim,
                                    child: FadeTransition(
                                      opacity: anim,
                                      child: child,
                                    ),
                                  ),
                              child: Icon(
                                isPlaying
                                    ? Icons.pause_rounded
                                    : Icons.play_arrow_rounded,
                                key: ValueKey(isPlaying),
                              ),
                            ),
                          ),
                        ),
                        if (ep.isLive)
                          IconButton(
                            tooltip: 'Next station',
                            iconSize: 28,
                            onPressed: () => _stepRadioStation(ep, 1),
                            icon: const Icon(Icons.skip_next_rounded),
                          ),
                        if (!ep.isLive)
                          IconButton(
                            tooltip: 'Skip forward',
                            iconSize: 30,
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(
                              minWidth: 48,
                              minHeight: 48,
                            ),
                            onPressed: ctrl.skipForward,
                            icon: const Icon(Icons.forward_30_rounded),
                          ),
                        if (!ep.isLive)
                          IconButton(
                            tooltip: 'Next episode',
                            iconSize: 26,
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(
                              minWidth: 44,
                              minHeight: 44,
                            ),
                            onPressed: () async {
                              setState(() => _slideDirection = 1);
                              final moved = await ctrl.playNextInQueue();
                              if (!moved && context.mounted) {
                                AppToast.show(context, 'No next episode');
                              }
                            },
                            icon: const Icon(Icons.skip_next_rounded),
                          ),
                      ],
                    ),
                    if (ep.isLive) ...[
                      const SizedBox(height: 18),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          TextButton.icon(
                            onPressed: () => showSleepTimerSheet(context, ref),
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              foregroundColor: sleep.isActive
                                  ? theme.colorScheme.primary
                                  : theme.colorScheme.onSurfaceVariant,
                            ),
                            icon: const Icon(Icons.bedtime_outlined, size: 19),
                            label: Text(
                              sleep.remaining != null
                                  ? formatDuration(sleep.remaining)
                                  : 'Sleep',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                fontFeatures: [FontFeature.tabularFigures()],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      _MoreCountryStationsButton(
                        currentEpisode: ep,
                        onSelectStation: (station) {
                          setState(() => _slideDirection = 1);
                          ctrl.playLiveStation(
                            stationId: station.stationUuid,
                            name: station.name,
                            streamUrl: station.streamUrl,
                            location: station.locationLine,
                            artworkUrl: station.faviconUrl,
                          );
                        },
                      ),
                    ],
                    if (ep.isLive && widget.isDesktopPanel) ...[
                    const SizedBox(height: 16),
                    _MoreCountryStationsButton(
                      currentEpisode: ep,
                      onSelectStation: (station) {
                        setState(() => _slideDirection = 1);
                        ctrl.playLiveStation(
                          stationId: station.stationUuid,
                          name: station.name,
                          streamUrl: station.streamUrl,
                          location: station.locationLine,
                          artworkUrl: station.faviconUrl,
                        );
                      },
                    ),
                  ],
                  if (!ep.isLive) ...[
                      const SizedBox(height: 24),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: TextButton(
                                onPressed: () => showSpeedSheet(context, ref),
                                style: TextButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 8,
                                  ),
                                  minimumSize: const Size(44, 40),
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  foregroundColor: (speed - 1.0).abs() > 0.01
                                      ? theme.colorScheme.primary
                                      : theme.colorScheme.onSurface,
                                ),
                                child: Text(
                                  '${formatSpeed(speed)}Ã—',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                    fontFeatures: [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                tooltip: 'Add bookmark at current time',
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(
                                  minWidth: 44,
                                  minHeight: 44,
                                ),
                                onPressed: () => showAddBookmarkSheet(
                                  context,
                                  ref,
                                  episodeId: ep.id,
                                  position: engine.currentPlayback.position,
                                ),
                                icon: Icon(
                                  Icons.bookmark_border_rounded,
                                  size: 22,
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                              if (ep.transcriptUrl != null) ...[
                                const SizedBox(width: 6),
                                IconButton(
                                  tooltip: 'Transcript',
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(
                                    minWidth: 44,
                                    minHeight: 44,
                                  ),
                                  onPressed: () => showTranscriptSheet(
                                    context,
                                    episodeId: ep.id,
                                    transcriptUrl: ep.transcriptUrl!,
                                    mimeType: ep.transcriptMimeType,
                                  ),
                                  icon: Icon(
                                    Icons.subtitles_outlined,
                                    size: 22,
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ],
                          ),
                          Expanded(
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: TextButton.icon(
                                onPressed: () =>
                                    showSleepTimerSheet(context, ref),
                                style: TextButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 8,
                                  ),
                                  minimumSize: const Size(44, 40),
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  foregroundColor: sleep.isActive
                                      ? theme.colorScheme.primary
                                      : theme.colorScheme.onSurfaceVariant,
                                ),
                                icon: const Icon(
                                  Icons.bedtime_outlined,
                                  size: 19,
                                ),
                                label: Text(
                                  sleep.mode == SleepTimerMode.endOfChapter
                                      ? 'End of ch'
                                      : sleep.mode ==
                                            SleepTimerMode.endOfEpisode
                                      ? 'End of ep'
                                      : sleep.remaining != null
                                      ? formatDuration(sleep.remaining)
                                      : 'Sleep',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    fontFeatures: [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ] else if (!ep.isLive) ...[
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        OutlinedButton.icon(
                          onPressed: () => showAddBookmarkSheet(
                            context,
                            ref,
                            episodeId: ep.id,
                            position: engine.currentPlayback.position,
                          ),
                          icon: const Icon(
                            Icons.bookmark_add_outlined,
                            size: 18,
                          ),
                          label: const Text('Bookmark'),
                        ),
                        if (ep.transcriptUrl != null)
                          OutlinedButton.icon(
                            onPressed: () => showTranscriptSheet(
                              context,
                              episodeId: ep.id,
                              transcriptUrl: ep.transcriptUrl!,
                              mimeType: ep.transcriptMimeType,
                            ),
                            icon: const Icon(
                              Icons.subtitles_outlined,
                              size: 18,
                            ),
                            label: const Text('Transcript'),
                          ),
                      ],
                    ),
                  ],
                  if (ep.isLive && widget.isDesktopPanel) ...[
                    const SizedBox(height: 16),
                    _MoreCountryStationsButton(
                      currentEpisode: ep,
                      onSelectStation: (station) {
                        setState(() => _slideDirection = 1);
                        ctrl.playLiveStation(
                          stationId: station.stationUuid,
                          name: station.name,
                          streamUrl: station.streamUrl,
                          location: station.locationLine,
                          artworkUrl: station.faviconUrl,
                        );
                      },
                    ),
                  ],
                  if (!ep.isLive) ...[
                    const SizedBox(height: 20),
                    _ChaptersSection(episodeId: ep.id),
                    _BookmarksSection(episodeId: ep.id),
                  ],
                ],
              ),
            ),
          );

    if (widget.isDesktopPanel) return inner;

    final repaintedChild = RepaintBoundary(child: inner);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _retractAndClose();
      },
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onVerticalDragUpdate: _onVerticalDragUpdate,
        onVerticalDragEnd: _onVerticalDragEnd,
        child: AnimatedBuilder(
          animation: _sheetCtrl,
          child: repaintedChild,
          builder: (context, child) {
            final t = _sheetCtrl.value;
            final scrimOpacity = ((1.0 - t) * 0.55).clamp(0.0, 0.55);
            final sheet = ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(22),
              ),
              child: child,
            );
            return Stack(
              children: [
                Positioned.fill(
                  child: IgnorePointer(
                    child: ColoredBox(
                      color: Colors.black.withValues(alpha: scrimOpacity),
                    ),
                  ),
                ),
                FractionalTranslation(translation: Offset(0, t), child: sheet),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// GPU-composited album artwork with smooth pause/play scale & directional
/// episode transitions (never rebuilt on playback position ticks).
class _ArtworkHero extends StatelessWidget {
  const _ArtworkHero({
    super.key,
    required this.episode,
    required this.isPlaying,
    required this.size,
    required this.slideDirection,
  });

  final PlayableEpisode episode;
  final bool isPlaying;
  final double size;
  final int slideDirection;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedScale(
        scale: isPlaying ? 1.0 : 0.93,
        duration: AppMotion.expand,
        curve: AppMotion.move,
        child: AnimatedSwitcher(
          duration: AppMotion.expand,
          switchInCurve: AppMotion.enter,
          switchOutCurve: AppMotion.exit,
          transitionBuilder: (child, anim) {
            final isIncoming = child.key == ValueKey('np-art-${episode.id}');
            final beginDx = isIncoming
                ? 0.16 * slideDirection
                : -0.16 * slideDirection;
            return FadeTransition(
              opacity: anim,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: Offset(beginDx, 0),
                  end: Offset.zero,
                ).animate(anim),
                child: child,
              ),
            );
          },
          child: PodcastArtwork(
            key: ValueKey('np-art-${episode.id}'),
            title: episode.podcastTitle,
            imageUrl: episode.artworkUrl,
            size: size,
            borderRadius: 22,
          ),
        ),
      ),
    );
  }
}

/// Isolated seek bar + timestamps so 5Hz position ticks only repaint this small widget.
class _SeekBarSection extends ConsumerWidget {
  const _SeekBarSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final engine = ref.watch(audioEngineProvider);
    final snap =
        ref.watch(playbackSnapshotProvider).value ?? engine.currentPlayback;
    final ctrl = ref.read(playbackControllerProvider);
    final live = snap.episode?.isLive == true;
    final dur = snap.duration ?? snap.episode?.duration ?? Duration.zero;
    final maxMs = dur.inMilliseconds > 0 ? dur.inMilliseconds.toDouble() : 1.0;
    final posMs = snap.position.inMilliseconds.toDouble().clamp(0.0, maxMs);

    final theme = Theme.of(context);
    if (live) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Text(
          'LIVE',
          textAlign: TextAlign.center,
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.4,
          ),
        ),
      );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SliderTheme(
          data: theme.sliderTheme.copyWith(
            trackHeight: 3.5,
            trackShape: const RectangularSliderTrackShape(),
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6.5),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
            padding: const EdgeInsets.symmetric(vertical: 8),
          ),
          child: Slider(
            value: posMs,
            max: maxMs,
            onChanged: dur.inMilliseconds > 0
                ? (v) => ctrl.seek(Duration(milliseconds: v.round()))
                : null,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              formatDuration(snap.position),
              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: 12,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            Text(
              '-${formatDuration(dur - snap.position)}',
              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: 12,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Reactive chapters list with per-chapter skip checkboxes (uncheck to auto-skip).
class _ChaptersSection extends ConsumerWidget {
  const _ChaptersSection({required this.episodeId});

  final String episodeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final chapters =
        ref.watch(episodeChaptersProvider(episodeId)).value ?? const [];
    if (chapters.isEmpty) return const SizedBox.shrink();

    final ctrl = ref.read(playbackControllerProvider);
    final epRepo = ref.read(episodeRepositoryProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'CHAPTERS',
              style: theme.textTheme.labelSmall?.copyWith(
                letterSpacing: 1.0,
                fontWeight: FontWeight.w700,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            Text(
              'Uncheck to auto-skip',
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ...chapters.map(
          (ch) => ListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            leading: Checkbox(
              value: !ch.isSkipped,
              visualDensity: VisualDensity.compact,
              onChanged: (checked) {
                epRepo.setChapterSkipped(
                  episodeId,
                  ch.index,
                  isSkipped: !(checked ?? true),
                );
              },
            ),
            title: Text(
              ch.title,
              style: TextStyle(
                decoration: ch.isSkipped ? TextDecoration.lineThrough : null,
                color: ch.isSkipped
                    ? theme.colorScheme.onSurfaceVariant
                    : theme.colorScheme.onSurface,
              ),
            ),
            trailing: Text(
              formatDuration(ch.start),
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            onTap: () => ctrl.seek(ch.start),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

class _BookmarksSection extends ConsumerWidget {
  const _BookmarksSection({required this.episodeId});

  final String episodeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final bookmarks =
        ref.watch(episodeBookmarksProvider(episodeId)).value ?? const [];
    if (bookmarks.isEmpty) return const SizedBox.shrink();

    final ctrl = ref.read(playbackControllerProvider);
    final epRepo = ref.read(episodeRepositoryProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'BOOKMARKS',
          style: theme.textTheme.labelSmall?.copyWith(
            letterSpacing: 1.0,
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 6),
        ...bookmarks.map(
          (bm) => ListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            leading: Text(
              formatDuration(bm.position),
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w700,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            title: Text(
              bm.note ?? 'Bookmark at ${formatDuration(bm.position)}',
            ),
            trailing: IconButton(
              tooltip: 'Delete bookmark',
              icon: const Icon(Icons.delete_outline_rounded, size: 18),
              onPressed: () => epRepo.deleteBookmark(bm.id),
            ),
            onTap: () => ctrl.seek(bm.position),
          ),
        ),
      ],
    );
  }
}

class _MoreCountryStationsButton extends ConsumerWidget {
  const _MoreCountryStationsButton({
    required this.currentEpisode,
    required this.onSelectStation,
  });

  final PlayableEpisode currentEpisode;
  final ValueChanged<RadioStation> onSelectStation;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final countryCode = ref.watch(radioLibraryProvider).countryCode;
    final label = countryCode == 'ALL'
        ? 'More live stations'
        : 'More stations in $countryCode';

    return Center(
      child: Material(
        color: theme.colorScheme.surface.withValues(alpha: 0.72),
        shape: StadiumBorder(side: BorderSide(color: theme.dividerColor)),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => _openSheet(context, ref, countryCode),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: theme.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(width: 6),
                Icon(
                  Icons.keyboard_arrow_up_rounded,
                  size: 18,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openSheet(
    BuildContext context,
    WidgetRef ref,
    String countryCode,
  ) async {
    final service = ref.read(radioBrowserServiceProvider);
    final currentUuid = currentEpisode.id.startsWith('radio:')
        ? currentEpisode.id.substring(6)
        : currentEpisode.id;

    await showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.62,
        minChildSize: 0.4,
        maxChildSize: 0.88,
        builder: (ctx, scrollCtrl) => FutureBuilder<List<RadioStation>>(
          future: service.fetchStationsByCountry(countryCode),
          builder: (ctx, snap) {
            final theme = Theme.of(ctx);
            if (!snap.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final stations = snap.data!;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                  child: Text(
                    countryCode == 'ALL'
                        ? 'Live stations'
                        : 'Stations in $countryCode',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: ListView.separated(
                    controller: scrollCtrl,
                    itemCount: stations.length,
                    separatorBuilder: (_, _) =>
                        const Divider(height: 1, indent: 74, endIndent: 20),
                    itemBuilder: (_, i) {
                      final st = stations[i];
                      final isCurrent = st.stationUuid == currentUuid;
                      return ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 4,
                        ),
                        leading: PodcastArtwork(
                          title: st.name,
                          imageUrl: st.faviconUrl,
                          size: 44,
                          borderRadius: 10,
                        ),
                        title: Text(
                          st.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleSmall?.copyWith(
                            color: isCurrent
                                ? theme.colorScheme.primary
                                : theme.colorScheme.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        subtitle: Text(
                          st.locationLine,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall,
                        ),
                        trailing: isCurrent
                            ? Text(
                                'LIVE',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: theme.colorScheme.primary,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.0,
                                ),
                              )
                            : null,
                        onTap: () {
                          Navigator.pop(ctx);
                          onSelectStation(st);
                        },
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
  }
}

class _SaveStationAction extends ConsumerWidget {
  const _SaveStationAction({required this.episode});

  final PlayableEpisode episode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final uuid = episode.id.startsWith('radio:')
        ? episode.id.substring(6)
        : episode.id;
    final fav = ref.watch(radioLibraryProvider).isFavorite(uuid);
    return IconButton(
      tooltip: fav ? 'Remove saved' : 'Save station',
      onPressed: () async {
        final saved = await ref
            .read(radioLibraryProvider.notifier)
            .toggleFavorite(
              RadioStation(
                stationUuid: uuid,
                name: episode.title,
                streamUrl: episode.audioUrl,
                countryCode: '',
                countryName: episode.podcastTitle,
                faviconUrl: episode.artworkUrl,
              ),
            );
        if (context.mounted) {
          AppToast.show(
            context,
            saved ? 'Station saved' : 'Removed from saved',
          );
        }
      },
      icon: Icon(
        fav ? Icons.favorite_rounded : Icons.favorite_border,
        color: fav ? Theme.of(context).colorScheme.primary : null,
      ),
    );
  }
}

class _StarEpisodeAction extends ConsumerWidget {
  const _StarEpisodeAction({required this.episodeId});

  final String episodeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final starred = ref.watch(
      starredEpisodesProvider.select(
        (list) => list.value?.any((e) => e.id == episodeId) ?? false,
      ),
    );
    return IconButton(
      tooltip: starred ? 'Remove star' : 'Star episode',
      onPressed: () async {
        await ref
            .read(episodeRepositoryProvider)
            .setEpisodeStarred(episodeId, isStarred: !starred);
        if (context.mounted) {
          AppToast.show(
            context,
            starred ? 'Removed star' : 'Episode starred',
            icon: Icons.star_rounded,
          );
        }
      },
      icon: Icon(
        starred ? Icons.star_rounded : Icons.star_outline_rounded,
        color: starred ? Theme.of(context).colorScheme.primary : null,
      ),
    );
  }
}

