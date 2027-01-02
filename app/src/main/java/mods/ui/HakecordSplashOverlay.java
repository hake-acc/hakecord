package mods.ui;

import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;

import mods.utils.LogUtils;

/**
 * Branded Hakecord startup splash overlay shown immediately on MainActivity.onCreate so users
 * never see Discord's default splash screen before our custom background / welcome UI loads.
 * Displays the authentic rounded Hakecord app icon with a subtle glow and pulsing dots (no
 * plain text), then fades out smoothly once Discord's UI or HakecordAuthOverlay is ready.
 */
public final class HakecordSplashOverlay {

    private static final String TAG = "HakecordSplashOverlay";
    private static final String SPLASH_TAG = "hakecord_startup_splash_overlay";
    private static final long MIN_SHOW_MS = 1000L;
    private static final long MAX_SHOW_MS = 3500L;
    private static final long POLL_MS = 260L;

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

            // Centered authentic rounded Hakecord app icon (no normal-font text) + pulsing dots
            LinearLayout center = new LinearLayout(activity);
            center.setOrientation(LinearLayout.VERTICAL);
            center.setGravity(Gravity.CENTER);

            int iconSize = Math.round(124 * density);
            FrameLayout iconFrame = new FrameLayout(activity);
            GradientDrawable halo = new GradientDrawable();
            halo.setShape(GradientDrawable.RECTANGLE);
            halo.setCornerRadius(32f * density);
            halo.setColor(0x285cb8ff);
            iconFrame.setBackground(halo);
            int pad = Math.round(8 * density);
            iconFrame.setPadding(pad, pad, pad, pad);

            int iconRes = HakecordTheme.resolveDrawable(activity, "hake_splash_icon");
            if (iconRes == 0) {
                iconRes = HakecordTheme.resolveDrawable(activity, "hake_about_icon");
            }
            if (iconRes == 0) {
                iconRes = HakecordTheme.resolveDrawable(activity, "bluecord_logo_big");
            }
            if (iconRes != 0) {
                ImageView iconView = new ImageView(activity);
                iconView.setImageResource(iconRes);
                iconView.setScaleType(ImageView.ScaleType.FIT_CENTER);
                if (Build.VERSION.SDK_INT >= 21) {
                    iconView.setElevation(10f * density);
                }
                iconFrame.addView(iconView, new FrameLayout.LayoutParams(iconSize, iconSize, Gravity.CENTER));
            }
            LinearLayout.LayoutParams fLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            fLp.bottomMargin = Math.round(24 * density);
            center.addView(iconFrame, fLp);

            final ObjectAnimator breathe = ObjectAnimator.ofPropertyValuesHolder(
                    iconFrame,
                    PropertyValuesHolder.ofFloat(View.TRANSLATION_Y, 0f, -6f * density, 0f),
                    PropertyValuesHolder.ofFloat(View.SCALE_X, 1f, 1.045f, 1f),
                    PropertyValuesHolder.ofFloat(View.SCALE_Y, 1f, 1.045f, 1f));
            breathe.setDuration(1350L);
            breathe.setRepeatCount(ValueAnimator.INFINITE);
            breathe.setInterpolator(new AccelerateDecelerateInterpolator());
            breathe.start();

            // 3 bouncing sky-blue dots
            LinearLayout dots = new LinearLayout(activity);
            dots.setOrientation(LinearLayout.HORIZONTAL);
            dots.setGravity(Gravity.CENTER);
            final ObjectAnimator[] dotAnims = new ObjectAnimator[3];
            for (int i = 0; i < 3; i++) {
                View dot = new View(activity);
                dot.setBackground(HakecordTheme.cardDrawable(activity, 0xff6eb6ff, 0, 999f));
                LinearLayout.LayoutParams dLp = new LinearLayout.LayoutParams(
                        Math.round(9 * density), Math.round(9 * density));
                dLp.setMargins(Math.round(5 * density), 0, Math.round(5 * density), 0);
                dots.addView(dot, dLp);
                ObjectAnimator pulse = ObjectAnimator.ofFloat(dot, View.ALPHA, 0.30f, 1f, 0.30f);
                pulse.setDuration(880L);
                pulse.setStartDelay(i * 170L);
                pulse.setRepeatCount(ValueAnimator.INFINITE);
                pulse.start();
                dotAnims[i] = pulse;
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
                boolean ready = elapsed >= MIN_SHOW_MS && (authVisible || elapsed >= 2000L);
                if (ready || elapsed >= MAX_SHOW_MS) {
                    overlay.animate()
                            .alpha(0f)
                            .setDuration(260L)
                            .withEndAction(() -> {
                                try {
                                    breathe.cancel();
                                    for (ObjectAnimator a : dotAnims) {
                                        if (a != null) a.cancel();
                                    }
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
