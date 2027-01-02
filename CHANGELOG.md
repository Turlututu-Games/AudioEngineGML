# Changelog

All notable changes to AudioEngineGML are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project follows [Semantic Versioning](https://semver.org/).

## [Unreleased]

Tested with GameMaker LTS 2026.1.1 (IDE `2026.1.1.34`, runtime `2026.1.1.30`).

## [2.0.0]

Migration to **GameMaker LTS 2026** (GMS2 runtime). This release drops support for older GameMaker versions: projects still on 2024.14 or LTS 2022 should stay on `1.0.0`.

### Breaking changes

- **GameMaker LTS 2026.0 is now required.** The project was upgraded with the LTS 2026 IDE (`2026.0.0.16`). Packages exported from it cannot be imported into older IDE versions.
- **Play functions can return `undefined`.** `AudioEngineGamePlay`, `AudioEngineGamePlayAt`, `AudioEngineGamePlayAtObject` and `AudioEngineUIPlay` now return `undefined` when the sound cannot be played (invalid asset or stream, or playback failed to start), instead of a reference to a sound that never played. Every function that takes a sound reference (stop, pause, resume, position) accepts `undefined` and does nothing.
- **Current music field renamed from `id` to `musicId`.** The struct returned by `__AEMusicGetCurrentMusic` now exposes `musicId`, because `id` is a built-in variable name.
- **Listener position fields renamed from `x` / `y` / `z` to `posX` / `posY` / `posZ`.** The internal `__AESystemPosition` struct (the system's `position` field) no longer uses the names of built-in instance variables.
- **Non-spatialized sounds played with `AudioEngineGamePlayAt` / `AudioEngineGamePlayAtObject` now use the main category bus** (`static-0`). Before, each call created a new bus that was never freed.
- **Option check enum renamed** from `OptionCheckType` to `AE_OPTION_CHECK_TYPE`, so it no longer clashes with names in user projects.
- **Enum placeholders.** `AE_MUSIC`, `AE_MULTITRACK_MOOD`, `AE_UI_SOUND` and `AE_GAME_SOUND` now ship with one placeholder member each (`MAIN_MUSIC`, `MAIN_MOOD`, `MAIN_UI_SOUND`, `MAIN_GAME_SOUND`), because empty enums can be rejected by the compiler. Your own entries now start at `1`.

### Changed

- **Works with strict audio errors.** The library no longer calls audio functions on sounds that have finished, been stopped or been destroyed, so it runs with GameMaker's strict audio error checking turned on. A new internal helper checks that a sound is still playing or paused before stopping, pausing, resuming or changing its gain.
- **Pitch has no upper limit any more.** The `pitch` and `pitchVariance` options of every sound define now accept values above `1`.
- **Volume and pitch are clamped before playing.** After variance and offsets are applied, volume is clamped to `>= 0` and pitch to `>= 0.01`, so negative offsets can no longer produce invalid values.
- **Volume setters accept every numeric type.** `AudioEngine*SetVolume` and option validation use `is_numeric()` instead of `is_real()`, so int32/int64 values are accepted. `AudioEngineUISetVolume` now checks its argument type too.
- **Sound references are told apart from playing structs with `is_struct()`** instead of `is_real()`, so stop, pause, resume and position keep working if sound instances become refs.
- **Missing sounds, buses and options are checked with `is_undefined()`** instead of converting a struct or `undefined` to a boolean.
- **Logger targets are found while the game runs.** The Snitch and Turlututu logger targets look up their functions by name instead of referencing them directly, so the library compiles cleanly when those libraries are not installed. Choosing one of these targets without the library installed falls back to the internal logger and logs a warning.

### Fixed

- **Stopping music stopped every copy of the sound.** Music was stopped by asset instead of by the playing instance, which also stopped the same sound in other categories, and errored on streams that had already been destroyed.
- **Spatial sounds lost their emitter.** When two sounds played on the same object, the first one to finish freed the emitter of the other. A spatial bus is now only freed when no sound uses it anymore.
- **Spatial bus names could collide.** Sounds played by category, at a position, and on an object could share the same bus. Each source now has its own bus key.
- **Volume changes leaked to other buses.** Filtering sounds by category matched bus names by prefix (`spatial-1` also matched `spatial-12`). It now matches exactly.
- **Asset validation destroyed the user's stream.** Validating a stream handle passed to a define no longer destroys it, and stream validation only destroys the test streams it created itself.
- **Failed plays left resources behind.** When a sound fails to play, its spatial bus and its stream are now released, and the music category is reset instead of keeping the previous track as current.
- **Invalid streams were cached.** A stream that failed to be created is no longer stored in the stream cache, so the next play can try again.
- **`playingMap` grew for the whole session.** Entries for finished sounds are now removed instead of being set to `undefined`. Keys are now built explicitly with `string(ref)`.
- **Defining sounds before the engine started could crash.** Calling an `AudioEngineDefine*` function before anything else had started the engine could re-enter its own static initialisation. The define functions now get the system through a local variable.
- **Snitch was never detected automatically.** Detection used `variable_global_exists()`, which is always false for script functions.
- **Option validation could crash on options without limits.** Reading a missing `minValue` / `maxValue` threw "not set before reading".
- **Wrong JSDoc type on `AudioEngineDefineGameSound`.** The `_asset` parameter used `{Asset.GMSound|String}` instead of `{Asset.GMSound,String}`, which Feather does not read as the same type.
- **`__AEBusGetByName` did not always return a value.** It now returns `undefined` explicitly when the bus does not exist.
- **Spatialized sounds only played in one speaker on HTML5.** The listener and every emitter were in the same plane, so each sound was exactly to the left or right of the listener, and the browser's panning switched between full left and full right. The listener is now placed behind the plane of the emitters, so sounds pan smoothly. The distance is set with the new `__AUDIOENGINE_LISTENER_DEPTH` macro (default `300`). Panning on desktop changes slightly too, and distances to the listener now include this depth.
- **Every sound was rejected on HTML5.** Sound and stream validation required a handle, but on HTML5 assets and streams are plain numbers. Validation, the stream cache and stream cleanup now accept both. Limitation: on HTML5, validation cannot tell a sound from another asset with the same index.

### Documentation

- Added a **Requirements** section to the README and the docs home page (LTS 2026.0+, GMS2 runtime, no GMRT).
- Documented the enum placeholders, logger auto-detection and fallback, the HTML5 validation limitation, and the `undefined` return value of the play functions.
- Documented the `__AUDIOENGINE_LISTENER_DEPTH` macro.
- Documented that sound reference parameters accept `undefined`, that `pitch` has no upper limit, how volume and pitch are clamped, and that non-spatialized sounds played at a position use the main category.

### Demo

- **The control panel works on HTML5.** The panel is now described once as data. Desktop builds still use the debug overlay (`dbg_*`), which the HTML5 runner does not support. HTML5 builds draw the same controls in a Draw GUI event.
- **The engine "play" button no longer crashes** when the sound cannot be played.
