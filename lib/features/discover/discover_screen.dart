import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/providers.dart';
import 'package:podcast_player/app/theme/app_theme.dart';
import 'package:podcast_player/core/errors/app_failure.dart';
import 'package:podcast_player/core/widgets/app_toast.dart';
import 'package:podcast_player/core/widgets/editorial_controls.dart';
import 'package:podcast_player/core/widgets/podcast_artwork.dart';
import 'package:podcast_player/data/discovery/interests_store.dart';
import 'package:podcast_player/data/discovery/podcast_discovery_service.dart';
import 'package:podcast_player/data/discovery/search_history_store.dart';
import 'package:podcast_player/features/onboarding/interests_screen.dart';
import 'package:podcast_player/features/subscriptions/add_podcast_sheet.dart';

class DiscoverScreen extends ConsumerStatefulWidget {
  const DiscoverScreen({super.key});

  @override
  ConsumerState<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends ConsumerState<DiscoverScreen> {
  static const _forYou = 'For you';
  static const _categories = [
    'Technology',
    'Science',
    'News',
    'History',
    'Arts',
    'Business',
    'Society',
    'Food',
  ];

  final _searchCtrl = TextEditingController();
  Timer? _debounce;
  String _activeCategory = 'Technology';
  bool _categoryChosen = false;
  List<DiscoveredPodcast> _results = const [];
  bool _loading = false;
  String? _error;
  final Set<String> _addingUrls = {};
  final Set<String> _openingUrls = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final topics = ref.read(interestsProvider).topics;
      if (topics.isNotEmpty) {
        setState(() => _activeCategory = _forYou);
      }
      _runSearch(_activeCategory);
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchCtrl.dispose();
    super.dispose();
  }

  void _onQueryChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 420), () {
      final q = value.trim();
      _runSearch(q.isEmpty ? _activeCategory : q);
    });
    setState(() {});
  }

  Future<void> _submitSearch(String value) async {
    final q = value.trim();
    if (q.length >= 2) {
      await ref.read(searchHistoryProvider.notifier).add(q);
    }
    await _runSearch(q.isEmpty ? _activeCategory : q);
  }

  Future<void> _runSearch(String term) async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final service = ref.read(discoveryServiceProvider);
      final list = term == _forYou
          ? await service.searchForYou(ref.read(interestsProvider).topics)
          : await service.search(term);
      if (mounted) {
        setState(() {
          _results = list;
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
    }
  }

  Future<void> _subscribe(DiscoveredPodcast item) async {
    if (_addingUrls.contains(item.feedUrl)) return;
    setState(() => _addingUrls.add(item.feedUrl));
    try {
      final saved = await ref
          .read(feedSyncServiceProvider)
          .addPodcastByUrl(item.feedUrl);
      if (mounted) {
        AppToast.show(
          context,
          'Subscribed to ${saved.title}',
          icon: Icons.check_rounded,
        );
      }
    } on AppFailure catch (e) {
      if (mounted) {
        AppToast.show(
          context,
          e.message,
          icon: Icons.error_outline_rounded,
          isError: true,
        );
      }
    } finally {
      if (mounted) setState(() => _addingUrls.remove(item.feedUrl));
    }
  }

  Future<void> _openPreview(DiscoveredPodcast item) async {
    if (_openingUrls.contains(item.feedUrl)) return;
    setState(() => _openingUrls.add(item.feedUrl));
    try {
      final podcast = await ref
          .read(feedSyncServiceProvider)
          .previewPodcastByUrl(item.feedUrl);
      if (mounted) {
        context.push('/podcast/${podcast.id}');
      }
    } on AppFailure catch (e) {
      if (mounted) {
        AppToast.show(
          context,
          e.message,
          icon: Icons.error_outline_rounded,
          isError: true,
        );
      }
    } finally {
      if (mounted) setState(() => _openingUrls.remove(item.feedUrl));
    }
  }

  Future<void> _editInterests() async {
    await Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute<void>(
        builder: (_) => const InterestsScreen(editing: true),
      ),
    );
  }

  List<String> _visibleCategories(List<String> interests) {
    if (interests.isEmpty) return _categories;
    return [
      _forYou,
      ...interests,
      ..._categories.where((c) => !interests.contains(c)),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isWide = MediaQuery.sizeOf(context).width >= 840;
    final hPad = isWide ? AppTokens.desktopGutter : AppTokens.mobileGutter;
    final subscribed = ref.watch(subscribedPodcastsProvider).value ?? const [];
    final subscribedUrls = {for (final s in subscribed) s.feedUrl: s.id};
    final history = ref.watch(searchHistoryProvider);
    ref.listen(interestsProvider, (prev, next) {
      if (_searchCtrl.text.trim().isNotEmpty) return;
      final nextCategory = next.topics.isEmpty
          ? (_activeCategory == _forYou ? 'Technology' : _activeCategory)
          : (_categoryChosen ? _activeCategory : _forYou);
      if (nextCategory == _activeCategory &&
          prev?.topics.join() == next.topics.join()) {
        return;
      }
      setState(() => _activeCategory = nextCategory);
      _runSearch(nextCategory);
    });
    final interests = ref.watch(interestsProvider).topics;
    final categories = _visibleCategories(interests);
    final queryBlank = _searchCtrl.text.trim().isEmpty;

    return ListView(
      scrollCacheExtent: const ScrollCacheExtent.pixels(600),
      padding: EdgeInsets.only(bottom: AppTokens.listBottomInset(isWide)),
      children: [
        EditorialPageHeader(
          subtitle: 'Find something new',
          title: 'Discover',
          isWide: isWide,
          bottomPadding: 14,
          trailing: EditorialFilterPill(
            label: interests.isEmpty
                ? 'Interests'
                : 'Interests (${interests.length})',
            selected: false,
            icon: Icons.tune_rounded,
            onTap: _editInterests,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: hPad),
          child: EditorialSearchBar(
            controller: _searchCtrl,
            hintText: 'Search podcasts, topics, hosts',
            onChanged: _onQueryChanged,
            onSubmitted: _submitSearch,
            onClear: () {
              _searchCtrl.clear();
              _runSearch(_activeCategory);
              setState(() {});
            },
          ),
        ),
        if (queryBlank && history.isNotEmpty) ...[
          Padding(
            padding: EdgeInsets.fromLTRB(hPad, 16, hPad, 0),
            child: Row(
              children: [
                Text(
                  'RECENT SEARCHES',
                  style: theme.textTheme.labelSmall?.copyWith(
                    letterSpacing: 1.2,
                    fontWeight: FontWeight.w700,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () =>
                      ref.read(searchHistoryProvider.notifier).clear(),
                  child: const Text('Clear'),
                ),
              ],
            ),
          ),
          SizedBox(
            height: AppTokens.chipHeight + 6,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 3),
              itemCount: history.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final past = history[i];
                return _RecentSearchChip(
                  query: past,
                  onTap: () {
                    _searchCtrl.text = past;
                    _submitSearch(past);
                    setState(() {});
                  },
                  onRemove: () =>
                      ref.read(searchHistoryProvider.notifier).remove(past),
                );
              },
            ),
          ),
        ],
        const SizedBox(height: 14),
        if (queryBlank)
          SizedBox(
            height: AppTokens.chipHeight + 6,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.fromLTRB(hPad, 3, hPad, 3),
              itemCount: categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final cat = categories[i];
                return EditorialFilterPill(
                  label: cat,
                  selected: _activeCategory == cat,
                  onTap: () {
                    setState(() {
                      _categoryChosen = true;
                      _activeCategory = cat;
                    });
                    _runSearch(cat);
                  },
                );
              },
            ),
          ),
        const SizedBox(height: 12),
        if (_loading)
          const Padding(
            padding: EdgeInsets.all(36),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (_error != null)
          EmptyStateView(
            icon: Icons.wifi_off_rounded,
            title: 'Search unavailable',
            message: _error!,
            action: OutlinedButton(
              onPressed: () => _runSearch(
                _searchCtrl.text.trim().isEmpty
                    ? _activeCategory
                    : _searchCtrl.text.trim(),
              ),
              child: const Text('Try again'),
            ),
          )
        else if (_results.isEmpty)
          EmptyStateView(
            icon: Icons.search_off_rounded,
            title: 'No podcasts found',
            message: 'Try a different search or paste the RSS feed address directly.',
            action: OutlinedButton(
              onPressed: () => showAddRssSheet(context),
              child: const Text('Add by RSS address'),
            ),
          )
        else
          ..._results.map((item) {
            final existingId = subscribedUrls[item.feedUrl];
            final adding = _addingUrls.contains(item.feedUrl);
            return Column(
              children: [
                InkWell(
                  onTap: existingId != null
                      ? () => context.push('/podcast/$existingId')
                      : () => _openPreview(item),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: hPad,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        PodcastArtwork(
                          title: item.title,
                          imageUrl: item.artworkUrl,
                          size: AppTokens.rowArt,
                          borderRadius: 12,
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                _openingUrls.contains(item.feedUrl)
                                    ? 'Opening show…'
                                    : [
                                        item.author,
                                        if (item.category != null)
                                          item.category!,
                                      ].join(' · '),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        existingId != null
                            ? Material(
                                color: theme.colorScheme.primaryContainer,
                                shape: const StadiumBorder(),
                                clipBehavior: Clip.antiAlias,
                                child: InkWell(
                                  onTap: () =>
                                      context.push('/podcast/$existingId'),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 8,
                                    ),
                                    child: Text(
                                      'Added',
                                      maxLines: 1,
                                      style: theme.textTheme.labelMedium
                                          ?.copyWith(
                                            color: theme.colorScheme.primary,
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                  ),
                                ),
                              )
                            : FilledButton.icon(
                                onPressed: adding
                                    ? null
                                    : () => _subscribe(item),
                                style: FilledButton.styleFrom(
                                  minimumSize: const Size(0, 34),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                  ),
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                icon: adding
                                    ? const SizedBox(
                                        width: 14,
                                        height: 14,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : const Icon(Icons.add_rounded, size: 16),
                                label: const Text('Add'),
                              ),
                      ],
                    ),
                  ),
                ),
                Divider(height: 1, indent: hPad, endIndent: hPad),
              ],
            );
          }),
        EditorialSectionHeader(
          title: 'Other ways to add',
          isWide: isWide,
          topPadding: 24,
          bottomPadding: 10,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: hPad),
          child: Column(
            children: [
              EditorialHairlineCard(
                borderRadius: 14,
                onTap: () async {
                  final added = await showAddRssSheet(context);
                  if (added != null && context.mounted) {
                    context.push('/podcast/${added.id}');
                  }
                },
                child: ListTile(
                  dense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  leading: Icon(
                    Icons.rss_feed_rounded,
                    size: 20,
                    color: theme.colorScheme.onSurface,
                  ),
                  title: const Text(
                    'Paste an RSS address',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: const Text('For private or independent feeds'),
                  trailing: Icon(
                    Icons.chevron_right_rounded,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              EditorialHairlineCard(
                borderRadius: 14,
                onTap: () => showOpmlImportSheet(context),
                child: ListTile(
                  dense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  leading: Icon(
                    Icons.description_outlined,
                    size: 20,
                    color: theme.colorScheme.onSurface,
                  ),
                  title: const Text(
                    'Import an OPML file',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: const Text(
                    'Bring your subscriptions from another app',
                  ),
                  trailing: Icon(
                    Icons.chevron_right_rounded,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RecentSearchChip extends StatelessWidget {
  const _RecentSearchChip({
    required this.query,
    required this.onTap,
    required this.onRemove,
  });

  final String query;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surface,
      shape: StadiumBorder(side: BorderSide(color: theme.dividerColor)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 6, 6, 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.history_rounded,
                size: 14,
                color: theme.colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 6),
              Text(query, style: theme.textTheme.labelMedium),
              const SizedBox(width: 2),
              InkWell(
                onTap: onRemove,
                customBorder: const CircleBorder(),
                child: Padding(
                  padding: const EdgeInsets.all(2),
                  child: Icon(
                    Icons.close_rounded,
                    size: 14,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
