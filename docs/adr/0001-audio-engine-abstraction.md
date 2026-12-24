# ADR 0001: Application-Owned `AudioEngine` Abstraction

- **Status:** Accepted
- **Date:** 2026-12-19

## Context

Flutter audio plugins do not have uniform support across Android, Windows, macOS, and Linux. `just_audio` natively supports Android, iOS, and macOS, while Windows relies on `just_audio_windows` (WinRT) or `media_kit`, and Linux relies on `media_kit`. System media controls (Android MediaSession, Windows SMTC, Linux MPRIS, macOS Now Playing) also differ by OS.

## Decision

Define a pure-Dart, player-agnostic `AudioEngine` interface in `lib/audio/contracts/audio_engine.dart` with immutable `PlaybackSnapshot`, `QueueSnapshot`, `PlayableEpisode`, and typed `PlaybackFailure` models. All UI widgets, Riverpod controllers, sleep timers, and progress persistence services depend only on `AudioEngine`.

## Consequences

- **Positive:** We can swap Windows or Linux backends (e.g., `just_audio_windows` -> `media_kit`) without modifying any feature screen, queue logic, or test suite.
- **Positive:** Unit and widget tests can use a deterministic `FakeAudioEngine` without platform channels.
- **Trade-off:** Small mapping layer per adapter to translate plugin streams/exceptions into `PlaybackSnapshot` and `PlaybackFailure`.
