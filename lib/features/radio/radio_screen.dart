import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/providers.dart';
import 'package:podcast_player/app/theme/app_theme.dart';
import 'package:podcast_player/core/errors/app_failure.dart';
import 'package:podcast_player/core/widgets/app_toast.dart';
import 'package:podcast_player/core/widgets/editorial_controls.dart';
import 'package:podcast_player/core/widgets/podcast_artwork.dart';
import 'package:podcast_player/data/radio/radio_library.dart';
import 'package:podcast_player/data/radio/radio_models.dart';

class RadioScreen extends ConsumerStatefulWidget {
  const RadioScreen({super.key, required this.onOpenNowPlaying});

  final VoidCallback onOpenNowPlaying;

  @override
  ConsumerState<RadioScreen> createState() => _RadioScreenState();
}

class _RadioScreenState extends ConsumerState<RadioScreen> {
  final _searchCtrl = TextEditingController();
  Timer? _debounce;
  List<RadioCountry> _countries = const [];
  List<RadioStation> _stations = const [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadCountries();
    _loadStations();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadCountries() async {
    try {
      final list = await ref.read(radioBrowserServiceProvider).fetchCountries();
      if (mounted) setState(() => _countries = list);
    } catch (_) {}
  }

  Future<void> _loadStations() async {
    final country = ref.read(radioLibraryProvider).countryCode;
    final query = _searchCtrl.text.trim();
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final service = ref.read(radioBrowserServiceProvider);
      final list = query.isEmpty
          ? await service.fetchStationsByCountry(country)
          : await service.searchStations(query, countryCode: country);
      if (mounted) {
        setState(() {
          _stations = list;
          _loading = false;
        });
      }
    } on AppFailure catch (e) {
      if (mounted) {
        setState(() {
          _error = e.message;
          _loading = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _error = 'Could not load radio stations. Check your connection.';
          _loading = false;
        });
      }
    }
  }

  void _onQueryChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 280), _loadStations);
    setState(() {});
  }

  String _countryName(String code) {
    if (code == 'ALL') return 'All Countries';
    for (final c in _countries) {
      if (c.code == code) return c.name;
    }
    return code;
  }

  Future<void> _play(RadioStation station) async {
    final snap = ref.read(audioEngineProvider).currentPlayback;
    final playingId = snap.episode?.id;
    if (playingId == 'radio:${station.stationUuid}') {
      await ref.read(playbackControllerProvider).togglePlayPause();
    } else {
      await ref
          .read(playbackControllerProvider)
          .playLiveStation(
            stationId: station.stationUuid,
            name: station.name,
            streamUrl: station.streamUrl,
            location: station.locationLine,
            artworkUrl: station.faviconUrl,
          );
    }
    if (!mounted) return;
    if (MediaQuery.sizeOf(context).width < 840) {
      widget.onOpenNowPlaying();
    }
  }

  Future<void> _pickCountry() async {
    final selected = await showModalBottomSheet<String>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => _CountrySheet(
        countries: _countries,
        current: ref.read(radioLibraryProvider).countryCode,
      ),
    );
    if (selected == null) return;
    await ref.read(radioLibraryProvider.notifier).setCountry(selected);
    await _loadStations();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isWide = MediaQuery.sizeOf(context).width >= 840;
    final hPad = isWide ? AppTokens.desktopGutter : AppTokens.mobileGutter;
    final library = ref.watch(radioLibraryProvider);
    final snap =
        ref.watch(playbackSnapshotProvider).value ??
        ref.watch(audioEngineProvider).currentPlayback;
    final query = _searchCtrl.text.trim();

    ref.listen(radioLibraryProvider, (prev, next) {
      if (prev?.countryCode != next.countryCode && next.ready) {
        _loadStations();
      }
    });

    return ListView(
      padding: EdgeInsets.only(bottom: AppTokens.listBottomInset(isWide)),
      children: [
        EditorialPageHeader(
          subtitle: 'Live worldwide',
          title: 'Radio',
          isWide: isWide,
          bottomPadding: 12,
          trailing: _CountryPill(
            code: library.countryCode,
            name: _countryName(library.countryCode),
            onTap: _pickCountry,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: hPad),
          child: EditorialSearchBar(
            controller: _searchCtrl,
            hintText: 'Search stations or cities',
            onChanged: _onQueryChanged,
            onSubmitted: (_) => _loadStations(),
            onClear: () {
              _searchCtrl.clear();
              _loadStations();
              setState(() {});
            },
          ),
        ),
        if (library.favorites.isNotEmpty && query.isEmpty) ...[
          EditorialSectionHeader(
            title: 'Saved',
            isWide: isWide,
            trailing: Text(
              '${library.favorites.length} saved',
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          SizedBox(
            height: 158,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: hPad),
              itemCount: library.favorites.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (_, i) {
                final st = library.favorites[i];
                final active = snap.episode?.id == 'radio:${st.stationUuid}';
                return InkWell(
                  onTap: () => _play(st),
                  borderRadius: BorderRadius.circular(16),
                  child: SizedBox(
                    width: 100,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DecoratedBox(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: active
                                  ? theme.colorScheme.primary
                                  : theme.dividerColor,
                              width: active ? 2 : 1,
                            ),
                          ),
                          child: PodcastArtwork(
                            title: st.name,
                            imageUrl: st.faviconUrl,
                            size: 100,
                            borderRadius: 16,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          st.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: active ? theme.colorScheme.primary : null,
                          ),
                        ),
                        Text(
                          st.countryName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
        EditorialSectionHeader(
          title: query.isNotEmpty
              ? 'Results'
              : _countryName(library.countryCode),
          isWide: isWide,
          trailing: !_loading && _error == null
              ? Text(
                  '${_stations.length} stations',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                )
              : null,
        ),
        if (_loading)
          const Padding(
            padding: EdgeInsets.all(36),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (_error != null)
          EmptyStateView(
            icon: Icons.radio_rounded,
            title: 'Radio unavailable',
            message: _error!,
            action: OutlinedButton(
              onPressed: _loadStations,
              child: const Text('Try again'),
            ),
          )
        else if (_stations.isEmpty)
          const EmptyStateView(
            icon: Icons.radio_rounded,
            title: 'No stations found',
            message: 'Try a different station name or switch to All Countries.',
          )
        else
          ..._stations.map((station) {
            final isThis = snap.episode?.id == 'radio:${station.stationUuid}';
            final playing = isThis && snap.isPlaying;
            final fav = library.isFavorite(station.stationUuid);
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 4),
              child: InkWell(
                onTap: () => _play(station),
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      PodcastArtwork(
                        title: station.name,
                        imageUrl: station.faviconUrl,
                        size: 48,
                        borderRadius: 12,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    station.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.titleSmall?.copyWith(
                                      color: isThis
                                          ? theme.colorScheme.primary
                                          : null,
                                    ),
                                  ),
                                ),
                                if (playing) ...[
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: theme.colorScheme.primaryContainer,
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        EditorialEqualizerIcon(
                                          color: theme.colorScheme.primary,
                                          size: 11,
                                          playing: true,
                                        ),
                                        const SizedBox(width: 5),
                                        Text(
                                          'LIVE',
                                          style: theme.textTheme.labelSmall
                                              ?.copyWith(
                                                color:
                                                    theme.colorScheme.primary,
                                                fontWeight: FontWeight.w700,
                                                letterSpacing: 0.8,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              station.subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: fav ? 'Remove saved' : 'Save station',
                        onPressed: () async {
                          final saved = await ref
                              .read(radioLibraryProvider.notifier)
                              .toggleFavorite(station);
                          if (context.mounted) {
                            AppToast.show(
                              context,
                              saved ? 'Station saved' : 'Removed from saved',
                            );
                          }
                        },
                        icon: Icon(
                          fav ? Icons.favorite_rounded : Icons.favorite_border,
                          size: 20,
                          color: fav
                              ? theme.colorScheme.primary
                              : theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      EditorialCircleIconButton(
                        tooltip: playing ? 'Pause' : 'Play',
                        filled: isThis,
                        size: 36,
                        iconSize: 20,
                        icon: playing
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        onPressed: () => _play(station),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
      ],
    );
  }
}

class _CountrySheet extends StatefulWidget {
  const _CountrySheet({required this.countries, required this.current});

  final List<RadioCountry> countries;
  final String current;

  @override
  State<_CountrySheet> createState() => _CountrySheetState();
}

class _CountrySheetState extends State<_CountrySheet> {
  final _query = TextEditingController();

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final q = _query.text.trim().toLowerCase();
    final filtered = widget.countries.where((c) {
      if (q.isEmpty) return true;
      return c.name.toLowerCase().contains(q) ||
          c.code.toLowerCase().contains(q);
    }).toList();
    final maxHeight = MediaQuery.sizeOf(context).height * 0.72;

    return SafeArea(
      child: SizedBox(
        height: maxHeight,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Country', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 12),
                  EditorialSearchBar(
                    controller: _query,
                    hintText: 'Search countries',
                    onChanged: (_) => setState(() {}),
                    onClear: () {
                      _query.clear();
                      setState(() {});
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                children: [
                  ListTile(
                    title: const Text('All Countries'),
                    trailing: widget.current == 'ALL'
                        ? Icon(
                            Icons.check_rounded,
                            color: theme.colorScheme.primary,
                          )
                        : null,
                    onTap: () => Navigator.pop(context, 'ALL'),
                  ),
                  for (final c in filtered)
                    ListTile(
                      title: Text(c.name),
                      subtitle: Text('${c.stationCount} stations'),
                      trailing: widget.current == c.code
                          ? Icon(
                              Icons.check_rounded,
                              color: theme.colorScheme.primary,
                            )
                          : null,
                      onTap: () => Navigator.pop(context, c.code),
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

class _CountryPill extends StatelessWidget {
  const _CountryPill({
    required this.code,
    required this.name,
    required this.onTap,
  });

  final String code;
  final String name;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: theme.dividerColor),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 7, 10, 7),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  code,
                  style: theme.textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 7),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 110),
                child: Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelLarge,
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 16,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
