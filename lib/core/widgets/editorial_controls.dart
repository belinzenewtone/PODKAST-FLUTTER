import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/theme/app_motion.dart';
import 'package:podcast_player/app/theme/app_theme.dart';

/// Editorial screen header with muted kicker subtitle, Georgia serif display
/// title, and optional right-aligned actions.
class EditorialPageHeader extends StatelessWidget {
  const EditorialPageHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
    this.isWide = false,
    this.topPadding,
    this.bottomPadding = 16,
    this.horizontalPadding,
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;
  final bool isWide;
  final double? topPadding;
  final double bottomPadding;
  final double? horizontalPadding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hPad =
        horizontalPadding ??
        (isWide ? AppTokens.desktopGutter : AppTokens.mobileGutter);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        hPad,
        topPadding ?? (isWide ? 28 : 16),
        hPad,
        bottomPadding,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (subtitle != null && subtitle!.isNotEmpty) ...[
                  Text(
                    subtitle!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 2),
                ],
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.headlineLarge,
                ),
              ],
            ),
          ),
          if (trailing != null) ...[const SizedBox(width: 12), trailing!],
        ],
      ),
    );
  }
}

/// Tracked uppercase micro-header matching the Swiss editorial hierarchy
/// (e.g., CONTINUE, YOUR SHOWS, NEW EPISODES, UP NEXT, CHAPTERS, SHOW NOTES).
class EditorialSectionHeader extends StatelessWidget {
  const EditorialSectionHeader({
    super.key,
    required this.title,
    this.isWide = false,
    this.trailing,
    this.topPadding = 22,
    this.bottomPadding = 10,
    this.horizontalPadding,
  });

  final String title;
  final bool isWide;
  final Widget? trailing;
  final double topPadding;
  final double bottomPadding;
  final double? horizontalPadding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hPad =
        horizontalPadding ??
        (isWide ? AppTokens.desktopGutter : AppTokens.mobileGutter);
    return Padding(
      padding: EdgeInsets.fromLTRB(hPad, topPadding, hPad, bottomPadding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Text(
              title.toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelSmall?.copyWith(
                letterSpacing: 1.2,
                fontWeight: FontWeight.w700,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          if (trailing != null) ...[const SizedBox(width: 8), trailing!],
        ],
      ),
    );
  }
}

/// Hairline-bordered flat surface card (zero drop shadow, 1px hairline stroke).
class EditorialHairlineCard extends StatelessWidget {
  const EditorialHairlineCard({
    super.key,
    required this.child,
    this.borderRadius = AppTokens.cardRadius,
    this.padding,
    this.color,
    this.borderColor,
    this.onTap,
  });

  final Widget child;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final Color? color;
  final Color? borderColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final radius = BorderRadius.circular(borderRadius);
    final content = padding != null
        ? Padding(padding: padding!, child: child)
        : child;

    return Material(
      color: color ?? theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(color: borderColor ?? theme.dividerColor),
      ),
      clipBehavior: Clip.antiAlias,
      child: onTap != null
          ? InkWell(borderRadius: radius, onTap: onTap, child: content)
          : content,
    );
  }
}

/// Circular 38px hairline-bordered or vermilion-filled icon button.
class EditorialCircleIconButton extends StatelessWidget {
  const EditorialCircleIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.tooltip,
    this.filled = false,
    this.size = AppTokens.circleButton,
    this.iconSize = AppTokens.iconMd,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final String? tooltip;
  final bool filled;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bg = filled ? theme.colorScheme.primary : theme.colorScheme.surface;
    final fg = filled
        ? theme.colorScheme.onPrimary
        : theme.colorScheme.onSurface;
    final border = filled ? Colors.transparent : theme.dividerColor;

    final btn = SizedBox(
      width: AppTokens.touchTarget,
      height: AppTokens.touchTarget,
      child: Center(
        child: Material(
          color: bg,
          shape: CircleBorder(side: BorderSide(color: border)),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onPressed,
            child: SizedBox(
              width: size,
              height: size,
              child: Icon(icon, size: iconSize, color: fg),
            ),
          ),
        ),
      ),
    );

    if (tooltip != null) {
      return Tooltip(message: tooltip!, child: btn);
    }
    return btn;
  }
}

/// Clean recessed editorial search bar (Warm Sand in Light, Warm Slate in Dark).
class EditorialSearchBar extends StatelessWidget {
  const EditorialSearchBar({
    super.key,
    required this.controller,
    required this.hintText,
    this.onChanged,
    this.onSubmitted,
    this.onClear,
  });

  final TextEditingController controller;
  final String hintText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      height: AppTokens.searchHeight,
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppTokens.inputRadius),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        textInputAction: TextInputAction.search,
        style: theme.textTheme.bodyMedium,
        textAlignVertical: TextAlignVertical.center,
        decoration: InputDecoration(
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 11,
          ),
          hintText: hintText,
          hintStyle: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
          prefixIcon: Icon(
            Icons.search_rounded,
            size: 20,
            color: theme.colorScheme.onSurfaceVariant,
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 42,
            minHeight: 42,
          ),
          suffixIcon: controller.text.isNotEmpty
              ? IconButton(
                  tooltip: 'Clear',
                  iconSize: 18,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: AppTokens.iconButton,
                    minHeight: AppTokens.iconButton,
                  ),
                  onPressed: onClear,
                  icon: Icon(
                    Icons.close_rounded,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                )
              : null,
          border: InputBorder.none,
        ),
      ),
    );
  }
}

/// Editorial filter pill (All, Unplayed, Downloaded, Categories, Hide played).
/// Soft blush fill + vermilion text when selected; crisp white/surface with
/// hairline border when unselected.
class EditorialFilterPill extends StatelessWidget {
  const EditorialFilterPill({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bg = selected
        ? theme.colorScheme.primaryContainer
        : theme.colorScheme.surface;
    final fg = selected
        ? theme.colorScheme.primary
        : theme.colorScheme.onSurface;
    final border = selected
        ? theme.colorScheme.primary.withValues(alpha: 0.25)
        : theme.dividerColor;

    return Material(
      color: bg,
      shape: StadiumBorder(side: BorderSide(color: border)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppTokens.chipHeight),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 15, color: fg),
                  const SizedBox(width: 5),
                ],
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                    color: fg,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Option descriptor for [EditorialSegmentedControl].
class EditorialSegment<T> {
  const EditorialSegment({required this.value, this.label, this.icon});

  final T value;
  final String? label;
  final IconData? icon;
}

/// Sleek Swiss-editorial segmented control replacing bulky Material 3
/// SegmentedButton checkmarks & heavy borders.
class EditorialSegmentedControl<T> extends StatelessWidget {
  const EditorialSegmentedControl({
    super.key,
    required this.segments,
    required this.selected,
    required this.onChanged,
    this.expanded = false,
    this.compact = false,
    this.useSoftAccent = true,
  });

  final List<EditorialSegment<T>> segments;
  final T selected;
  final ValueChanged<T> onChanged;
  final bool expanded;
  final bool compact;
  final bool useSoftAccent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final radius = compact ? 10.0 : 12.0;

    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: theme.dividerColor.withValues(alpha: 0.65)),
      ),
      child: Row(
        mainAxisSize: expanded ? MainAxisSize.max : MainAxisSize.min,
        children: [
          for (final seg in segments)
            _SegmentTile<T>(
              segment: seg,
              isSelected: seg.value == selected,
              expanded: expanded,
              compact: compact,
              useSoftAccent: useSoftAccent,
              onTap: () => onChanged(seg.value),
            ),
        ],
      ),
    );
  }
}

class _SegmentTile<T> extends StatelessWidget {
  const _SegmentTile({
    required this.segment,
    required this.isSelected,
    required this.expanded,
    required this.compact,
    required this.useSoftAccent,
    required this.onTap,
  });

  final EditorialSegment<T> segment;
  final bool isSelected;
  final bool expanded;
  final bool compact;
  final bool useSoftAccent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final activeBg = useSoftAccent
        ? theme.colorScheme.primaryContainer
        : theme.colorScheme.surface;
    final activeFg = useSoftAccent
        ? theme.colorScheme.primary
        : theme.colorScheme.onSurface;
    final inactiveFg = theme.colorScheme.onSurfaceVariant;

    final child = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppMotion.fade,
        curve: AppMotion.move,
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 8 : 10,
          vertical: compact ? 5 : 7,
        ),
        decoration: BoxDecoration(
          color: isSelected ? activeBg : Colors.transparent,
          borderRadius: BorderRadius.circular(compact ? 7 : 9),
          border: isSelected && !useSoftAccent
              ? Border.all(color: theme.dividerColor)
              : null,
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (segment.icon != null)
              Icon(
                segment.icon,
                size: compact ? 16 : 18,
                color: isSelected ? activeFg : inactiveFg,
              ),
            if (segment.icon != null && segment.label != null)
              const SizedBox(width: 4),
            if (segment.label != null)
              Flexible(
                child: Text(
                  segment.label!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: compact ? 12 : 13,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    color: isSelected ? activeFg : inactiveFg,
                  ),
                ),
              ),
          ],
        ),
      ),
    );

    return expanded ? Expanded(child: child) : child;
  }
}

/// Smoothly animated 3-bar acoustic equalizer icon for active playback states.
/// Dances organically while [playing] is true; rests at calm low bars when
/// paused or when Reduce Motion is enabled.
class EditorialEqualizerIcon extends StatefulWidget {
  const EditorialEqualizerIcon({
    super.key,
    this.color,
    this.size = 18,
    this.playing = true,
  });

  final Color? color;
  final double size;
  final bool playing;

  @override
  State<EditorialEqualizerIcon> createState() => _EditorialEqualizerIconState();
}

class _EditorialEqualizerIconState extends State<EditorialEqualizerIcon>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1150),
    );
  }

  void _syncAnimation() {
    final reduce = AppMotion.reduce(context);
    if (widget.playing && !reduce) {
      if (!_ctrl.isAnimating) _ctrl.repeat();
    } else {
      if (_ctrl.isAnimating) _ctrl.stop();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncAnimation();
  }

  @override
  void didUpdateWidget(covariant EditorialEqualizerIcon oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.playing != widget.playing) {
      _syncAnimation();
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  double _barFraction(double t, double phase, double freq) {
    if (!widget.playing) {
      return switch (phase) {
        0.0 => 0.34,
        2.1 => 0.52,
        _ => 0.40,
      };
    }
    final wave = 0.5 + 0.5 * math.sin((t * 2 * math.pi * freq) + phase);
    return 0.24 + (wave * 0.72);
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.color ?? Theme.of(context).colorScheme.primary;
    final barWidth = (widget.size * 0.15).clamp(2.0, 3.2);

    return RepaintBoundary(
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: AnimatedBuilder(
          animation: _ctrl,
          builder: (context, _) {
            final t = _ctrl.value;
            final h1 = widget.size * _barFraction(t, 0.0, 1.0);
            final h2 = widget.size * _barFraction(t, 2.1, 1.0);
            final h3 = widget.size * _barFraction(t, 4.0, 1.0);
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _bar(c, barWidth, h1),
                _bar(c, barWidth, h2),
                _bar(c, barWidth, h3),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _bar(Color color, double width, double height) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(width),
      ),
    );
  }
}

/// Standardized smooth scale + fade switcher used for play/pause, badges, and
/// toggle icons across the app.
class EditorialScaleFadeSwitcher extends StatelessWidget {
  const EditorialScaleFadeSwitcher({
    super.key,
    required this.child,
    this.duration = AppMotion.fade,
  });

  final Widget child;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: duration,
      transitionBuilder: (c, anim) => ScaleTransition(
        scale: anim,
        child: FadeTransition(opacity: anim, child: c),
      ),
      child: child,
    );
  }
}

/// Opens a root-navigator modal bottom sheet with consistent drag handle and
/// scroll behavior so bottom navigation and mini player never overlap it.
Future<T?> showEditorialSheet<T>(
  BuildContext context, {
  required WidgetBuilder builder,
}) {
  return showModalBottomSheet<T>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    showDragHandle: true,
    builder: builder,
  );
}
