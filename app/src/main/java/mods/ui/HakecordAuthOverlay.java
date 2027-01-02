package mods.ui;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.WindowInsets;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.lang.reflect.Method;
import java.util.Locale;

import mods.activity.BlueSettingsActivity;
import mods.dialog.Dialogs;
import mods.preference.AccountSwitcher;
import mods.utils.AuthenticationUtils;
import mods.utils.LogUtils;
import mods.utils.ToastUtil;

/**
 * Recreates the classic Hakecord Welcome / Auth landing UI over Discord 359's unauthenticated
 * Register/Login landing screen without mutating React Native Fabric ViewGroup children.
 *
 * Also exposes showPreview(Activity) so logged-in users can view the design anytime from
 * Hakecord Settings -> Core.
 */
public final class HakecordAuthOverlay {

    private static final String TAG = "HakecordAuthOverlay";
    private static final String OVERLAY_TAG = "hakecord_auth_welcome_overlay";
    private static final long SCAN_THROTTLE_MS = 500L;
    private static final int MAX_VISITED_VIEWS = 220;

    private static final int BG_NAVY = 0xff192738;
    private static final int BTN_MUTED = 0xff4b617e;
    private static final int BTN_PRIMARY = 0xff2e86ff;
    private static final int TITLE_BLUE = 0xff2f88ff;
    private static final int SUBTITLE_SLATE = 0xff7d8da1;

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static boolean dismissedForSession;
    private static Method preparedTextMethod;
    private static boolean preparedTextResolved;

    private HakecordAuthOverlay() {
    }

    public static void attach(final Activity activity) {
        if (activity == null) return;
        try {
            View rawDecor = activity.getWindow() == null ? null : activity.getWindow().getDecorView();
            if (!(rawDecor instanceof ViewGroup)) return;
            final ViewGroup decor = (ViewGroup) rawDecor;
            if (decor.findViewWithTag(OVERLAY_TAG) != null) return;

            final View overlay = buildWelcomeView(activity, decor, false);
            overlay.setTag(OVERLAY_TAG);
            overlay.setVisibility(View.GONE);
            decor.addView(overlay, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.MATCH_PARENT
            ));

            final boolean[] scheduled = {false};
            final Runnable check = () -> {
                scheduled[0] = false;
                if (activity.isFinishing() || activity.isDestroyed()) return;
                if (dismissedForSession) {
                    if (overlay.getVisibility() == View.VISIBLE) {
                        overlay.setVisibility(View.GONE);
                    }
                    return;
                }
                boolean show = isAuthLandingVisible(decor, overlay);
                if (show) {
                    overlay.setVisibility(View.VISIBLE);
                    overlay.bringToFront();
                } else if (overlay.getVisibility() == View.VISIBLE) {
                    overlay.setVisibility(View.GONE);
                }
            };

            ViewTreeObserver vto = decor.getViewTreeObserver();
            if (vto != null && vto.isAlive()) {
                vto.addOnGlobalLayoutListener(() -> {
                    if (!scheduled[0]) {
                        scheduled[0] = true;
                        MAIN.postDelayed(check, SCAN_THROTTLE_MS);
                    }
                });
            }
            MAIN.postDelayed(check, 900L);
        } catch (Throwable t) {
            LogUtils.log(TAG, "attach failed", t);
        }
    }

    /**
     * Allows previewing the welcome/auth screen from Core settings while already logged in.
     */
    public static void showPreview(final Activity activity) {
        if (activity == null) return;
        try {
            View rawDecor = activity.getWindow() == null ? null : activity.getWindow().getDecorView();
            if (!(rawDecor instanceof ViewGroup)) return;
            final ViewGroup decor = (ViewGroup) rawDecor;
            View existing = decor.findViewWithTag("hakecord_auth_preview");
            if (existing != null) decor.removeView(existing);
            final View preview = buildWelcomeView(activity, decor, true);
            preview.setTag("hakecord_auth_preview");
            decor.addView(preview, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.MATCH_PARENT
            ));
            preview.bringToFront();
        } catch (Throwable t) {
            LogUtils.log(TAG, "showPreview failed", t);
        }
    }

    private static View buildWelcomeView(final Activity activity, final ViewGroup decor, final boolean isPreview) {
        final float density = activity.getResources().getDisplayMetrics().density;
        final FrameLayout root = new FrameLayout(activity);
        root.setBackgroundColor(BG_NAVY);
        root.setClickable(true);
        root.setFocusable(true);

        // Layout: Top ~32% sky/cloud header, bottom ~68% dark slate-navy body, peeking mascot on seam
        int screenH = activity.getResources().getDisplayMetrics().heightPixels;
        final int headerH = Math.round(screenH * 0.30f);

        // 1. Top cloud background band
        FrameLayout headerBand = new FrameLayout(activity);
        headerBand.setBackgroundColor(0xff3e6997);
        int bgRes = HakecordTheme.resolveDrawable(activity, "hake_background");
        if (bgRes != 0) {
            ImageView bgImg = new ImageView(activity);
            bgImg.setImageResource(bgRes);
            bgImg.setScaleType(ImageView.ScaleType.CENTER_CROP);
            headerBand.addView(bgImg, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        }
        View headerTint = new View(activity);
        headerTint.setBackgroundColor(0x55192738);
        headerBand.addView(headerTint, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        root.addView(headerBand, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, headerH, Gravity.TOP));

        // 2. Centered rounded top banner inside header band
        int bannerW = Math.round(activity.getResources().getDisplayMetrics().widthPixels * 0.85f);
        int bannerH = Math.round(bannerW * 0.29f);
        FrameLayout bannerCard = new FrameLayout(activity);
        GradientDrawable bannerClip = new GradientDrawable();
        bannerClip.setColor(0xff72b6ff);
        bannerClip.setCornerRadius(16f * density);
        bannerCard.setBackground(bannerClip);
        if (Build.VERSION.SDK_INT >= 21) {
            bannerCard.setClipToOutline(true);
            bannerCard.setElevation(4f * density);
        }
        int bannerRes = HakecordTheme.resolveDrawable(activity, "hake_banner");
        if (bannerRes != 0) {
            ImageView bImg = new ImageView(activity);
            bImg.setImageResource(bannerRes);
            bImg.setScaleType(ImageView.ScaleType.FIT_CENTER);
            bImg.setAdjustViewBounds(true);
            bannerCard.addView(bImg, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT, Gravity.CENTER));
        }
        FrameLayout.LayoutParams bannerLp = new FrameLayout.LayoutParams(
                bannerW, bannerH, Gravity.TOP | Gravity.CENTER_HORIZONTAL);
        bannerLp.topMargin = Math.round(62 * density);
        root.addView(bannerCard, bannerLp);

        // 3. Scrollable / centered body overlapping header seam
        LinearLayout body = new LinearLayout(activity);
        body.setOrientation(LinearLayout.VERTICAL);
        body.setGravity(Gravity.CENTER_HORIZONTAL);
        body.setPadding(Math.round(24 * density), Math.round(headerH - 110 * density),
                Math.round(24 * density), Math.round(28 * density));

        // Separated authentic Hakecord mascot gripping the extracted "Hakecord" chat-bubble card
        int mascotRes = HakecordTheme.resolveDrawable(activity, "bluecord_logo_big");
        int cardRes = HakecordTheme.resolveDrawable(activity, "hake_chat_card");
        if (mascotRes != 0 && cardRes != 0) {
            int cardW = Math.round(252 * density);
            int cardH = Math.round(cardW * (177f / 552f));
            int mascW = Math.round(230 * density);
            int mascH = Math.round(mascW * (378f / 512f));
            int overlap = Math.round(21 * density);

            FrameLayout lockup = new FrameLayout(activity);
            lockup.setClipChildren(false);
            ImageView cardView = new ImageView(activity);
            cardView.setImageResource(cardRes);
            cardView.setScaleType(ImageView.ScaleType.FIT_CENTER);
            lockup.addView(cardView, new FrameLayout.LayoutParams(
                    cardW, cardH, Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL));

            ImageView mascot = new ImageView(activity);
            mascot.setImageResource(mascotRes);
            mascot.setScaleType(ImageView.ScaleType.FIT_CENTER);
            lockup.addView(mascot, new FrameLayout.LayoutParams(
                    mascW, mascH, Gravity.TOP | Gravity.CENTER_HORIZONTAL));

            LinearLayout.LayoutParams lLp = new LinearLayout.LayoutParams(
                    Math.max(cardW, mascW) + Math.round(12 * density),
                    mascH + cardH - overlap);
            lLp.bottomMargin = Math.round(6 * density);
            body.addView(lockup, lLp);
        } else {
            if (mascotRes != 0) {
                ImageView mascot = new ImageView(activity);
                mascot.setImageResource(mascotRes);
                mascot.setScaleType(ImageView.ScaleType.FIT_CENTER);
                LinearLayout.LayoutParams mLp = new LinearLayout.LayoutParams(
                        Math.round(256 * density), Math.round(190 * density));
                mLp.bottomMargin = Math.round(6 * density);
                body.addView(mascot, mLp);
            }
            TextView heading = new TextView(activity);
            heading.setText("Welcome To Hakecord");
            heading.setTextColor(TITLE_BLUE);
            heading.setTextSize(TypedValue.COMPLEX_UNIT_SP, 24f);
            heading.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
            heading.setGravity(Gravity.CENTER);
            body.addView(heading, HakecordTheme.wrapWrap());
        }

        // Version label
        TextView version = new TextView(activity);
        version.setText("Version 1.0.0 \u00b7 Discord 359.24");
        version.setTextColor(SUBTITLE_SLATE);
        version.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f);
        version.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams vLp = HakecordTheme.wrapWrap();
        vLp.topMargin = Math.round(6 * density);
        vLp.bottomMargin = Math.round(28 * density);
        body.addView(version, vLp);

        // Spacer pushes button stack smoothly toward the lower half
        View spacer = new View(activity);
        body.addView(spacer, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        // 5 identical-width rounded action buttons matching reference screenshot
        body.addView(makeAuthButton(activity, "Proxy Settings", BTN_MUTED, v -> {
            if (isPreview) {
                decor.removeView(root);
                return;
            }
            Intent i = new Intent(activity, BlueSettingsActivity.class);
            i.putExtra("legacy", true);
            i.putExtra(BlueSettingsActivity.EXTRA_PREF_KEY, com.bluecord.R.xml.prefs_proxy);
            activity.startActivity(i);
        }));

        body.addView(makeAuthButton(activity, "Restore Account Backup", BTN_MUTED, v -> {
            if (isPreview) {
                decor.removeView(root);
                return;
            }
            AccountSwitcher.restoreBackup(activity);
        }));

        body.addView(makeAuthButton(activity, "Login With Token", BTN_MUTED, v -> {
            if (isPreview) {
                decor.removeView(root);
                return;
            }
            showTokenLoginDialog(activity);
        }));

        body.addView(makeAuthButton(activity, "Register", BTN_PRIMARY, v -> {
            if (isPreview) {
                decor.removeView(root);
                return;
            }
            dismissedForSession = true;
            root.setVisibility(View.GONE);
            clickUnderlyingAuthButton(decor, root, "register");
        }));

        body.addView(makeAuthButton(activity, isPreview ? "Close Preview" : "Login", BTN_MUTED, v -> {
            if (isPreview) {
                decor.removeView(root);
                return;
            }
            dismissedForSession = true;
            root.setVisibility(View.GONE);
            clickUnderlyingAuthButton(decor, root, "log in", "login");
        }));

        root.addView(body, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        if (Build.VERSION.SDK_INT >= 21) {
            root.setOnApplyWindowInsetsListener((v, insets) -> {
                int top = 0, bottom = 0;
                if (Build.VERSION.SDK_INT >= 30) {
                    android.graphics.Insets sys = insets.getInsets(WindowInsets.Type.systemBars());
                    top = sys.top;
                    bottom = sys.bottom;
                } else {
                    top = insets.getSystemWindowInsetTop();
                    bottom = insets.getSystemWindowInsetBottom();
                }
                bannerLp.topMargin = top + Math.round(34 * density);
                bannerCard.setLayoutParams(bannerLp);
                body.setPadding(Math.round(24 * density),
                        Math.round(headerH - 110 * density),
                        Math.round(24 * density),
                        bottom + Math.round(20 * density));
                return insets;
            });
            root.requestApplyInsets();
        }
        return root;
    }

    private static View makeAuthButton(Context ctx, String label, int bgColor, View.OnClickListener onClick) {
        TextView btn = HakecordTheme.makeButton3D(ctx, label, bgColor, 12f, 4f, 15.5f);
        btn.setPadding(HakecordTheme.dp(ctx, 16), HakecordTheme.dp(ctx, 10),
                HakecordTheme.dp(ctx, 16), HakecordTheme.dp(ctx, 14));
        btn.setOnClickListener(onClick);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, HakecordTheme.dp(ctx, 50));
        lp.bottomMargin = HakecordTheme.dp(ctx, 12);
        btn.setLayoutParams(lp);
        return btn;
    }

    private static void showTokenLoginDialog(Activity activity) {
        final EditText input = new EditText(activity);
        input.setHint("Paste Discord token...");
        input.setTextColor(Color.WHITE);
        input.setHintTextColor(0xff9aa8c7);
        input.setSingleLine(true);
        input.setPadding(HakecordTheme.dp(activity, 16), HakecordTheme.dp(activity, 12),
                HakecordTheme.dp(activity, 16), HakecordTheme.dp(activity, 12));
        Dialogs.newBuilder(activity)
                .setTitle("Login With Token")
                .setMessage("Enter your Discord account token to restore your session.")
                .setView(input)
                .setNegativeButton("Cancel")
                .setPositiveButton("Login", (d, w) -> {
                    String token = input.getText() == null ? "" : input.getText().toString().trim();
                    if (token.isEmpty()) {
                        ToastUtil.customToast(activity, "Token cannot be empty");
                        return;
                    }
                    try {
                        AuthenticationUtils.restoreToken(activity, token);
                    } catch (Throwable t) {
                        LogUtils.log(TAG, "token login failed", t);
                        ToastUtil.customToast(activity, "Token login requires a restart on 359");
                    }
                })
                .showSafely();
    }

    private static void clickUnderlyingAuthButton(View decor, View ignore, String... labels) {
        View target = findClickableByLabel(decor, ignore, labels, new int[]{0});
        if (target != null) {
            target.post(target::performClick);
        }
    }

    private static View findClickableByLabel(View view, View ignore, String[] labels, int[] visited) {
        if (view == null || view == ignore || visited[0]++ > MAX_VISITED_VIEWS) return null;
        CharSequence text = null;
        if (view instanceof TextView) {
            text = ((TextView) view).getText();
        } else if (view.getClass().getName().endsWith("PreparedLayoutTextView")) {
            text = readPreparedText(view);
        }
        CharSequence cd = view.getContentDescription();
        if (matchesAny(text, labels) || matchesAny(cd, labels)) {
            View cur = view;
            for (int i = 0; i < 6 && cur != null; i++) {
                if (cur.isClickable()) return cur;
                if (!(cur.getParent() instanceof View)) break;
                cur = (View) cur.getParent();
            }
            return view;
        }
        if (view instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) view;
            for (int i = 0; i < g.getChildCount(); i++) {
                View found = findClickableByLabel(g.getChildAt(i), ignore, labels, visited);
                if (found != null) return found;
            }
        }
        return null;
    }

    private static boolean matchesAny(CharSequence cs, String[] labels) {
        if (cs == null || cs.length() == 0) return false;
        String low = cs.toString().trim().toLowerCase(Locale.US);
        for (String l : labels) {
            if (low.equals(l)) return true;
        }
        return false;
    }

    private static boolean isAuthLandingVisible(View root, View ignore) {
        boolean[] flags = new boolean[4]; // [sawChat, sawRegister, sawLogin, sawSettings]
        int[] visited = {0};
        scanAuth(root, ignore, flags, visited);
        return !flags[0] && !flags[3] && flags[1] && flags[2];
    }

    private static void scanAuth(View view, View ignore, boolean[] flags, int[] visited) {
        if (view == null || view == ignore || view.getVisibility() != View.VISIBLE) return;
        if (visited[0]++ > MAX_VISITED_VIEWS || flags[0]) return;
        String cls = view.getClass().getName();
        if ("com.discord.chat.presentation.message.view.MessageContentView".equals(cls)) {
            flags[0] = true;
            return;
        }
        checkAuthToken(view.getContentDescription(), flags);
        if (view instanceof TextView) {
            checkAuthToken(((TextView) view).getText(), flags);
        } else if (cls.endsWith("PreparedLayoutTextView")) {
            checkAuthToken(readPreparedText(view), flags);
        }
        if (view instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) view;
            for (int i = 0; i < g.getChildCount(); i++) {
                scanAuth(g.getChildAt(i), ignore, flags, visited);
            }
        }
    }

    private static void checkAuthToken(CharSequence raw, boolean[] flags) {
        if (raw == null || raw.length() == 0 || raw.length() > 48) return;
        String low = raw.toString().trim().toLowerCase(Locale.US);
        if (low.equals("register") || low.equals("create account")) flags[1] = true;
        if (low.equals("log in") || low.equals("login") || low.equals("sign in")) flags[2] = true;
        if (low.equals("settings") || low.equals("my account") || low.equals("appearance")) flags[3] = true;
    }

    private static CharSequence readPreparedText(View view) {
        try {
            if (!preparedTextResolved) {
                preparedTextResolved = true;
                preparedTextMethod = view.getClass().getMethod("getText");
            }
            if (preparedTextMethod != null) {
                Object val = preparedTextMethod.invoke(view);
                if (val instanceof CharSequence) return (CharSequence) val;
            }
        } catch (Throwable ignored) {
        }
        return null;
    }
}
