package mods;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Insets;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Rect;
import android.os.Build;
import android.util.DisplayMetrics;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.WindowInsets;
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

        final int size = dp(activity, 44);
        View old = decor.findViewWithTag(FLOATING_BUTTON_TAG);
        if (old != null) {
            int[] clamped = clampToSafeBounds(decor, old.getX(), old.getY(),
                    old.getWidth() > 0 ? old.getWidth() : size);
            old.setX(clamped[0]);
            old.setY(clamped[1]);
            old.setVisibility(View.VISIBLE);
            old.setAlpha(0.96f);
            old.bringToFront();
            return;
        }

        final HakeGearButton button = new HakeGearButton(activity, size);
        button.setTag(FLOATING_BUTTON_TAG);
        button.setContentDescription("Hakecord settings");
        button.setVisibility(View.VISIBLE);
        button.setAlpha(0.96f);
        button.setElevation(dp(activity, 4));

        final FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(size, size, Gravity.TOP | Gravity.START);

        final Runnable applyInitialBounds = () -> {
            SharedPreferences pos = Prefs.getByName(POSITION_PREFS);
            int decorW = decor.getWidth();
            if (decorW <= 0) {
                decorW = activity.getResources().getDisplayMetrics().widthPixels;
            }
            int defaultX = Math.max(0, decorW - size - dp(activity, 12));
            int defaultY = dp(activity, 72);
            int x = pos.getInt("x", defaultX);
            int y = pos.getInt("y", defaultY);
            int[] clamped = clampToSafeBounds(decor, x, y, size);
            button.setX(clamped[0]);
            button.setY(clamped[1]);
            button.setVisibility(View.VISIBLE);
            button.setAlpha(0.96f);
            button.bringToFront();
        };

        onLayout(decor, applyInitialBounds);

        if (Build.VERSION.SDK_INT >= 21) {
            button.setOnApplyWindowInsetsListener((v, insets) -> {
                button.post(() -> {
                    if (button.isAttachedToWindow()) {
                        int btnSize = button.getWidth() > 0 ? button.getWidth() : size;
                        int[] clamped = clampToSafeBounds(decor, button.getX(), button.getY(), btnSize);
                        button.setX(clamped[0]);
                        button.setY(clamped[1]);
                    }
                });
                return v.onApplyWindowInsets(insets);
            });
            button.requestApplyInsets();
        }

        decor.addOnLayoutChangeListener((v, left, top, right, bottom, oldLeft, oldTop, oldRight, oldBottom) -> {
            if (right - left > 0 && bottom - top > 0 && button.isAttachedToWindow()) {
                int[] clamped = clampToSafeBounds(decor, button.getX(), button.getY(),
                        button.getWidth() > 0 ? button.getWidth() : size);
                if (Math.round(button.getX()) != clamped[0] || Math.round(button.getY()) != clamped[1]) {
                    button.setX(clamped[0]);
                    button.setY(clamped[1]);
                }
            }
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
                            int btnSize = v.getWidth() > 0 ? v.getWidth() : size;
                            int[] clamped = clampToSafeBounds(decor, startX + dx, startY + dy, btnSize);
                            v.setX(clamped[0]);
                            v.setY(clamped[1]);
                        }
                        return true;
                    case MotionEvent.ACTION_UP:
                    case MotionEvent.ACTION_CANCEL:
                        if (!moved) {
                            v.performClick();
                        } else {
                            int btnSize = v.getWidth() > 0 ? v.getWidth() : size;
                            int[] clamped = clampToSafeBounds(decor, v.getX(), v.getY(), btnSize);
                            v.setX(clamped[0]);
                            v.setY(clamped[1]);
                            SharedPreferences.Editor editor = Prefs.getByName(POSITION_PREFS).edit();
                            editor.putInt("x", clamped[0]);
                            editor.putInt("y", clamped[1]);
                            editor.apply();
                        }
                        return true;
                    default:
                        return false;
                }
            }
        });

        decor.addView(button, lp);
        button.setVisibility(View.VISIBLE);
        button.setAlpha(0.96f);
        button.bringToFront();
    }

    private static int[] clampToSafeBounds(View decor, float x, float y, int size) {
        Context context = decor.getContext();
        DisplayMetrics dm = context.getResources().getDisplayMetrics();
        int width = decor.getWidth() > 0 ? decor.getWidth() : dm.widthPixels;
        int height = decor.getHeight() > 0 ? decor.getHeight() : dm.heightPixels;

        int insetLeft = 0;
        int insetTop = 0;
        int insetRight = 0;
        int insetBottom = 0;

        if (Build.VERSION.SDK_INT >= 30) {
            WindowInsets wi = decor.getRootWindowInsets();
            if (wi != null) {
                Insets insets = wi.getInsets(
                        WindowInsets.Type.systemBars()
                                | WindowInsets.Type.displayCutout()
                                | WindowInsets.Type.ime()
                );
                insetLeft = insets.left;
                insetTop = insets.top;
                insetRight = insets.right;
                insetBottom = insets.bottom;
            }
        } else if (Build.VERSION.SDK_INT >= 23) {
            WindowInsets wi = decor.getRootWindowInsets();
            if (wi != null) {
                insetLeft = wi.getSystemWindowInsetLeft();
                insetTop = wi.getSystemWindowInsetTop();
                insetRight = wi.getSystemWindowInsetRight();
                insetBottom = wi.getSystemWindowInsetBottom();
            }
            Rect visible = new Rect();
            decor.getWindowVisibleDisplayFrame(visible);
            if (visible.width() > 0 && visible.height() > 0) {
                insetLeft = Math.max(insetLeft, visible.left);
                insetTop = Math.max(insetTop, visible.top);
                insetRight = Math.max(insetRight, Math.max(0, width - visible.right));
                insetBottom = Math.max(insetBottom, Math.max(0, height - visible.bottom));
            }
        } else {
            Rect visible = new Rect();
            decor.getWindowVisibleDisplayFrame(visible);
            if (visible.width() > 0 && visible.height() > 0) {
                insetLeft = Math.max(0, visible.left);
                insetTop = Math.max(0, visible.top);
                insetRight = Math.max(0, width - visible.right);
                insetBottom = Math.max(0, height - visible.bottom);
            }
            if (insetTop == 0) {
                int statusId = context.getResources().getIdentifier("status_bar_height", "dimen", "android");
                if (statusId != 0) {
                    insetTop = context.getResources().getDimensionPixelSize(statusId);
                }
            }
        }

        int margin = dp(context, 8);
        int minX = insetLeft + margin;
        int maxX = Math.max(minX, width - insetRight - margin - size);
        int minY = insetTop + margin;
        int maxY = Math.max(minY, height - insetBottom - margin - size);

        int clampedX = Math.round(Math.min(maxX, Math.max(minX, x)));
        int clampedY = Math.round(Math.min(maxY, Math.max(minY, y)));
        return new int[]{clampedX, clampedY};
    }

    private static void onLayout(final View decor, final Runnable action) {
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
     * Circular dark translucent floating button rendering hake_gear_icon (with Canvas vector gear fallback).
     */
    private static final class HakeGearButton extends View {
        private final Paint bgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint borderPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint bitmapPaint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        private final Paint haloPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint gearPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Bitmap iconBitmap;
        private final float borderWidth;

        HakeGearButton(Context context, int size) {
            super(context);
            float density = context.getResources().getDisplayMetrics().density;
            borderWidth = 1.5f * density;

            bgPaint.setStyle(Paint.Style.FILL);
            bgPaint.setColor(0xd90f1b2e);

            borderPaint.setStyle(Paint.Style.STROKE);
            borderPaint.setColor(0x806bb8ff);
            borderPaint.setStrokeWidth(borderWidth);

            haloPaint.setStyle(Paint.Style.STROKE);
            haloPaint.setColor(0x990b1627);
            haloPaint.setStrokeCap(Paint.Cap.ROUND);
            haloPaint.setStrokeWidth(Math.max(2f, size * 0.11f));

            gearPaint.setStyle(Paint.Style.STROKE);
            gearPaint.setColor(0xff6bb8ff);
            gearPaint.setStrokeCap(Paint.Cap.ROUND);
            gearPaint.setStrokeWidth(Math.max(1.8f, size * 0.07f));

            Bitmap loaded = null;
            try {
                int resId = context.getResources().getIdentifier(
                        "hake_gear_icon", "drawable", context.getPackageName());
                if (resId != 0) {
                    Bitmap raw = BitmapFactory.decodeResource(context.getResources(), resId);
                    if (raw != null) {
                        int iconSize = Math.max(1, Math.round(size * 0.68f));
                        loaded = Bitmap.createScaledBitmap(raw, iconSize, iconSize, true);
                        if (loaded != raw) {
                            raw.recycle();
                        }
                    }
                }
            } catch (Throwable ignored) {
            }
            iconBitmap = loaded;

            if (Build.VERSION.SDK_INT >= 21) {
                setOutlineProvider(new ViewOutlineProvider() {
                    @Override
                    public void getOutline(View view, Outline outline) {
                        outline.setOval(0, 0, view.getWidth(), view.getHeight());
                    }
                });
                setClipToOutline(true);
            }
        }

        @Override
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            float w = getWidth();
            float h = getHeight();
            float cx = w / 2f;
            float cy = h / 2f;
            float radius = Math.min(w, h) / 2f;

            canvas.drawCircle(cx, cy, Math.max(0f, radius - borderWidth * 0.5f), bgPaint);
            canvas.drawCircle(cx, cy, Math.max(0f, radius - borderWidth * 0.5f), borderPaint);

            if (iconBitmap != null && !iconBitmap.isRecycled()) {
                float left = (w - iconBitmap.getWidth()) / 2f;
                float top = (h - iconBitmap.getHeight()) / 2f;
                canvas.drawBitmap(iconBitmap, left, top, bitmapPaint);
            } else {
                drawGear(canvas, cx, cy, radius, haloPaint);
                drawGear(canvas, cx, cy, radius, gearPaint);
            }
        }

        private static void drawGear(Canvas canvas, float cx, float cy, float radius, Paint paint) {
            float ring = radius * 0.30f;
            float toothInner = radius * 0.40f;
            float toothOuter = radius * 0.56f;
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
