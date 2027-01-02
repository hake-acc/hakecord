package mods.ui;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.WindowInsets;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.lang.reflect.Method;
import java.util.HashSet;
import java.util.Locale;
import java.util.Set;

import mods.utils.LogUtils;

/**
 * Integrates a native "Hakecord Settings" entry card into Discord 359's own User Settings screen
 * without mutating any React Native Fabric ViewGroup children (zero mounting-index crash risk).
 *
 * Uses a throttled view-tree scan to show the docked card only while Discord's User Settings
 * overview screen is actively visible, and hides it everywhere else so there is no floating
 * bubble cluttering chats or server lists.
 */
public final class HakecordSettingsDock {

    private static final String TAG = "HakecordSettingsDock";
    private static final String DOCK_TAG = "hakecord_settings_dock_card";
    private static final long SCAN_THROTTLE_MS = 450L;
    private static final int MAX_VISITED_VIEWS = 260;

    private static final String[] SETTINGS_SECTION_KEYWORDS = {
            "my account", "account settings", "app settings", "appearance", "accessibility",
            "voice", "devices", "notifications", "activity status", "data & privacy",
            "privacy & safety", "log out", "gift inventory", "subscriptions", "nitro",
            "billing", "keybinds", "language", "authorized apps", "connections", "family center",
            "content & social", "chat", "text & media"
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
            if (decor.findViewWithTag(DOCK_TAG) != null) {
                return;
            }

            final View card = buildDockCard(activity, decor);
            card.setTag(DOCK_TAG);
            card.setVisibility(View.GONE);
            card.setAlpha(0f);

            FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT,
                    Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL
            );
            int marginH = HakecordTheme.dp(activity, 14);
            int marginB = HakecordTheme.dp(activity, 14);
            lp.setMargins(marginH, 0, marginH, marginB);
            decor.addView(card, lp);

            if (Build.VERSION.SDK_INT >= 21) {
                card.setOnApplyWindowInsetsListener((v, insets) -> {
                    int bottomInset = 0;
                    if (Build.VERSION.SDK_INT >= 30) {
                        android.graphics.Insets sys = insets.getInsets(
                                WindowInsets.Type.navigationBars() | WindowInsets.Type.ime());
                        bottomInset = sys.bottom;
                    } else {
                        bottomInset = insets.getSystemWindowInsetBottom();
                    }
                    ViewGroup.LayoutParams cur = v.getLayoutParams();
                    if (cur instanceof FrameLayout.LayoutParams) {
                        FrameLayout.LayoutParams flp = (FrameLayout.LayoutParams) cur;
                        int want = HakecordTheme.dp(activity, 14) + bottomInset;
                        if (flp.bottomMargin != want) {
                            flp.bottomMargin = want;
                            v.setLayoutParams(flp);
                        }
                    }
                    return insets;
                });
                card.requestApplyInsets();
            }

            final boolean[] scheduled = {false};
            final Runnable checkTask = new Runnable() {
                @Override
                public void run() {
                    scheduled[0] = false;
                    if (activity.isFinishing() || activity.isDestroyed()) {
                        return;
                    }
                    boolean show = isDiscordSettingsScreenVisible(decor, card);
                    updateCardVisibility(card, show);
                }
            };

            ViewTreeObserver vto = decor.getViewTreeObserver();
            if (vto != null && vto.isAlive()) {
                vto.addOnGlobalLayoutListener(() -> {
                    if (!scheduled[0]) {
                        scheduled[0] = true;
                        MAIN.postDelayed(checkTask, SCAN_THROTTLE_MS);
                    }
                });
            }
            MAIN.postDelayed(checkTask, 800L);
        } catch (Throwable t) {
            LogUtils.log(TAG, "attach failed", t);
        }
    }

    private static View buildDockCard(final Activity activity, final ViewGroup decor) {
        int cardFill = HakecordTheme.withAlpha(HakecordTheme.getCardColor(), 0xf5);
        int border = HakecordTheme.withAlpha(HakecordTheme.getCardBorderColor(), 0xee);

        LinearLayout wrapper = new LinearLayout(activity);
        wrapper.setOrientation(LinearLayout.VERTICAL);
        wrapper.setPadding(HakecordTheme.dp(activity, 12), HakecordTheme.dp(activity, 8),
                HakecordTheme.dp(activity, 12), HakecordTheme.dp(activity, 10));
        wrapper.setBackground(HakecordTheme.cardDrawable(activity,
                HakecordTheme.withAlpha(HakecordTheme.getCanvasColor(), 0xee),
                HakecordTheme.withAlpha(HakecordTheme.getAccentColor(), 0x66), 18f));
        if (Build.VERSION.SDK_INT >= 21) {
            wrapper.setElevation(HakecordTheme.dp(activity, 10));
        }

        // Small vanilla Discord / Vencord style section header
        TextView hdr = HakecordTheme.makeText(activity, "HAKECORD", 11f, HakecordTheme.SKY_HIGHLIGHT, true);
        hdr.setLetterSpacing(0.08f);
        hdr.setPadding(HakecordTheme.dp(activity, 6), HakecordTheme.dp(activity, 2),
                HakecordTheme.dp(activity, 6), HakecordTheme.dp(activity, 6));
        wrapper.addView(hdr);

        LinearLayout row = new LinearLayout(activity);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(
                HakecordTheme.dp(activity, 12),
                HakecordTheme.dp(activity, 10),
                HakecordTheme.dp(activity, 12),
                HakecordTheme.dp(activity, 10)
        );
        row.setBackground(HakecordTheme.rippleCard(activity, cardFill, border, 14f));

        // Authentic HAKE mascot icon badge
        int iconSize = HakecordTheme.dp(activity, 34);
        int iconRes = HakecordTheme.resolveDrawable(activity, "hake_about_icon");
        if (iconRes == 0) {
            iconRes = HakecordTheme.resolveDrawable(activity, "bluecord_logo_big");
        }
        if (iconRes != 0) {
            ImageView iv = new ImageView(activity);
            iv.setImageResource(iconRes);
            iv.setScaleType(ImageView.ScaleType.CENTER_CROP);
            iv.setBackground(HakecordTheme.cardDrawable(activity, HakecordTheme.getAccentColor(), 0, 9f));
            if (Build.VERSION.SDK_INT >= 21) {
                iv.setClipToOutline(true);
            }
            LinearLayout.LayoutParams ivLp = new LinearLayout.LayoutParams(iconSize, iconSize);
            ivLp.setMarginEnd(HakecordTheme.dp(activity, 12));
            row.addView(iv, ivLp);
        } else {
            View badge = HakecordTheme.iconBadge(activity, HakecordTheme.HakeGlyph.CROWN,
                    HakecordTheme.getAccentColor(), Color.WHITE, 34);
            ((LinearLayout.LayoutParams) badge.getLayoutParams()).setMarginEnd(HakecordTheme.dp(activity, 12));
            row.addView(badge);
        }

        LinearLayout textCol = new LinearLayout(activity);
        textCol.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams textLp = new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        textCol.setLayoutParams(textLp);

        TextView title = HakecordTheme.makeText(activity, "Hakecord Settings", 15f, HakecordTheme.TEXT_PRIMARY, true);
        title.setSingleLine(true);
        title.setEllipsize(TextUtils.TruncateAt.END);
        textCol.addView(title);

        TextView sub = HakecordTheme.makeText(activity, "Plugins \u00b7 Themes \u00b7 Custom CSS \u00b7 v1.0.0", 11.5f,
                HakecordTheme.TEXT_SECONDARY, false);
        sub.setSingleLine(true);
        sub.setEllipsize(TextUtils.TruncateAt.END);
        textCol.addView(sub);
        row.addView(textCol);

        HakecordTheme.HakeGlyph chev = new HakecordTheme.HakeGlyph(
                activity, HakecordTheme.HakeGlyph.CHEVRON, HakecordTheme.TEXT_SECONDARY);
        LinearLayout.LayoutParams chLp = new LinearLayout.LayoutParams(
                HakecordTheme.dp(activity, 18), HakecordTheme.dp(activity, 18));
        chLp.setMarginStart(HakecordTheme.dp(activity, 6));
        row.addView(chev, chLp);

        row.setClickable(true);
        row.setOnClickListener(v -> {
            try {
                Intent intent = new Intent(activity, HakecordSettingsActivity.class);
                intent.addFlags(Intent.FLAG_ACTIVITY_REORDER_TO_FRONT);
                activity.startActivity(intent);
            } catch (Throwable t) {
                LogUtils.log(TAG, "failed to launch HakecordSettingsActivity", t);
            }
        });
        wrapper.addView(row, HakecordTheme.matchWrap());
        return wrapper;
    }

    private static void updateCardVisibility(View card, boolean show) {
        if (show) {
            if (card.getVisibility() != View.VISIBLE) {
                card.setVisibility(View.VISIBLE);
                card.bringToFront();
                card.setTranslationY(HakecordTheme.dp(card.getContext(), 20));
                card.animate().alpha(1f).translationY(0f).setDuration(180).start();
            }
        } else {
            if (card.getVisibility() == View.VISIBLE) {
                card.animate().alpha(0f).translationY(HakecordTheme.dp(card.getContext(), 20))
                        .setDuration(140)
                        .withEndAction(() -> card.setVisibility(View.GONE))
                        .start();
            }
        }
    }

    private static boolean isDiscordSettingsScreenVisible(View root, View dockCard) {
        try {
            ScanState state = new ScanState();
            scan(root, dockCard, state);
            if (state.sawChatMessage) {
                return false;
            }
            if (state.sawExplicitSettingsId) {
                return true;
            }
            return state.sawSettingsTitle && state.matchedKeywords.size() >= 2;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static final class ScanState {
        int visited;
        boolean sawChatMessage;
        boolean sawExplicitSettingsId;
        boolean sawSettingsTitle;
        final Set<String> matchedKeywords = new HashSet<>();
    }

    private static void scan(View view, View ignore, ScanState state) {
        if (view == null || view == ignore || view.getVisibility() != View.VISIBLE) {
            return;
        }
        if (state.visited++ > MAX_VISITED_VIEWS || state.sawChatMessage) {
            return;
        }
        String cls = view.getClass().getName();
        if ("com.discord.chat.presentation.message.view.MessageContentView".equals(cls)) {
            state.sawChatMessage = true;
            return;
        }

        inspectToken(view.getContentDescription(), state);
        Object tag = view.getTag();
        if (tag instanceof String) {
            inspectToken((String) tag, state);
        }

        if (view instanceof TextView) {
            inspectToken(((TextView) view).getText(), state);
        } else if (cls.endsWith("PreparedLayoutTextView")) {
            CharSequence cs = readPreparedText(view);
            inspectToken(cs, state);
        }

        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            int count = group.getChildCount();
            for (int i = 0; i < count; i++) {
                scan(group.getChildAt(i), ignore, state);
                if (state.sawChatMessage || state.visited > MAX_VISITED_VIEWS) {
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

    private static void inspectToken(CharSequence raw, ScanState state) {
        if (raw == null || raw.length() == 0 || raw.length() > 64) {
            return;
        }
        String low = raw.toString().trim().toLowerCase(Locale.US);
        if (low.isEmpty()) {
            return;
        }
        if (low.contains("user_settings_search") || low.contains("settings_overview")) {
            state.sawExplicitSettingsId = true;
        }
        if (low.equals("settings") || low.equals("user settings") || low.equals("search settings")) {
            state.sawSettingsTitle = true;
        }
        for (String kw : SETTINGS_SECTION_KEYWORDS) {
            if (low.equals(kw)) {
                state.matchedKeywords.add(kw);
                break;
            }
        }
    }
}
