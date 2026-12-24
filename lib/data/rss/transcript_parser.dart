import 'dart:convert';

import 'package:podcast_player/domain/models/podcast_models.dart';

/// Pure-Dart parser for Podcasting 2.0 transcripts in JSON, WebVTT, and SRT formats.
final class TranscriptParser {
  const TranscriptParser._();

  static List<TranscriptCue> parse({required String body, String? mimeType}) {
    final trimmed = body.trim();
    if (trimmed.isEmpty) return const [];

    final mime = mimeType?.toLowerCase().trim() ?? '';
    if (mime.contains('json') ||
        trimmed.startsWith('{') ||
        trimmed.startsWith('[')) {
      final jsonCues = _parseJson(trimmed);
      if (jsonCues.isNotEmpty) return jsonCues;
    }

    if (mime.contains('vtt') || trimmed.startsWith('WEBVTT')) {
      return _parseVttOrSrt(trimmed);
    }

    if (mime.contains('srt') ||
        mime.contains('subrip') ||
        _looksLikeTimedText(trimmed)) {
      return _parseVttOrSrt(trimmed);
    }

    return const [];
  }

  static bool _looksLikeTimedText(String body) => body.contains('-->');

  static List<TranscriptCue> _parseJson(String raw) {
    try {
      final decoded = jsonDecode(raw);
      final List<dynamic>? segments;
      if (decoded is Map<String, dynamic>) {
        final rawSegs = decoded['segments'] ?? decoded['cues'];
        segments = rawSegs is List ? rawSegs : null;
      } else if (decoded is List) {
        segments = decoded;
      } else {
        segments = null;
      }
      if (segments == null) return const [];

      final cues = <TranscriptCue>[];
      for (final item in segments) {
        if (item is! Map) continue;
        final startNum = item['startTime'] ?? item['start'];
        final endNum = item['endTime'] ?? item['end'];
        final body = (item['body'] ?? item['text'] ?? '').toString().trim();
        if (startNum is! num || body.isEmpty) continue;
        final startMs = (startNum * 1000).round();
        final endMs = endNum is num ? (endNum * 1000).round() : startMs + 4000;
        final speaker = (item['speaker'] as String?)?.trim();
        cues.add(
          TranscriptCue(
            start: Duration(milliseconds: startMs < 0 ? 0 : startMs),
            end: Duration(milliseconds: endMs < startMs ? startMs : endMs),
            text: _stripTags(body),
            speaker: (speaker != null && speaker.isNotEmpty) ? speaker : null,
          ),
        );
      }
      cues.sort((a, b) => a.start.compareTo(b.start));
      return cues;
    } catch (_) {
      return const [];
    }
  }

  static final _timeRangeRe = RegExp(
    r'(\d{1,2}:)?(\d{2}):(\d{2})[.,](\d{1,3})\s*-->\s*(\d{1,2}:)?(\d{2}):(\d{2})[.,](\d{1,3})',
  );
  static final _vttVoiceRe = RegExp(r'^<v\s+([^>]+)>(.*)$');
  static final _tagRe = RegExp(r'<[^>]+>');

  static List<TranscriptCue> _parseVttOrSrt(String raw) {
    final normalized = raw.replaceAll('\r\n', '\n').replaceAll('\r', '\n');
    final blocks = normalized.split(RegExp(r'\n{2,}'));
    final cues = <TranscriptCue>[];

    for (final block in blocks) {
      final lines = block
          .split('\n')
          .map((l) => l.trim())
          .where((l) => l.isNotEmpty)
          .toList();
      if (lines.isEmpty) continue;

      int timeIdx = -1;
      RegExpMatch? match;
      for (var i = 0; i < lines.length; i++) {
        final m = _timeRangeRe.firstMatch(lines[i]);
        if (m != null) {
          timeIdx = i;
          match = m;
          break;
        }
      }
      if (timeIdx == -1 || match == null || timeIdx + 1 >= lines.length) {
        continue;
      }

      final start = _parseTimestamp(
        match.group(1),
        match.group(2)!,
        match.group(3)!,
        match.group(4)!,
      );
      final end = _parseTimestamp(
        match.group(5),
        match.group(6)!,
        match.group(7)!,
        match.group(8)!,
      );

      var text = lines.sublist(timeIdx + 1).join(' ').trim();
      String? speaker;
      final voiceMatch = _vttVoiceRe.firstMatch(text);
      if (voiceMatch != null) {
        speaker = voiceMatch.group(1)?.trim();
        text = (voiceMatch.group(2) ?? '').trim();
      }
      text = _stripTags(text).trim();
      if (text.isEmpty) continue;

      cues.add(
        TranscriptCue(
          start: start,
          end: end >= start ? end : start,
          text: text,
          speaker: (speaker != null && speaker.isNotEmpty) ? speaker : null,
        ),
      );
    }

    cues.sort((a, b) => a.start.compareTo(b.start));
    return cues;
  }

  static Duration _parseTimestamp(
    String? hoursRaw,
    String minsRaw,
    String secsRaw,
    String msRaw,
  ) {
    final hours = hoursRaw != null
        ? int.tryParse(hoursRaw.replaceAll(':', '')) ?? 0
        : 0;
    final mins = int.tryParse(minsRaw) ?? 0;
    final secs = int.tryParse(secsRaw) ?? 0;
    final msPadded = msRaw.padRight(3, '0').substring(0, 3);
    final ms = int.tryParse(msPadded) ?? 0;
    return Duration(
      hours: hours,
      minutes: mins,
      seconds: secs,
      milliseconds: ms,
    );
  }

  static String _stripTags(String input) =>
      input.replaceAll(_tagRe, '').replaceAll(RegExp(r'\s+'), ' ').trim();
}
