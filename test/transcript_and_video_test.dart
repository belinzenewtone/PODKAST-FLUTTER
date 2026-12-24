import 'package:flutter_test/flutter_test.dart';
import 'package:podcast_player/data/rss/rss_feed_parser.dart';
import 'package:podcast_player/data/rss/transcript_parser.dart';
import 'package:podcast_player/domain/models/podcast_models.dart';

void main() {
  group('TranscriptParser', () {
    test('parses Podcasting 2.0 JSON transcript', () {
      const jsonBody = '''
      {
        "version": "1.0.0",
        "segments": [
          {"speaker": "Host", "startTime": 1.5, "endTime": 5.0, "body": "Welcome back!"},
          {"startTime": 5.5, "endTime": 10.0, "body": "Today we discuss RSS."}
        ]
      }
      ''';
      final cues = TranscriptParser.parse(
        body: jsonBody,
        mimeType: 'application/json',
      );
      expect(cues.length, 2);
      expect(cues.first.speaker, 'Host');
      expect(cues.first.start, const Duration(milliseconds: 1500));
      expect(cues.first.text, 'Welcome back!');
      expect(cues.last.speaker, isNull);
    });

    test('parses WebVTT with voice tags', () {
      const vtt = '''
WEBVTT

00:00:01.000 --> 00:00:04.250
<v Alice>Hello everyone</v>

00:01:05.500 --> 00:01:10.000
Second line of transcript
''';
      final cues = TranscriptParser.parse(body: vtt, mimeType: 'text/vtt');
      expect(cues.length, 2);
      expect(cues.first.speaker, 'Alice');
      expect(cues.first.text, 'Hello everyone');
      expect(
        cues.last.start,
        const Duration(minutes: 1, seconds: 5, milliseconds: 500),
      );
    });

    test('parses SRT subtitles', () {
      const srt = '''
1
00:00:02,000 --> 00:00:06,500
First subtitle line
continued here.

2
00:00:07,000 --> 00:00:11,000
Second subtitle.
''';
      final cues = TranscriptParser.parse(
        body: srt,
        mimeType: 'application/srt',
      );
      expect(cues.length, 2);
      expect(cues.first.text, 'First subtitle line continued here.');
      expect(cues.first.start, const Duration(seconds: 2));
    });
  });

  group('RSS video & transcript extraction', () {
    test('extracts podcast:transcript and video alternateEnclosure', () {
      const xml = '''
      <rss version="2.0" xmlns:podcast="https://podcastindex.org/namespace/1.0">
        <channel>
          <title>Video Tech Show</title>
          <item>
            <title>Episode 1</title>
            <guid>ep-1</guid>
            <enclosure url="https://example.com/ep1.mp3" type="audio/mpeg" length="12345"/>
            <podcast:transcript url="https://example.com/ep1.vtt" type="text/vtt"/>
            <podcast:alternateEnclosure type="video/mp4">
              <podcast:source uri="https://example.com/ep1.mp4"/>
            </podcast:alternateEnclosure>
          </item>
        </channel>
      </rss>
      ''';
      final parsed = const RssFeedParser().parse(
        xmlBody: xml,
        finalFeedUri: Uri.parse('https://example.com/feed.xml'),
      );
      expect(parsed.episodes.length, 1);
      final ep = parsed.episodes.first;
      expect(ep.transcriptUrl, 'https://example.com/ep1.vtt');
      expect(ep.transcriptMimeType, 'text/vtt');
      expect(ep.videoUrl, 'https://example.com/ep1.mp4');
      expect(Episode.isVideoMedia(ep.videoUrl!, 'video/mp4'), isTrue);
    });
  });
}
