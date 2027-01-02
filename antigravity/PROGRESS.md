# Hakecord 359 — progress, build verification, and device-test checklist

Updated after completing R1/R2/R3 fixes, Gate 1/Gate 2 verification, full APK build/signing, git push, and GitHub prerelease publishing.

## Repo / release state

- Branch `port/discord-359`, latest implementation commit `647cebd` (`647cebd071cc6b4f2fb14d6f022d16c40b0ca401`, superseding `3c8b110`) + handoff docs commit.
- Working tree clean except untracked stock XAPK (`Discord+-+Talk,+Play,+Hang+Oudiscordapklastestfromapktodoforhakecord.apk`).
- Pre-release `v1.0.0-359.24-test` (release id `506449536`):
  - Asset: `Hakecord-1.0.0-359.apk`
  - Asset ID: `988836873`
  - Size: `255370940` bytes (`255,370,940` bytes)
  - APK File SHA-256: `B4C5515A412775D37248B4AA78FB2CC2F63A7A84312BA21226B6CD92CA0CAA77`
  - Signing Certificate SHA-256: `489ad3a35845ed82016693c47a2a3373b488145d3487ddb2f8d8429c0618c759` (APK Signature Scheme v2 & v3 verified via `apksigner.bat`)
  - Badging: `com.hakecord`, `versionName='1.0.0'`, `versionCode='1000000'`, `minSdkVersion='24'`, `targetSdkVersion='36'`
- Stable `v1.0.0` untouched (`/releases/latest` = `v1.0.0`).

## Completed fixes & redesigns (R1 / R2 / R3)

### R1 — Deleted red text, Rainbow spans, & Nitro perks bitmask spoof
- **Perks bitmask (`HakeRNHooks.java`)**:
  - Verified against `stock359.asm/instruction.hasm` (`ANIMATED_EMOJIS = 1`, `EMOJIS_EVERYWHERE = 2`, `STICKERS_EVERYWHERE = 3`, `SOUNDBOARD_EVERYWHERE = 4`).
  - `spoofPremiumAndPerks` sets `premium_type = 2` and synthesizes `perks.active_perks_bitmask` with `0x1fL` bits across gateway `READY`, `USER_UPDATE`, `CURRENT_USER_UPDATE`, and REST `/users/@me`, `/users/@me/profile`, and `/users/<selfId>/profile` responses (with strict path matching & user-object guard in `spoofUserResponse`).
  - Kept `EMOJI_ANIMATED` caching and outgoing `<a:name:id>` / `<:name:id>` CDN `.gif`/`.png` conversion intact as fallback.
  - Added `[Bluecord]` `LogUtils.log` diagnostics for `READY` / `USER_UPDATE` / `/users/@me` spoofing.
- **Text & Rainbow spans (`HakeRNHooks.java` + smali hooks)**:
  - `MessageContentView.smali` (`d(...)` & `onDraw`), `PreparedLayoutTextViewManager.smali` (`onPostProcessSpannable`), and `PreparedLayoutTextView.smali` (`onDraw` -> `onPreparedTextDraw`) wired to `postProcessMessageSpannable` / `postProcessSpannable`.
  - `postProcessMessageSpannable` resolves `MessageInfo` by exact `messageId` first and falls back to text matching; `isDeleted` checks both `info.deleted` and `raw.contains(" (DELETED)")`.
  - `HakeTextColorSpan` and `RainbowSpan` call `paint.setShader(null)` in `updateDrawState`; `removeConflictingColorSpans` strips competing `ForegroundColorSpan` / `cr/i` / `cr/e` spans.
  - Applies `view.setTextColor(...)` for deleted/colored text and restores original color via `TAG_ORIG_TEXT_COLOR` on recycled `RecyclerView` rows; `onPreparedTextDraw` checks `RainbowSpan` in O(spans) for animation invalidation.

### R2 — Hakecord UI redesign & visual assets
- **Generated assets (`patch/res/drawable/`)**:
  - `hake_gear_icon.png`, `hake_settings_header.png`, `hake_tab_info.png`, `hake_tab_chat.png`, `hake_tab_theme.png`, `hake_tab_proxy.png` (note: `image-generator` subagent was unavailable in the orchestrator toolset, so assets were procedurally rendered via 6x–8x supersampled Python Pillow matching the Hakecord palette).
- **Dark glass Settings UI**:
  - `BlueSettingsActivity.java`: dark glass backdrop (`hake_background.png` + `#C809111E` scrim), nested `fragmentContainerId` (`View.generateViewId()`), `PrefsTheme` / `PrefsTheme.NoRebrand` (no `android:background` attribute override), `onDestroy()` unregisters `OnSharedPreferenceChangeListener`.
  - `BlueSettingsFragment.java`: transparent `ListView`, `LayoutParams(-1, -1)`, Hakecord header card (`Hakecord 1.0.0 · Discord 359.24`, `hake_settings_header.png`, `hake_settings_header_bg.xml`, `onMeasure` aspect-inflation fix, null-activity guard on `backButton`), `14dp` glass preference cards (`hake_pref_card_bg.xml`, `blue_preference_layout_tab.xml`, `blue_preference_layout_empty.xml`), updated `Tab.java`, `EmptyPreference.java`, and `prefs_*.xml`.
- **Floating Gear Button (`HakecordInit.java`)**:
  - `HakeGearButton` restyled with `hake_gear_icon.png` inside a subtle dark translucent circle with border/elevation, draggable, guaranteed visible when attached, and clamped inside safe screen bounds via native `android.view.WindowInsets` listener attached directly to `button` (preserving `decor`'s insets listener).
- **Built-in Default Wallpaper & Dialog Polish**:
  - `Background.java`: built-in `"Hakecord Default (Cloud Wallpaper)"` preset with portrait center-crop + `#9909111E` scrim (checking storage permission only for custom file / Unsplash branches).
  - Restyled `blue_toast_layout.xml` / `blue_toast_drawable.xml`, `blue_color_widget.xml` / `ColorPickerDialogBuilder.java`, `ActionBar.kt`, `Colors.java`, and in-app Patch Notes (`Dialogs.kt`).

### R3 — Gateway bonus & README
- Ported **Anti Reaction Delete** in `HakeRNHooks.java` (`MESSAGE_REACTION_REMOVE` gateway event).
- Deferred **Show Edit Timestamp** (skipped cleanly to avoid Fabric/RN timestamp layout regressions).
- Fixed `README.md` to accurately document `v2 and v3 schemes` (no v1 signature).

## On-device verification checklist

No ADB device was attached during the latest build/publish run (`adb.exe: no devices/emulators found` after signing). Verify the following on a physical Android device after installing `Hakecord-1.0.0-359.apk`:

- [ ] **Deleted message red text**: Delete a sent message (or have another user delete one) with Anti-Delete enabled; verify `" (DELETED)"` remains visible and renders in red (`deleted.message.color`), and verify non-deleted recycled rows keep their normal text color.
- [ ] **Rainbow text & typing**: Enable rainbow messages and rainbow typing box; verify live animated rainbow spans render and animate smoothly in chat messages and the message composer without shader conflicts.
- [ ] **Nitro animated emoji picker + diagnostics**: Open the stock emoji picker, tap locked animated custom emojis, and verify they are selectable/sendable; check `adb logcat -s Bluecord` (or `[Bluecord]` tag) for `LogUtils` diagnostic lines confirming `READY` / `USER_UPDATE` / `/users/@me` spoofing with `premium_type=2` and `active_perks_bitmask`.
- [ ] **Hakecord settings glass UI & tabs**: Tap the floating gear to open `BlueSettingsActivity`; verify the dark glass backdrop (`hake_background.png` + dark scrim), Hakecord header card (`Hakecord 1.0.0 · Discord 359.24`), back button, `14dp` glass preference cards, and `hake_tab_{info,chat,theme,proxy}` icons render cleanly with crisp contrast.
- [ ] **Floating gear button visibility & safe bounds**: Verify `HakeGearButton` is visible on launch, drags smoothly, and stays clamped away from status bar, navigation bar, and soft keyboard (`WindowInsets`), and opens settings cleanly.
- [ ] **Built-in Hakecord wallpaper preset & dialogs**: Select `"Hakecord Default (Cloud Wallpaper)"` in Background settings (without needing storage permission); verify portrait center-crop + dark scrim behind chat/settings, and verify restyled toasts, color picker (`blue_color_widget.xml`), and Patch Notes dialog.
- [ ] **Anti Reaction Delete**: Enable Anti Reaction Delete, remove a reaction (or have another user remove a reaction), and verify the reaction stays preserved on the message.

## Previous ADB / MIUI notes (reference)

- Device previously used: Redmi 23076RN4BI (`sky_in`), Android 15 / MIUI, 1080x2460 (`adb` wireless serial changes per reconnect).
- If `adb shell input` or `adb install` fails with `INJECT_EVENTS` / `INSTALL_FAILED_USER_RESTRICTED`, enable **Developer options → USB debugging (Security settings)** on the phone (`persist.security.adbinput=1`).
- If `com.truecaller` intercepts touches via a hidden overlay (`tc_message_id`), run `adb shell am force-stop com.truecaller`.
- `BlueSettingsActivity` is non-exported (`android:exported="false"`), so open it via the in-app floating gear button.
- Note for user if asked why old Bluecord custom UI is absent: Discord 359 is a React Native/Fabric shell, so old native RecyclerView/toolbar UI hooks do not run; Hakecord 359 hooks the RN bridge/managers via `HakeRNHooks` and restyles Hakecord's own settings/gear/dialogs/theme overlay.
