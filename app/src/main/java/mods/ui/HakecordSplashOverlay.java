package mods.ui;

import android.app.Activity;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;

import mods.utils.LogUtils;

/**
 * Seamless continuation of Android's OS splash screen so cold launch displays ONE single
 * opening loading screen instead of two different splashes back-to-back.
 *
 * Uses the exact same #0f1d38 solid background and centered 184dp hake_orig_logo as
 * splash_dark.xml / values-v31/styles.xml, then cross-fades cleanly out as soon as Discord's
 * React Native content or HakecordAuthOverlay is ready.
 */
public final class HakecordSplashOverlay {

    private static final String TAG = "HakecordSplashOverlay";
    private static final String SPLASH_TAG = "hakecord_startup_splash_overlay";
    private static final int SPLASH_BG_COLOR = 0xff0f1d38;
    private static final long MIN_SHOW_MS = 450L;
    private static final long MAX_SHOW_MS = 1700L;
    private static final long POLL_MS = 120L;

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
            overlay.setBackgroundColor(SPLASH_BG_COLOR);
            if (Build.VERSION.SDK_INT >= 21) {
                overlay.setElevation(24f * density);
            }

            // Exact visual match to OS splash (no second pop-in, no background switch)
            int logoRes = HakecordTheme.resolveDrawable(activity, "hake_orig_logo");
            if (logoRes != 0) {
                ImageView logo = new ImageView(activity);
                logo.setImageResource(logoRes);
                logo.setScaleType(ImageView.ScaleType.FIT_CENTER);
                int sz = Math.round(184 * density);
                overlay.addView(logo, new FrameLayout.LayoutParams(sz, sz, Gravity.CENTER));
            }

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
                boolean rnReady = hasMountedContent(activity.findViewById(android.R.id.content));
                boolean ready = elapsed >= MIN_SHOW_MS && (authVisible || rnReady);
                if (ready || elapsed >= MAX_SHOW_MS) {
                    overlay.animate()
                            .alpha(0f)
                            .setDuration(240L)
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

    private static boolean hasMountedContent(View root) {
        if (!(root instanceof ViewGroup)) {
            return false;
        }
        return countDescendants((ViewGroup) root, 0) >= 18;
    }

    private static int countDescendants(ViewGroup group, int total) {
        int n = group.getChildCount();
        total += n;
        if (total >= 18) {
            return total;
        }
        for (int i = 0; i < n; i++) {
            View child = group.getChildAt(i);
            if (child instanceof ViewGroup) {
                total = countDescendants((ViewGroup) child, total);
                if (total >= 18) {
                    return total;
                }
            }
        }
        return total;
    }
}
