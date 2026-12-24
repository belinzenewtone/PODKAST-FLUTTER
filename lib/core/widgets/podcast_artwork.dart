import 'package:material_ui/material_ui.dart';

/// First non-empty artwork URL. Empty strings from feeds must not block a
/// later show-level fallback.
String? resolveArtworkUrl(String? primary, [String? fallback]) {
  final first = primary?.trim();
  if (first != null && first.isNotEmpty) return first;
  final second = fallback?.trim();
  if (second != null && second.isNotEmpty) return second;
  return null;
}

/// Displays podcast or episode artwork with a clean, deterministic fallback
/// when artwork is missing or fails to load.
class PodcastArtwork extends StatelessWidget {
  const PodcastArtwork({
    super.key,
    required this.title,
    this.imageUrl,
    this.fallbackImageUrl,
    this.size = 56,
    this.borderRadius = 12,
  });

  final String title;
  final String? imageUrl;
  final String? fallbackImageUrl;
  final double size;
  final double borderRadius;

  static const _palettes = [
    (Color(0xFF1F3A5F), Color(0xFFF2C14E)),
    (Color(0xFF7A2E1D), Color(0xFFF4D9B5)),
    (Color(0xFF26332B), Color(0xFFC9D8A8)),
    (Color(0xFF14141A), Color(0xFF9FB4FF)),
    (Color(0xFF3B2A4D), Color(0xFFF2B8A0)),
    (Color(0xFF233D4D), Color(0xFFFE7F2D)),
    (Color(0xFF0F4C3A), Color(0xFFE6F2C3)),
  ];

  @override
  Widget build(BuildContext context) {
    // Use a single shared decode bucket so every screen (mini player, list,
    // library grid, now playing) shares the exact same ImageCache entry
    // without re-fetching or flashing initials.
    const decodePx = 512;
    final fallback = _PlaceholderArt(
      title: title,
      size: size,
      palette: _palettes[title.hashCode.abs() % _palettes.length],
    );

    final ringColor = Theme.of(
      context,
    ).colorScheme.onSurface.withValues(alpha: 0.08);
    return RepaintBoundary(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: SizedBox(
          width: size,
          height: size,
          child: Stack(
            fit: StackFit.expand,
            children: [
              _ArtworkImage(
                url: resolveArtworkUrl(imageUrl, fallbackImageUrl),
                fallbackUrl: resolveArtworkUrl(fallbackImageUrl),
                size: size,
                decodePx: decodePx,
                placeholder: fallback,
              ),
              IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(borderRadius),
                    border: Border.all(color: ringColor, width: 1),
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

class _ArtworkImage extends StatelessWidget {
  const _ArtworkImage({
    required this.url,
    required this.fallbackUrl,
    required this.size,
    required this.decodePx,
    required this.placeholder,
  });

  final String? url;
  final String? fallbackUrl;
  final double size;
  final int decodePx;
  final Widget placeholder;

  @override
  Widget build(BuildContext context) {
    if (url == null) return placeholder;
    return Image.network(
      url!,
      width: size,
      height: size,
      cacheWidth: decodePx,
      gaplessPlayback: true,
      filterQuality: FilterQuality.medium,
      fit: BoxFit.cover,
      frameBuilder: (_, child, frame, wasSyncLoaded) {
        if (wasSyncLoaded || frame != null) return child;
        return placeholder;
      },
      errorBuilder: (_, _, _) {
        final next = fallbackUrl;
        if (next != null && next != url) {
          return _ArtworkImage(
            url: next,
            fallbackUrl: null,
            size: size,
            decodePx: decodePx,
            placeholder: placeholder,
          );
        }
        return placeholder;
      },
    );
  }
}

class _PlaceholderArt extends StatelessWidget {
  const _PlaceholderArt({
    required this.title,
    required this.size,
    required this.palette,
  });

  final String title;
  final double size;
  final (Color, Color) palette;

  @override
  Widget build(BuildContext context) {
    final (bg, accent) = palette;
    final initials = title
        .trim()
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .take(2)
        .map((w) => w[0].toUpperCase())
        .join();

    return Container(
      width: size,
      height: size,
      color: bg,
      alignment: Alignment.center,
      child: Text(
        initials.isEmpty ? 'P' : initials,
        style: TextStyle(
          color: accent,
          fontWeight: FontWeight.w700,
          fontSize: (size * 0.32).clamp(13.0, 44.0),
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class EmptyStateView extends StatelessWidget {
  const EmptyStateView({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.action,
  });

  final IconData icon;
  final String title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 44),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(
                  icon,
                  size: 28,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Text(
                message,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              if (action != null) ...[const SizedBox(height: 20), action!],
            ],
          ),
        ),
      ),
    );
  }
}
