import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/providers.dart';
import 'package:podcast_player/app/theme/app_motion.dart';
import 'package:podcast_player/audio/models/playback_models.dart';
import 'package:video_player/video_player.dart';

/// YouTube Music-style compact segmented pill for toggling between
/// Audio (artwork) and Video playback without interrupting audio.
class AudioVideoModeToggle extends StatelessWidget {
  const AudioVideoModeToggle({
    super.key,
    required this.mode,
    required this.onChanged,
  });

  final MediaDisplayMode mode;
  final ValueChanged<MediaDisplayMode> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isVideo = mode == MediaDisplayMode.video;
    final bg = theme.colorScheme.surfaceContainerHighest.withValues(
      alpha: 0.85,
    );
    final activeBg = theme.colorScheme.onSurface;
    final activeFg = theme.colorScheme.surface;
    final inactiveFg = theme.colorScheme.onSurfaceVariant;

    return Container(
      height: 32,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: theme.dividerColor.withValues(alpha: 0.6)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _PillSegment(
            label: 'Audio',
            selected: !isVideo,
            activeBg: activeBg,
            activeFg: activeFg,
            inactiveFg: inactiveFg,
            onTap: () => onChanged(MediaDisplayMode.audio),
          ),
          _PillSegment(
            label: 'Video',
            selected: isVideo,
            activeBg: activeBg,
            activeFg: activeFg,
            inactiveFg: inactiveFg,
            onTap: () => onChanged(MediaDisplayMode.video),
          ),
        ],
      ),
    );
  }
}

class _PillSegment extends StatelessWidget {
  const _PillSegment({
    required this.label,
    required this.selected,
    required this.activeBg,
    required this.activeFg,
    required this.inactiveFg,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final Color activeBg;
  final Color activeFg;
  final Color inactiveFg;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppMotion.fade,
        curve: AppMotion.move,
        padding: const EdgeInsets.symmetric(horizontal: 13),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? activeBg : Colors.transparent,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: selected ? activeFg : inactiveFg,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

/// Synced muted video surface for video podcast episodes.
///
/// Audio remains owned by [AudioEngine] (`just_audio` + `audio_service`), so
/// toggling between Audio and Video is seamless with zero audio hiccup and full
/// background / lock-screen playback continuity.
class PodcastVideoSurface extends ConsumerStatefulWidget {
  const PodcastVideoSurface({
    super.key,
    required this.episode,
    required this.height,
  });

  final PlayableEpisode episode;
  final double height;

  @override
  ConsumerState<PodcastVideoSurface> createState() =>
      _PodcastVideoSurfaceState();
}

class _PodcastVideoSurfaceState extends ConsumerState<PodcastVideoSurface> {
  VideoPlayerController? _controller;
  bool _initializing = true;
  String? _error;

  bool get _isPlatformSupported =>
      !kIsWeb && (Platform.isAndroid || Platform.isIOS || Platform.isMacOS);

  @override
  void initState() {
    super.initState();
    _initVideo();
  }

  @override
  void didUpdateWidget(covariant PodcastVideoSurface oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.episode.videoUrl != widget.episode.videoUrl ||
        oldWidget.episode.id != widget.episode.id) {
      _disposeController();
      _initVideo();
    }
  }

  Future<void> _initVideo() async {
    final videoUrl = widget.episode.videoUrl;
    if (videoUrl == null || videoUrl.isEmpty) {
      setState(() {
        _initializing = false;
        _error = 'No video stream available for this episode.';
      });
      return;
    }

    if (!_isPlatformSupported) {
      setState(() {
        _initializing = false;
        _error = 'Inline video playback is supported on Android and iOS.';
      });
      return;
    }

    setState(() {
      _initializing = true;
      _error = null;
    });

    try {
      final VideoPlayerController ctrl;
      if (videoUrl.startsWith('file://')) {
        ctrl = VideoPlayerController.file(
          File(Uri.parse(videoUrl).toFilePath()),
        );
      } else {
        ctrl = VideoPlayerController.networkUrl(Uri.parse(videoUrl));
      }
      _controller = ctrl;
      await ctrl.initialize();
      await ctrl.setVolume(0.0); // Audio is owned by AudioEngine.
      final snap = ref.read(audioEngineProvider).currentPlayback;
      await ctrl.setPlaybackSpeed(snap.speed.clamp(0.5, 3.0));
      await ctrl.seekTo(snap.position);
      if (snap.isPlaying) {
        await ctrl.play();
      }
      if (mounted) {
        setState(() => _initializing = false);
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _initializing = false;
          _error = 'Could not load video stream. Audio continues playing.';
        });
      }
    }
  }

  void _syncWithPlayback(PlaybackSnapshot snap) {
    final ctrl = _controller;
    if (ctrl == null || !ctrl.value.isInitialized) return;
    if (snap.episode?.id != widget.episode.id) return;

    if ((ctrl.value.playbackSpeed - snap.speed).abs() > 0.04) {
      ctrl.setPlaybackSpeed(snap.speed.clamp(0.5, 3.0));
    }

    final driftMs = (ctrl.value.position - snap.position).inMilliseconds.abs();
    if (driftMs > 750) {
      ctrl.seekTo(snap.position);
    }

    if (snap.isPlaying && !ctrl.value.isPlaying) {
      ctrl.play();
    } else if (!snap.isPlaying && ctrl.value.isPlaying) {
      ctrl.pause();
    }
  }

  void _disposeController() {
    _controller?.dispose();
    _controller = null;
  }

  @override
  void dispose() {
    _disposeController();
    super.dispose();
  }

  void _openFullscreen() {
    final ctrl = _controller;
    if (ctrl == null || !ctrl.value.isInitialized) return;
    Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute<void>(
        builder: (_) => _FullscreenVideoPage(controller: ctrl),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    ref.listen<AsyncValue<PlaybackSnapshot>>(playbackSnapshotProvider, (
      _,
      next,
    ) {
      final snap = next.value;
      if (snap != null) _syncWithPlayback(snap);
    });

    final ctrl = _controller;

    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Container(
        height: widget.height,
        width: double.infinity,
        color: Colors.black,
        child: _initializing
            ? const Center(child: CircularProgressIndicator())
            : _error != null || ctrl == null || !ctrl.value.isInitialized
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.videocam_off_outlined,
                        color: Colors.white70,
                        size: 32,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _error ?? 'Video unavailable',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : Stack(
                alignment: Alignment.center,
                children: [
                  Center(
                    child: AspectRatio(
                      aspectRatio: ctrl.value.aspectRatio > 0
                          ? ctrl.value.aspectRatio
                          : 16 / 9,
                      child: VideoPlayer(ctrl),
                    ),
                  ),
                  Positioned(
                    right: 10,
                    bottom: 10,
                    child: IconButton.filledTonal(
                      tooltip: 'Fullscreen video',
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.black54,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: _openFullscreen,
                      icon: const Icon(Icons.fullscreen_rounded, size: 20),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _FullscreenVideoPage extends ConsumerWidget {
  const _FullscreenVideoPage({required this.controller});

  final VideoPlayerController controller;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ctrl = ref.read(playbackControllerProvider);
    final engine = ref.watch(audioEngineProvider);
    final isPlaying = ref.watch(
      playbackSnapshotProvider.select(
        (s) => (s.value ?? engine.currentPlayback).isPlaying,
      ),
    );
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Center(
              child: AspectRatio(
                aspectRatio: controller.value.aspectRatio > 0
                    ? controller.value.aspectRatio
                    : 16 / 9,
                child: VideoPlayer(controller),
              ),
            ),
            Positioned(
              top: 12,
              left: 12,
              child: IconButton.filledTonal(
                style: IconButton.styleFrom(
                  backgroundColor: Colors.black54,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.fullscreen_exit_rounded),
              ),
            ),
            Positioned(
              bottom: 20,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton.filledTonal(
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.black54,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: ctrl.skipBackward,
                    icon: const Icon(Icons.replay_10_rounded),
                  ),
                  const SizedBox(width: 16),
                  IconButton.filled(
                    onPressed: ctrl.togglePlayPause,
                    icon: Icon(
                      isPlaying
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                    ),
                  ),
                  const SizedBox(width: 16),
                  IconButton.filledTonal(
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.black54,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: ctrl.skipForward,
                    icon: const Icon(Icons.forward_30_rounded),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
