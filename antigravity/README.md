# Hakecord 359 port — handoff notes

This folder is the clean handoff package for continuing Hakecord in Antigravity.
See `PROMPT.md` for a ready-to-paste prompt and `PROGRESS.md` for the latest device-test state.

## Current position

- `main` = published stable Hakecord 1.0.0.
- `port/discord-359` = Discord 359.24 React Native port work.
- Latest commit on `port/discord-359`: `ae813a1` ("Fix 359 theme, font, image, background and anti-delete UI hooks"); working tree clean except the untracked stock XAPK.
- Latest prerelease: `v1.0.0-359.24-test` (release id `506449536`), asset `Hakecord-1.0.0-359.apk`, asset id `987909557`, size `255239236`, SHA-256 `B8B8E2E582D66B7B9B0820E96DC47A73ED4DFE045D610DE9B37356EE1093EBF7`.
- App: `com.hakecord`, versionName `1.0.0`, versionCode `1000000`.
- Signing key: `signing/hakecord-release.jks` (alias `hakecord`, password `hakecord123`).
- Certificate SHA-256: `489ad3a35845ed82016693c47a2a3373b488145d3487ddb2f8d8429c0618c759`.

- User has pre-approved coding, building, device testing, pushing to `port/discord-359`, and prerelease updates; credentials/fallbacks are in `PROMPT.md` (do not commit the token).

## Source map

- `app/src/main/java/mods/rn/HakeRNHooks.java` — all Discord 359 React Native native hooks (gateway/REST spoofing, anti-delete/edit, text/rainbow/font spans, image/button/background mods).
- `app/src/main/java/mods/HakecordInit.java` — entry attach, settings gear (`HakeGearButton`), background + config init.
- `app/src/main/java/mods/preference/CustomFont.kt` — pre-installed font list (now points at bundled 359 assets + copied legacy font assets).
- `app/src/main/java/mods/activity/BlueSettingsActivity.java`, `app/src/main/java/mods/utils/StoragePermissionUtils.java` — refresh/restart after prefs changes.
- `patch/` — source of truth for modified decompiled smali/resources/assets. Only changed files live here, including `patch/assets/fonts/` and the new RN smali hooks.
- `antigravity/PROMPT.md` — prompt for Antigravity.
- `antigravity/PROGRESS.md` — test log, open bugs (deleted red text, rainbow, animated emoji picker), device/ADB workarounds.

## Build (summary)

Working directory: `C:\Users\Administrator\AppData\Local\Temp\2\opencode\hc_build`

```powershell
python run_patcher.py
```

- Final signed APK: `hc_build\base\compiled-aligned.apk`.
- If patcher exits with `adb.exe: device offline` after sign, the APK is still complete; ignore the install step.
- Verify with `C:\Android\Sdk\build-tools\35.0.0\apksigner.bat verify --verbose --print-certs`.
- Tools and exact paths are listed in `PROMPT.md`.

## What changed in the latest attempt (commit ae813a1)

1. Anti-delete UI:
   - Rewrites blocked `MESSAGE_DELETE` into `MESSAGE_UPDATE` using cached full message JSON + `" (DELETED)"` suffix.
   - Bulk delete emits synthetic `websocketMessage` events using captured React context.
   - `postProcessSpannable` colors deleted text with `deleted.message.color` (default red).
2. Locked Nitro emoji UI:
   - Spoofs `premium_type = 2` on gateway `READY`, `USER_UPDATE`, `CURRENT_USER_UPDATE` and `/users/@me` REST responses.
3. Text/theme:
   - Incoming/outgoing text colors, deleted color, author/name colors, Match Role Color, rainbow messages + typing box, custom font span.
   - Hooks in `br/r.h`, `br/d.setSpanned`, `br/d.setText`, `ReactTextViewManager.onPostProcessSpannable`, `br/d.onDraw`.
4. Custom font:
   - Font list updated to 20 bundled Discord 359 fonts + 7 copied legacy fonts under `patch/assets/fonts/`; missing-asset reset fixed.
5. Images/UI:
   - `tq.j.f` image URI processing: high-quality `?size=512` and gif/webp→png static icons.
   - Square avatars via border-radius override in `ReactImageManager` + `tq.j`.
   - Hide gift/call/invite buttons via `BaseViewManager.setAccessibilityLabel`/`setTestId`.
   - Marquee names via text manager + `br.d.onDraw`.
6. Background:
   - Window/decor background image, blur scaling, color mode, transparent RN surface remapping, delayed view-tree passes.
7. Settings:
   - `refreshConfig()` called on prefs change; most theme keys trigger restart to apply new hooks cleanly.
   - In-app Patch Notes updated with 359 fixes.

## Known open items

- **Deleted message text is not visibly red** (anti-delete itself works). Spans added in `postProcessSpannable` may be overridden by RN 359 `cr/*` spans or the Fabric prepared-layout text path; fix span override/draw.
- **Rainbow text not working** — same text-span rendering area; verify spans are attached and drawn.
- **Animated locked emojis cannot be clicked in the stock emoji picker** (static custom emoji work via URL conversion). Investigate picker gating/premium spoof and selection handling.
- Old Bluecord custom UI is gone because Discord 359 is a React Native/Fabric UI; old native UI hooks mostly no-op (see `PROMPT.md`).
- Older chat mods not yet ported: Show Edit Timestamp, Anti Reaction Delete, anti-spam/disable typing.
- If a theme option still does not apply, check whether the React Native view bypasses the hooked manager method or resets the property after hooks run (add hook at the setter or RN manager level).
