# Testing Strategy

Run all automated tests with:

```powershell
dart format .
flutter analyze
flutter test
```

## Suites

1. **URL Validation & RSS Parser (`test/unit/feed_url_validator_test.dart`, `test/unit/rss_feed_parser_test.dart`)**
   - Deterministic fixtures under `test/fixtures/rss/`.
   - Covers standard RSS 2.0 + iTunes + Podcasting 2.0 chapters, alternate namespace prefixes, relative URL resolution, missing GUID deterministic SHA-256 fallback, invalid dates, duration formats, HTML sanitization, HTML rejection, malformed XML, and 250-item large feed parsing.
2. **Database & Repositories (`test/unit/database_repositories_test.dart`)**
   - Uses `NativeDatabase.memory()` with real SQLite + foreign keys.
   - Verifies transactional `saveParsedFeed`, refresh deduplication without deleting older episodes, queue `playNext`/`playLast`/`reorder`/`remove`, progress & history, `markAllPlayedForPodcast(olderThan:)`, local library search, downloads, and preferences.
3. **OPML Import/Export (`test/unit/opml_service_test.dart`)**
   - Round-trip export/import, URL deduplication, invalid URL skipping.
4. **Playback Controller (`test/unit/playback_controller_test.dart`)**
   - Uses `FakeAudioEngine` + in-memory `AppDatabase`.
   - Verifies resume with 3-second rewind, progress persistence on pause/seek, and sleep timer state transitions.
5. **Widget & Responsive Layout Tests (`test/widget_test.dart`)**
   - Verifies mobile (`390x844`) onboarding, bottom navigation tabs, empty states, and desktop (`1280x800`) sidebar, persistent bottom player bar, populated Home, and keyboard shortcuts settings.
