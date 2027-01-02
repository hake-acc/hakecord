# Hakecord 359 port — handoff notes

This folder is the clean handoff package for continuing Hakecord in Antigravity.
See `PROMPT.md` for a ready-to-paste prompt and `PROGRESS.md` for the latest build, fixes, and on-device verification checklist.

## Current position

- `main` = published stable Hakecord 1.0.0.
- `port/discord-359` = Discord 359.24 React Native port work.
- Latest code/UI commit on `port/discord-359`: `647cebd` ("Finish 359 R1 span/Nitro fixes, R2 Hakecord UI redesign, and R3 Anti Reaction Delete") + follow-up handoff docs commit; working tree clean except the untracked stock XAPK.
- Latest prerelease: `v1.0.0-359.24-test` (release id `506449536`), asset `Hakecord-1.0.0-359.apk`, asset id `988836873`, size `255370940` bytes, SHA-256 `B4C5515A412775D37248B4AA78FB2CC2F63A7A84312BA21226B6CD92CA0CAA77`.
- App: `com.hakecord`, versionName `1.0.0`, versionCode `1000000` (`minSdkVersion 24`, `targetSdkVersion 36`).
- Signing key: `signing/hakecord-release.jks` (alias `hakecord`, password `hakecord123`).
- Certificate SHA-256: `489ad3a35845ed82016693c47a2a3373b488145d3487ddb2f8d8429c0618c759` (verified using APK Signature Scheme **v2 and v3**).

- User has pre-approved coding, building, device testing, pushing to `port/discord-359`, and prerelease updates; credentials/fallbacks are in `PROMPT.md` (do not commit the token).

## Source map

- `app/src/main/java/mods/rn/HakeRNHooks.java` — Discord 359 React Native native hooks (gateway/REST spoofing, `perks.active_perks_bitmask` synthesis, anti-delete/edit/reaction-delete, text/rainbow/font spans, Fabric `PreparedLayoutTextView` hooks, image/button/background mods).
- `app/src/main/java/mods/HakecordInit.java` — entry attach, restyled `HakeGearButton` with `WindowInsets` safe-bounds clamping, background + config init.
- `app/src/main/java/mods/activity/BlueSettingsActivity.java` & `BlueSettingsFragment.java` — dark glass Hakecord settings screen, nested fragment container, branded header card, `14dp` glass preference cards, and preference change lifecycle cleanup.
- `app/src/main/java/mods/preference/Background.java` — built-in `"Hakecord Default (Cloud Wallpaper)"` preset (portrait center-crop + `#9909111E` scrim), custom image/Unsplash/color modes.
- `app/src/main/java/mods/preference/Tab.java`, `EmptyPreference.java`, `CustomFont.kt`, `mods/colorpicker/builder/ColorPickerDialogBuilder.java`, `mods/dialog/Dialogs.kt`, `mods/view/ActionBar.kt`, `mods/view/Colors.java` — redesigned Hakecord UI accents, tabs, patch notes, and pre-installed fonts.
- `patch/` — source of truth for modified decompiled smali/resources/assets (`patch/assets/fonts/`, `patch/res/drawable/hake_*.png`, `patch/res/drawable/hake_*.xml`, redesigned layouts/styles/prefs XMLs, and RN/Fabric smali hooks).
- `antigravity/PROMPT.md` — prompt for Antigravity.
- `antigravity/PROGRESS.md` — status log, completed R1/R2/R3 fixes, generated asset details, and on-device verification checklist.

## Build (summary)

Working directory: `C:\Users\Administrator\AppData\Local\Temp\2\opencode\hc_build`

```powershell
python run_patcher.py
```

- Final signed APK: `hc_build\base\compiled-aligned.apk`.
- If patcher exits with `adb.exe: device offline` / `no devices/emulators found` after sign, the APK is still complete; ignore the install step.
- Verify with `C:\Android\Sdk\build-tools\35.0.0\apksigner.bat verify --verbose --print-certs`.
- Tools and exact paths are listed in `PROMPT.md`.

## What changed in the latest round (commits `3c8b110` .. `647cebd`)

1. **R1 — Deleted red text, Rainbow spans, & Nitro perks bitmask spoof (`HakeRNHooks.java` + smali hooks)**:
   - `MessageContentView` (`d(...)` & `onDraw`), `PreparedLayoutTextViewManager.onPostProcessSpannable`, and `PreparedLayoutTextView.onDraw` (`onPreparedTextDraw`) wired to `postProcessMessageSpannable` / `postProcessSpannable`.
   - `postProcessMessageSpannable` resolves `MessageInfo` by exact `messageId` first and falls back to text matching; `isDeleted` checks both `info.deleted` and `raw.contains(" (DELETED)")`.
   - `HakeTextColorSpan` and `RainbowSpan` clear `paint.setShader(null)` in `updateDrawState`; `removeConflictingColorSpans` strips competing `ForegroundColorSpan` / `cr/i` / `cr/e` spans; `view.setTextColor(...)` is applied for deleted/colored messages and restored via `TAG_ORIG_TEXT_COLOR` on recycled `RecyclerView` rows; `onPreparedTextDraw` scans in O(spans) for `RainbowSpan` invalidation.
   - Inspected `stock359.asm/instruction.hasm` (`ANIMATED_EMOJIS = 1`, `EMOJIS_EVERYWHERE = 2`, `STICKERS_EVERYWHERE = 3`, `SOUNDBOARD_EVERYWHERE = 4`): `spoofPremiumAndPerks` synthesizes `perks.active_perks_bitmask` with `0x1fL` bits alongside `premium_type = 2`, keeping `EMOJI_ANIMATED` caching and outgoing `<a:name:id>` / `<:name:id>` CDN `.gif`/`.png` conversion intact as fallback.
   - Strict `/users/@me`, `/users/@me/profile`, and `/users/<selfId>/profile` matching with user-object guard in `spoofUserResponse`, plus `[Bluecord]` `LogUtils.log` diagnostics for `READY` / `USER_UPDATE` / `/users/@me` spoofing.
2. **R2 — Hakecord UI redesign & visual assets**:
   - Added cohesive Hakecord drawables in `patch/res/drawable/`: `hake_gear_icon.png`, `hake_settings_header.png`, and `hake_tab_{info,chat,theme,proxy}.png` (note: `image-generator` subagent was unavailable in the orchestrator toolset, so assets were procedurally rendered via 6x–8x supersampled Python Pillow matching the Hakecord palette).
   - Redesigned `BlueSettingsActivity` / `BlueSettingsFragment` with dark glass `hake_background.png` + `#C809111E` scrim, nested `fragmentContainerId` (`View.generateViewId()`), `PrefsTheme` / `PrefsTheme.NoRebrand`, Hakecord header card (`Hakecord 1.0.0 · Discord 359.24`, `hake_settings_header.png`, `onMeasure` aspect-inflation fix, null-safe back button), `14dp` glass preference cards (`hake_pref_card_bg.xml`), and updated `Tab.java` / `prefs_*.xml`.
   - Restyled `HakecordInit$HakeGearButton` with `hake_gear_icon.png` inside a dark translucent circle with border/elevation, draggable, guaranteed visible on attach, and clamped inside safe screen bounds via native `android.view.WindowInsets` attached directly to the button.
   - Added built-in `"Hakecord Default (Cloud Wallpaper)"` preset in `Background.java` (portrait center-crop + `#9909111E` scrim; storage permission checked only in custom/Unsplash modes) and restyled `blue_toast_layout.xml`, `blue_color_widget.xml` / `ColorPickerDialogBuilder.java`, `ActionBar.kt`, `Colors.java`, and in-app Patch Notes (`Dialogs.kt`).
3. **R3 — Gateway bonus & README**:
   - Ported **Anti Reaction Delete** in `HakeRNHooks` via `MESSAGE_REACTION_REMOVE` gateway interception.
   - Deferred **Show Edit Timestamp** (left unimplemented to avoid fragile Fabric/RN timestamp layout regressions).
   - Updated root `README.md` to state APK signatures use **v2 and v3 schemes** (matching `apksigner verify` output).

## Remaining items (pending on-device verification)

- Run the on-device verification checklist in `PROGRESS.md` on a connected Android device (ADB was offline/unattached during the latest build & publish cycle).
- Older chat mods not yet ported: Show Edit Timestamp, anti-spam / disable typing.
- Old Bluecord native RecyclerView/toolbar UI classes remain inactive because Discord 359 is React Native/Fabric (`HakeRNHooks` hooks the RN bridge/managers instead).
