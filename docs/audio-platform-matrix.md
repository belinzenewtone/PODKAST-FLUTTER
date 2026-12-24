# Audio Platform Matrix & PoC Status

All playback goes through `lib/audio/contracts/audio_engine.dart` (`AudioEngine`).

| Platform | Playback Backend | System Media Controls | Phase 0 Status | Known Limitations / Notes |
|---|---|---|---|---|
| **Android** | `just_audio` | `audio_service` + `audio_session` (Phase 3) | Build verification in Phase 0; live background playback pending physical Android device | Requires foreground service manifest config in Phase 3 |
| **Windows** | `just_audio_windows` (WinRT `MediaPlayer`), evaluating `media_kit` fallback | `smtc_windows` (Phase 4) | Local Windows build & PoC in Phase 0 | WinRT codec/redirect edge cases to be validated; SMTC is a separate adapter |
| **macOS** | `just_audio` (native AVPlayer) | `audio_service` (Now Playing) | **Not yet built/tested** (requires macOS + Xcode) | Verify Now Playing & media keys on macOS runner |
| **Linux** | `just_audio_media_kit` / `media_kit` (`media_kit_libs_audio`) | `audio_service_mpris` (D-Bus MPRIS) | **Not yet built/tested** (requires Linux + GTK/libmpv) | Document required shared libs (`libmpv`, `libgtk-3`) during Linux PoC |
| **iOS** | Secondary target (Phase 7) | `audio_service` + `audio_session` | Deferred to Phase 7 | Requires macOS, Xcode, and physical iPhone |
| **Web** | Deferred (Phase 8) | — | Out of scope for MVP | CORS & autoplay constraints require separate assessment |
