package mods;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.os.Build;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.widget.FrameLayout;

import mods.activity.BlueSettingsActivity;
import mods.preference.Prefs;
import mods.preference.QuickAccessPrefs;
import mods.rn.HakeRNHooks;
import mods.utils.LogUtils;
import mods.view.Colors;

/**
 * 359-base entry point. Discord 359 is a React Native shell and no longer contains the old
 * native settings hooks, so Hakecord keeps its own application reference and exposes a small
 * floating button that opens BlueSettingsActivity.
 */
@SuppressWarnings("unused")
public final class HakecordInit {

    private static final String TAG = HakecordInit.class.getSimpleName();
    private static final String FLOATING_BUTTON_TAG = "hakecord_floating_settings_button";
    private static final String POSITION_PREFS = "HakecordFloatingButton";

    private static volatile Application app;
    private static volatile boolean initialized;

    private HakecordInit() {
    }

    public static Application getApp() {
        return app;
    }

    public static void init(Context context) {
        if (context == null) {
            return;
        }
        try {
            Context applicationContext = context.getApplicationContext();
            if (applicationContext instanceof Application) {
                app = (Application) applicationContext;
            } else if (context instanceof Application) {
                app = (Application) context;
            }
        } catch (Throwable e) {
            LogUtils.log(TAG, "failed to capture application context", e);
        }

        if (app == null) {
            return;
        }

        try {
            Prefs.migrateLegacyPrefs();
        } catch (Throwable e) {
            LogUtils.log(TAG, "migrateLegacyPrefs failed", e);
        }

        try {
            Colors.init();
        } catch (Throwable e) {
            LogUtils.log(TAG, "Colors init failed", e);
        }

        try {
            HakeRNHooks.refreshConfig();
        } catch (Throwable e) {
            LogUtils.log(TAG, "HakeRNHooks config failed", e);
        }

        try {
            QuickAccessPrefs.reload();
        } catch (Throwable e) {
            LogUtils.log(TAG, "reload quick prefs failed", e);
        }

        initialized = true;
    }

    public static void attach(Activity activity) {
        if (activity == null) {
            return;
        }
        init(activity);

        try {
            ThemingTools.init(activity);
        } catch (Throwable e) {
            LogUtils.log(TAG, "ThemingTools init failed", e);
        }

        try {
            HakeRNHooks.applyActivityBackground(activity);
        } catch (Throwable e) {
            LogUtils.log(TAG, "applyActivityBackground failed", e);
        }

        if (Build.VERSION.SDK_INT >= 21) {
            try {
                addFloatingButton(activity);
            } catch (Throwable e) {
                LogUtils.log(TAG, "failed to add Hakecord settings button", e);
            }
        }
    }

    private static void addFloatingButton(final Activity activity) {
        final ViewGroup decor = (ViewGroup) activity.getWindow().getDecorView();
        if (decor == null) {
            return;
        }

        View old = decor.findViewWithTag(FLOATING_BUTTON_TAG);
        if (old != null) {
            return;
        }

        final int size = dp(activity, 40);
        final HakeGearButton button = new HakeGearButton(activity, size);
        button.setTag(FLOATING_BUTTON_TAG);
        button.setContentDescription("Hakecord settings");
        button.setAlpha(0.94f);
        button.setElevation(dp(activity, 3));

        final FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(size, size, Gravity.TOP | Gravity.START);

        onLayout(activity, decor, () -> {
            int maxX = Math.max(0, decor.getWidth() - size);
            int maxY = Math.max(0, decor.getHeight() - size);
            SharedPreferences pos = Prefs.getByName(POSITION_PREFS);
            int x = pos.getInt("x", Math.max(0, maxX - dp(activity, 10)));
            int y = pos.getInt("y", dp(activity, 72));
            x = Math.min(maxX, Math.max(0, x));
            y = Math.min(maxY, Math.max(0, y));
            button.setX(x);
            button.setY(y);
        });

        final int touchSlop = ViewConfiguration.get(activity).getScaledTouchSlop();
        button.setOnClickListener(v -> {
            try {
                Intent intent = new Intent(activity, BlueSettingsActivity.class);
                intent.addFlags(Intent.FLAG_ACTIVITY_REORDER_TO_FRONT);
                activity.startActivity(intent);
            } catch (Throwable e) {
                LogUtils.log(TAG, "failed to open Hakecord settings", e);
            }
        });
        button.setOnTouchListener(new View.OnTouchListener() {
            private float downRawX;
            private float downRawY;
            private float startX;
            private float startY;
            private boolean moved;

            @Override
            public boolean onTouch(View v, MotionEvent event) {
                switch (event.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN:
                        downRawX = event.getRawX();
                        downRawY = event.getRawY();
                        startX = v.getX();
                        startY = v.getY();
                        moved = false;
                        return true;
                    case MotionEvent.ACTION_MOVE:
                        float dx = event.getRawX() - downRawX;
                        float dy = event.getRawY() - downRawY;
                        if (!moved && Math.hypot(dx, dy) > touchSlop) {
                            moved = true;
                        }
                        if (moved) {
                            int maxX = Math.max(0, decor.getWidth() - v.getWidth());
                            int maxY = Math.max(0, decor.getHeight() - v.getHeight());
                            v.setX(Math.min(maxX, Math.max(0, startX + dx)));
                            v.setY(Math.min(maxY, Math.max(0, startY + dy)));
                        }
                        return true;
                    case MotionEvent.ACTION_UP:
                    case MotionEvent.ACTION_CANCEL:
                        if (!moved) {
                            v.performClick();
                        } else {
                            SharedPreferences.Editor editor = Prefs.getByName(POSITION_PREFS).edit();
                            editor.putInt("x", Math.round(v.getX()));
                            editor.putInt("y", Math.round(v.getY()));
                            editor.apply();
                        }
                        return true;
                    default:
                        return false;
                }
            }
        });

        decor.addView(button, lp);
    }

    private static void onLayout(final Activity activity, final View decor, final Runnable action) {
        if (decor.getWidth() > 0 && decor.getHeight() > 0) {
            action.run();
            return;
        }
        decor.addOnLayoutChangeListener(new View.OnLayoutChangeListener() {
            @Override
            public void onLayoutChange(View v, int left, int top, int right, int bottom,
                                       int oldLeft, int oldTop, int oldRight, int oldBottom) {
                if (right - left > 0 && bottom - top > 0) {
                    v.removeOnLayoutChangeListener(this);
                    action.run();
                }
            }
        });
    }

    private static int dp(Context context, int value) {
        return Math.round(value * context.getResources().getDisplayMetrics().density);
    }

    /**
     * Discord-style circular icon button with a gear glyph. It is deliberately small and
     * surface-colored so it reads like an integrated header action rather than a labeled
     * floating bubble.
     */
    private static final class HakeGearButton extends View {
        private final Paint haloPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint gearPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final float scale;

        HakeGearButton(Context context, int size) {
            super(context);
            scale = size;
            haloPaint.setStyle(Paint.Style.STROKE);
            haloPaint.setColor(0x991e1f22);
            haloPaint.setStrokeCap(Paint.Cap.ROUND);
            haloPaint.setStrokeWidth(Math.max(2f, size * 0.115f));
            gearPaint.setStyle(Paint.Style.STROKE);
            gearPaint.setColor(0xffdbdee1);
            gearPaint.setStrokeCap(Paint.Cap.ROUND);
            gearPaint.setStrokeWidth(Math.max(1.5f, size * 0.07f));
        }

        @Override
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            float w = getWidth();
            float h = getHeight();
            float cx = w / 2f;
            float cy = h / 2f;
            float radius = Math.min(w, h) / 2f;
            drawGear(canvas, cx, cy, radius, haloPaint);
            drawGear(canvas, cx, cy, radius, gearPaint);
        }

        private static void drawGear(Canvas canvas, float cx, float cy, float radius, Paint paint) {
            float ring = radius * 0.34f;
            float toothInner = radius * 0.45f;
            float toothOuter = radius * 0.63f;
            canvas.drawCircle(cx, cy, ring, paint);
            for (int i = 0; i < 8; i++) {
                canvas.save();
                canvas.rotate(i * 45f, cx, cy);
                canvas.drawLine(cx, cy - toothInner, cx, cy - toothOuter, paint);
                canvas.restore();
            }
        }
    }
}
