# Podcast Player

Local-first, open RSS podcast player built with Flutter and Dart for Android, Windows, macOS, and Linux (iOS secondary, Web deferred).

## SDK & Tooling

- Flutter `3.50.3` (stable)
- Dart `3.14.3` (stable)

See [docs/development-environment.md](docs/development-environment.md) for host toolchain details and [docs/audio-platform-matrix.md](docs/audio-platform-matrix.md) for per-platform audio status.

## Quality Checks

```powershell
dart format .
flutter analyze
flutter test
```

## Run & Build

```powershell
# Windows desktop (on Windows with Visual Studio C++ Build Tools)
flutter run -d windows
flutter build windows --release

# Android (with Android SDK & accepted licenses)
flutter build apk --debug
flutter build appbundle --release

# macOS (on macOS with Xcode)
flutter build macos --release

# Linux (on Linux with GTK / desktop toolchain)
flutter build linux --release
```
