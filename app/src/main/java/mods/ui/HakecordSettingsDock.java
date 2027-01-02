package mods.ui;

import android.app.Activity;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.HashSet;
import java.util.Locale;
import java.util.Set;

import mods.utils.LogUtils;

/**
 * Clean, zero-mutation "Hakecord Mods" button placed in the empty right side of Discord's
 * native "Settings" top header bar.
 *
 * Why NOT shift Discord's Settings list rows via setTranslationY?
 * Discord 359's Settings screen is a virtualized/recycled React Native list — mutating child
 * translationY or padding caused "Acknowledgements" / "What's New" to stack together and
 * "Log Out" to clip under the "What's New" header, while still overlapping "Support".
 *
 * Anchoring strictly inside the empty right half of the "Settings" top bar:
 * - Zero mutation of any React Native view (0% crash risk, 0% row overlap/smashing).
 * - Exact Hakecord/Discord navy card tint (#1d283c or active theme card color) + grey icon.
 * - Strictly hidden on Profile, Status, Chat, Server List, Splash, and Welcome screens.
 * - Temporarily hides the optional floating gear button while Settings is open so it never
 *   sits over row chevrons like "Typing Indicator >".
 */
public final class HakecordSettingsDock {

    private static final String TAG = "HakecordSettingsDock";
    private static final String CHIP_TAG = "hakecord_settings_mods_header_chip";
    private static final String GEAR_TAG = "hakecord_floating_settings_button";
    private static final long SCAN_THROTTLE_MS = 280L;
    private static final int MAX_VISITED_VIEWS = 420;

    private static final String[] SETTINGS_SIBLINGS = {
            "my account", "account settings", "app settings", "appearance", "accessibility",
            "language", "chat", "typing indicator", "web browser", "notifications",
            "app icon", "phoenix", "advanced", "support", "upload debug logs to discord support",
            "acknowledgements", "what's new", "voice", "devices", "data & privacy",
            "privacy & safety", "log out", "gift inventory", "subscriptions", "billing",
            "connections", "family center", "content & social"
    };

    private static final String[] PROFILE_REJECT_TOKENS = {
            "edit profile", "edit user profile", "edit server profile",
            "set custom status", "add a status", "add status", "edit status",
            "clear status", "custom status", "mutual friends", "mutual servers"
    };

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static Method preparedTextMethod;
    private static boolean preparedTextResolved;

    private HakecordSettingsDock() {
    }

    public static void attach(final Activity activity) {
        if (activity == null) {
            return;
        }
        try {
            final View decorRaw = activity.getWindow() == null ? null : activity.getWindow().getDecorView();
            if (!(decorRaw instanceof ViewGroup)) {
                return;
            }
            final ViewGroup decor = (ViewGroup) decorRaw;
            if (decor.findViewWithTag(CHIP_TAG) != null) {
                return;
            }

            final HeaderController controller = new HeaderController(activity, decor);
            controller.install();
        } catch (Throwable t) {
            LogUtils.log(TAG, "attach failed", t);
        }
    }

    private static final class HeaderController {
        private final Activity activity;
        private final ViewGroup decor;
        private final LinearLayout chip;
        private final GradientDrawable chipBg;
        private final int chipHeightPx;
        private final int endMarginPx;
        private final int[] locTitle = new int[2];

        private boolean scanScheduled;
        private boolean gearHiddenByUs;
        private WeakReference<View> titleAnchorRef = new WeakReference<>(null);
        private final Runnable scanRunnable = this::performScan;

        HeaderController(Activity activity, ViewGroup decor) {
            this.activity = activity;
            this.decor = decor;
            this.chipHeightPx = HakecordTheme.dp(activity, 36);
            this.endMarginPx = HakecordTheme.dp(activity, 14);

            this.chipBg = new GradientDrawable();
            chipBg.setColor(resolveHeaderChipColor());
            chipBg.setCornerRadius(HakecordTheme.dpf(activity, 18f));
            chipBg.setStroke(Math.max(1, HakecordTheme.dp(activity, 1f)), 0x268abfff);

            this.chip = buildHeaderChip(activity, chipBg);
            this.chip.setTag(CHIP_TAG);
            this.chip.setVisibility(View.GONE);
        }

        void install() {
            FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT,
                    chipHeightPx,
                    Gravity.TOP | Gravity.END
            );
            lp.setMarginEnd(endMarginPx);
            decor.addView(chip, lp);

            ViewTreeObserver vto = decor.getViewTreeObserver();
            if (vto != null && vto.isAlive()) {
                vto.addOnGlobalLayoutListener(this::scheduleScan);
            }
            MAIN.postDelayed(scanRunnable, 900L);
        }

        private void scheduleScan() {
            if (!scanScheduled) {
                scanScheduled = true;
                MAIN.postDelayed(scanRunnable, SCAN_THROTTLE_MS);
            }
        }

        private void performScan() {
            scanScheduled = false;
            if (activity.isFinishing() || activity.isDestroyed()) {
                setVisible(false, null);
                return;
            }
            try {
                View auth = decor.findViewWithTag("hakecord_auth_welcome_overlay");
                if (auth != null && auth.getVisibility() == View.VISIBLE) {
                    setVisible(false, null);
                    return;
                }
                View splash = decor.findViewWithTag("hakecord_startup_splash_overlay");
                if (splash != null && splash.getVisibility() == View.VISIBLE) {
                    setVisible(false, null);
                    return;
                }

                int maxHeaderY = Math.round(activity.getResources().getDisplayMetrics().heightPixels * 0.20f);
                ScanState state = new ScanState(maxHeaderY);
                scan(decor, chip, state);

                boolean show = !state.rejected
                        && state.settingsTitleView != null
                        && state.siblings.size() >= 2;
                setVisible(show, show ? state.settingsTitleView : null);
            } catch (Throwable t) {
                LogUtils.log(TAG, "performScan failed", t);
                setVisible(false, null);
            }
        }

        private void setVisible(boolean show, View titleView) {
            if (show && titleView != null && titleView.isAttachedToWindow()) {
                chipBg.setColor(resolveHeaderChipColor());
                titleView.getLocationInWindow(locTitle);
                int centerY = locTitle[1] + titleView.getHeight() / 2;
                int topY = Math.max(HakecordTheme.dp(activity, 8), centerY - chipHeightPx / 2);

                FrameLayout.LayoutParams lp = (FrameLayout.LayoutParams) chip.getLayoutParams();
                if (lp.topMargin != topY) {
                    lp.topMargin = topY;
                    chip.setLayoutParams(lp);
                }
                titleAnchorRef = new WeakReference<>(titleView);

                if (chip.getVisibility() != View.VISIBLE) {
                    chip.setVisibility(View.VISIBLE);
                    chip.bringToFront();
                }

                // Hide optional floating gear while Settings is open so it never overlaps row chevrons
                View gear = decor.findViewWithTag(GEAR_TAG);
                if (gear != null && gear.getVisibility() == View.VISIBLE) {
                    gear.setVisibility(View.GONE);
                    gearHiddenByUs = true;
                }
            } else {
                titleAnchorRef = new WeakReference<>(null);
                if (chip.getVisibility() != View.GONE) {
                    chip.setVisibility(View.GONE);
                }
                if (gearHiddenByUs) {
                    gearHiddenByUs = false;
                    View gear = decor.findViewWithTag(GEAR_TAG);
                    if (gear != null) {
                        gear.setVisibility(View.VISIBLE);
                        gear.bringToFront();
                    }
                }
            }
        }
    }

    private static int resolveHeaderChipColor() {
        String preset = HakecordTheme.getThemePreset();
        if (HakecordTheme.PRESET_STOCK.equals(preset)) {
            return 0xff2b2d31;
        }
        return HakecordTheme.getCardColor();
    }

    private static LinearLayout buildHeaderChip(final Activity activity, GradientDrawable chipBg) {
        LinearLayout row = new LinearLayout(activity);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(
                HakecordTheme.dp(activity, 11),
                0,
                HakecordTheme.dp(activity, 10),
                0
        );
        if (Build.VERSION.SDK_INT >= 21) {
            GradientDrawable mask = new GradientDrawable();
            mask.setColor(0xffffffff);
            mask.setCornerRadius(HakecordTheme.dpf(activity, 18f));
            row.setBackground(new RippleDrawable(
                    ColorStateList.valueOf(0x28ffffff), chipBg, mask));
            row.setElevation(HakecordTheme.dp(activity, 1));
        } else {
            row.setBackground(chipBg);
        }

        int iconSize = HakecordTheme.dp(activity, 18);
        int iconRes = HakecordTheme.resolveDrawable(activity, "hake_mods_icon_grey");
        if (iconRes != 0) {
            ImageView iv = new ImageView(activity);
            iv.setImageResource(iconRes);
            iv.setScaleType(ImageView.ScaleType.FIT_CENTER);
            iv.setColorFilter(0xffdfe2e8);
            LinearLayout.LayoutParams ivLp = new LinearLayout.LayoutParams(iconSize, iconSize);
            ivLp.setMarginEnd(HakecordTheme.dp(activity, 7));
            row.addView(iv, ivLp);
        } else {
            HakecordTheme.HakeGlyph crown = new HakecordTheme.HakeGlyph(
                    activity, HakecordTheme.HakeGlyph.CROWN, 0xffdfe2e8);
            LinearLayout.LayoutParams cLp = new LinearLayout.LayoutParams(iconSize, iconSize);
            cLp.setMarginEnd(HakecordTheme.dp(activity, 7));
            row.addView(crown, cLp);
        }

        TextView title = new TextView(activity);
        title.setText("Hakecord Mods");
        title.setTextColor(0xfff2f3f5);
        title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.5f);
        title.setSingleLine(true);
        row.addView(title);

        HakecordTheme.HakeGlyph chev = new HakecordTheme.HakeGlyph(
                activity, HakecordTheme.HakeGlyph.CHEVRON, 0xff8c93a3);
        LinearLayout.LayoutParams chLp = new LinearLayout.LayoutParams(
                HakecordTheme.dp(activity, 13), HakecordTheme.dp(activity, 13));
        chLp.setMarginStart(HakecordTheme.dp(activity, 5));
        row.addView(chev, chLp);

        row.setClickable(true);
        row.setFocusable(true);
        row.setOnClickListener(v -> {
            try {
                Intent intent = new Intent(activity, HakecordSettingsActivity.class);
                intent.addFlags(Intent.FLAG_ACTIVITY_REORDER_TO_FRONT);
                activity.startActivity(intent);
            } catch (Throwable t) {
                LogUtils.log(TAG, "failed to launch HakecordSettingsActivity", t);
            }
        });
        return row;
    }

    private static final class ScanState {
        final int maxHeaderY;
        final int[] loc = new int[2];
        int visited;
        boolean rejected;
        View settingsTitleView;
        final Set<String> siblings = new HashSet<>();

        ScanState(int maxHeaderY) {
            this.maxHeaderY = maxHeaderY;
        }
    }

    private static void scan(View view, View ignore, ScanState state) {
        if (view == null || view == ignore || view.getVisibility() != View.VISIBLE) {
            return;
        }
        if (state.visited++ > MAX_VISITED_VIEWS || state.rejected) {
            return;
        }
        String cls = view.getClass().getName();
        if ("com.discord.chat.presentation.message.view.MessageContentView".equals(cls)) {
            state.rejected = true;
            return;
        }

        CharSequence text = null;
        if (view instanceof TextView) {
            text = ((TextView) view).getText();
        } else if (cls.endsWith("PreparedLayoutTextView")) {
            text = readPreparedText(view);
        }
        inspectToken(text, view, state);
        inspectToken(view.getContentDescription(), view, state);

        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            int count = group.getChildCount();
            for (int i = 0; i < count; i++) {
                scan(group.getChildAt(i), ignore, state);
                if (state.rejected || state.visited > MAX_VISITED_VIEWS) {
                    return;
                }
            }
        }
    }

    private static CharSequence readPreparedText(View view) {
        try {
            if (!preparedTextResolved) {
                preparedTextResolved = true;
                preparedTextMethod = view.getClass().getMethod("getText");
            }
            if (preparedTextMethod != null) {
                Object val = preparedTextMethod.invoke(view);
                if (val instanceof CharSequence) {
                    return (CharSequence) val;
                }
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    private static void inspectToken(CharSequence raw, View view, ScanState state) {
        if (raw == null || raw.length() == 0 || raw.length() > 64) {
            return;
        }
        String low = raw.toString().trim().toLowerCase(Locale.US);
        if (low.isEmpty()) {
            return;
        }
        for (String bad : PROFILE_REJECT_TOKENS) {
            if (low.equals(bad)) {
                state.rejected = true;
                return;
            }
        }
        if (state.settingsTitleView == null && (low.equals("settings") || low.equals("user settings"))) {
            view.getLocationInWindow(state.loc);
            if (state.loc[1] >= 0 && state.loc[1] <= state.maxHeaderY) {
                state.settingsTitleView = view;
            }
        }
        for (String kw : SETTINGS_SIBLINGS) {
            if (low.equals(kw)) {
                state.siblings.add(kw);
                break;
            }
        }
    }
}
