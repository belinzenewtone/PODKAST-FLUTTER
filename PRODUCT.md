# Product

<!-- impeccable:product-schema 1 -->

## Platform

adaptive

## Stack

Flutter/Dart application (`podcast_player`). Production UI follows the approved HTML mockup in `mockup/` and the tokens in `lib/app/theme/app_theme.dart`.

## Users

Primary user: a listener who wants a private, local-first RSS podcast app. They subscribe to shows, play episodes, manage a queue, listen to live radio, and download for offline listening. They do this on a phone and on a desktop, often in ordinary indoor light. An account is optional and only used for sync.

## Product Purpose

Give someone a complete podcast player that stores subscriptions, progress, queue, downloads, and history on the device. Success is: find or import a show, listen without friction, and keep listening state locally.

## Positioning

Local-first, open RSS playback. Publisher feeds stream directly. There is no tracking and no hosted catalog lock-in. Optional sign-in can sync the library. OPML import/export keeps the library portable.

## Operating Context

- First run: interests topics, then an empty library with search, paste RSS, or import OPML.
- Daily use: Home continue-listening, new episodes, library, queue, downloads, history, live radio.
- Playback: mini player, Now Playing, speed, sleep timer, chapters, transcripts, optional video enclosure.
- Settings: skip intervals, default speed, Wi-Fi downloads, theme, text size, keyboard shortcuts on desktop, optional account, interests, update check.
- Platforms targeted by the Flutter app: Android, Windows, macOS, Linux. iOS is secondary; Web is deferred for the product.

## Capabilities and Constraints

Confirmed:
- Subscribe via search, RSS URL, or OPML.
- RSS 2.0 / iTunes / Podcasting 2.0: chapters, transcripts, alternate video enclosures.
- Playback progress, queue, stars, bookmarks, per-show speed and skip intro/outro.
- Downloads with Wi-Fi-only and delete-after-played options.
- Light, dark, and system theme; text scale; reduce motion.
- Desktop: sidebar navigation, persistent player bar, optional Now Playing panel, keyboard shortcuts.
- Live radio: Radio Browser directory, country filter, search, saved stations, live playback.
- Interests onboarding that seeds Discover topics.
- Optional account, email verification, password reset, and cloud sync.
- Update check against published releases.
- Mobile: five-tab bar (Home, Discover, Radio, Library, Queue), History and Settings from Home, hybrid mini player.

Undecided:
- Public product name. Flutter UI currently says “Podcasts” / “Podcast Player”.

## Brand Commitments

User-confirmed visual constraints:
- Keep the existing spacing system, color matching, and clean presentation.
- Tokens already in `lib/app/theme/app_theme.dart`: Alabaster `#F5F2EC`, Charcoal `#12110F`, Vermilion `#D9481F` / `#F0693E`, 8pt rhythm, 20/32 gutters, hairline cards, Georgia display titles.
- No generic AI-looking UI.

## Evidence on Hand

- Flutter screens under `lib/features/` and shell under `lib/app/shell/app_shell.dart`.
- Theme and tokens in `lib/app/theme/app_theme.dart`.
- Approved interactive mockup in `mockup/`.
- No real user library, analytics, or production artwork set.

## Product Principles

1. Local and private by default: library, history, and downloads stay on the device.
2. Listening comes first: resume, queue, and playback controls stay within reach.
3. Open feeds: RSS, search, and OPML are first-class ways in.
4. The interface stays quiet so the episode and the show can lead.
5. Phone and desktop share the same product, with layout that follows each form factor.

## Accessibility & Inclusion

Theme, text size, and reduce-motion already exist in Settings. Keyboard shortcuts exist on desktop. No additional standard was specified.
