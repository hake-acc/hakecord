package mods.ui;

import android.app.Activity;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.content.res.ColorStateList;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;

import mods.utils.LogUtils;

/**
 * Seamlessly integrates a native-looking "Hakecord Mods" row directly into the gap between
 * Discord's "Advanced" card (App Settings) and the "Support" section header on Discord 359's
 * User Settings screen — matching Discord's monochrome grey icon style, rounded card fill,
 * height, margins, and chevron, with zero Fabric ViewGroup child mutation (0% crash risk).
 *
 * Strictly hides on Profile, Status, Chat, Server List, and top-of-Settings screens.
 * Uses a clipped scroll-synced viewport + translationY slot shift on lower siblings so the row
 * scrolls 1:1 with the Settings ScrollView instead of hovering as an obvious bottom overlay.
 */
public final class HakecordSettingsDock {

    private static final String TAG = "HakecordSettingsDock";
    private static final String VIEWPORT_TAG = "hakecord_settings_mods_viewport";
    private static final long SCAN_THROTTLE_MS = 280L;
    private static final int MAX_VISITED_VIEWS = 520;

    private static final int DEFAULT_CARD_COLOR = 0xff1c1e26;
    private static final int ROW_HEIGHT_DP = 58;
    private static final int GAP_TOP_DP = 14;
    private static final int GAP_BOTTOM_DP = 18;
    private static final int DEFAULT_SIDE_MARGIN_DP = 16;

    private static final String[] SETTINGS_SIBLINGS = {
            "notifications", "app icon", "web browser", "typing indicator",
            "phoenix", "upload debug logs to discord support", "acknowledgements",
            "what's new", "accessibility", "language", "appearance", "chat"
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
            if (decor.findViewWithTag(VIEWPORT_TAG) != null) {
                return;
            }

            final DockController controller = new DockController(activity, decor);
            controller.install();
        } catch (Throwable t) {
            LogUtils.log(TAG, "attach failed", t);
        }
    }

    private static final class DockController {
        private final Activity activity;
        private final ViewGroup decor;
        private final FrameLayout viewport;
        private final LinearLayout rowCard;
        private final GradientDrawable cardBg;

        private final int rowHeightPx;
        private final int gapTopPx;
        private final int gapBottomPx;
        private final int neededSlotPx;
        private final int sideMarginPx;

        private final int[] locTmp = new int[2];
        private final int[] locAdv = new int[2];
        private final int[] locSup = new int[2];
        private final int[] locScroll = new int[2];

        private boolean scanScheduled;
        private int lastCardColor = DEFAULT_CARD_COLOR;

        // Current anchored views (weak refs so nothing leaks across RN remounts)
        private WeakReference<View> advAnchorRef = new WeakReference<>(null);
        private WeakReference<View> supAnchorRef = new WeakReference<>(null);
        private WeakReference<View> advSlotRef = new WeakReference<>(null);
        private WeakReference<View> supSlotRef = new WeakReference<>(null);
        private WeakReference<ViewGroup> commonParentRef = new WeakReference<>(null);
        private WeakReference<ViewGroup> scrollHostRef = new WeakReference<>(null);

        // Shift bookkeeping so we always restore Discord views cleanly on exit
        private final List<WeakReference<View>> shiftedViews = new ArrayList<>();
        private WeakReference<ViewGroup> paddedParentRef = new WeakReference<>(null);
        private int origPaddingBottom;
        private boolean hasOrigPadding;
        private float currentShiftPx;
        private boolean active;

        private final Runnable scanRunnable = this::performScan;

        DockController(Activity activity, ViewGroup decor) {
            this.activity = activity;
            this.decor = decor;
            this.rowHeightPx = HakecordTheme.dp(activity, ROW_HEIGHT_DP);
            this.gapTopPx = HakecordTheme.dp(activity, GAP_TOP_DP);
            this.gapBottomPx = HakecordTheme.dp(activity, GAP_BOTTOM_DP);
            this.neededSlotPx = gapTopPx + rowHeightPx + gapBottomPx;
            this.sideMarginPx = HakecordTheme.dp(activity, DEFAULT_SIDE_MARGIN_DP);

            this.viewport = new FrameLayout(activity);
            viewport.setTag(VIEWPORT_TAG);
            viewport.setClipChildren(true);
            viewport.setClipToPadding(true);
            viewport.setClickable(false);
            viewport.setFocusable(false);
            viewport.setVisibility(View.GONE);

            this.cardBg = new GradientDrawable();
            cardBg.setColor(DEFAULT_CARD_COLOR);
            cardBg.setCornerRadius(HakecordTheme.dpf(activity, 18f));

            this.rowCard = buildNativeModsRow(activity, cardBg);
            FrameLayout.LayoutParams cardLp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, rowHeightPx, Gravity.TOP | Gravity.START);
            viewport.addView(rowCard, cardLp);
        }

        void install() {
            decor.addView(viewport, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.MATCH_PARENT
            ));

            ViewTreeObserver vto = decor.getViewTreeObserver();
            if (vto != null && vto.isAlive()) {
                vto.addOnGlobalLayoutListener(this::scheduleScan);
                vto.addOnScrollChangedListener(() -> {
                    if (active) {
                        syncPosition();
                    }
                    scheduleScan();
                });
                vto.addOnPreDrawListener(() -> {
                    if (active) {
                        syncPosition();
                    }
                    return true;
                });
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
                resetAnchor();
                return;
            }
            try {
                // Never show over welcome/auth or splash overlays
                View auth = decor.findViewWithTag("hakecord_auth_welcome_overlay");
                if (auth != null && auth.getVisibility() == View.VISIBLE) {
                    resetAnchor();
                    return;
                }
                View splash = decor.findViewWithTag("hakecord_startup_splash_overlay");
                if (splash != null && splash.getVisibility() == View.VISIBLE) {
                    resetAnchor();
                    return;
                }

                ScanState state = new ScanState();
                scan(decor, viewport, state);

                if (state.rejected || state.siblings.size() < 1
                        || (state.advView == null && state.supportHeaderView == null)) {
                    resetAnchor();
                    return;
                }

                // Prefer the topmost "Support" strictly below "Advanced" when both are visible
                View supView = state.supportHeaderView;
                if (state.advView != null && state.supportViews.size() > 0) {
                    state.advView.getLocationInWindow(locAdv);
                    int bestY = Integer.MAX_VALUE;
                    for (View candidate : state.supportViews) {
                        candidate.getLocationInWindow(locTmp);
                        if (locTmp[1] >= locAdv[1] && locTmp[1] < bestY) {
                            bestY = locTmp[1];
                            supView = candidate;
                        }
                    }
                }

                View advView = state.advView;
                if (advView == null && supView == null) {
                    resetAnchor();
                    return;
                }

                // Require stronger confirmation if only one anchor is visible
                if ((advView == null || supView == null) && state.siblings.size() < 2) {
                    resetAnchor();
                    return;
                }

                // Resolve common container + direct slots for opening a clean native slot
                ViewGroup commonParent = null;
                View advSlot = null;
                View supSlot = null;
                if (advView != null && supView != null) {
                    commonParent = findLowestCommonAncestor(advView, supView);
                    if (commonParent != null && commonParent != decor) {
                        advSlot = findDirectChildContaining(commonParent, advView);
                        supSlot = findDirectChildContaining(commonParent, supView);
                    }
                }

                // If previous commonParent changed, restore old shifts first
                ViewGroup oldCommon = commonParentRef.get();
                if (oldCommon != null && oldCommon != commonParent) {
                    clearShifts();
                }

                View refForScroll = commonParent != null ? commonParent : (advView != null ? advView : supView);
                ViewGroup scrollHost = findScrollHost(refForScroll);

                advAnchorRef = new WeakReference<>(advView);
                supAnchorRef = new WeakReference<>(supView);
                advSlotRef = new WeakReference<>(advSlot);
                supSlotRef = new WeakReference<>(supSlot);
                commonParentRef = new WeakReference<>(commonParent);
                scrollHostRef = new WeakReference<>(scrollHost);

                // Match Discord's rounded card background color automatically when readable
                int detectedColor = readNearestCardColor(advSlot != null ? advSlot : advView);
                if (detectedColor != 0 && detectedColor != lastCardColor) {
                    lastCardColor = detectedColor;
                    cardBg.setColor(detectedColor);
                }

                active = true;
                syncPosition();
            } catch (Throwable t) {
                LogUtils.log(TAG, "performScan failed", t);
                resetAnchor();
            }
        }

        private void syncPosition() {
            if (!active) {
                return;
            }
            try {
                View advView = advAnchorRef.get();
                View supView = supAnchorRef.get();
                View advSlot = advSlotRef.get();
                View supSlot = supSlotRef.get();
                ViewGroup commonParent = commonParentRef.get();
                ViewGroup scrollHost = scrollHostRef.get();

                boolean advAlive = isShownOnScreen(advView);
                boolean supAlive = isShownOnScreen(supView);
                if (!advAlive && !supAlive) {
                    resetAnchor();
                    return;
                }

                // Clip viewport cleanly to scrollHost so the row scrolls UNDER Discord's top header
                int clipLeft = 0;
                int clipTop = 0;
                int clipWidth = decor.getWidth() > 0 ? decor.getWidth() : activity.getResources().getDisplayMetrics().widthPixels;
                int clipHeight = decor.getHeight() > 0 ? decor.getHeight() : activity.getResources().getDisplayMetrics().heightPixels;
                if (scrollHost != null && scrollHost.isAttachedToWindow() && scrollHost.getVisibility() == View.VISIBLE) {
                    scrollHost.getLocationInWindow(locScroll);
                    if (scrollHost.getWidth() > 0 && scrollHost.getHeight() > 0) {
                        clipLeft = locScroll[0];
                        clipTop = locScroll[1];
                        clipWidth = scrollHost.getWidth();
                        clipHeight = scrollHost.getHeight();
                    }
                }

                ViewGroup.LayoutParams vpLp = viewport.getLayoutParams();
                if (vpLp instanceof FrameLayout.LayoutParams) {
                    FrameLayout.LayoutParams flp = (FrameLayout.LayoutParams) vpLp;
                    if (flp.width != clipWidth || flp.height != clipHeight
                            || flp.leftMargin != clipLeft || flp.topMargin != clipTop) {
                        flp.width = clipWidth;
                        flp.height = clipHeight;
                        flp.leftMargin = clipLeft;
                        flp.topMargin = clipTop;
                        viewport.setLayoutParams(flp);
                    }
                }

                // Compute natural slot & shift Support + lower sections down cleanly (no Fabric child mutation!)
                float targetShift = 0f;
                int cardLeftWin = clipLeft + sideMarginPx;
                int cardWidth = Math.max(HakecordTheme.dp(activity, 200), clipWidth - 2 * sideMarginPx);
                int rowTopWin;

                if (advSlot != null && supSlot != null && commonParent != null
                        && advSlot != supSlot && commonParent.isAttachedToWindow()) {
                    advSlot.getLocationInWindow(locAdv);
                    supSlot.getLocationInWindow(locSup);

                    int advBottom = locAdv[1] + advSlot.getHeight();
                    int supUnshiftedTop = locSup[1] - Math.round(supSlot.getTranslationY());
                    int naturalGap = Math.max(0, supUnshiftedTop - advBottom);
                    targetShift = Math.max(0f, neededSlotPx - naturalGap);

                    applyShiftToLowerSiblings(commonParent, supSlot, targetShift);

                    if (advSlot.getWidth() > clipWidth * 0.65f) {
                        cardLeftWin = locAdv[0];
                        cardWidth = advSlot.getWidth();
                    }
                    rowTopWin = advBottom + gapTopPx;
                } else if (advAlive) {
                    advView.getLocationInWindow(locAdv);
                    View cardProbe = findCardWidthAncestor(advView, clipWidth);
                    if (cardProbe != null) {
                        cardProbe.getLocationInWindow(locTmp);
                        cardLeftWin = locTmp[0];
                        cardWidth = cardProbe.getWidth();
                        rowTopWin = locTmp[1] + cardProbe.getHeight() + gapTopPx;
                    } else {
                        rowTopWin = locAdv[1] + advView.getHeight() + HakecordTheme.dp(activity, 24);
                    }
                } else {
                    supView.getLocationInWindow(locSup);
                    rowTopWin = locSup[1] - gapBottomPx - rowHeightPx;
                }

                // Match horizontal geometry + scroll-tracked vertical offset inside clipped viewport
                FrameLayout.LayoutParams rLp = (FrameLayout.LayoutParams) rowCard.getLayoutParams();
                if (rLp.width != cardWidth || rLp.height != rowHeightPx) {
                    rLp.width = cardWidth;
                    rLp.height = rowHeightPx;
                    rowCard.setLayoutParams(rLp);
                }
                rowCard.setX(cardLeftWin - clipLeft);
                rowCard.setY(rowTopWin - clipTop);

                boolean intersects = (rowTopWin + rowHeightPx) > clipTop && rowTopWin < (clipTop + clipHeight);
                if (intersects) {
                    if (viewport.getVisibility() != View.VISIBLE) {
                        viewport.setVisibility(View.VISIBLE);
                        viewport.bringToFront();
                    }
                } else if (viewport.getVisibility() == View.VISIBLE) {
                    viewport.setVisibility(View.GONE);
                }
            } catch (Throwable t) {
                LogUtils.log(TAG, "syncPosition failed", t);
                resetAnchor();
            }
        }

        private void applyShiftToLowerSiblings(ViewGroup commonParent, View supSlot, float shiftPx) {
            int supIdx = commonParent.indexOfChild(supSlot);
            if (supIdx < 0) {
                return;
            }
            if (Math.abs(currentShiftPx - shiftPx) < 0.5f && !shiftedViews.isEmpty()) {
                return;
            }
            // Clear any previous views if index changed
            if (!shiftedViews.isEmpty() && paddedParentRef.get() != commonParent) {
                clearShifts();
            }
            shiftedViews.clear();
            int count = commonParent.getChildCount();
            for (int i = supIdx; i < count; i++) {
                View child = commonParent.getChildAt(i);
                if (child == null) continue;
                child.setTranslationY(shiftPx);
                shiftedViews.add(new WeakReference<>(child));
            }
            if (!hasOrigPadding || paddedParentRef.get() != commonParent) {
                origPaddingBottom = commonParent.getPaddingBottom();
                paddedParentRef = new WeakReference<>(commonParent);
                hasOrigPadding = true;
            }
            int wantPad = origPaddingBottom + Math.round(shiftPx);
            if (commonParent.getPaddingBottom() != wantPad) {
                commonParent.setPadding(
                        commonParent.getPaddingLeft(),
                        commonParent.getPaddingTop(),
                        commonParent.getPaddingRight(),
                        wantPad
                );
            }
            currentShiftPx = shiftPx;
        }

        private void clearShifts() {
            for (WeakReference<View> ref : shiftedViews) {
                View v = ref.get();
                if (v != null) {
                    try {
                        v.setTranslationY(0f);
                    } catch (Throwable ignored) {
                    }
                }
            }
            shiftedViews.clear();
            ViewGroup padded = paddedParentRef.get();
            if (padded != null && hasOrigPadding) {
                try {
                    padded.setPadding(
                            padded.getPaddingLeft(),
                            padded.getPaddingTop(),
                            padded.getPaddingRight(),
                            origPaddingBottom
                    );
                } catch (Throwable ignored) {
                }
            }
            paddedParentRef = new WeakReference<>(null);
            hasOrigPadding = false;
            currentShiftPx = 0f;
        }

        private void resetAnchor() {
            active = false;
            clearShifts();
            advAnchorRef = new WeakReference<>(null);
            supAnchorRef = new WeakReference<>(null);
            advSlotRef = new WeakReference<>(null);
            supSlotRef = new WeakReference<>(null);
            commonParentRef = new WeakReference<>(null);
            scrollHostRef = new WeakReference<>(null);
            if (viewport.getVisibility() != View.GONE) {
                viewport.setVisibility(View.GONE);
            }
        }
    }

    private static LinearLayout buildNativeModsRow(final Activity activity, GradientDrawable cardBg) {
        LinearLayout row = new LinearLayout(activity);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(
                HakecordTheme.dp(activity, 18),
                0,
                HakecordTheme.dp(activity, 18),
                0
        );
        if (Build.VERSION.SDK_INT >= 21) {
            GradientDrawable mask = new GradientDrawable();
            mask.setColor(0xffffffff);
            mask.setCornerRadius(HakecordTheme.dpf(activity, 18f));
            row.setBackground(new RippleDrawable(
                    ColorStateList.valueOf(0x26ffffff), cardBg, mask));
        } else {
            row.setBackground(cardBg);
        }

        // Monochrome grey Hakecord icon matching Discord's solid Settings icons (~23dp)
        int iconSize = HakecordTheme.dp(activity, 23);
        int iconRes = HakecordTheme.resolveDrawable(activity, "hake_mods_icon_grey");
        if (iconRes != 0) {
            ImageView iv = new ImageView(activity);
            iv.setImageResource(iconRes);
            iv.setScaleType(ImageView.ScaleType.FIT_CENTER);
            iv.setColorFilter(0xffdfe2e8);
            LinearLayout.LayoutParams ivLp = new LinearLayout.LayoutParams(iconSize, iconSize);
            ivLp.setMarginEnd(HakecordTheme.dp(activity, 18));
            row.addView(iv, ivLp);
        } else {
            HakecordTheme.HakeGlyph crown = new HakecordTheme.HakeGlyph(
                    activity, HakecordTheme.HakeGlyph.CROWN, 0xffdfe2e8);
            LinearLayout.LayoutParams cLp = new LinearLayout.LayoutParams(iconSize, iconSize);
            cLp.setMarginEnd(HakecordTheme.dp(activity, 18));
            row.addView(crown, cLp);
        }

        // Single clean native-style label: "Hakecord Mods"
        TextView title = new TextView(activity);
        title.setText("Hakecord Mods");
        title.setTextColor(0xfff2f3f5);
        title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f);
        title.setSingleLine(true);
        title.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        row.addView(title);

        // Right muted grey chevron matching Discord's Settings rows
        HakecordTheme.HakeGlyph chev = new HakecordTheme.HakeGlyph(
                activity, HakecordTheme.HakeGlyph.CHEVRON, 0xff80848e);
        row.addView(chev, new LinearLayout.LayoutParams(
                HakecordTheme.dp(activity, 16), HakecordTheme.dp(activity, 16)));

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

    private static boolean isShownOnScreen(View v) {
        return v != null && v.isAttachedToWindow() && v.getVisibility() == View.VISIBLE && v.isShown();
    }

    private static ViewGroup findLowestCommonAncestor(View a, View b) {
        Set<ViewParent> ancestors = new HashSet<>();
        ViewParent p = a.getParent();
        while (p != null) {
            ancestors.add(p);
            p = p.getParent();
        }
        ViewParent q = b.getParent();
        while (q != null) {
            if (ancestors.contains(q) && q instanceof ViewGroup) {
                return (ViewGroup) q;
            }
            q = q.getParent();
        }
        return null;
    }

    private static View findDirectChildContaining(ViewGroup parent, View target) {
        View cur = target;
        while (cur != null && cur.getParent() != parent) {
            ViewParent p = cur.getParent();
            if (!(p instanceof View)) {
                return null;
            }
            cur = (View) p;
        }
        return cur;
    }

    private static ViewGroup findScrollHost(View start) {
        ViewParent p = start == null ? null : start.getParent();
        while (p instanceof ViewGroup) {
            ViewGroup vg = (ViewGroup) p;
            String name = vg.getClass().getName();
            if (vg.canScrollVertically(1) || vg.canScrollVertically(-1)
                    || name.contains("ScrollView") || name.contains("RecyclerView")) {
                return vg;
            }
            p = vg.getParent();
        }
        return null;
    }

    private static View findCardWidthAncestor(View leaf, int clipWidth) {
        View cur = leaf;
        View best = null;
        for (int i = 0; i < 8 && cur != null; i++) {
            int w = cur.getWidth();
            if (w >= clipWidth * 0.72f && w <= clipWidth * 0.98f) {
                best = cur;
            }
            ViewParent p = cur.getParent();
            if (!(p instanceof View)) break;
            cur = (View) p;
        }
        return best;
    }

    private static int readNearestCardColor(View start) {
        View cur = start;
        for (int i = 0; i < 6 && cur != null; i++) {
            Drawable bg = cur.getBackground();
            if (bg instanceof ColorDrawable) {
                int c = ((ColorDrawable) bg).getColor();
                if ((c >>> 24) >= 200 && isDarkCardShade(c)) {
                    return c | 0xff000000;
                }
            }
            ViewParent p = cur.getParent();
            if (!(p instanceof View)) break;
            cur = (View) p;
        }
        return 0;
    }

    private static boolean isDarkCardShade(int color) {
        int r = Color.red(color), g = Color.green(color), b = Color.blue(color);
        int lum = (r + g + b) / 3;
        return lum >= 18 && lum <= 58;
    }

    private static final class ScanState {
        int visited;
        boolean rejected;
        View advView;
        View supportHeaderView;
        final List<View> supportViews = new ArrayList<>();
        final Set<String> siblings = new HashSet<>();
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
        if (low.equals("advanced") && state.advView == null) {
            state.advView = view;
        } else if (low.equals("support")) {
            if (state.supportHeaderView == null) {
                state.supportHeaderView = view;
            }
            if (!state.supportViews.contains(view)) {
                state.supportViews.add(view);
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
