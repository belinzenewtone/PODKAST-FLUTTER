/// Utilities for sanitizing untrusted RSS HTML show notes and extracting timestamps.
final class HtmlSanitizer {
  const HtmlSanitizer._();

  static final _scriptOrStyle = RegExp(
    r'<(script|style|iframe|object|embed)[^>]*>[\s\S]*?</\1>',
    caseSensitive: false,
  );
  static final _tags = RegExp(r'<[^>]+>');
  static final _multiSpace = RegExp(r'[ \t]+');
  static final _multiNewline = RegExp(r'\n{3,}');

  /// Converts HTML show notes into clean plain text for summaries and safe rendering.
  static String toPlainText(String? raw) {
    if (raw == null || raw.trim().isEmpty) return '';
    var text = raw.replaceAll(_scriptOrStyle, ' ');
    text = text.replaceAll(
      RegExp(r'</(p|div|li|h[1-6]|tr)>|<br\s*/?>', caseSensitive: false),
      '\n',
    );
    text = text.replaceAll(_tags, '');
    text = _decodeEntities(text);
    text = text.replaceAll('\r\n', '\n');
    text = text.replaceAll(_multiSpace, ' ');
    text = text.replaceAll(RegExp(r' *\n *'), '\n');
    text = text.replaceAll(_multiNewline, '\n\n');
    return text.trim();
  }

  /// Strips dangerous tags (`script`, `style`, `iframe`, `object`, `embed`)
  /// and inline `on*` event handlers / `javascript:` URLs.
  static String sanitizeHtml(String? raw) {
    if (raw == null || raw.trim().isEmpty) return '';
    var safe = raw.replaceAll(_scriptOrStyle, '');
    safe = safe.replaceAll(
      RegExp(
        r'\son\w+\s*=\s*("[^"]*"|'
        "'"
        r"[^']*'"
        r'|[^\s>]+)',
        caseSensitive: false,
      ),
      '',
    );
    safe = safe.replaceAll(RegExp(r'javascript\s*:', caseSensitive: false), '');
    return safe.trim();
  }

  static String _decodeEntities(String input) {
    return input
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&amp;', '&')
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'")
        .replaceAll('&apos;', "'")
        .replaceAllMapped(RegExp(r'&#(\d+);'), (m) {
          final code = int.tryParse(m.group(1)!);
          return code != null ? String.fromCharCode(code) : m.group(0)!;
        })
        .replaceAllMapped(RegExp(r'&#x([0-9a-fA-F]+);'), (m) {
          final code = int.tryParse(m.group(1)!, radix: 16);
          return code != null ? String.fromCharCode(code) : m.group(0)!;
        });
  }
}

/// Parses RSS/iTunes durations (`HH:MM:SS`, `MM:SS`, or raw seconds).
Duration? parseRssDuration(String? raw) {
  if (raw == null) return null;
  final trimmed = raw.trim();
  if (trimmed.isEmpty) return null;

  if (!trimmed.contains(':')) {
    final secs = double.tryParse(trimmed);
    if (secs == null || secs < 0) return null;
    return Duration(seconds: secs.round());
  }

  final parts = trimmed
      .split(':')
      .map((p) => double.tryParse(p.trim()))
      .toList();
  if (parts.any((p) => p == null || p < 0)) return null;

  if (parts.length == 2) {
    final m = parts[0]!.round();
    final s = parts[1]!.round();
    return Duration(minutes: m, seconds: s);
  }
  if (parts.length == 3) {
    final h = parts[0]!.round();
    final m = parts[1]!.round();
    final s = parts[2]!.round();
    return Duration(hours: h, minutes: m, seconds: s);
  }
  return null;
}

/// Parses common RSS `pubDate` formats (RFC 822 / RFC 2822 and ISO 8601).
DateTime? parseRssDate(String? raw) {
  if (raw == null) return null;
  final trimmed = raw.trim();
  if (trimmed.isEmpty) return null;

  // ISO 8601 fast path.
  final iso = DateTime.tryParse(trimmed);
  if (iso != null) return iso.toUtc();

  // RFC 822 / 2822: e.g. "Tue, 16 Dec 2026 08:30:00 +0000" or "16 Dec 2026 08:30 GMT"
  final rfc = RegExp(
    r'^(?:[A-Za-z]{3},\s*)?(\d{1,2})\s+([A-Za-z]{3})\s+(\d{2,4})\s+(\d{1,2}):(\d{2})(?::(\d{2}))?\s*(.*)$',
  ).firstMatch(trimmed);
  if (rfc == null) return null;

  const months = {
    'jan': 1,
    'feb': 2,
    'mar': 3,
    'apr': 4,
    'may': 5,
    'jun': 6,
    'jul': 7,
    'aug': 8,
    'sep': 9,
    'oct': 10,
    'nov': 11,
    'dec': 12,
  };
  final day = int.tryParse(rfc.group(1)!);
  final month = months[rfc.group(2)!.toLowerCase()];
  var year = int.tryParse(rfc.group(3)!);
  final hour = int.tryParse(rfc.group(4)!);
  final minute = int.tryParse(rfc.group(5)!);
  final second = int.tryParse(rfc.group(6) ?? '0') ?? 0;
  if (day == null ||
      month == null ||
      year == null ||
      hour == null ||
      minute == null) {
    return null;
  }
  if (year < 100) year += 2000;

  var dt = DateTime.utc(year, month, day, hour, minute, second);
  final tz = (rfc.group(7) ?? '').trim();
  final tzOffset = _parseTimezoneOffset(tz);
  if (tzOffset != null) {
    dt = dt.subtract(tzOffset);
  }
  return dt;
}

Duration? _parseTimezoneOffset(String tz) {
  if (tz.isEmpty || tz == 'GMT' || tz == 'UTC' || tz == 'Z') {
    return Duration.zero;
  }
  final numMatch = RegExp(r'^([+-])(\d{2}):?(\d{2})$').firstMatch(tz);
  if (numMatch != null) {
    final sign = numMatch.group(1) == '-' ? -1 : 1;
    final h = int.parse(numMatch.group(2)!);
    final m = int.parse(numMatch.group(3)!);
    return Duration(minutes: sign * (h * 60 + m));
  }
  const named = {
    'EST': -5,
    'EDT': -4,
    'CST': -6,
    'CDT': -5,
    'MST': -7,
    'MDT': -6,
    'PST': -8,
    'PDT': -7,
    'CET': 1,
    'CEST': 2,
    'BST': 1,
  };
  final h = named[tz.toUpperCase()];
  return h != null ? Duration(hours: h) : Duration.zero;
}
