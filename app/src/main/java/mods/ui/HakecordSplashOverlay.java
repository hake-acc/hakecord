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
import android.view.animation.OvershootInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;

import mods.utils.LogUtils;

/**
 * Branded Hakecord startup splash overlay shown immediately on MainActivity.onCreate.
 * Combines the separated peeking HAKE-crowned mascot (bluecord_logo_big) rising seamlessly
 * over the extracted original "Hakecord" speech-bubble chat card (hake_chat_card) with zero
 * plain normal-font text, plus 3 pulsing sky-blue loading dots.
 */
public final class HakecordSplashOverlay {

    private static final String TAG = "HakecordSplashOverlay";
    private static final String SPLASH_TAG = "hakecord_startup_splash_overlay";
    private static final long MIN_SHOW_MS = 1150L;
    private static final long MAX_SHOW_MS = 3600L;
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

            // Centered stacked lockup: separated peeking mascot + extracted "Hakecord" chat card
            LinearLayout center = new LinearLayout(activity);
            center.setOrientation(LinearLayout.VERTICAL);
            center.setGravity(Gravity.CENTER_HORIZONTAL);

            int cardRes = HakecordTheme.resolveDrawable(activity, "hake_chat_card");
            int mascotRes = HakecordTheme.resolveDrawable(activity, "bluecord_logo_big");
            int origRes = HakecordTheme.resolveDrawable(activity, "hake_orig_logo");

            final ObjectAnimator[] bobRef = new ObjectAnimator[1];
            if (cardRes != 0 && mascotRes != 0) {
                int cardW = Math.round(236 * density);
                int cardH = Math.round(cardW * (177f / 552f)); // exact 552x177 aspect
                int mascW = Math.round(215 * density);
                int mascH = Math.round(mascW * (378f / 512f)); // exact 512x378 aspect
                int overlap = Math.round(19 * density);        // paws grip right onto the card rim!

                FrameLayout lockup = new FrameLayout(activity);
                lockup.setClipChildren(false);
                int lockH = mascH + cardH - overlap;

                // Card behind mascot so the mascot's authentic paws grip cleanly on top
                ImageView cardView = new ImageView(activity);
                cardView.setImageResource(cardRes);
                cardView.setScaleType(ImageView.ScaleType.FIT_CENTER);
                FrameLayout.LayoutParams cLp = new FrameLayout.LayoutParams(
                        cardW, cardH, Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
                lockup.addView(cardView, cLp);

                ImageView mascotView = new ImageView(activity);
                mascotView.setImageResource(mascotRes);
                mascotView.setScaleType(ImageView.ScaleType.FIT_CENTER);
                FrameLayout.LayoutParams mLp = new FrameLayout.LayoutParams(
                        mascW, mascH, Gravity.TOP | Gravity.CENTER_HORIZONTAL);
                lockup.addView(mascotView, mLp);

                LinearLayout.LayoutParams lLp = new LinearLayout.LayoutParams(
                        Math.max(cardW, mascW) + Math.round(12 * density), lockH);
                lLp.bottomMargin = Math.round(24 * density);
                center.addView(lockup, lLp);

                // Playful peek-up entrance animation (no plain text)
                cardView.setTranslationY(14f * density);
                cardView.setAlpha(0f);
                cardView.animate()
                        .translationY(0f).alpha(1f)
                        .setDuration(320L)
                        .setInterpolator(new OvershootInterpolator(1.05f))
                        .start();

                mascotView.setTranslationY(24f * density);
                mascotView.setAlpha(0f);
                mascotView.animate()
                        .translationY(0f).alpha(1f)
                        .setStartDelay(90L)
                        .setDuration(380L)
                        .setInterpolator(new OvershootInterpolator(1.25f))
                        .withEndAction(() -> {
                            ObjectAnimator bob = ObjectAnimator.ofPropertyValuesHolder(
                                    mascotView,
                                    PropertyValuesHolder.ofFloat(View.TRANSLATION_Y, 0f, -5f * density, 0f));
                            bob.setDuration(1300L);
                            bob.setRepeatCount(ValueAnimator.INFINITE);
                            bob.setInterpolator(new AccelerateDecelerateInterpolator());
                            bob.start();
                            bobRef[0] = bob;
                        })
                        .start();
            } else if (origRes != 0) {
                ImageView fallback = new ImageView(activity);
                fallback.setImageResource(origRes);
                fallback.setScaleType(ImageView.ScaleType.FIT_CENTER);
                int sz = Math.round(170 * density);
                LinearLayout.LayoutParams fLp = new LinearLayout.LayoutParams(sz, sz);
                fLp.bottomMargin = Math.round(24 * density);
                center.addView(fallback, fLp);
            }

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
                boolean ready = elapsed >= MIN_SHOW_MS && (authVisible || elapsed >= 2100L);
                if (ready || elapsed >= MAX_SHOW_MS) {
                    overlay.animate()
                            .alpha(0f)
                            .setDuration(260L)
                            .withEndAction(() -> {
                                try {
                                    if (bobRef[0] != null) bobRef[0].cancel();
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
