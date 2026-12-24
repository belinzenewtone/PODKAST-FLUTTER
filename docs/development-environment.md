# Development Environment

Recorded at Phase 0 setup.

## SDK Versions

- **Flutter:** `3.50.3` (channel `stable`, revision `493b58a7f9`, 2026-12-10)
- **Dart:** `3.14.3` (stable, 2026-12-08)
- **DevTools:** `2.61.0`

## Host Machine & Toolchains

- **OS:** Microsoft Windows 11 (26H2, 2009) — `windows-x64`
- **Visual Studio:** Visual Studio Build Tools 2022 `17.14.41` (Windows 10 SDK `10.0.26100.0`)
- **Android SDK:** `37.0.0` (`android-37.2`, build-tools `37.0.0`, OpenJDK `21.0.6+7-LTS`)

### Known Local Environment Notes

1. `flutter doctor` reported two `adb.exe` binaries (`C:\Android\SDK\platform-tools\adb.exe` and `C:\platform-tools\adb.exe`). Keep one in `PATH` when testing on physical Android hardware.
2. `flutter doctor` reported unaccepted Android SDK licenses. Run `flutter doctor --android-licenses` before physical Android builds if Gradle prompts for license acceptance.
3. **macOS and Linux** desktop builds require native macOS/Xcode and Linux/GTK toolchains respectively and cannot be compiled or verified on a Windows host. They must be verified on native OS runners or CI.

## Minimum Supported Targets (Initial Baseline)

- **Android:** Flutter stable minimum (Android 7.0+ / API 24+ recommended for `just_audio` & foreground media services; verify `minSdk` in `android/app/build.gradle.kts`).
- **Windows:** Windows 10 (1809+) / Windows 11 (`x64`).
- **macOS:** macOS 11+ (`arm64` / `x86_64`) — pending native verification.
- **Linux:** Ubuntu 22.04+ / Debian 12+ (`x64`) — pending native verification.
