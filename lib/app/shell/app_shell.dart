import 'dart:async';

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/providers.dart';
import 'package:podcast_player/app/router.dart';
import 'package:podcast_player/app/theme/app_motion.dart';
import 'package:podcast_player/app/theme/app_theme.dart';
import 'package:podcast_player/core/widgets/app_brand_mark.dart';
import 'package:podcast_player/features/player/now_playing_screen.dart';

/// Responsive shell backed by [StatefulNavigationShell] (indexed stack) so
/// switching primary tabs preserves scroll state and animates smoothly at 60/120fps.
class AppShell extends ConsumerStatefulWidget {
  const AppShell({
    super.key,
    required this.navigationShell,
    required this.currentPath,
  });

  final StatefulNavigationShell navigationShell;
  final String currentPath;

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell>
    with SingleTickerProviderStateMixin {
  bool _desktopPanelOpen = false;
  bool _panelMounted = false;
  bool _miniCompact = false;
  Timer? _miniMorphTimer;
  late final AnimationController _panelCtrl;
  late final CurvedAnimation _panelCurve;

  @override
  void initState() {
    super.initState();
    _panelCtrl = AnimationController(
      vsync: this,
      duration: AppMotion.open,
      reverseDuration: AppMotion.close,
    );
    _panelCurve = CurvedAnimation(
      parent: _panelCtrl,
      curve: AppMotion.enter,
      reverseCurve: AppMotion.exit,
    );
  }

  @override
  void dispose() {
    _miniMorphTimer?.cancel();
    _panelCurve.dispose();
    _panelCtrl.dispose();
    super.dispose();
  }

  void _openMobileNowPlaying() {
    Navigator.of(context, rootNavigator: true).push(buildNowPlayingRoute());
  }

  void _goBranch(int index) {
    _miniMorphTimer?.cancel();
    if (_miniCompact) setState(() => _miniCompact = false);
    widget.navigationShell.goBranch(
      index,
      initialLocation: index == widget.navigationShell.currentIndex,
    );
  }

  void _setDesktopPanel(bool open) {
    if (open == _desktopPanelOpen && (open || !_panelMounted)) return;
    if (open) {
      setState(() {
        _panelMounted = true;
        _desktopPanelOpen = true;
      });
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || !_desktopPanelOpen) return;
        if (AppMotion.reduce(context)) {
          _panelCtrl.value = 1;
        } else {
          _panelCtrl.forward();
        }
      });
      return;
    }

    setState(() => _desktopPanelOpen = false);
    if (AppMotion.reduce(context)) {
      _panelCtrl.value = 0;
      setState(() => _panelMounted = false);
      return;
    }
    _panelCtrl.reverse().whenComplete(() {
      if (mounted && !_desktopPanelOpen) {
        setState(() => _panelMounted = false);
      }
    });
  }

  bool _onUserScroll(UserScrollNotification notification) {
    if (notification.metrics.axis != Axis.vertical) return false;
    final compact = switch (notification.direction) {
      ScrollDirection.reverse => true,
      ScrollDirection.forward => false,
      ScrollDirection.idle => null,
    };
    if (compact == null) return false;
    _miniMorphTimer?.cancel();
    _miniMorphTimer = Timer(const Duration(milliseconds: 90), () {
      if (!mounted || _miniCompact == compact) return;
      setState(() => _miniCompact = compact);
    });
    return false;
  }

  Widget _desktopNowPlayingPanel(ThemeData theme) {
    if (!_panelMounted) return const SizedBox.shrink();
    return AnimatedBuilder(
      animation: _panelCurve,
      builder: (context, child) {
        final t = AppMotion.reduce(context)
            ? (_desktopPanelOpen ? 1.0 : 0.0)
            : _panelCurve.value;
        return ClipRect(
          child: Align(
            alignment: Alignment.centerRight,
            widthFactor: t.clamp(0.0, 1.0),
            child: child,
          ),
        );
      },
      child: RepaintBoundary(
        child: SizedBox(
          width: 380,
          child: DecoratedBox(
            decoration: BoxDecoration(
              border: Border(left: BorderSide(color: theme.dividerColor)),
            ),
            child: NowPlayingView(
              isDesktopPanel: true,
              onClose: () => _setDesktopPanel(false),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 840;
    final theme = Theme.of(context);
    final ctrl = ref.read(playbackControllerProvider);
    final currentIdx = widget.navigationShell.currentIndex;

    if (!isWide) {
      final mobileIdx = currentIdx < 5 ? currentIdx : 0;
      final hideMiniOnPage = widget.currentPath.startsWith('/settings');
      return Scaffold(
        body: SafeArea(
          bottom: false,
          child: NotificationListener<UserScrollNotification>(
            onNotification: _onUserScroll,
            child: Stack(
              children: [
                Positioned.fill(child: widget.navigationShell),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: MobileMiniPlayer(
                    onTap: _openMobileNowPlaying,
                    compact: _miniCompact,
                    hidden: hideMiniOnPage,
                    onExpand: () {
                      _miniMorphTimer?.cancel();
                      setState(() => _miniCompact = false);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: _EditorialBottomNav(
          selectedIndex: mobileIdx,
          onSelected: _goBranch,
        ),
      );
    }

    // Desktop layout with keyboard shortcuts.
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.keyK, control: true): () =>
            _goBranch(1),
        const SingleActivator(LogicalKeyboardKey.escape): () {
          if (_desktopPanelOpen) _setDesktopPanel(false);
        },
        const SingleActivator(LogicalKeyboardKey.space): () {
          final focus = FocusManager.instance.primaryFocus;
          if (focus?.context?.widget is EditableText) return;
          ctrl.togglePlayPause();
        },
        const SingleActivator(LogicalKeyboardKey.arrowRight): () {
          final focus = FocusManager.instance.primaryFocus;
          if (focus?.context?.widget is EditableText) return;
          ctrl.skipForward();
        },
        const SingleActivator(LogicalKeyboardKey.arrowLeft): () {
          final focus = FocusManager.instance.primaryFocus;
          if (focus?.context?.widget is EditableText) return;
          ctrl.skipBackward();
        },
      },
      child: Focus(
        autofocus: true,
        child: Scaffold(
          body: Column(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      width: 224,
                      decoration: BoxDecoration(
                        border: Border(
                          right: BorderSide(color: theme.dividerColor),
                        ),
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: ListView(
                              padding: const EdgeInsets.all(12),
                              children: [
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    12,
                                    10,
                                    12,
                                    18,
                                  ),
                                  child: Row(
                                    children: [
                                      const AppBrandMark(size: 32),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                          'PODKAST',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: theme.textTheme.titleMedium
                                              ?.copyWith(
                                                fontFamily:
                                                    AppTokens.serifFamily,
                                                fontWeight: FontWeight.w700,
                                                letterSpacing: 1.0,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                _SidebarItem(
                                  icon: Icons.home_outlined,
                                  activeIcon: Icons.home_rounded,
                                  label: 'Home',
                                  selected: currentIdx == 0,
                                  onTap: () => _goBranch(0),
                                ),
                                _SidebarItem(
                                  icon: Icons.explore_outlined,
                                  activeIcon: Icons.explore_rounded,
                                  label: 'Discover',
                                  selected: currentIdx == 1,
                                  onTap: () => _goBranch(1),
                                ),
                                _SidebarItem(
                                  icon: Icons.radio_outlined,
                                  activeIcon: Icons.radio_rounded,
                                  label: 'Radio',
                                  selected: currentIdx == 2,
                                  onTap: () => _goBranch(2),
                                ),
                                _SidebarItem(
                                  icon: Icons.bookmarks_outlined,
                                  activeIcon: Icons.bookmarks_rounded,
                                  label: 'Library',
                                  selected: currentIdx == 3,
                                  onTap: () => _goBranch(3),
                                ),
                                _SidebarItem(
                                  icon: Icons.queue_music_outlined,
                                  activeIcon: Icons.queue_music_rounded,
                                  label: 'Queue',
                                  selected: currentIdx == 4,
                                  onTap: () => _goBranch(4),
                                ),
                                const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 12),
                                  child: Divider(height: 1),
                                ),
                                _SidebarItem(
                                  icon: Icons.download_outlined,
                                  activeIcon: Icons.download_rounded,
                                  label: 'Downloads',
                                  selected: currentIdx == 5,
                                  onTap: () => _goBranch(5),
                                ),
                                _SidebarItem(
                                  icon: Icons.history_rounded,
                                  activeIcon: Icons.history_rounded,
                                  label: 'History',
                                  selected: currentIdx == 6,
                                  onTap: () => _goBranch(6),
                                ),
                                _SidebarItem(
                                  icon: Icons.tune_rounded,
                                  activeIcon: Icons.tune_rounded,
                                  label: 'Settings',
                                  selected: currentIdx == 7,
                                  onTap: () => _goBranch(7),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(10),
                              onTap: () => _goBranch(1),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color:
                                      theme.colorScheme.surfaceContainerHighest,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: theme.dividerColor),
                                ),
                                child: Row(
                                  children: [
                                    Text(
                                      'Ctrl+K',
                                      style: theme.textTheme.labelSmall
                                          ?.copyWith(
                                            letterSpacing: 0.2,
                                            color: theme.colorScheme.onSurface,
                                          ),
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        'to search',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: theme.textTheme.bodySmall,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: RepaintBoundary(child: widget.navigationShell),
                    ),
                    _desktopNowPlayingPanel(theme),
                  ],
                ),
              ),
              DesktopPlayerBar(
                panelOpen: _desktopPanelOpen,
                onTogglePanel: () => _setDesktopPanel(!_desktopPanelOpen),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Quiet, hairline-bordered Swiss editorial bottom navigation bar.
class _EditorialBottomNav extends StatelessWidget {
  const _EditorialBottomNav({
    required this.selectedIndex,
    required this.onSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  static const _items = [
    (Icons.home_outlined, Icons.home_rounded, 'Home'),
    (Icons.search_rounded, Icons.search_rounded, 'Discover'),
    (Icons.radio_outlined, Icons.radio_rounded, 'Radio'),
    (Icons.bookmarks_outlined, Icons.bookmarks_rounded, 'Library'),
    (Icons.queue_music_outlined, Icons.queue_music_rounded, 'Queue'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        border: Border(top: BorderSide(color: theme.dividerColor)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 60,
          child: Row(
            children: [
              for (var i = 0; i < _items.length; i++)
                Expanded(
                  child: _EditorialNavItem(
                    icon: _items[i].$1,
                    activeIcon: _items[i].$2,
                    label: _items[i].$3,
                    selected: i == selectedIndex,
                    onTap: () => onSelected(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EditorialNavItem extends StatelessWidget {
  const _EditorialNavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = selected
        ? theme.colorScheme.primary
        : theme.colorScheme.onSurfaceVariant;

    return InkWell(
      onTap: onTap,
      splashColor: theme.colorScheme.primary.withValues(alpha: 0.08),
      highlightColor: Colors.transparent,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(selected ? activeIcon : icon, size: 22, color: color),
          const SizedBox(height: 3),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
              color: color,
              letterSpacing: 0.1,
            ),
          ),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  const _SidebarItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: ListTile(
        dense: true,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        selected: selected,
        selectedTileColor: theme.colorScheme.primaryContainer,
        selectedColor: theme.colorScheme.primary,
        leading: Icon(selected ? activeIcon : icon, size: 20),
        title: Text(
          label,
          style: TextStyle(
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
        onTap: onTap,
      ),
    );
  }
}
