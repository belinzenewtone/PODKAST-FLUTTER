# Database Schema & Migration Policy

Engine: **Drift 2.36.0** + **SQLite** (`drift_flutter`), `PRAGMA foreign_keys = ON`.
Schema version: **2**.

## Tables (`lib/database/tables/tables.dart`)

- **`podcasts`** — `id` (PK), `feed_url` (UNIQUE), `title`, `description`, `author`, `artwork_url`, `website_url`, `language`, `category`, `etag`, `last_modified`, `last_fetched_at`, `custom_speed`, `skip_intro_seconds`, `skip_outro_seconds`, `created_at`, `updated_at`.
- **`subscriptions`** — `podcast_id` (PK, FK -> `podcasts.id` CASCADE), `subscribed_at`, `notifications_enabled`, `is_archived`.
- **`episodes`** — `id` (PK), `podcast_id` (FK -> `podcasts.id` CASCADE), `guid`, `stable_identity` (UNIQUE per `podcast_id`), `title`, `description`, `html_description`, `enclosure_url`, `enclosure_mime_type`, `enclosure_length_bytes`, `published_at`, `duration_ms`, `artwork_url`, `author`, `episode_number`, `season_number`, `is_explicit`, `chapters_url`, `transcript_url`, `transcript_mime_type`, `video_url`, `is_starred`, `first_seen_at`, `updated_at`.
- **`episode_chapters`** — `id` (PK), `episode_id` (FK -> `episodes.id` CASCADE), `position_index`, `start_ms`, `title`, `url`, `image_url`, `is_skipped`.
- **`episode_bookmarks`** — `id` (PK), `episode_id` (FK -> `episodes.id` CASCADE), `position_ms`, `note`, `created_at`.
- **`playback_progress`** — `episode_id` (PK, FK -> `episodes.id` CASCADE), `position_ms`, `duration_ms`, `is_completed`, `last_played_at`, `updated_at`.
- **`playback_queue`** — `id` (PK), `episode_id` (FK -> `episodes.id` CASCADE), `queue_position`, `added_at`.
- **`downloads`** — `episode_id` (PK, FK -> `episodes.id` CASCADE), `status`, `local_path`, `bytes_downloaded`, `total_bytes`, `error_message`, `updated_at`.
- **`app_preferences`** — typed single-row settings table (`id = 1`).

## Indexes

- `idx_episodes_podcast_pub` on `episodes (podcast_id, published_at DESC)`
- `idx_queue_pos` on `playback_queue (queue_position ASC)`
- `idx_progress_last_played` on `playback_progress (last_played_at DESC)`
- `idx_bookmarks_episode` on `episode_bookmarks (episode_id, position_ms ASC)`

## Migration Policy

1. Increment `schemaVersion` in `AppDatabase` for every schema change.
2. Add additive `onUpgrade` steps in `MigrationStrategy`; never drop user tables or lose subscriptions/progress during upgrades.
3. Add a migration fixture test for every released schema version.
