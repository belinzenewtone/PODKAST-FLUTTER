import 'dart:async';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

/// Fast, dependency-free dominant color extractor for podcast artwork.
///
/// Downsamples the image to 24×24 via [ResizeImage] (576 pixels), averages
/// weighted chromatic pixels in <2ms, and caches results by URL so switching
/// episodes is instant and never causes jank.
final class ArtworkPalette {
  const ArtworkPalette({
    required this.seed,
    required this.darkSurfaceTint,
    required this.lightSurfaceTint,
    required this.accent,
  });

  final Color seed;
  final Color darkSurfaceTint;
  final Color lightSurfaceTint;
  final Color accent;

  static final Map<String, ArtworkPalette> _cache = {};
  static const int _maxCacheEntries = 48;

  static ArtworkPalette? cached(String? url) =>
      (url == null || url.isEmpty) ? null : _cache[url];

  static Future<ArtworkPalette?> extract(String? url) async {
    if (url == null || url.isEmpty) return null;
    final hit = _cache[url];
    if (hit != null) return hit;

    try {
      final provider = ResizeImage(
        NetworkImage(url),
        width: 24,
        height: 24,
        policy: ResizeImagePolicy.fit,
      );
      final completer = Completer<ui.Image>();
      final stream = provider.resolve(ImageConfiguration.empty);
      late ImageStreamListener listener;
      listener = ImageStreamListener(
        (info, _) {
          if (!completer.isCompleted) {
            completer.complete(info.image);
          }
          stream.removeListener(listener);
        },
        onError: (e, _) {
          if (!completer.isCompleted) {
            completer.completeError(e);
          }
          stream.removeListener(listener);
        },
      );
      stream.addListener(listener);

      final image = await completer.future.timeout(const Duration(seconds: 4));
      final byteData = await image.toByteData(
        format: ui.ImageByteFormat.rawRgba,
      );
      if (byteData == null) return null;

      final bytes = byteData.buffer.asUint8List();
      double rSum = 0, gSum = 0, bSum = 0, weightSum = 0;

      for (var i = 0; i + 3 < bytes.length; i += 4) {
        final a = bytes[i + 3];
        if (a < 128) continue;
        final r = bytes[i] / 255.0;
        final g = bytes[i + 1] / 255.0;
        final b = bytes[i + 2] / 255.0;
        final maxC = r > g ? (r > b ? r : b) : (g > b ? g : b);
        final minC = r < g ? (r < b ? r : b) : (g < b ? g : b);
        final sat = maxC == 0 ? 0.0 : (maxC - minC) / maxC;
        final luma = 0.299 * r + 0.587 * g + 0.114 * b;
        // Favor saturated, mid-luminance pixels; down-weight pure black/white.
        final lumaWeight = 1.0 - (luma - 0.5).abs() * 1.4;
        final w = (0.15 + sat * 2.4) * lumaWeight.clamp(0.1, 1.0);
        rSum += r * w;
        gSum += g * w;
        bSum += b * w;
        weightSum += w;
      }

      if (weightSum <= 0) return null;

      final seed = Color.fromARGB(
        255,
        ((rSum / weightSum) * 255).round().clamp(0, 255),
        ((gSum / weightSum) * 255).round().clamp(0, 255),
        ((bSum / weightSum) * 255).round().clamp(0, 255),
      );
      final hsl = HSLColor.fromColor(seed);
      final darkTint = hsl
          .withSaturation((hsl.saturation * 0.72).clamp(0.24, 0.62))
          .withLightness(0.24)
          .toColor();
      final lightTint = hsl
          .withSaturation((hsl.saturation * 0.50).clamp(0.16, 0.46))
          .withLightness(0.90)
          .toColor();
      final accent = hsl
          .withSaturation(hsl.saturation.clamp(0.38, 0.72))
          .withLightness(0.56)
          .toColor();

      final palette = ArtworkPalette(
        seed: seed,
        darkSurfaceTint: darkTint,
        lightSurfaceTint: lightTint,
        accent: accent,
      );

      if (_cache.length >= _maxCacheEntries) {
        _cache.remove(_cache.keys.first);
      }
      _cache[url] = palette;
      return palette;
    } catch (_) {
      return null;
    }
  }
}
