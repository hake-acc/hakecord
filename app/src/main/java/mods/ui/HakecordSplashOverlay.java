package mods.ui;

import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.animation.ValueAnimator;
import android.app.Activity;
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
import android.view.animation.AccelerateDecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import mods.utils.LogUtils;

/**
 * Branded Hakecord startup splash overlay shown immediately on MainActivity.onCreate so users
 * never see Discord's default splash screen before our custom background / welcome UI loads.
 * Cross-fades out smoothly once Discord's real UI (or HakecordAuthOverlay) is ready.
 */
public final class HakecordSplashOverlay {

    private static final String TAG = "HakecordSplashOverlay";
    private static final String SPLASH_TAG = "hakecord_startup_splash_overlay";
    private static final long MIN_SHOW_MS = 1200L;
    private static final long MAX_SHOW_MS = 3800L;
    private static final long POLL_MS = 280L;

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static boolean shownOnce;

    private HakecordSplashOverlay() {
    }

    public static void attach(final Activity activity) {
        if (activity == null || shownOnce) {
            return;
        }
        try {
            View rawDecor = activity.getWindow() == null ? null : activity.getWindow().getDecorView();
            if (!(rawDecor instanceof ViewGroup)) {
                return;
            }
            final ViewGroup decor = (ViewGroup) rawDecor;
            if (decor.findViewWithTag(SPLASH_TAG) != null) {
                return;
            }
            shownOnce = true;

            final float density = activity.getResources().getDisplayMetrics().density;
            final FrameLayout overlay = new FrameLayout(activity);
            overlay.setTag(SPLASH_TAG);
            overlay.setClickable(true);
            overlay.setFocusable(true);
            overlay.setBackgroundColor(0xff0d152b);
            if (Build.VERSION.SDK_INT >= 21) {
                overlay.setElevation(24f * density);
            }

            // Sky/cloud background image with midnight navy vertical gradient scrim
            int bgRes = HakecordTheme.resolveDrawable(activity, "hake_background");
            if (bgRes != 0) {
                ImageView bg = new ImageView(activity);
                bg.setImageResource(bgRes);
                bg.setScaleType(ImageView.ScaleType.CENTER_CROP);
                overlay.addView(bg, new FrameLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            }
            View scrim = new View(activity);
            scrim.setBackground(new GradientDrawable(
                    GradientDrawable.Orientation.TOP_BOTTOM,
                    new int[]{0x55183868, 0xb80f1d38, 0xee0d152b}));
            overlay.addView(scrim, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

            // Centered authentic HAKE mascot + title + pulsing dots
            LinearLayout center = new LinearLayout(activity);
            center.setOrientation(LinearLayout.VERTICAL);
            center.setGravity(Gravity.CENTER);

            int mascotRes = HakecordTheme.resolveDrawable(activity, "bluecord_logo_big");
            if (mascotRes != 0) {
                ImageView mascot = new ImageView(activity);
                mascot.setImageResource(mascotRes);
                mascot.setScaleType(ImageView.ScaleType.FIT_CENTER);
                int mw = Math.round(196 * density);
                int mh = Math.round(145 * density);
                LinearLayout.LayoutParams mLp = new LinearLayout.LayoutParams(mw, mh);
                mLp.bottomMargin = Math.round(10 * density);
                center.addView(mascot, mLp);

                ObjectAnimator bob = ObjectAnimator.ofPropertyValuesHolder(
                        mascot,
                        PropertyValuesHolder.ofFloat(View.TRANSLATION_Y, 0f, -8f * density, 0f),
                        PropertyValuesHolder.ofFloat(View.SCALE_X, 1f, 1.03f, 1f),
                        PropertyValuesHolder.ofFloat(View.SCALE_Y, 1f, 1.03f, 1f));
                bob.setDuration(1400L);
                bob.setRepeatCount(ValueAnimator.INFINITE);
                bob.setInterpolator(new AccelerateDecelerateInterpolator());
                bob.start();
            }

            TextView title = new TextView(activity);
            title.setText("Hakecord");
            title.setTextColor(Color.WHITE);
            title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 28f);
            title.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
            title.setGravity(Gravity.CENTER);
            center.addView(title);

            TextView sub = new TextView(activity);
            sub.setText("Your Discord, Your Way \u2661");
            sub.setTextColor(0xff9ad0ff);
            sub.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.5f);
            sub.setGravity(Gravity.CENTER);
            sub.setPadding(0, Math.round(4 * density), 0, Math.round(22 * density));
            center.addView(sub);

            // 3 bouncing sky-blue dots
            LinearLayout dots = new LinearLayout(activity);
            dots.setOrientation(LinearLayout.HORIZONTAL);
            dots.setGravity(Gravity.CENTER);
            for (int i = 0; i < 3; i++) {
                View dot = new View(activity);
                dot.setBackground(HakecordTheme.cardDrawable(activity, 0xff6eb6ff, 0, 999f));
                LinearLayout.LayoutParams dLp = new LinearLayout.LayoutParams(
                        Math.round(9 * density), Math.round(9 * density));
                dLp.setMargins(Math.round(5 * density), 0, Math.round(5 * density), 0);
                dots.addView(dot, dLp);
                ObjectAnimator pulse = ObjectAnimator.ofFloat(dot, View.ALPHA, 0.35f, 1f, 0.35f);
                pulse.setDuration(900L);
                pulse.setStartDelay(i * 180L);
                pulse.setRepeatCount(ValueAnimator.INFINITE);
                pulse.start();
            }
            center.addView(dots);

            overlay.addView(center, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT,
                    Gravity.CENTER));

            decor.addView(overlay, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            overlay.bringToFront();

            final long startMs = System.currentTimeMillis();
            final Runnable[] pollRef = new Runnable[1];
            pollRef[0] = () -> {
                if (activity.isFinishing() || activity.isDestroyed() || overlay.getParent() == null) {
                    return;
                }
                long elapsed = System.currentTimeMillis() - startMs;
                boolean authVisible = false;
                View authView = decor.findViewWithTag("hakecord_auth_welcome_overlay");
                if (authView != null && authView.getVisibility() == View.VISIBLE) {
                    authVisible = true;
                }
                boolean ready = elapsed >= MIN_SHOW_MS && (authVisible || elapsed >= 2200L);
                if (ready || elapsed >= MAX_SHOW_MS) {
                    overlay.animate()
                            .alpha(0f)
                            .setDuration(280L)
                            .withEndAction(() -> {
                                try {
                                    if (overlay.getParent() instanceof ViewGroup) {
                                        ((ViewGroup) overlay.getParent()).removeView(overlay);
                                    }
                                } catch (Throwable ignored) {
                                }
                            })
                            .start();
                } else {
                    MAIN.postDelayed(pollRef[0], POLL_MS);
                }
            };
            MAIN.postDelayed(pollRef[0], MIN_SHOW_MS);
        } catch (Throwable t) {
            LogUtils.log(TAG, "attach failed", t);
        }
    }
}
