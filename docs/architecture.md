# Architecture

## Overview

The application uses a **feature-first, layered architecture** inside a single Flutter/Dart repository.

```text
Presentation (lib/features/*, lib/app/*)
        │
        ▼
Application & State (Riverpod controllers / use cases)
        │
        ▼
Domain (lib/domain/*) — pure Dart, zero Flutter/Dio/Drift/audio plugin imports
        ▲                       ▲
        │                       │
Data (lib/data/*, lib/database/*)   Audio (lib/audio/*)
Dio + XML RSS + Drift/SQLite        AudioEngine contract + platform adapters
```

## Dependency Rules

1. `lib/domain/` may only import Dart SDK libraries (and `meta` / pure Dart utilities if needed). No `package:flutter/*`, `package:dio/*`, `package:drift/*`, or audio plugins.
2. `lib/features/` depends on `lib/domain/` and `lib/audio/contracts/` via Riverpod providers — never directly on `just_audio`, `media_kit`, `dio`, or Drift tables.
3. `lib/audio/contracts/` defines the player-agnostic `AudioEngine` interface and immutable state snapshots. Platform adapters live under `lib/audio/adapters/`.
4. `lib/data/` implements domain repository contracts using `dio`, `xml`, and Drift DAOs (`lib/database/`).
