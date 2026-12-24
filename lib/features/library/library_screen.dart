import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/providers.dart';
import 'package:podcast_player/app/theme/app_theme.dart';
import 'package:podcast_player/core/utils/formatters.dart';
import 'package:podcast_player/core/widgets/editorial_controls.dart';
import 'package:podcast_player/core/widgets/episode_list_row.dart';
import 'package:podcast_player/core/widgets/podcast_artwork.dart';
import 'package:podcast_player/domain/models/podcast_models.dart';
import 'package:podcast_player/features/downloads/downloads_screen.dart';
import 'package:podcast_player/features/subscriptions/add_podcast_sheet.dart';

enum _LibraryTab { shows, starred, downloads }

class LibraryScreen extends ConsumerStatefulWidget {
  const LibraryScreen({super.key});

  @override
  ConsumerState<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends ConsumerState<LibraryScreen> {
  final _searchCtrl = TextEditingController();
  _LibraryTab _tab = _LibraryTab.shows;
  List<Podcast> _matchedShows = const [];
  List<Episode> _matchedEpisodes = const [];

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _onSearch(String query) async {
    final q = query.trim();
    if (q.isEmpty) {
      setState(() {
        _matchedShows = const [];
        _matchedEpisodes = const [];
      });
      return;
    }
    final repo = ref.read(episodeRepositoryProvider);
    final shows = await repo.searchLibraryPodcasts(q);
    final eps = await repo.searchLibraryEpisodes(q);
    if (mounted) {
      setState(() {
        _matchedShows = shows;
        _matchedEpisodes = eps;
      });
    }
  }

  void _openAddMenu() {
    showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.explore_outlined),
              title: const Text('Search for a podcast'),
              onTap: () {
                Navigator.pop(ctx);
                context.go('/discover');
              },
            ),
            ListTile(
              leading: const Icon(Icons.rss_feed_rounded),
              title: const Text('Add by RSS address'),
              onTap: () async {
                Navigator.pop(ctx);
                final added = await showAddRssSheet(context);
                if (added != null && mounted) {
                  context.push('/podcast/${added.id}');
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.description_outlined),
              title: const Text('Import OPML file'),
              onTap: () {
                Navigator.pop(ctx);
                showOpmlImportSheet(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isWide = MediaQuery.sizeOf(context).width >= 840;
    final hPad = isWide ? AppTokens.desktopGutter : AppTokens.mobileGutter;
    final shows = ref.watch(subscribedPodcastsProvider).value ?? const [];
    final prefs =
        ref.watch(preferencesProvider).value ?? const PlaybackPreferences();
    final prefsRepo = ref.read(preferencesRepositoryProvider);

    final sortedShows = [...shows]
      ..sort((a, b) {
        return switch (prefs.librarySort) {
          LibrarySort.titleAZ => a.title.compareTo(b.title),
          LibrarySort.recentlyUpdated ||
          LibrarySort.mostUnplayed => b.updatedAt.compareTo(a.updatedAt),
        };
      });

    final activeTab = (isWide && _tab == _LibraryTab.downloads)
        ? _LibraryTab.shows
        : _tab;

    return Column(
      children: [
        EditorialPageHeader(
          subtitle:
              '${shows.length} subscription${shows.length == 1 ? '' : 's'}',
          title: 'Library',
          isWide: isWide,
          bottomPadding: 14,
          trailing: EditorialCircleIconButton(
            tooltip: 'Add podcast',
            icon: Icons.add_rounded,
            filled: true,
            onPressed: _openAddMenu,
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(hPad, 0, hPad, 14),
          child: SizedBox(
            width: double.infinity,
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                EditorialFilterPill(
                  label: 'Shows',
                  selected: activeTab == _LibraryTab.shows,
                  onTap: () => setState(() => _tab = _LibraryTab.shows),
                ),
                EditorialFilterPill(
                  label: 'Starred',
                  selected: activeTab == _LibraryTab.starred,
                  onTap: () => setState(() => _tab = _LibraryTab.starred),
                ),
                if (!isWide)
                  EditorialFilterPill(
                    label: 'Downloads',
                    selected: activeTab == _LibraryTab.downloads,
                    onTap: () => setState(() => _tab = _LibraryTab.downloads),
                  ),
              ],
            ),
          ),
        ),
        if (!isWide && activeTab == _LibraryTab.downloads)
          const Expanded(child: DownloadsBody())
        else if (activeTab == _LibraryTab.starred)
          const Expanded(child: _StarredAndBookmarksBody())
        else ...[
          Padding(
            padding: EdgeInsets.symmetric(horizontal: hPad),
            child: EditorialSearchBar(
              controller: _searchCtrl,
              hintText: 'Search shows and episodes',
              onChanged: _onSearch,
              onClear: () {
                _searchCtrl.clear();
                _onSearch('');
              },
            ),
          ),
          if (_searchCtrl.text.trim().isEmpty && shows.isNotEmpty)
            Padding(
              padding: EdgeInsets.fromLTRB(hPad, 12, hPad, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  PopupMenuButton<LibrarySort>(
                    initialValue: prefs.librarySort,
                    onSelected: (sort) => prefsRepo.savePreferences(
                      prefs.copyWith(librarySort: sort),
                    ),
                    itemBuilder: (_) => const [
                      PopupMenuItem(
                        value: LibrarySort.recentlyUpdated,
                        child: Text('Recently updated'),
                      ),
                      PopupMenuItem(
                        value: LibrarySort.titleAZ,
                        child: Text('A to Z'),
                      ),
                    ],
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.swap_vert_rounded,
                            size: 18,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            prefs.librarySort == LibrarySort.titleAZ
                                ? 'A to Z'
                                : 'Recently updated',
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  EditorialSegmentedControl<LibraryViewMode>(
                    compact: true,
                    useSoftAccent: false,
                    segments: const [
                      EditorialSegment(
                        value: LibraryViewMode.grid,
                        icon: Icons.grid_view_rounded,
                      ),
                      EditorialSegment(
                        value: LibraryViewMode.list,
                        icon: Icons.view_list_rounded,
                      ),
                    ],
                    selected: prefs.libraryViewMode,
                    onChanged: (mode) => prefsRepo.savePreferences(
                      prefs.copyWith(libraryViewMode: mode),
                    ),
                  ),
                ],
              ),
            ),
          Expanded(
            child: _searchCtrl.text.trim().isNotEmpty
                ? _buildSearchResults(context, isWide)
                : sortedShows.isEmpty
                ? EmptyStateView(
                    icon: Icons.bookmarks_outlined,
                    title: 'Your library is empty',
                    message: 'Search for a podcast, paste an RSS address, or import an OPML file.',
                    action: FilledButton(
                      onPressed: _openAddMenu,
                      child: const Text('Add a podcast'),
                    ),
                  )
                : prefs.libraryViewMode == LibraryViewMode.list
                ? ListView.separated(
                    padding: EdgeInsets.only(
                      bottom: AppTokens.listBottomInset(isWide),
                    ),
                    itemCount: sortedShows.length,
                    separatorBuilder: (_, _) =>
                        Divider(height: 1, indent: hPad, endIndent: hPad),
                    itemBuilder: (_, i) {
                      final s = sortedShows[i];
                      return ListTile(
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: hPad,
                          vertical: 6,
                        ),
                        leading: PodcastArtwork(
                          title: s.title,
                          imageUrl: s.artworkUrl,
                          size: AppTokens.rowArt,
                          borderRadius: 12,
                        ),
                        title: Text(
                          s.title,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          s.author,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        onTap: () => context.push('/podcast/${s.id}'),
                      );
                    },
                  )
                : GridView.builder(
                    padding: EdgeInsets.fromLTRB(
                      hPad,
                      8,
                      hPad,
                      AppTokens.listBottomInset(isWide),
                    ),
                    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: isWide ? 200 : 168,
                      mainAxisSpacing: 18,
                      crossAxisSpacing: 16,
                      childAspectRatio: 0.68,
                    ),
                    itemCount: sortedShows.length,
                    itemBuilder: (_, i) {
                      final s = sortedShows[i];
                      return InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () => context.push('/podcast/${s.id}'),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AspectRatio(
                              aspectRatio: 1,
                              child: LayoutBuilder(
                                builder: (context, constraints) {
                                  return PodcastArtwork(
                                    title: s.title,
                                    imageUrl: s.artworkUrl,
                                    size: constraints.maxWidth,
                                    borderRadius: 16,
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              s.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                height: 1.25,
                              ),
                            ),
                            Text(
                              s.author,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ],
    );
  }

  Widget _buildSearchResults(BuildContext context, bool isWide) {
    final hPad = isWide ? AppTokens.desktopGutter : AppTokens.mobileGutter;
    if (_matchedShows.isEmpty && _matchedEpisodes.isEmpty) {
      return EmptyStateView(
        icon: Icons.search_off_rounded,
        title: 'No matches in your library',
        message: 'Try Discover to search for new shows.',
        action: OutlinedButton(
          onPressed: () => context.go('/discover'),
          child: const Text('Search Discover'),
        ),
      );
    }
    return ListView(
      padding: EdgeInsets.only(bottom: AppTokens.listBottomInset(isWide)),
      children: [
        for (final s in _matchedShows)
          ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: hPad, vertical: 4),
            leading: PodcastArtwork(
              title: s.title,
              imageUrl: s.artworkUrl,
              size: AppTokens.rowArt,
              borderRadius: 10,
            ),
            title: Text(s.title),
            subtitle: Text(s.author),
            onTap: () => context.push('/podcast/${s.id}'),
          ),
        for (final ep in _matchedEpisodes)
          EpisodeListRow(
            episode: ep,
            podcastTitle: 'Episode',
            onTap: () => context.push('/episode/${ep.id}'),
          ),
      ],
    );
  }
}

class _StarredAndBookmarksBody extends ConsumerWidget {
  const _StarredAndBookmarksBody();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isWide = MediaQuery.sizeOf(context).width >= 840;
    final hPad = isWide ? AppTokens.desktopGutter : AppTokens.mobileGutter;
    final starred = ref.watch(starredEpisodesProvider).value ?? const [];
    final bookmarks = ref.watch(allBookmarksProvider).value ?? const [];
    final shows = ref.watch(subscribedPodcastsProvider).value ?? const [];
    final showMap = {for (final p in shows) p.id: p};
    final ctrl = ref.read(playbackControllerProvider);

    if (starred.isEmpty && bookmarks.isEmpty) {
      return const EmptyStateView(
        icon: Icons.star_outline_rounded,
        title: 'No starred episodes or bookmarks',
        message: 'Star favorite episodes or drop timestamped bookmarks while listening.',
      );
    }

    return ListView(
      padding: EdgeInsets.only(bottom: AppTokens.listBottomInset(isWide)),
      children: [
        if (starred.isNotEmpty) ...[
          EditorialSectionHeader(
            title: 'Starred episodes',
            isWide: isWide,
            topPadding: 6,
            bottomPadding: 6,
          ),
          for (final ep in starred) ...[
            InkWell(
              onTap: () => context.push('/episode/${ep.id}'),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 12),
                child: Row(
                  children: [
                    PodcastArtwork(
                      title: showMap[ep.podcastId]?.title ?? ep.title,
                      imageUrl: ep.artworkUrl,
                      fallbackImageUrl: showMap[ep.podcastId]?.artworkUrl,
                      size: AppTokens.rowArt,
                      borderRadius: 12,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            showMap[ep.podcastId]?.title ?? 'Podcast',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            ep.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            formatHumanLength(ep.duration),
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontSize: 12,
                              fontFeatures: AppTokens.tabularFigures,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Remove star',
                      onPressed: () => ref
                          .read(episodeRepositoryProvider)
                          .setEpisodeStarred(ep.id, isStarred: false),
                      icon: Icon(
                        Icons.star_rounded,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Divider(height: 1, indent: hPad, endIndent: hPad),
          ],
        ],
        if (bookmarks.isNotEmpty) ...[
          EditorialSectionHeader(
            title: 'Bookmarks',
            isWide: isWide,
            topPadding: 20,
            bottomPadding: 6,
          ),
          for (final bm in bookmarks) ...[
            InkWell(
              onTap: () => ctrl.playEpisodeById(
                bm.episodeId,
                startAt: bm.position,
                autoplay: true,
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        formatDuration(bm.position),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w700,
                          fontFeatures: AppTokens.tabularFigures,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            bm.note?.isNotEmpty == true
                                ? bm.note!
                                : 'Bookmark at ${formatDuration(bm.position)}',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w500,
                              height: 1.35,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            formatShortDate(bm.createdAt),
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Delete bookmark',
                      visualDensity: VisualDensity.compact,
                      icon: Icon(
                        Icons.delete_outline_rounded,
                        size: 20,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      onPressed: () => ref
                          .read(episodeRepositoryProvider)
                          .deleteBookmark(bm.id),
                    ),
                  ],
                ),
              ),
            ),
            Divider(height: 1, indent: hPad, endIndent: hPad),
          ],
        ],
      ],
    );
  }
}
