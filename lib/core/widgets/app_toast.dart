import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/theme/app_motion.dart';

/// Twitter/X-style centered, pill-shaped toast notifications that smoothly
/// stack multiple messages at the top of the screen without covering the
/// mini-player or bottom navigation bar.
final class AppToast {
  AppToast._();

  static final ValueNotifier<List<_ToastItem>> _items = ValueNotifier(const []);
  static OverlayEntry? _entry;
  static int _nextId = 0;

  static void show(
    BuildContext context,
    String message, {
    IconData? icon,
    bool isError = false,
    Duration duration = const Duration(milliseconds: 2600),
  }) {
    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) return;

    if (_entry == null) {
      _entry = OverlayEntry(builder: (_) => const _ToastStackOverlay());
      overlay.insert(_entry!);
    }

    final id = ++_nextId;
    // Strip generic checkmarks/ticks from pill notifications per design system.
    final cleanIcon = icon == Icons.check_rounded ? null : icon;
    final item = _ToastItem(
      id: id,
      message: message,
      icon: cleanIcon,
      isError: isError,
    );

    final current = List<_ToastItem>.from(_items.value)..insert(0, item);
    if (current.length > 3) {
      current.removeRange(3, current.length);
    }
    _items.value = current;

    Timer(duration, () => _dismiss(id));
  }

  static void _dismiss(int id) {
    final items = _items.value;
    final match = items.where((t) => t.id == id);
    if (match.isEmpty || match.first.exiting) return;

    _items.value = [
      for (final item in items)
        if (item.id == id) item.copyWith(exiting: true) else item,
    ];

    Timer(AppMotion.close, () {
      final next = _items.value.where((t) => t.id != id).toList();
      _items.value = next;
      if (next.isEmpty) {
        _entry?.remove();
        _entry = null;
      }
    });
  }
}

final class _ToastItem {
  const _ToastItem({
    required this.id,
    required this.message,
    this.icon,
    this.isError = false,
    this.exiting = false,
  });

  final int id;
  final String message;
  final IconData? icon;
  final bool isError;
  final bool exiting;

  _ToastItem copyWith({bool? exiting}) {
    return _ToastItem(
      id: id,
      message: message,
      icon: icon,
      isError: isError,
      exiting: exiting ?? this.exiting,
    );
  }
}

class _ToastStackOverlay extends StatelessWidget {
  const _ToastStackOverlay();

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;
    return Positioned(
      top: topInset + 12,
      left: 16,
      right: 16,
      child: IgnorePointer(
        ignoring: false,
        child: ValueListenableBuilder<List<_ToastItem>>(
          valueListenable: AppToast._items,
          builder: (context, items, _) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final item in items)
                  _AnimatedToastPill(
                    key: ValueKey(item.id),
                    item: item,
                    onTap: () => AppToast._dismiss(item.id),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _AnimatedToastPill extends StatefulWidget {
  const _AnimatedToastPill({
    super.key,
    required this.item,
    required this.onTap,
  });

  final _ToastItem item;
  final VoidCallback onTap;

  @override
  State<_AnimatedToastPill> createState() => _AnimatedToastPillState();
}

class _AnimatedToastPillState extends State<_AnimatedToastPill>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: AppMotion.sheetOpen,
      reverseDuration: AppMotion.close,
    );
    final curve = CurvedAnimation(
      parent: _ctrl,
      curve: AppMotion.enter,
      reverseCurve: AppMotion.exit,
    );
    _fade = curve;
    _slide = Tween<Offset>(
      begin: const Offset(0, -0.35),
      end: Offset.zero,
    ).animate(curve);
    _scale = Tween<double>(begin: 0.94, end: 1.0).animate(curve);
    _ctrl.forward();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (AppMotion.reduce(context) && _ctrl.value == 0) {
      _ctrl.value = 1;
    }
  }

  @override
  void didUpdateWidget(covariant _AnimatedToastPill oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.item.exiting && !oldWidget.item.exiting) {
      if (AppMotion.reduce(context)) {
        _ctrl.value = 0;
      } else {
        _ctrl.reverse();
      }
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bg = widget.item.isError
        ? theme.colorScheme.error
        : theme.colorScheme.primary;
    final fg = widget.item.isError
        ? theme.colorScheme.onError
        : theme.colorScheme.onPrimary;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: FadeTransition(
        opacity: _fade,
        child: SlideTransition(
          position: _slide,
          child: ScaleTransition(
            scale: _scale,
            child: GestureDetector(
              onTap: widget.onTap,
              child: Material(
                color: bg,
                elevation: 6,
                shadowColor: Colors.black.withValues(alpha: 0.35),
                shape: const StadiumBorder(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (widget.item.icon != null) ...[
                        Icon(widget.item.icon, size: 16, color: fg),
                        const SizedBox(width: 8),
                      ],
                      Flexible(
                        child: Text(
                          widget.item.message,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: fg,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.1,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
