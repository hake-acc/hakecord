package mods.ui;

import android.app.Activity;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Build;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowInsets;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

import mods.preference.Prefs;

/**
 * Design system tokens and programmatic view builders matching the Hakecord designer reference.
 *
 * Palette defaults:
 * - Canvas: #0D152B (deep midnight navy)
 * - Card: #1D2742 with 1dp #2C3A5E border, 16dp corners
 * - Accent: #4B83F2 (royal blue / Discord blurple family, customizable via Appearance swatches)
 * - Highlight: #6EB6FF (sky blue / cloud mascot tint)
 */
public final class HakecordTheme {

    // Shared preference keys for the redesigned Hakecord UI & Discord-wide theming
    public static final String KEY_THEME_PRESET = "hake.theme.preset";
    public static final String KEY_ACCENT_COLOR = "hake.accent.color";
    public static final String KEY_FLOATING_GEAR = "hake.floating.gear";
    public static final String KEY_ROUNDED_CORNERS = "hake.rounded.corners";
    public static final String KEY_BG_OPACITY = "hake.bg.opacity";
    public static final String KEY_CUSTOM_CSS = "hake.custom.css";
    public static final String KEY_CUSTOM_CSS_BG = "hake.custom.css.bg";
    public static final String KEY_CUSTOM_CSS_SURFACE = "hake.custom.css.surface";
    public static final String KEY_CUSTOM_CSS_ACCENT = "hake.custom.css.accent";
    public static final String KEY_CUSTOM_CSS_RADIUS = "hake.custom.css.radius";

    public static final String PRESET_HACKY_BLUE = "hacky_blue";
    public static final String PRESET_MIDNIGHT = "midnight_vibes";
    public static final String PRESET_PASTEL = "pastel_dream";
    public static final String PRESET_DARK_MATTER = "dark_matter";
    public static final String PRESET_STOCK = "stock";

    public static final int DEFAULT_ACCENT = 0xff4b83f2;
    public static final int SKY_HIGHLIGHT = 0xff6eb6ff;
    public static final int GOLD_CROWN = 0xfff5c84c;
    public static final int TEXT_PRIMARY = 0xffffffff;
    public static final int TEXT_SECONDARY = 0xff9aa8c7;
    public static final int TEXT_MUTED = 0xff6e7fa3;
    public static final int DANGER_RED = 0xffe04848;
    public static final int TOGGLE_OFF_TRACK = 0xff3b4764;

    public static final String DEFAULT_CUSTOM_CSS =
            ":root {\n"
                    + "  --accent: #5865f2;\n"
                    + "  --background: #0d152b;\n"
                    + "  --surface: #1d2742;\n"
                    + "}\n\n"
                    + ".container {\n"
                    + "  border-radius: 16px;\n"
                    + "}";

    public static final int[] ACCENT_SWATCHES = new int[]{
            0xff4b83f2, // Hakecord Blue
            0xff5865f2, // Discord Blurple
            0xff9b6bff, // Midnight Purple
            0xffec6fb5, // Pastel Pink
            0xfff28466, // Coral
            0xfff2c94c, // Gold
            0xff42d6a4, // Mint
            0xff2ad4c8  // Teal
    };

    private HakecordTheme() {
    }

    public static String getThemePreset() {
        return Prefs.getString(KEY_THEME_PRESET, PRESET_HACKY_BLUE);
    }

    public static int getCanvasColor() {
        int cssBg = Prefs.getInt(KEY_CUSTOM_CSS_BG, 0);
        if (cssBg != 0) {
            return cssBg | 0xff000000;
        }
        String preset = getThemePreset();
        if (PRESET_MIDNIGHT.equals(preset)) return 0xff0e0a1e;
        if (PRESET_PASTEL.equals(preset)) return 0xff16182b;
        if (PRESET_DARK_MATTER.equals(preset)) return 0xff070a0f;
        if (PRESET_STOCK.equals(preset)) return 0xff1e1f22;
        return 0xff0d152b;
    }

    public static int getCardColor() {
        int cssSurface = Prefs.getInt(KEY_CUSTOM_CSS_SURFACE, 0);
        if (cssSurface != 0) {
            return cssSurface | 0xff000000;
        }
        String preset = getThemePreset();
        if (PRESET_MIDNIGHT.equals(preset)) return 0xff1d1536;
        if (PRESET_PASTEL.equals(preset)) return 0xff232640;
        if (PRESET_DARK_MATTER.equals(preset)) return 0xff121922;
        if (PRESET_STOCK.equals(preset)) return 0xff2b2d31;
        return 0xff1d2742;
    }

    public static int getCardBorderColor() {
        String preset = getThemePreset();
        if (PRESET_MIDNIGHT.equals(preset)) return 0xff3b2d66;
        if (PRESET_PASTEL.equals(preset)) return 0xff404670;
        if (PRESET_DARK_MATTER.equals(preset)) return 0xff223644;
        if (PRESET_STOCK.equals(preset)) return 0xff3c3f45;
        return 0xff2c3a5e;
    }

    public static int getAccentColor() {
        int cssAccent = Prefs.getInt(KEY_CUSTOM_CSS_ACCENT, 0);
        if (cssAccent != 0) {
            return cssAccent | 0xff000000;
        }
        int saved = Prefs.getInt(KEY_ACCENT_COLOR, 0);
        if (saved != 0) {
            return saved | 0xff000000;
        }
        String preset = getThemePreset();
        if (PRESET_MIDNIGHT.equals(preset)) return 0xff9b6bff;
        if (PRESET_PASTEL.equals(preset)) return 0xffec6fb5;
        if (PRESET_DARK_MATTER.equals(preset)) return 0xff2ad4c8;
        if (PRESET_STOCK.equals(preset)) return 0xff5865f2;
        return DEFAULT_ACCENT;
    }

    public static int getCardRadiusDp() {
        int cssRadius = Prefs.getInt(KEY_CUSTOM_CSS_RADIUS, -1);
        if (cssRadius >= 0 && cssRadius <= 32) {
            return cssRadius;
        }
        return Prefs.getBoolean(KEY_ROUNDED_CORNERS, true) ? 16 : 6;
    }

    public static boolean isFloatingGearEnabled() {
        return Prefs.getBoolean(KEY_FLOATING_GEAR, false);
    }

    public static int dp(Context ctx, float value) {
        return Math.round(value * ctx.getResources().getDisplayMetrics().density);
    }

    public static float dpf(Context ctx, float value) {
        return value * ctx.getResources().getDisplayMetrics().density;
    }

    public static int withAlpha(int color, int alpha) {
        return (Math.max(0, Math.min(255, alpha)) << 24) | (color & 0x00ffffff);
    }

    public static int darken(int color, float factor) {
        int r = Math.max(0, Math.min(255, Math.round(Color.red(color) * factor)));
        int g = Math.max(0, Math.min(255, Math.round(Color.green(color) * factor)));
        int b = Math.max(0, Math.min(255, Math.round(Color.blue(color) * factor)));
        return Color.argb(Color.alpha(color), r, g, b);
    }

    public static int resolveDrawable(Context ctx, String name) {
        if (ctx == null || name == null) return 0;
        return ctx.getResources().getIdentifier(name, "drawable", ctx.getPackageName());
    }

    public static void setupEdgeToEdge(Activity activity) {
        Window window = activity.getWindow();
        if (window != null && Build.VERSION.SDK_INT >= 21) {
            window.getDecorView().setSystemUiVisibility(
                    View.SYSTEM_UI_FLAG_LAYOUT_STABLE
                            | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                            | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
            );
            window.setStatusBarColor(Color.TRANSPARENT);
            window.setNavigationBarColor(Color.TRANSPARENT);
        }
    }

    public static void applySystemBarPadding(View target, int extraBottomPx) {
        if (Build.VERSION.SDK_INT < 21) return;
        target.setOnApplyWindowInsetsListener((v, insets) -> {
            int l = 0, t = 0, r = 0, b = 0;
            if (Build.VERSION.SDK_INT >= 30) {
                android.graphics.Insets sys = insets.getInsets(
                        WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
                l = sys.left;
                t = sys.top;
                r = sys.right;
                b = sys.bottom;
            } else {
                l = insets.getSystemWindowInsetLeft();
                t = insets.getSystemWindowInsetTop();
                r = insets.getSystemWindowInsetRight();
                b = insets.getSystemWindowInsetBottom();
            }
            v.setPadding(l, t, r, b + extraBottomPx);
            return insets;
        });
        target.requestApplyInsets();
    }

    public static GradientDrawable cardDrawable(Context ctx, int fill, int stroke, float radiusDp) {
        GradientDrawable d = new GradientDrawable();
        d.setColor(fill);
        d.setCornerRadius(dpf(ctx, radiusDp));
        if (stroke != 0) {
            d.setStroke(Math.max(1, dp(ctx, 1f)), stroke);
        }
        return d;
    }

    public static GradientDrawable gradientCardDrawable(Context ctx, int start, int end, int stroke, float radiusDp) {
        GradientDrawable d = new GradientDrawable(
                GradientDrawable.Orientation.LEFT_RIGHT, new int[]{start, end});
        d.setCornerRadius(dpf(ctx, radiusDp));
        if (stroke != 0) {
            d.setStroke(Math.max(1, dp(ctx, 1f)), stroke);
        }
        return d;
    }

    public static View makeClickableCard(Context ctx, int fill, int stroke, float radiusDp) {
        GradientDrawable base = cardDrawable(ctx, fill, stroke, radiusDp);
        if (Build.VERSION.SDK_INT >= 21) {
            GradientDrawable mask = cardDrawable(ctx, 0xffffffff, 0, radiusDp);
            return wrap(ctx, new RippleDrawable(
                    ColorStateList.valueOf(withAlpha(getAccentColor(), 0x44)), base, mask));
        }
        StateListDrawable states = new StateListDrawable();
        states.addState(new int[]{android.R.attr.state_pressed},
                cardDrawable(ctx, withAlpha(getAccentColor(), 0x33), getAccentColor(), radiusDp));
        states.addState(new int[]{}, base);
        return wrap(ctx, states);
    }

    private static View wrap(Context ctx, android.graphics.drawable.Drawable bg) {
        LinearLayout ll = new LinearLayout(ctx);
        ll.setBackground(bg);
        return ll;
    }

    public static android.graphics.drawable.Drawable rippleCard(
            Context ctx, int fill, int stroke, float radiusDp) {
        GradientDrawable base = cardDrawable(ctx, fill, stroke, radiusDp);
        if (Build.VERSION.SDK_INT >= 21) {
            return new RippleDrawable(
                    ColorStateList.valueOf(withAlpha(getAccentColor(), 0x40)),
                    base,
                    cardDrawable(ctx, 0xffffffff, 0, radiusDp));
        }
        return base;
    }

    public static android.graphics.drawable.Drawable rippleGradientCard(
            Context ctx, int start, int end, int stroke, float radiusDp) {
        GradientDrawable base = gradientCardDrawable(ctx, start, end, stroke, radiusDp);
        if (Build.VERSION.SDK_INT >= 21) {
            return new RippleDrawable(
                    ColorStateList.valueOf(0x44ffffff),
                    base,
                    cardDrawable(ctx, 0xffffffff, 0, radiusDp));
        }
        return base;
    }

    public static TextView makeText(Context ctx, String text, float sp, int color, boolean medium) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
        tv.setTextColor(color);
        tv.setTypeface(Typeface.create(medium ? "sans-serif-medium" : "sans-serif", Typeface.NORMAL));
        return tv;
    }

    public static TextView makePill(Context ctx, String label, int bgColor, int strokeColor, int textColor, float sp) {
        TextView tv = makeText(ctx, label, sp, textColor, true);
        tv.setGravity(Gravity.CENTER);
        tv.setSingleLine(true);
        tv.setEllipsize(TextUtils.TruncateAt.END);
        tv.setPadding(dp(ctx, 14), dp(ctx, 7), dp(ctx, 14), dp(ctx, 7));
        GradientDrawable bg = cardDrawable(ctx, bgColor, strokeColor, 999f);
        if (Build.VERSION.SDK_INT >= 21) {
            tv.setBackground(new RippleDrawable(
                    ColorStateList.valueOf(0x33ffffff), bg, cardDrawable(ctx, 0xffffffff, 0, 999f)));
        } else {
            tv.setBackground(bg);
        }
        return tv;
    }

    /**
     * Tactile Duolingo-style 3D beveled button drawable: rich vertical gradient face,
     * subtle glossy top highlight, crisp darker bottom 3D lip that compresses on press.
     */
    public static android.graphics.drawable.Drawable button3D(
            Context ctx, int topColor, int bottomColor, int lipColor, float radiusDp, float lipDp) {
        int lipPx = Math.max(2, dp(ctx, lipDp));
        float r = dpf(ctx, radiusDp);

        // Default unpressed: lip layer + face shifted up by lipPx
        GradientDrawable lip = new GradientDrawable();
        lip.setColor(lipColor);
        lip.setCornerRadius(r);

        GradientDrawable face = new GradientDrawable(
                GradientDrawable.Orientation.TOP_BOTTOM, new int[]{topColor, bottomColor});
        face.setCornerRadius(r);
        face.setStroke(Math.max(1, dp(ctx, 1f)), withAlpha(0xffffffff, 0x26));

        android.graphics.drawable.LayerDrawable normal =
                new android.graphics.drawable.LayerDrawable(new android.graphics.drawable.Drawable[]{lip, face});
        normal.setLayerInset(1, 0, 0, 0, lipPx);

        // Pressed: face shifts down over the lip for tactile 3D push-down
        GradientDrawable pressedFace = new GradientDrawable(
                GradientDrawable.Orientation.TOP_BOTTOM,
                new int[]{darken(topColor, 0.94f), darken(bottomColor, 0.92f)});
        pressedFace.setCornerRadius(r);
        pressedFace.setStroke(Math.max(1, dp(ctx, 1f)), withAlpha(0xffffffff, 0x1a));

        android.graphics.drawable.LayerDrawable pressed =
                new android.graphics.drawable.LayerDrawable(new android.graphics.drawable.Drawable[]{pressedFace});
        pressed.setLayerInset(0, 0, lipPx, 0, 0);

        StateListDrawable states = new StateListDrawable();
        states.addState(new int[]{android.R.attr.state_pressed}, pressed);
        states.addState(new int[]{}, normal);
        return states;
    }

    /**
     * Styles a TextView as a chunky playful 3D button with crisp bottom bevel and zero flat shadow.
     */
    public static TextView makeButton3D(
            Context ctx, String label, int faceColor, float radiusDp, float lipDp, float textSp) {
        int top = lighten(faceColor, 1.12f);
        int lip = darken(faceColor, 0.68f);
        TextView tv = makeText(ctx, label, textSp, Color.WHITE, true);
        tv.setGravity(Gravity.CENTER);
        tv.setSingleLine(true);
        tv.setEllipsize(TextUtils.TruncateAt.END);
        tv.setPadding(dp(ctx, 16), dp(ctx, 9), dp(ctx, 16), dp(ctx, 9 + lipDp));
        tv.setBackground(button3D(ctx, top, faceColor, lip, radiusDp, lipDp));
        if (Build.VERSION.SDK_INT >= 21) {
            tv.setStateListAnimator(null);
        }
        tv.setClickable(true);
        tv.setFocusable(true);
        return tv;
    }

    public static int lighten(int color, float factor) {
        int r = Math.max(0, Math.min(255, Math.round(Color.red(color) * factor)));
        int g = Math.max(0, Math.min(255, Math.round(Color.green(color) * factor)));
        int b = Math.max(0, Math.min(255, Math.round(Color.blue(color) * factor)));
        return Color.argb(Color.alpha(color), r, g, b);
    }

    /**
     * Renders one of the beloved legacy Hakecord PNG icons (hake_tab_info, hake_tab_chat,
     * hake_tab_theme, hake_tab_proxy, hake_about_icon) inside a clean rounded slot.
     */
    public static View legacyIconBadge(Context ctx, String drawableName, int fallbackGlyph,
                                       int fallbackTint, int sizeDp) {
        int resId = resolveDrawable(ctx, drawableName);
        if (resId != 0) {
            android.widget.ImageView iv = new android.widget.ImageView(ctx);
            iv.setImageResource(resId);
            if ("hake_about_icon".equals(drawableName)) {
                iv.setScaleType(android.widget.ImageView.ScaleType.CENTER_CROP);
                iv.setBackground(cardDrawable(ctx, getAccentColor(), 0, sizeDp * 0.28f));
                if (Build.VERSION.SDK_INT >= 21) {
                    iv.setClipToOutline(true);
                }
            } else {
                iv.setScaleType(android.widget.ImageView.ScaleType.FIT_CENTER);
            }
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(dp(ctx, sizeDp), dp(ctx, sizeDp));
            iv.setLayoutParams(lp);
            return iv;
        }
        return iconBadge(ctx, fallbackGlyph, withAlpha(fallbackTint, 0x2e), fallbackTint, sizeDp);
    }

    /**
     * Vanilla Discord / Vencord / BetterDiscord style uppercase category section header
     * with a tiny playful sky-blue sparkle/dot accent.
     */
    public static View makeCategoryHeader(Context ctx, String label) {
        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(ctx, 6), dp(ctx, 14), dp(ctx, 6), dp(ctx, 6));

        View dot = new View(ctx);
        dot.setBackground(cardDrawable(ctx, SKY_HIGHLIGHT, 0, 999f));
        LinearLayout.LayoutParams dLp = new LinearLayout.LayoutParams(dp(ctx, 5), dp(ctx, 5));
        dLp.setMarginEnd(dp(ctx, 7));
        row.addView(dot, dLp);

        TextView tv = makeText(ctx, label.toUpperCase(java.util.Locale.US), 11.5f, 0xff8abfff, true);
        tv.setLetterSpacing(0.08f);
        row.addView(tv);
        return row;
    }

    /**
     * Vanilla Discord-style grouped rounded container joining rows with crisp inset hairlines.
     */
    public static LinearLayout makeCategoryGroup(Context ctx) {
        LinearLayout group = new LinearLayout(ctx);
        group.setOrientation(LinearLayout.VERTICAL);
        group.setBackground(cardDrawable(ctx, getCardColor(), getCardBorderColor(), getCardRadiusDp()));
        if (Build.VERSION.SDK_INT >= 21) {
            group.setClipToOutline(true);
        }
        LinearLayout.LayoutParams lp = matchWrap();
        lp.bottomMargin = dp(ctx, 4);
        group.setLayoutParams(lp);
        return group;
    }

    /**
     * Adds an inset hairline divider between adjacent rows inside a category group.
     */
    public static void addGroupDivider(Context ctx, LinearLayout group, int indentStartDp) {
        View line = new View(ctx);
        line.setBackgroundColor(withAlpha(getCardBorderColor(), 0xaa));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, dp(ctx, 0.8f)));
        lp.setMarginStart(dp(ctx, indentStartDp));
        lp.setMarginEnd(dp(ctx, 12));
        group.addView(line, lp);
    }

    public static LinearLayout.LayoutParams matchWrap() {
        return new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
    }

    public static LinearLayout.LayoutParams wrapWrap() {
        return new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
    }

    /**
     * Custom Hakecord mascot toggle switch using the approved transparent PNG pair
     * (hake_toggle_on: sunny sky clouds + winking crowned mascot; hake_toggle_off: starry
     * night clouds + sleepy mascot) with smooth cross-fade and playful bounce scale.
     * Falls back cleanly to a 3D vector blue switch if drawables cannot be loaded.
     */
    public static final class HakeToggle extends View {
        private static volatile android.graphics.Bitmap cachedOn;
        private static volatile android.graphics.Bitmap cachedOff;
        private static volatile boolean bitmapsAttempted;

        private boolean checked;
        private OnToggleListener listener;
        private final Paint bmpPaint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint strokePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF dstRect = new RectF();
        private final RectF trackRect = new RectF();
        private final RectF innerRect = new RectF();
        private final RectF knobRect = new RectF();
        private final RectF shadowRect = new RectF();
        private final RectF glossRect = new RectF();
        private float thumbPos; // 0..1
        private android.animation.ValueAnimator animator;

        public interface OnToggleListener {
            void onChanged(boolean checked);
        }

        private static void ensureBitmaps(Context ctx) {
            if (bitmapsAttempted) return;
            synchronized (HakeToggle.class) {
                if (bitmapsAttempted) return;
                bitmapsAttempted = true;
                try {
                    int onRes = resolveDrawable(ctx, "hake_toggle_on");
                    int offRes = resolveDrawable(ctx, "hake_toggle_off");
                    if (onRes != 0) {
                        cachedOn = android.graphics.BitmapFactory.decodeResource(ctx.getResources(), onRes);
                    }
                    if (offRes != 0) {
                        cachedOff = android.graphics.BitmapFactory.decodeResource(ctx.getResources(), offRes);
                    }
                } catch (Throwable ignored) {
                }
            }
        }

        public HakeToggle(Context ctx, boolean initial) {
            super(ctx);
            ensureBitmaps(ctx);
            this.checked = initial;
            this.thumbPos = initial ? 1f : 0f;
            strokePaint.setStyle(Paint.Style.STROKE);
            setClickable(true);
            setFocusable(true);
            setOnClickListener(v -> {
                setChecked(!checked, true);
                animate().cancel();
                setScaleX(0.90f);
                setScaleY(0.90f);
                animate().scaleX(1f).scaleY(1f).setDuration(190L)
                        .setInterpolator(new android.view.animation.OvershootInterpolator(2.0f))
                        .start();
                if (listener != null) {
                    listener.onChanged(checked);
                }
            });
        }

        public void setOnToggleListener(OnToggleListener listener) {
            this.listener = listener;
        }

        public boolean isChecked() {
            return checked;
        }

        public void setChecked(boolean value, boolean animate) {
            this.checked = value;
            float target = value ? 1f : 0f;
            if (animator != null) {
                animator.cancel();
                animator = null;
            }
            if (!animate) {
                thumbPos = target;
                invalidate();
                return;
            }
            animator = android.animation.ValueAnimator.ofFloat(thumbPos, target);
            animator.setDuration(180);
            animator.setInterpolator(new android.view.animation.DecelerateInterpolator(1.6f));
            animator.addUpdateListener(a -> {
                thumbPos = (Float) a.getAnimatedValue();
                invalidate();
            });
            animator.start();
        }

        @Override
        protected void onDetachedFromWindow() {
            if (animator != null) {
                animator.cancel();
                animator = null;
            }
            super.onDetachedFromWindow();
        }

        @Override
        protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
            if (cachedOn != null && cachedOff != null) {
                // Exact 272:160 aspect ratio of custom mascot toggle PNGs
                setMeasuredDimension(dp(getContext(), 64), dp(getContext(), 38));
            } else {
                setMeasuredDimension(dp(getContext(), 58), dp(getContext(), 30));
            }
        }

        @Override
        protected void onDraw(Canvas canvas) {
            if (cachedOn != null && cachedOff != null && !cachedOn.isRecycled() && !cachedOff.isRecycled()) {
                dstRect.set(0f, 0f, getWidth(), getHeight());
                int offAlpha = Math.round(255f * (1f - thumbPos));
                int onAlpha = Math.round(255f * thumbPos);
                if (offAlpha > 0) {
                    bmpPaint.setAlpha(offAlpha);
                    canvas.drawBitmap(cachedOff, null, dstRect, bmpPaint);
                }
                if (onAlpha > 0) {
                    bmpPaint.setAlpha(onAlpha);
                    canvas.drawBitmap(cachedOn, null, dstRect, bmpPaint);
                }
                return;
            }
            drawVectorFallback(canvas);
        }

        private void drawVectorFallback(Canvas canvas) {
            float d = getResources().getDisplayMetrics().density;
            float w = getWidth();
            float h = getHeight();
            float pad = 1.5f * d;
            trackRect.set(pad, pad, w - pad, h - pad);
            float trackR = trackRect.height() / 2f;

            int accent = getAccentColor();
            int onDark = darken(accent, 0.70f);
            int onMid = accent;
            int onBright = lighten(accent, 1.32f);

            // 1. Subtle outer glow when ON
            if (thumbPos > 0.02f) {
                paint.setShader(null);
                paint.setStyle(Paint.Style.FILL);
                paint.setColor(withAlpha(onBright, Math.round(52f * thumbPos)));
                shadowRect.set(0f, 0f, w, h);
                canvas.drawRoundRect(shadowRect, h / 2f, h / 2f, paint);
            }

            // 2. Recessed track cavity vertical gradient (dark slate -> glowing blue)
            int topC = blend(0xff111723, onDark, thumbPos);
            int midC = blend(0xff1c2434, onMid, thumbPos);
            int botC = blend(0xff273248, onBright, thumbPos);
            paint.setStyle(Paint.Style.FILL);
            paint.setShader(new android.graphics.LinearGradient(
                    0f, trackRect.top, 0f, trackRect.bottom,
                    new int[]{topC, midC, botC},
                    new float[]{0f, 0.52f, 1f},
                    android.graphics.Shader.TileMode.CLAMP));
            canvas.drawRoundRect(trackRect, trackR, trackR, paint);

            // 3. Soft inner glow dot peeking from the left cavity when ON
            if (thumbPos > 0.08f) {
                float glowX = trackRect.left + trackR * 1.15f;
                float glowY = trackRect.centerY();
                float glowR = trackRect.height() * 0.65f;
                paint.setShader(new android.graphics.RadialGradient(
                        glowX, glowY, glowR,
                        withAlpha(0xff80d4ff, Math.round(130f * thumbPos)),
                        withAlpha(onMid, 0),
                        android.graphics.Shader.TileMode.CLAMP));
                canvas.drawRoundRect(trackRect, trackR, trackR, paint);
            }

            // 4. Inner cavity top shadow rim (creates sunken 3D channel depth)
            innerRect.set(trackRect.left + 0.8f * d, trackRect.top + 0.8f * d,
                    trackRect.right - 0.8f * d, trackRect.bottom - 0.8f * d);
            strokePaint.setStrokeWidth(1.6f * d);
            strokePaint.setShader(new android.graphics.LinearGradient(
                    0f, innerRect.top, 0f, innerRect.bottom,
                    new int[]{0x88000000, 0x22000000, blend(0x3a64789c, 0x77b0e2ff, thumbPos)},
                    new float[]{0f, 0.45f, 1f},
                    android.graphics.Shader.TileMode.CLAMP));
            canvas.drawRoundRect(innerRect, innerRect.height() / 2f, innerRect.height() / 2f, strokePaint);

            // 5. Outer molded rim bezel
            strokePaint.setStrokeWidth(1.0f * d);
            strokePaint.setShader(new android.graphics.LinearGradient(
                    0f, trackRect.top, 0f, trackRect.bottom,
                    new int[]{blend(0x9906090f, withAlpha(onDark, 0xee), thumbPos),
                            blend(0x664e5f80, 0xcc9fd8ff, thumbPos)},
                    null,
                    android.graphics.Shader.TileMode.CLAMP));
            canvas.drawRoundRect(trackRect, trackR, trackR, strokePaint);
            strokePaint.setShader(null);

            // 6. Raised tactile 3D capsule knob geometry
            float knobPad = 2.6f * d;
            float knobH = trackRect.height() - 2f * knobPad;
            float knobW = knobH * 1.24f;
            float travel = trackRect.width() - 2f * knobPad - knobW;
            float knobL = trackRect.left + knobPad + thumbPos * travel;
            float knobT = trackRect.top + knobPad;
            knobRect.set(knobL, knobT, knobL + knobW, knobT + knobH);
            float knobR = knobH / 2f;

            // Cast downward drop shadow under raised knob
            paint.setShader(null);
            paint.setColor(0x6e000000);
            shadowRect.set(knobRect.left - 0.5f * d, knobRect.top + 2.2f * d,
                    knobRect.right + 0.5f * d, knobRect.bottom + 2.6f * d);
            canvas.drawRoundRect(shadowRect, knobR, knobR, paint);

            // Contact shadow rim
            paint.setColor(0x44000000);
            shadowRect.set(knobRect.left, knobRect.top + 1.0f * d,
                    knobRect.right, knobRect.bottom + 1.2f * d);
            canvas.drawRoundRect(shadowRect, knobR, knobR, paint);

            // 3D domed knob body (matte dark slate OFF -> glossy porcelain/ice-blue ON)
            int kTop = blend(0xff424e68, 0xffffffff, thumbPos);
            int kMid = blend(0xff2d364a, 0xffedf5ff, thumbPos);
            int kBot = blend(0xff1e2433, 0xffbedbff, thumbPos);
            paint.setShader(new android.graphics.LinearGradient(
                    0f, knobRect.top, 0f, knobRect.bottom,
                    new int[]{kTop, kMid, kBot},
                    new float[]{0f, 0.55f, 1f},
                    android.graphics.Shader.TileMode.CLAMP));
            canvas.drawRoundRect(knobRect, knobR, knobR, paint);

            // Top specular crescent sheen on knob dome
            float gxInset = 2.6f * d;
            glossRect.set(knobRect.left + gxInset, knobRect.top + 1.3f * d,
                    knobRect.right - gxInset, knobRect.top + knobH * 0.44f);
            paint.setShader(new android.graphics.LinearGradient(
                    0f, glossRect.top, 0f, glossRect.bottom,
                    new int[]{withAlpha(0xffffffff, Math.round(78f + 120f * thumbPos)), 0x00ffffff},
                    null,
                    android.graphics.Shader.TileMode.CLAMP));
            canvas.drawRoundRect(glossRect, glossRect.height() / 2f, glossRect.height() / 2f, paint);

            // Crisp knob edge highlight
            paint.setShader(null);
            strokePaint.setStrokeWidth(0.9f * d);
            strokePaint.setColor(blend(0x557388ad, 0xccffffff, thumbPos));
            canvas.drawRoundRect(knobRect, knobR, knobR, strokePaint);

            // 7. Tactile 3x2 grip dimples (matching dark-mode 3D switch reference)
            float dotR = 1.15f * d;
            float gapX = 3.8f * d;
            float gapY = 3.6f * d;
            float cx = knobRect.centerX();
            float cy = knobRect.centerY();
            int dimpleColor = blend(0x88111622, withAlpha(darken(accent, 0.85f), 0x77), thumbPos);
            int hiColor = blend(0x448599bf, 0xbbffffff, thumbPos);
            for (int row = -1; row <= 1; row += 2) {
                for (int col = -1; col <= 1; col++) {
                    float px = cx + col * gapX;
                    float py = cy + row * (gapY * 0.5f);
                    paint.setColor(hiColor);
                    canvas.drawCircle(px, py + 0.55f * d, dotR, paint);
                    paint.setColor(dimpleColor);
                    canvas.drawCircle(px, py, dotR, paint);
                }
            }
        }

        private static int blend(int c1, int c2, float t) {
            int a = Math.round(Color.alpha(c1) + (Color.alpha(c2) - Color.alpha(c1)) * t);
            int r = Math.round(Color.red(c1) + (Color.red(c2) - Color.red(c1)) * t);
            int g = Math.round(Color.green(c1) + (Color.green(c2) - Color.green(c1)) * t);
            int b = Math.round(Color.blue(c1) + (Color.blue(c2) - Color.blue(c1)) * t);
            return Color.argb(a, r, g, b);
        }
    }

    /**
     * Crisp vector icon badge matching the designer mockup (gear, puzzle, brush, code, emote,
     * palette, info, close, back, search, crown, folder, external, rocket, shield, eye, sparkle).
     */
    public static final class HakeGlyph extends View {
        public static final int GEAR = 1;
        public static final int PUZZLE = 2;
        public static final int BRUSH = 3;
        public static final int CODE = 4;
        public static final int EMOTE = 5;
        public static final int INFO = 6;
        public static final int BACK = 7;
        public static final int CLOSE = 8;
        public static final int SEARCH = 9;
        public static final int CHEVRON = 10;
        public static final int CROWN = 11;
        public static final int FOLDER = 12;
        public static final int EXTERNAL = 13;
        public static final int SHIELD = 14;
        public static final int SPARKLE = 15;
        public static final int CHAT = 16;
        public static final int CHECK = 17;
        public static final int EYE = 18;
        public static final int SLIDERS = 19;

        private final int type;
        private final int color;
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();
        private final RectF rect = new RectF();

        public HakeGlyph(Context ctx, int type, int color) {
            super(ctx);
            this.type = type;
            this.color = color;
            p.setColor(color);
            p.setStyle(Paint.Style.STROKE);
            p.setStrokeCap(Paint.Cap.ROUND);
            p.setStrokeJoin(Paint.Join.ROUND);
            fill.setColor(color);
            fill.setStyle(Paint.Style.FILL);
        }

        @Override
        protected void onDraw(Canvas canvas) {
            float w = getWidth();
            float h = getHeight();
            float s = Math.min(w, h);
            float cx = w / 2f;
            float cy = h / 2f;
            p.setStrokeWidth(Math.max(2f, s * 0.105f));

            switch (type) {
                case GEAR: {
                    canvas.drawCircle(cx, cy, s * 0.22f, p);
                    for (int i = 0; i < 8; i++) {
                        canvas.save();
                        canvas.rotate(i * 45f, cx, cy);
                        canvas.drawLine(cx, cy - s * 0.29f, cx, cy - s * 0.41f, p);
                        canvas.restore();
                    }
                    break;
                }
                case BACK: {
                    path.reset();
                    path.moveTo(cx + s * 0.14f, cy - s * 0.28f);
                    path.lineTo(cx - s * 0.14f, cy);
                    path.lineTo(cx + s * 0.14f, cy + s * 0.28f);
                    canvas.drawPath(path, p);
                    break;
                }
                case CHEVRON: {
                    path.reset();
                    path.moveTo(cx - s * 0.12f, cy - s * 0.24f);
                    path.lineTo(cx + s * 0.12f, cy);
                    path.lineTo(cx - s * 0.12f, cy + s * 0.24f);
                    canvas.drawPath(path, p);
                    break;
                }
                case CLOSE: {
                    float d = s * 0.25f;
                    canvas.drawLine(cx - d, cy - d, cx + d, cy + d, p);
                    canvas.drawLine(cx + d, cy - d, cx - d, cy + d, p);
                    break;
                }
                case SEARCH: {
                    canvas.drawCircle(cx - s * 0.06f, cy - s * 0.06f, s * 0.25f, p);
                    canvas.drawLine(cx + s * 0.12f, cy + s * 0.12f, cx + s * 0.34f, cy + s * 0.34f, p);
                    break;
                }
                case CHECK: {
                    path.reset();
                    path.moveTo(cx - s * 0.26f, cy + s * 0.02f);
                    path.lineTo(cx - s * 0.06f, cy + s * 0.22f);
                    path.lineTo(cx + s * 0.28f, cy - s * 0.18f);
                    canvas.drawPath(path, p);
                    break;
                }
                case CODE: {
                    path.reset();
                    path.moveTo(cx - s * 0.20f, cy - s * 0.18f);
                    path.lineTo(cx - s * 0.38f, cy);
                    path.lineTo(cx - s * 0.20f, cy + s * 0.18f);
                    path.moveTo(cx + s * 0.20f, cy - s * 0.18f);
                    path.lineTo(cx + s * 0.38f, cy);
                    path.lineTo(cx + s * 0.20f, cy + s * 0.18f);
                    canvas.drawPath(path, p);
                    canvas.drawLine(cx + s * 0.06f, cy - s * 0.26f, cx - s * 0.06f, cy + s * 0.26f, p);
                    break;
                }
                case EMOTE: {
                    canvas.drawCircle(cx, cy, s * 0.36f, p);
                    canvas.drawCircle(cx - s * 0.12f, cy - s * 0.08f, s * 0.055f, fill);
                    canvas.drawCircle(cx + s * 0.12f, cy - s * 0.08f, s * 0.055f, fill);
                    rect.set(cx - s * 0.18f, cy - s * 0.06f, cx + s * 0.18f, cy + s * 0.22f);
                    canvas.drawArc(rect, 20f, 140f, false, p);
                    break;
                }
                case INFO: {
                    canvas.drawCircle(cx, cy, s * 0.36f, p);
                    canvas.drawCircle(cx, cy - s * 0.16f, s * 0.05f, fill);
                    canvas.drawLine(cx, cy - s * 0.02f, cx, cy + s * 0.20f, p);
                    break;
                }
                case CROWN: {
                    path.reset();
                    path.moveTo(cx - s * 0.34f, cy + s * 0.22f);
                    path.lineTo(cx - s * 0.38f, cy - s * 0.14f);
                    path.lineTo(cx - s * 0.14f, cy + s * 0.04f);
                    path.lineTo(cx, cy - s * 0.28f);
                    path.lineTo(cx + s * 0.14f, cy + s * 0.04f);
                    path.lineTo(cx + s * 0.38f, cy - s * 0.14f);
                    path.lineTo(cx + s * 0.34f, cy + s * 0.22f);
                    path.close();
                    canvas.drawPath(path, fill);
                    break;
                }
                case PUZZLE: {
                    rect.set(cx - s * 0.28f, cy - s * 0.22f, cx + s * 0.22f, cy + s * 0.28f);
                    canvas.drawRoundRect(rect, s * 0.08f, s * 0.08f, fill);
                    canvas.drawCircle(cx - s * 0.03f, cy - s * 0.26f, s * 0.10f, fill);
                    canvas.drawCircle(cx + s * 0.26f, cy + s * 0.03f, s * 0.10f, fill);
                    break;
                }
                case BRUSH: {
                    p.setStrokeWidth(Math.max(2f, s * 0.11f));
                    canvas.drawLine(cx + s * 0.30f, cy - s * 0.30f, cx - s * 0.06f, cy + s * 0.06f, p);
                    path.reset();
                    path.moveTo(cx - s * 0.02f, cy + s * 0.04f);
                    path.quadTo(cx - s * 0.30f, cy + s * 0.06f, cx - s * 0.32f, cy + s * 0.32f);
                    path.quadTo(cx - s * 0.06f, cy + s * 0.30f, cx - s * 0.02f, cy + s * 0.04f);
                    canvas.drawPath(path, fill);
                    break;
                }
                case FOLDER: {
                    path.reset();
                    path.moveTo(cx - s * 0.36f, cy - s * 0.18f);
                    path.lineTo(cx - s * 0.10f, cy - s * 0.18f);
                    path.lineTo(cx, cy - s * 0.08f);
                    path.lineTo(cx + s * 0.36f, cy - s * 0.08f);
                    path.lineTo(cx + s * 0.36f, cy + s * 0.26f);
                    path.lineTo(cx - s * 0.36f, cy + s * 0.26f);
                    path.close();
                    canvas.drawPath(path, fill);
                    break;
                }
                case EXTERNAL: {
                    rect.set(cx - s * 0.28f, cy - s * 0.18f, cx + s * 0.14f, cy + s * 0.28f);
                    canvas.drawRoundRect(rect, s * 0.06f, s * 0.06f, p);
                    canvas.drawLine(cx - s * 0.04f, cy + s * 0.04f, cx + s * 0.30f, cy - s * 0.30f, p);
                    path.reset();
                    path.moveTo(cx + s * 0.06f, cy - s * 0.30f);
                    path.lineTo(cx + s * 0.30f, cy - s * 0.30f);
                    path.lineTo(cx + s * 0.30f, cy - s * 0.06f);
                    canvas.drawPath(path, p);
                    break;
                }
                case SHIELD: {
                    path.reset();
                    path.moveTo(cx, cy - s * 0.36f);
                    path.lineTo(cx + s * 0.30f, cy - s * 0.20f);
                    path.lineTo(cx + s * 0.26f, cy + s * 0.08f);
                    path.quadTo(cx, cy + s * 0.36f, cx, cy + s * 0.36f);
                    path.quadTo(cx - s * 0.26f, cy + s * 0.08f, cx - s * 0.30f, cy - s * 0.20f);
                    path.close();
                    canvas.drawPath(path, p);
                    break;
                }
                case SPARKLE: {
                    path.reset();
                    path.moveTo(cx, cy - s * 0.36f);
                    path.quadTo(cx, cy, cx + s * 0.36f, cy);
                    path.quadTo(cx, cy, cx, cy + s * 0.36f);
                    path.quadTo(cx, cy, cx - s * 0.36f, cy);
                    path.quadTo(cx, cy, cx, cy - s * 0.36f);
                    path.close();
                    canvas.drawPath(path, fill);
                    break;
                }
                case CHAT: {
                    rect.set(cx - s * 0.34f, cy - s * 0.26f, cx + s * 0.34f, cy + s * 0.20f);
                    canvas.drawRoundRect(rect, s * 0.16f, s * 0.16f, fill);
                    path.reset();
                    path.moveTo(cx - s * 0.14f, cy + s * 0.18f);
                    path.lineTo(cx - s * 0.24f, cy + s * 0.34f);
                    path.lineTo(cx + s * 0.04f, cy + s * 0.18f);
                    path.close();
                    canvas.drawPath(path, fill);
                    break;
                }
                case EYE: {
                    path.reset();
                    path.moveTo(cx - s * 0.36f, cy);
                    path.quadTo(cx, cy - s * 0.30f, cx + s * 0.36f, cy);
                    path.quadTo(cx, cy + s * 0.30f, cx - s * 0.36f, cy);
                    canvas.drawPath(path, p);
                    canvas.drawCircle(cx, cy, s * 0.10f, fill);
                    break;
                }
                case SLIDERS: {
                    canvas.drawLine(cx - s * 0.30f, cy - s * 0.18f, cx + s * 0.30f, cy - s * 0.18f, p);
                    canvas.drawLine(cx - s * 0.30f, cy + s * 0.18f, cx + s * 0.30f, cy + s * 0.18f, p);
                    canvas.drawCircle(cx - s * 0.08f, cy - s * 0.18f, s * 0.10f, fill);
                    canvas.drawCircle(cx + s * 0.12f, cy + s * 0.18f, s * 0.10f, fill);
                    break;
                }
                default:
                    break;
            }
        }
    }

    public static View iconBadge(Context ctx, int glyphType, int badgeBg, int glyphColor, int sizeDp) {
        FrameLayout box = new FrameLayout(ctx);
        box.setBackground(cardDrawable(ctx, badgeBg, 0, sizeDp * 0.30f));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(dp(ctx, sizeDp), dp(ctx, sizeDp));
        box.setLayoutParams(lp);
        HakeGlyph glyph = new HakeGlyph(ctx, glyphType, glyphColor);
        int gSize = dp(ctx, sizeDp * 0.56f);
        FrameLayout.LayoutParams gLp = new FrameLayout.LayoutParams(gSize, gSize, Gravity.CENTER);
        box.addView(glyph, gLp);
        return box;
    }

    /**
     * Parses basic CSS tokens (:root { --accent, --background, --surface } & border-radius)
     * and stores them for HakeRNHooks and HakecordTheme.
     */
    public static boolean applyCustomCss(String css, boolean save) {
        if (css == null) return false;
        int accent = parseCssColor(css, "--accent");
        int bg = parseCssColor(css, "--background");
        int surface = parseCssColor(css, "--surface");
        int radius = parseCssPx(css, "border-radius");
        if (save) {
            Prefs.setString(KEY_CUSTOM_CSS, css);
            Prefs.setInt(KEY_CUSTOM_CSS_ACCENT, accent);
            Prefs.setInt(KEY_CUSTOM_CSS_BG, bg);
            Prefs.setInt(KEY_CUSTOM_CSS_SURFACE, surface);
            Prefs.setInt(KEY_CUSTOM_CSS_RADIUS, radius);
            if (accent != 0) Prefs.setInt(KEY_ACCENT_COLOR, accent);
        }
        return accent != 0 || bg != 0 || surface != 0 || radius >= 0;
    }

    public static int parseCssColor(String css, String varName) {
        try {
            java.util.regex.Matcher m = java.util.regex.Pattern
                    .compile(java.util.regex.Pattern.quote(varName) + "\\s*:\\s*(#[0-9a-fA-F]{6,8})")
                    .matcher(css);
            if (m.find()) {
                return Color.parseColor(m.group(1));
            }
        } catch (Throwable ignored) {
        }
        return 0;
    }

    public static int parseCssPx(String css, String prop) {
        try {
            java.util.regex.Matcher m = java.util.regex.Pattern
                    .compile(java.util.regex.Pattern.quote(prop) + "\\s*:\\s*(\\d{1,2})\\s*px")
                    .matcher(css);
            if (m.find()) {
                return Integer.parseInt(m.group(1));
            }
        } catch (Throwable ignored) {
        }
        return -1;
    }
}
