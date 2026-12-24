import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/providers.dart';
import 'package:podcast_player/app/theme/app_motion.dart';
import 'package:podcast_player/audio/services/playback_controller.dart';
import 'package:podcast_player/core/utils/formatters.dart';
import 'package:podcast_player/core/widgets/app_toast.dart';
import 'package:podcast_player/core/widgets/editorial_controls.dart';
import 'package:podcast_player/domain/models/podcast_models.dart';

/// Editorial 3×2 selectable speed picker (0.5× – 3.0× in 0.5× steps, no slider).
Future<void> showSpeedSheet(BuildContext context, WidgetRef ref) {
  return showModalBottomSheet<void>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => const _SpeedSheetBody(),
  );
}

class _SpeedSheetBody extends ConsumerWidget {
  const _SpeedSheetBody();

  static const _steps = [0.5, 1.0, 1.5, 2.0, 2.5, 3.0];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final engine = ref.watch(audioEngineProvider);
    final speed = ref.watch(
      playbackSnapshotProvider.select(
        (s) => (s.value ?? engine.currentPlayback).speed,
      ),
    );
    final ctrl = ref.read(playbackControllerProvider);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Playback speed',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${formatSpeed(speed)}×',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: theme.colorScheme.primary,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _steps.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 2.1,
              ),
              itemBuilder: (_, i) {
                final p = _steps[i];
                final selected = (speed - p).abs() < 0.05;
                return Material(
                  color: selected
                      ? theme.colorScheme.primaryContainer
                      : theme.colorScheme.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: BorderSide(
                      color: selected
                          ? theme.colorScheme.primary
                          : theme.dividerColor,
                      width: selected ? 1.5 : 1,
                    ),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () {
                      ctrl.setSpeed(p);
                      Navigator.of(context).pop();
                    },
                    child: Center(
                      child: Text(
                        '${p.toStringAsFixed(1)}×',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: selected
                              ? theme.colorScheme.primary
                              : theme.colorScheme.onSurface,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Drops a timestamped bookmark at [position] with an optional note.
Future<void> showAddBookmarkSheet(
  BuildContext context,
  WidgetRef ref, {
  required String episodeId,
  required Duration position,
}) {
  return showModalBottomSheet<void>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (ctx) =>
        _AddBookmarkSheet(episodeId: episodeId, position: position),
  );
}

class _AddBookmarkSheet extends ConsumerStatefulWidget {
  const _AddBookmarkSheet({required this.episodeId, required this.position});

  final String episodeId;
  final Duration position;

  @override
  ConsumerState<_AddBookmarkSheet> createState() => _AddBookmarkSheetState();
}

class _AddBookmarkSheetState extends ConsumerState<_AddBookmarkSheet> {
  final _noteCtrl = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _noteCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving) return;
    setState(() => _saving = true);
    await ref
        .read(episodeRepositoryProvider)
        .addBookmark(
          episodeId: widget.episodeId,
          position: widget.position,
          note: _noteCtrl.text,
        );
    if (mounted) {
      Navigator.pop(context);
      AppToast.show(
        context,
        'Bookmarked at ${formatDuration(widget.position)}',
        icon: Icons.bookmark_added_rounded,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20, 4, 20, 24 + bottomInset),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Text(
                  'Add bookmark',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    formatDuration(widget.position),
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w700,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _noteCtrl,
              autofocus: true,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                hintText: 'Optional note (e.g. "Great quote on design")',
                filled: true,
                fillColor: theme.colorScheme.surfaceContainerHighest,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onSubmitted: (_) => _save(),
            ),
            const SizedBox(height: 14),
            FilledButton(
              onPressed: _saving ? null : _save,
              child: const Text('Save bookmark'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Per-show playback settings sheet: custom speed, skip intro, skip outro.
Future<void> showShowSettingsSheet(
  BuildContext context,
  WidgetRef ref, {
  required Podcast podcast,
  VoidCallback? onSaved,
}) {
  return showModalBottomSheet<void>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _ShowSettingsSheet(podcast: podcast, onSaved: onSaved),
  );
}

class _ShowSettingsSheet extends ConsumerStatefulWidget {
  const _ShowSettingsSheet({required this.podcast, this.onSaved});

  final Podcast podcast;
  final VoidCallback? onSaved;

  @override
  ConsumerState<_ShowSettingsSheet> createState() => _ShowSettingsSheetState();
}

class _ShowSettingsSheetState extends ConsumerState<_ShowSettingsSheet> {
  late bool _useCustomSpeed;
  late double _speed;
  late int _skipIntro;
  late int _skipOutro;

  @override
  void initState() {
    super.initState();
    _useCustomSpeed = widget.podcast.customSpeed != null;
    _speed = (widget.podcast.customSpeed ?? 1.0).clamp(0.5, 3.0);
    _skipIntro = widget.podcast.skipIntroSeconds;
    _skipOutro = widget.podcast.skipOutroSeconds;
  }

  Future<void> _save() async {
    await ref
        .read(podcastRepositoryProvider)
        .updateShowSettings(
          widget.podcast.id,
          customSpeed: _useCustomSpeed ? _speed : null,
          clearCustomSpeed: !_useCustomSpeed,
          skipIntroSeconds: _skipIntro,
          skipOutroSeconds: _skipOutro,
        );
    await ref
        .read(playbackControllerProvider)
        .refreshActiveShowSettings(widget.podcast.id);
    widget.onSaved?.call();
    if (mounted) {
      Navigator.pop(context);
      AppToast.show(context, 'Show settings saved', icon: Icons.tune_rounded);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Show settings',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              widget.podcast.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Custom playback speed'),
              subtitle: Text(
                _useCustomSpeed
                    ? '${formatSpeed(_speed)}× for this show'
                    : 'Uses global speed setting',
              ),
              value: _useCustomSpeed,
              onChanged: (v) => setState(() => _useCustomSpeed = v),
            ),
            if (_useCustomSpeed)
              Slider(
                value: _speed,
                min: 0.5,
                max: 3.0,
                divisions: 50,
                label: '${formatSpeed(_speed)}×',
                onChanged: (v) =>
                    setState(() => _speed = (v * 20).round() / 20),
              ),
            const Divider(height: 20),
            _SecondsStepperRow(
              label: 'Skip intro',
              subtitle: 'Start new episodes past the intro',
              seconds: _skipIntro,
              onChanged: (v) => setState(() => _skipIntro = v),
            ),
            const SizedBox(height: 12),
            _SecondsStepperRow(
              label: 'Skip outro',
              subtitle: 'Finish episodes early before credits/ads',
              seconds: _skipOutro,
              onChanged: (v) => setState(() => _skipOutro = v),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _save,
              child: const Text('Save show settings'),
            ),
          ],
        ),
      ),
    );
  }
}

class _SecondsStepperRow extends StatelessWidget {
  const _SecondsStepperRow({
    required this.label,
    required this.subtitle,
    required this.seconds,
    required this.onChanged,
  });

  final String label;
  final String subtitle;
  final int seconds;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: theme.textTheme.bodyLarge),
              Text(
                subtitle,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        IconButton.outlined(
          visualDensity: VisualDensity.compact,
          onPressed: seconds >= 5 ? () => onChanged(seconds - 5) : null,
          icon: const Icon(Icons.remove_rounded, size: 16),
        ),
        SizedBox(
          width: 48,
          child: Text(
            '${seconds}s',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
        IconButton.outlined(
          visualDensity: VisualDensity.compact,
          onPressed: seconds <= 595 ? () => onChanged(seconds + 5) : null,
          icon: const Icon(Icons.add_rounded, size: 16),
        ),
      ],
    );
  }
}

/// Interactive read-along transcript sheet with highlighted active cue and tap-to-seek.
Future<void> showTranscriptSheet(
  BuildContext context, {
  required String episodeId,
  required String transcriptUrl,
  String? mimeType,
}) {
  return showModalBottomSheet<void>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.72,
      minChildSize: 0.45,
      maxChildSize: 0.94,
      builder: (ctx, scrollCtrl) => _TranscriptSheetBody(
        episodeId: episodeId,
        transcriptUrl: transcriptUrl,
        mimeType: mimeType,
        scrollController: scrollCtrl,
      ),
    ),
  );
}

class _TranscriptSheetBody extends ConsumerStatefulWidget {
  const _TranscriptSheetBody({
    required this.episodeId,
    required this.transcriptUrl,
    this.mimeType,
    required this.scrollController,
  });

  final String episodeId;
  final String transcriptUrl;
  final String? mimeType;
  final ScrollController scrollController;

  @override
  ConsumerState<_TranscriptSheetBody> createState() =>
      _TranscriptSheetBodyState();
}

class _TranscriptSheetBodyState extends ConsumerState<_TranscriptSheetBody> {
  bool _autoFollow = true;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final transcriptAsync = ref.watch(
      episodeTranscriptProvider((
        url: widget.transcriptUrl,
        mimeType: widget.mimeType,
      )),
    );
    final engine = ref.watch(audioEngineProvider);
    final snap =
        ref.watch(playbackSnapshotProvider).value ?? engine.currentPlayback;
    final isCurrentEp = snap.episode?.id == widget.episodeId;
    final currentPos = isCurrentEp ? snap.position : Duration.zero;
    final ctrl = ref.read(playbackControllerProvider);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 12, 10),
          child: Row(
            children: [
              Text(
                'Transcript',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: () => setState(() => _autoFollow = !_autoFollow),
                icon: Icon(
                  _autoFollow
                      ? Icons.sync_rounded
                      : Icons.sync_disabled_rounded,
                  size: 18,
                ),
                label: Text(_autoFollow ? 'Following' : 'Manual'),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
          child: TextField(
            onChanged: (v) => setState(() => _query = v.trim().toLowerCase()),
            decoration: InputDecoration(
              hintText: 'Search transcript',
              prefixIcon: const Icon(Icons.search_rounded, size: 20),
              isDense: true,
              filled: true,
              fillColor: theme.colorScheme.surfaceContainerHighest,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        Expanded(
          child: transcriptAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, _) => const Center(
              child: Text('Could not load transcript for this episode.'),
            ),
            data: (cues) {
              if (cues.isEmpty) {
                return const Center(
                  child: Text('No readable transcript cues found.'),
                );
              }
              final filtered = _query.isEmpty
                  ? cues
                  : cues
                        .where(
                          (c) =>
                              c.text.toLowerCase().contains(_query) ||
                              (c.speaker?.toLowerCase().contains(_query) ??
                                  false),
                        )
                        .toList();

              return ListView.builder(
                controller: widget.scrollController,
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
                itemCount: filtered.length,
                itemBuilder: (_, i) {
                  final cue = filtered[i];
                  final isActive =
                      isCurrentEp &&
                      currentPos >= cue.start &&
                      currentPos <= cue.end;
                  return InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () {
                      if (isCurrentEp) {
                        ctrl.seek(cue.start);
                      } else {
                        ctrl.playEpisodeById(
                          widget.episodeId,
                          startAt: cue.start,
                        );
                      }
                    },
                    child: AnimatedContainer(
                      duration: AppMotion.fade,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      margin: const EdgeInsets.only(bottom: 4),
                      decoration: BoxDecoration(
                        color: isActive
                            ? theme.colorScheme.primary.withValues(alpha: 0.14)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 52,
                            child: Text(
                              formatDuration(cue.start),
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: isActive
                                    ? theme.colorScheme.primary
                                    : theme.colorScheme.onSurfaceVariant,
                                fontWeight: isActive
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (cue.speaker != null)
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 2),
                                    child: Text(
                                      cue.speaker!,
                                      style: theme.textTheme.labelSmall
                                          ?.copyWith(
                                            fontWeight: FontWeight.w700,
                                            color: theme.colorScheme.primary,
                                          ),
                                    ),
                                  ),
                                Text(
                                  cue.text,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: isActive
                                        ? theme.colorScheme.onSurface
                                        : theme.colorScheme.onSurface
                                              .withValues(alpha: 0.82),
                                    fontWeight: isActive
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                    height: 1.45,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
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

/// Sleep timer selector bottom sheet (duration, end of chapter, end of episode).
Future<void> showSleepTimerSheet(BuildContext context, WidgetRef ref) {
  final ctrl = ref.read(playbackControllerProvider);
  final current = ctrl.sleepTimer;
  final currentEpId = ref.read(audioEngineProvider).currentPlayback.episode?.id;
  final hasChapters =
      currentEpId != null &&
      (ref.read(episodeChaptersProvider(currentEpId)).value?.isNotEmpty ??
          false);

  return showEditorialSheet<void>(
    context,
    builder: (ctx) => SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Text(
                'Sleep timer',
                style: Theme.of(
                  ctx,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            for (final mins in const [5, 15, 30, 45, 60])
              ListTile(
                leading: const Icon(Icons.bedtime_outlined),
                title: Text(mins == 60 ? '1 hour' : '$mins minutes'),
                onTap: () {
                  ctrl.setSleepTimerDuration(Duration(minutes: mins));
                  Navigator.pop(ctx);
                },
              ),
            if (hasChapters)
              ListTile(
                leading: const Icon(Icons.bookmark_border_rounded),
                title: const Text('End of current chapter'),
                trailing: current.mode == SleepTimerMode.endOfChapter
                    ? Icon(
                        Icons.check,
                        color: Theme.of(ctx).colorScheme.primary,
                      )
                    : null,
                onTap: () {
                  ctrl.setSleepTimerEndOfChapter();
                  Navigator.pop(ctx);
                },
              ),
            ListTile(
              leading: const Icon(Icons.stop_circle_outlined),
              title: const Text('End of this episode'),
              trailing: current.mode == SleepTimerMode.endOfEpisode
                  ? Icon(Icons.check, color: Theme.of(ctx).colorScheme.primary)
                  : null,
              onTap: () {
                ctrl.setSleepTimerEndOfEpisode();
                Navigator.pop(ctx);
              },
            ),
            if (current.isActive)
              ListTile(
                leading: const Icon(Icons.close),
                title: const Text('Turn off'),
                onTap: () {
                  ctrl.cancelSleepTimer();
                  Navigator.pop(ctx);
                },
              ),
          ],
        ),
      ),
    ),
  );
}
