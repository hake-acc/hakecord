# Antigravity handoff prompt

Paste this into Antigravity when you continue the project:

---

You are continuing **Hakecord**, a maintained Bluecord fork for Android.

## Project layout

- Repository: `C:\Users\Administrator\Desktop\hake cord` (GitHub `hake-acc/hakecord`).
- Active branch: `port/discord-359`.
- Stable published branch: `main` — **do not overwrite or republish `v1.0.0`**; it is already live at https://github.com/hake-acc/hakecord/releases/tag/v1.0.0.
- The port targets Discord **359.24 - Stable** (`com.discord` base), published as Hakecord `com.hakecord`, versionName `1.0.0`, versionCode `1000000`.
- Keep the `com.hakecord.*` authorities/permissions and existing signing key.
- Keep the untracked Discord 359.24 XAPK untouched and uncommitted:
  `Discord+-+Talk,+Play,+Hang+Oudiscordapklastestfromapktodoforhakecord.apk`
- Reveal Hidden Channels stays removed/archived (Discord fixed hidden channel names).
- All runtime UI hooks are native hooks on the React Native shell in `app/src/main/java/mods/rn/HakeRNHooks.java`. The app's UI is React Native (Fabric), so old Bluecord-era native RecyclerView hooks largely do not run.

## Build pipeline

The working build directory is `C:\Users\Administrator\AppData\Local\Temp\2\opencode\hc_build`.

1. Repo `patch/` is the source of truth for patched decompiled files. Only modified files are kept there.
2. Build/compile/sign with:
   `cd C:\Users\Administrator\AppData\Local\Temp\2\opencode\hc_build && python run_patcher.py`
   It runs Gradle, decompiles/injects/compiles with `BluecordPatcher.jar`, zipaligns and signs.
   If the physical device is offline/unavailable, the patcher may end with `adb.exe: device offline` (exit 1) **after** the APK is built and signed; that is not a build failure.
3. The signed APK is written to:
   `C:\Users\Administrator\AppData\Local\Temp\2\opencode\hc_build\base\compiled-aligned.apk`
4. Verify it before publishing:
   - `apksigner.bat verify --verbose --print-certs`
   - certificate SHA-256 must be `489ad3a35845ed82016693c47a2a3373b488145d3487ddb2f8d8429c0618c759`
   - package `com.hakecord`, version `1.0.0` / `1000000`.
5. If the patcher ever re-decompiles and loses `patch/` edits, run `python apply_patch.py` in `hc_build` (it copies repo `patch/` over `base/hakecord-decompiled` and adds a `.placeholder` marker), then rebuild/re-sign manually with apktool, zipalign and apksigner.

Build tools:
- Android SDK build-tools 35.0.0: `C:\Android\Sdk\build-tools\35.0.0`
- Platform tools (adb): `C:\Android\Sdk\platform-tools\adb.exe`
- Java 17: `C:\Program Files\Eclipse Adoptium\jdk-17.0.21.10002-hotspot\bin\java.exe`

## What is already implemented in the 359 port

- Hakecord UI/settings activity, floating settings gear, activity background, updater and branding were ported earlier.
- Native RN hooks in `HakeRNHooks.java`:
  - Gateway hook via `WebSocketModule.sendEvent` (`processGateway`).
  - REST request tracking via `NetworkingModule.sendRequestInternalReal` and response hook via `s50/f0.D` (`trackRequest`, `processResponse`, `processRequestBody`).
  - Nitro emote/sticker spoofing in outgoing message request bodies.
  - Anti-delete / anti-edit message cache and gateway rewriting (+ bulk delete synthetic events).
- This latest round added:
  - Anti-delete UI: blocked `MESSAGE_DELETE` is rewritten to `MESSAGE_UPDATE` with cached full message JSON and suffix `" (DELETED)"`; deleted text is colored with the Deleted Message Color (default red) in `postProcessSpannable`.
  - Locked-emoji/Nitro UI: `premium_type` spoofed to `2` in gateway `READY` / `USER_UPDATE` / `CURRENT_USER_UPDATE` and `/users/@me` REST responses.
  - Text theming via `postProcessSpannable`: custom incoming/outgoing colors, deleted red, author/name colors, Match Role Color (from cached guild roles + message member roles), rainbow messages (dynamic span + invalidation in `br.d.onDraw`), rainbow typing box animation, custom font span.
  - Custom fonts list updated in `CustomFont.kt` to the 20 bundled Discord 359 font assets + 7 legacy fonts copied into `patch/assets/fonts` (ginto/whitney/sourcecodepro_semibold).
  - Image mods: URI hook in `tq/j.f` (`processImageUri`) for `?size=512` high-quality icons and gif/webp → png for static icons; square pictures via radius override in `ReactImageManager.setBorderRadius` and `tq.j.setBorderRadius`.
  - Hide gift/call/invite buttons via `BaseViewManager.setAccessibilityLabel`/`setTestId` (`applyViewVisibility`).
  - Marquee names via `ReactTextViewManager.onAfterUpdateTransaction` (`applyMarquee`) and `br.d.onDraw`.
  - Background image/blur/color via `applyActivityBackground` + `BaseViewManager.setBackgroundColor` (`mapBackgroundColor`) and delayed view-tree passes.
  - `StoragePermissionUtils.needsRestartForKey` now restarts after most theme changes so RN views pick up new settings cleanly.

Key hook smali files in repo `patch/smali_classes3/`:
`WebSocketModule.smali`, `s50/f0.smali`, `com/facebook/react/modules/network/NetworkingModule.smali`, `br/r.smali`, `br/d.smali`, `com/facebook/react/views/text/ReactTextViewManager.smali`, `tq/j.smali`, `com/facebook/react/views/image/ReactImageManager.smali`, `com/facebook/react/uimanager/BaseViewManager.smali`.

## Device testing

- Physical device serial: `100.94.111.80:39389` (Tailscale/ADB), Android 15, package `com.hakecord`.
- Launch: `adb -s 100.94.111.80:39389 shell am start -n com.hakecord/com.discord.main.MainDefault`
- Logs: `adb -s 100.94.111.80:39389 logcat -d | findstr "[Bluecord]"` (HakeRNHooks errors log through `LogUtils` with tag `[Bluecord]`).
- `adb shell input tap` may fail on MIUI with `INJECT_EVENTS` permission; screenshots via `screencap -p /sdcard/x.png` + `pull` work. The settings activity is not exported so `am start` directly can fail; use the floating gear in-app.
- Device screenshots are rotated/resized; use Pillow to resize for review.

## Publishing

- Publish test builds as the prerelease `v1.0.0-359.24-test` (release id `506449536`) with asset `Hakecord-1.0.0-359.apk` (current asset id `987909557`, SHA-256 `B8B8E2E582D66B7B9B0820E96DC47A73ED4DFE045D610DE9B37356EE1093EBF7`); delete the old asset via API, upload the new file, and update the release body with fixes + SHA-256 (GitHub cannot replace an asset in place).
- Keep `v1.0.0` and `/releases/latest` as the stable release.
- Push commits to `port/discord-359` on `hake-acc/hakecord`.

## Remaining work / verify on device

- Verify on a real logged-in account: locked emoji picker unlock, sending locked emoji, anti-delete red suffix/whole-message color, text/name/role/rainbow colors, custom fonts, square pictures, high-quality/static icons, marquee, hide button toggles, background image/blur/color.
- If any of those fail, inspect `HakeRNHooks` hook coverage against the 359 Hermes bundle (`C:\Users\Administrator\AppData\Local\Temp\2\opencode\hc_build\bundle_work\stock359.asm\instruction.hasm`) and RN Java classes.
- Previously unported chat mods still to consider: Show Edit Timestamp, Anti Reaction Delete, anti-spam/disable typing, etc.
- `README.md` mentions v1/v2/v3 signatures but the current patcher output is v2/v3 only; optionally reconcile.

---
