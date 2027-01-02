package mods.ui;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.text.Editable;
import android.text.SpannableString;
import android.text.Spanned;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.text.style.ForegroundColorSpan;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;

import java.io.File;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Deque;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import org.json.JSONObject;

import com.discord.models.user.MeUser;
import com.discord.stores.StoreStream;

import mods.DiscordTools;
import mods.activity.BlueSettingsActivity;
import mods.colorpicker.ColorPickerView;
import mods.colorpicker.builder.ColorPickerDialogBuilder;
import mods.constants.PreferenceKeys;
import mods.dialog.Dialogs;
import mods.dialog.StandardAlerts;
import mods.preference.AccountSwitcher;
import mods.preference.Background;
import mods.preference.CustomFont;
import mods.preference.Prefs;
import mods.rn.HakeRNHooks;
import mods.ucrop.UCropUtils;
import mods.utils.ClipboardUtil;
import mods.utils.DisplayNameUtils;
import mods.utils.FileUtils;
import mods.utils.IntentUtils;
import mods.utils.LogUtils;
import mods.utils.StoragePermissionUtils;
import mods.utils.StoreUtils;
import mods.utils.StringUtils;
import mods.utils.ToastUtil;

/**
 * Full redesigned Hakecord Settings suite matching the designer reference screens:
 * Hub, Core, Plugins (with live search & All/Enabled/Disabled filter), Themes (Featured /
 * My Themes / More with real wallpaper/surface presets), Custom CSS (syntax-highlighted editor
 * mapped natively into HakeRNHooks), Appearance (accent swatches, real manifest app icons,
 * opacity/blur slider, rounded corners), Emotes, and About.
 */
@SuppressWarnings({"unused", "deprecation"})
public class HakecordSettingsActivity extends Activity {

    private static final String TAG = "HakecordSettings";
    private static final String PAGE_HUB = "hub";
    private static final String PAGE_CORE = "core";
    private static final String PAGE_PLUGINS = "plugins";
    private static final String PAGE_THEMES = "themes";
    private static final String PAGE_CSS = "css";
    private static final String PAGE_APPEARANCE = "appearance";
    private static final String PAGE_EMOTES = "emotes";
    private static final String PAGE_ABOUT = "about";

    private static final String GITHUB_URL = "https://github.com/hake-acc/hakecord";
    private static final String RELEASES_URL = "https://github.com/hake-acc/hakecord/releases";
    private static final String ISSUES_URL = "https://github.com/hake-acc/hakecord/issues";

    private static final int REQ_PICK_WALLPAPER = 8101;
    private static final int REQ_PICK_FONT = 8102;
    private static final int REQ_CROP_WALLPAPER = BlueSettingsActivity.REQUEST_CODE_SET_BACKGROUND_UCROP;

    private static final String[] APP_ICON_ALIASES = {
            "com.discord.main.MainDefault",
            "com.discord.main.MainBrandInverted",
            "com.discord.main.MainBlurpleTwilight",
            "com.discord.main.MainMidnightPrism",
            "com.discord.main.MainColorWave"
    };
    private static final String[] APP_ICON_LABELS = {
            "Crown", "Invert", "Twilight", "Prism", "Wave"
    };

    private FrameLayout root;
    private LinearLayout pageHost;
    private final Deque<String> backStack = new ArrayDeque<>();
    private String currentPage = PAGE_HUB;
    private boolean needsRestart;
    private String pluginFilter = "All";
    private String pluginQuery = "";
    private String themeTab = "Featured";

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        HakecordTheme.setupEdgeToEdge(this);

        root = new FrameLayout(this);
        root.setBackgroundColor(HakecordTheme.getCanvasColor());

        pageHost = new LinearLayout(this);
        pageHost.setOrientation(LinearLayout.VERTICAL);
        pageHost.setBackgroundColor(Color.TRANSPARENT);
        root.addView(pageHost, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT
        ));

        HakecordTheme.applySystemBarPadding(pageHost, 0);
        setContentView(root);

        String startPage = getIntent().getStringExtra("page");
        showPage(startPage != null ? startPage : PAGE_HUB, false);
    }

    @Override
    public void onBackPressed() {
        if (!backStack.isEmpty()) {
            String prev = backStack.pop();
            showPage(prev, false);
            return;
        }
        finish();
    }

    @Override
    public void finish() {
        try {
            HakeRNHooks.refreshConfig();
        } catch (Throwable ignored) {
        }
        if (needsRestart) {
            needsRestart = false;
            DiscordTools.restartDiscord(this);
        }
        super.finish();
    }

    private void showPage(String page, boolean pushHistory) {
        if (pushHistory && !page.equals(currentPage)) {
            backStack.push(currentPage);
        }
        currentPage = page;
        root.setBackgroundColor(HakecordTheme.getCanvasColor());
        pageHost.removeAllViews();

        View built;
        try {
            switch (page) {
                case PAGE_CORE:
                    built = buildCorePage();
                    break;
                case PAGE_PLUGINS:
                    built = buildPluginsPage();
                    break;
                case PAGE_THEMES:
                    built = buildThemesPage();
                    break;
                case PAGE_CSS:
                    built = buildCssPage();
                    break;
                case PAGE_APPEARANCE:
                    built = buildAppearancePage();
                    break;
                case PAGE_EMOTES:
                    built = buildEmotesPage();
                    break;
                case PAGE_ABOUT:
                    built = buildAboutPage();
                    break;
                default:
                    built = buildHubPage();
                    break;
            }
        } catch (Throwable t) {
            LogUtils.log(TAG, "showPage failed for " + page, t);
            built = buildErrorPage(page, t);
        }
        pageHost.addView(built, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT
        ));
        pageHost.setAlpha(0.88f);
        pageHost.animate().alpha(1f).setDuration(140).start();
    }

    private View buildErrorPage(String page, Throwable t) {
        LinearLayout content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(dp(20), dp(24), dp(20), dp(24));
        content.addView(HakecordTheme.makeText(this,
                "Could not open " + page, 18f, Color.WHITE, true));
        TextView detail = HakecordTheme.makeText(this,
                t == null ? "Unknown error" : (t.getClass().getSimpleName() + ": " + t.getMessage()),
                12.5f, HakecordTheme.TEXT_SECONDARY, false);
        detail.setPadding(0, dp(8), 0, dp(18));
        content.addView(detail);
        TextView backBtn = HakecordTheme.makeButton3D(
                this, "Go Back", HakecordTheme.getAccentColor(), 12f, 4f, 14f);
        backBtn.setOnClickListener(v -> onBackPressed());
        content.addView(backBtn, HakecordTheme.matchWrap());
        return wrapInScrollPage(buildTopBar("Error", false, 0, null), content);
    }

    private void markRestartNeeded() {
        needsRestart = true;
        try {
            HakeRNHooks.refreshConfig();
        } catch (Throwable ignored) {
        }
    }

    // ---------------------------------------------------------------------------------------
    // Shared Chrome Builders
    // ---------------------------------------------------------------------------------------

    private View buildTopBar(String title, boolean isRoot, int rightGlyph, View.OnClickListener rightClick) {
        LinearLayout bar = new LinearLayout(this);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        bar.setPadding(dp(8), dp(8), dp(8), dp(8));

        View leftBtn = makeIconButton(
                isRoot ? HakecordTheme.HakeGlyph.CLOSE : HakecordTheme.HakeGlyph.BACK,
                HakecordTheme.TEXT_PRIMARY,
                v -> onBackPressed()
        );
        bar.addView(leftBtn);

        TextView titleTv = HakecordTheme.makeText(this, title, 18f, HakecordTheme.TEXT_PRIMARY, true);
        titleTv.setGravity(Gravity.CENTER);
        titleTv.setSingleLine(true);
        titleTv.setEllipsize(TextUtils.TruncateAt.END);
        bar.addView(titleTv, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        if (rightGlyph != 0 && rightClick != null) {
            bar.addView(makeIconButton(rightGlyph, HakecordTheme.TEXT_PRIMARY, rightClick));
        } else {
            View spacer = new View(this);
            bar.addView(spacer, new LinearLayout.LayoutParams(dp(44), dp(44)));
        }
        return bar;
    }

    private View makeIconButton(int glyphType, int color, View.OnClickListener onClick) {
        FrameLayout box = new FrameLayout(this);
        box.setLayoutParams(new LinearLayout.LayoutParams(dp(44), dp(44)));
        box.setBackground(HakecordTheme.rippleCard(this, Color.TRANSPARENT, 0, 999f));
        box.setClickable(true);
        box.setOnClickListener(onClick);
        HakecordTheme.HakeGlyph g = new HakecordTheme.HakeGlyph(this, glyphType, color);
        box.addView(g, new FrameLayout.LayoutParams(dp(22), dp(22), Gravity.CENTER));
        return box;
    }

    private LinearLayout wrapInScrollPage(View topBar, LinearLayout content) {
        LinearLayout page = new LinearLayout(this);
        page.setOrientation(LinearLayout.VERTICAL);
        page.addView(topBar, HakecordTheme.matchWrap());

        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        scroll.setVerticalScrollBarEnabled(false);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(dp(16), dp(6), dp(16), dp(24));
        scroll.addView(content, HakecordTheme.matchWrap());

        page.addView(scroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        return page;
    }

    private View makeHubCard(int glyph, int badgeBg, String title, String subtitle,
                             boolean highlight, View.OnClickListener onClick) {
        int accent = HakecordTheme.getAccentColor();
        int radius = HakecordTheme.getCardRadiusDp();

        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(14), dp(14), dp(14), dp(14));
        if (highlight) {
            row.setBackground(HakecordTheme.rippleGradientCard(
                    this,
                    HakecordTheme.withAlpha(accent, 0xe8),
                    HakecordTheme.darken(accent, 0.58f),
                    HakecordTheme.withAlpha(HakecordTheme.SKY_HIGHLIGHT, 0x80),
                    radius
            ));
        } else {
            row.setBackground(HakecordTheme.rippleCard(
                    this,
                    HakecordTheme.getCardColor(),
                    HakecordTheme.getCardBorderColor(),
                    radius
            ));
        }

        View badge = HakecordTheme.iconBadge(this, glyph, badgeBg, Color.WHITE, 42);
        ((LinearLayout.LayoutParams) badge.getLayoutParams()).setMarginEnd(dp(14));
        row.addView(badge);

        LinearLayout textCol = new LinearLayout(this);
        textCol.setOrientation(LinearLayout.VERTICAL);
        textCol.addView(HakecordTheme.makeText(this, title, 15.5f, Color.WHITE, true));
        TextView sub = HakecordTheme.makeText(this, subtitle, 12.5f,
                highlight ? 0xffe4eeff : HakecordTheme.TEXT_SECONDARY, false);
        sub.setPadding(0, dp(2), 0, 0);
        textCol.addView(sub);
        row.addView(textCol, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        HakecordTheme.HakeGlyph chev = new HakecordTheme.HakeGlyph(this,
                HakecordTheme.HakeGlyph.CHEVRON,
                highlight ? 0xffe4eeff : HakecordTheme.TEXT_SECONDARY);
        row.addView(chev, new LinearLayout.LayoutParams(dp(18), dp(18)));

        row.setClickable(true);
        row.setOnClickListener(onClick);
        LinearLayout.LayoutParams lp = HakecordTheme.matchWrap();
        lp.bottomMargin = dp(10);
        row.setLayoutParams(lp);
        return row;
    }

    private View makeToggleCard(int glyph, int badgeBg, String title, String desc,
                                boolean initial, HakecordTheme.HakeToggle.OnToggleListener onChange,
                                View.OnClickListener settingsClick) {
        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dp(14), dp(13), dp(14), dp(13));
        card.setBackground(HakecordTheme.cardDrawable(
                this,
                HakecordTheme.getCardColor(),
                HakecordTheme.getCardBorderColor(),
                HakecordTheme.getCardRadiusDp()
        ));

        LinearLayout top = new LinearLayout(this);
        top.setOrientation(LinearLayout.HORIZONTAL);
        top.setGravity(Gravity.CENTER_VERTICAL);

        View badge = HakecordTheme.iconBadge(this, glyph, badgeBg, Color.WHITE, 40);
        ((LinearLayout.LayoutParams) badge.getLayoutParams()).setMarginEnd(dp(12));
        top.addView(badge);

        LinearLayout textCol = new LinearLayout(this);
        textCol.setOrientation(LinearLayout.VERTICAL);
        textCol.addView(HakecordTheme.makeText(this, title, 15f, Color.WHITE, true));
        if (desc != null && !desc.isEmpty()) {
            TextView d = HakecordTheme.makeText(this, desc, 12f, HakecordTheme.TEXT_SECONDARY, false);
            d.setPadding(0, dp(2), dp(8), 0);
            textCol.addView(d);
        }
        top.addView(textCol, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        HakecordTheme.HakeToggle toggle = new HakecordTheme.HakeToggle(this, initial);
        toggle.setOnToggleListener(onChange);
        top.addView(toggle);
        card.addView(top, HakecordTheme.matchWrap());

        if (settingsClick != null) {
            LinearLayout bottom = new LinearLayout(this);
            bottom.setOrientation(LinearLayout.HORIZONTAL);
            bottom.setGravity(Gravity.END);
            bottom.setPadding(0, dp(10), 0, 0);

            TextView btn = HakecordTheme.makeButton3D(this, "Settings  \u203a",
                    0xff33508a, 10f, 3f, 11.5f);
            btn.setPadding(dp(14), dp(5), dp(14), dp(8));
            btn.setOnClickListener(settingsClick);
            bottom.addView(btn);
            card.addView(bottom, HakecordTheme.matchWrap());
        }

        LinearLayout.LayoutParams lp = HakecordTheme.matchWrap();
        lp.bottomMargin = dp(10);
        card.setLayoutParams(lp);
        return card;
    }

    private View makeSectionLabel(String label) {
        TextView tv = HakecordTheme.makeText(this, label, 13f, HakecordTheme.SKY_HIGHLIGHT, true);
        tv.setPadding(dp(4), dp(10), dp(4), dp(8));
        return tv;
    }

    // ---------------------------------------------------------------------------------------
    // Page 1: Hub ("Hakecord Settings")
    // ---------------------------------------------------------------------------------------

    private View makeGroupRow(int glyph, int iconTint, String title, String subtitle,
                              String badgeText, View.OnClickListener onClick) {
        return makeGroupRow(null, glyph, iconTint, title, subtitle, badgeText, onClick);
    }

    private View makeGroupRow(String legacyDrawable, int fallbackGlyph, int iconTint,
                              String title, String subtitle, String badgeText,
                              View.OnClickListener onClick) {
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(14), dp(12), dp(14), dp(12));
        row.setBackground(HakecordTheme.rippleCard(this, Color.TRANSPARENT, 0, 0f));

        View badge = legacyDrawable != null
                ? HakecordTheme.legacyIconBadge(this, legacyDrawable, fallbackGlyph, iconTint, 34)
                : HakecordTheme.iconBadge(this, fallbackGlyph,
                        HakecordTheme.withAlpha(iconTint, 0x2a), iconTint, 34);
        ((LinearLayout.LayoutParams) badge.getLayoutParams()).setMarginEnd(dp(14));
        row.addView(badge);

        LinearLayout textCol = new LinearLayout(this);
        textCol.setOrientation(LinearLayout.VERTICAL);
        textCol.addView(HakecordTheme.makeText(this, title, 15f, Color.WHITE, true));
        if (subtitle != null && !subtitle.isEmpty()) {
            TextView sub = HakecordTheme.makeText(this, subtitle, 12f,
                    HakecordTheme.TEXT_SECONDARY, false);
            sub.setPadding(0, dp(1), 0, 0);
            textCol.addView(sub);
        }
        row.addView(textCol, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        if (badgeText != null && !badgeText.isEmpty()) {
            TextView pill = HakecordTheme.makePill(this, badgeText,
                    HakecordTheme.withAlpha(HakecordTheme.getAccentColor(), 0x33),
                    HakecordTheme.withAlpha(HakecordTheme.SKY_HIGHLIGHT, 0x66),
                    HakecordTheme.SKY_HIGHLIGHT, 10.5f);
            pill.setPadding(dp(8), dp(3), dp(8), dp(3));
            pill.setClickable(false);
            LinearLayout.LayoutParams bLp = HakecordTheme.wrapWrap();
            bLp.setMarginEnd(dp(8));
            row.addView(pill, bLp);
        }

        HakecordTheme.HakeGlyph chev = new HakecordTheme.HakeGlyph(this,
                HakecordTheme.HakeGlyph.CHEVRON, HakecordTheme.TEXT_MUTED);
        row.addView(chev, new LinearLayout.LayoutParams(dp(16), dp(16)));

        row.setClickable(true);
        row.setOnClickListener(onClick);
        return row;
    }

    private View buildHubPage() {
        LinearLayout content = new LinearLayout(this);

        // Hero Banner Card — exact 1080x312 aspect ratio (0% cropped on any screen!)
        final int bannerRes = HakecordTheme.resolveDrawable(this, "hake_banner");
        FrameLayout hero = new FrameLayout(this) {
            @Override
            protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
                int w = MeasureSpec.getSize(widthMeasureSpec);
                int h = Math.round(w * (312f / 1080f));
                super.onMeasure(MeasureSpec.makeMeasureSpec(w, MeasureSpec.EXACTLY),
                        MeasureSpec.makeMeasureSpec(Math.max(dp(84), h), MeasureSpec.EXACTLY));
            }
        };
        LinearLayout.LayoutParams heroLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        heroLp.bottomMargin = dp(4);
        hero.setLayoutParams(heroLp);
        hero.setBackground(HakecordTheme.gradientCardDrawable(
                this, 0xff5ca9ff, 0xff8fd0ff, 0x66c9e8ff, 16f));
        if (Build.VERSION.SDK_INT >= 21) {
            hero.setClipToOutline(true);
            hero.setElevation(dp(3));
        }

        if (bannerRes != 0) {
            ImageView bannerImg = new ImageView(this);
            bannerImg.setImageResource(bannerRes);
            bannerImg.setScaleType(ImageView.ScaleType.FIT_CENTER);
            bannerImg.setAdjustViewBounds(true);
            hero.addView(bannerImg, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT,
                    Gravity.CENTER));
        } else {
            LinearLayout fallback = new LinearLayout(this);
            fallback.setOrientation(LinearLayout.VERTICAL);
            fallback.setGravity(Gravity.CENTER);
            fallback.addView(HakecordTheme.makeText(this, "Hakecord", 26f, Color.WHITE, true));
            fallback.addView(HakecordTheme.makeText(this, "Your Discord, Your Way \u2661", 13f, 0xffeef6ff, false));
            hero.addView(fallback, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        }
        content.addView(hero);

        int enabledCount = 0;
        for (PluginDef p : collectPlugins()) {
            if (p.enabled) enabledCount++;
        }
        String preset = HakecordTheme.getThemePreset();
        String presetLabel = HakecordTheme.PRESET_MIDNIGHT.equals(preset) ? "Midnight"
                : HakecordTheme.PRESET_PASTEL.equals(preset) ? "Pastel"
                : HakecordTheme.PRESET_DARK_MATTER.equals(preset) ? "Dark Matter"
                : HakecordTheme.PRESET_STOCK.equals(preset) ? "Stock" : "Hacky Blue";

        int backupCount = 0;
        try {
            backupCount = AccountSwitcher.AccountBackup.getBackups(this).size();
        } catch (Throwable ignored) {
        }

        // Vanilla Discord / BetterDiscord / Vencord style grouped categories:
        // 1. HAKECORD
        content.addView(HakecordTheme.makeCategoryHeader(this, "Hakecord"));
        LinearLayout coreGroup = HakecordTheme.makeCategoryGroup(this);
        coreGroup.addView(makeGroupRow("hake_tab_proxy", HakecordTheme.HakeGlyph.GEAR, 0xff6eb6ff,
                "Core", "Integration, startup & network", null,
                v -> showPage(PAGE_CORE, true)));
        HakecordTheme.addGroupDivider(this, coreGroup, 62);
        coreGroup.addView(makeGroupRow("hake_about_icon", HakecordTheme.HakeGlyph.SHIELD, 0xff5ca9ff,
                "Account Switcher", "Backup, restore & switch saved accounts",
                backupCount > 0 ? backupCount + " SAVED" : null,
                v -> showAccountSwitcherDialog()));
        content.addView(coreGroup);

        // 2. MODIFICATIONS (BetterDiscord / Vencord classic group)
        content.addView(HakecordTheme.makeCategoryHeader(this, "Modifications"));
        LinearLayout modsGroup = HakecordTheme.makeCategoryGroup(this);
        modsGroup.addView(makeGroupRow("hake_tab_chat", HakecordTheme.HakeGlyph.PUZZLE, 0xff7b9bff,
                "Plugins", "Anti-delete, rainbow, Nitro & UI tweaks",
                enabledCount + " ON", v -> showPage(PAGE_PLUGINS, true)));
        HakecordTheme.addGroupDivider(this, modsGroup, 62);
        modsGroup.addView(makeGroupRow("hake_tab_theme", HakecordTheme.HakeGlyph.BRUSH, 0xff5fc8ff,
                "Themes", "Wallpapers, color presets & dark surfaces",
                presetLabel, v -> showPage(PAGE_THEMES, true)));
        HakecordTheme.addGroupDivider(this, modsGroup, 62);
        modsGroup.addView(makeGroupRow(HakecordTheme.HakeGlyph.CODE, 0xff9b8cff,
                "Custom CSS", "Edit live accent, surface & radius tokens",
                null, v -> showPage(PAGE_CSS, true)));
        HakecordTheme.addGroupDivider(this, modsGroup, 62);
        modsGroup.addView(makeGroupRow(HakecordTheme.HakeGlyph.EMOTE, 0xfff5c84c,
                "Emotes", "Nitro emote spoof & sticker URLs",
                null, v -> showPage(PAGE_EMOTES, true)));
        content.addView(modsGroup);

        // 3. PERSONALIZE
        content.addView(HakecordTheme.makeCategoryHeader(this, "Personalize"));
        LinearLayout appGroup = HakecordTheme.makeCategoryGroup(this);
        appGroup.addView(makeGroupRow(HakecordTheme.HakeGlyph.SLIDERS, 0xff42d6a4,
                "Appearance", "Accent swatches, app icon, opacity & corners",
                null, v -> showPage(PAGE_APPEARANCE, true)));
        content.addView(appGroup);

        // 4. INFO
        content.addView(HakecordTheme.makeCategoryHeader(this, "Info"));
        LinearLayout infoGroup = HakecordTheme.makeCategoryGroup(this);
        infoGroup.addView(makeGroupRow("hake_tab_info", HakecordTheme.HakeGlyph.INFO, 0xff6eb6ff,
                "About Hakecord", "Version, GitHub, patch notes & issues",
                "v1.0.0", v -> showPage(PAGE_ABOUT, true)));
        content.addView(infoGroup);

        // Playful version footer pill
        LinearLayout footer = new LinearLayout(this);
        footer.setOrientation(LinearLayout.VERTICAL);
        footer.setGravity(Gravity.CENTER);
        footer.setPadding(dp(16), dp(12), dp(16), dp(12));
        LinearLayout vRow = new LinearLayout(this);
        vRow.setOrientation(LinearLayout.HORIZONTAL);
        vRow.setGravity(Gravity.CENTER);
        HakecordTheme.HakeGlyph crown = new HakecordTheme.HakeGlyph(
                this, HakecordTheme.HakeGlyph.CROWN, HakecordTheme.GOLD_CROWN);
        LinearLayout.LayoutParams cLp = new LinearLayout.LayoutParams(dp(15), dp(15));
        cLp.setMarginEnd(dp(6));
        vRow.addView(crown, cLp);
        vRow.addView(HakecordTheme.makeText(this, "Hakecord v1.0.0 \u00b7 Discord 359.24",
                12.5f, HakecordTheme.TEXT_SECONDARY, true));
        footer.addView(vRow);

        TextView heart = HakecordTheme.makeText(this, "Made with \u2661 for the community",
                11.5f, HakecordTheme.TEXT_MUTED, false);
        heart.setPadding(0, dp(2), 0, 0);
        footer.addView(heart);
        LinearLayout.LayoutParams fLp = HakecordTheme.matchWrap();
        fLp.topMargin = dp(8);
        content.addView(footer, fLp);

        return wrapInScrollPage(
                buildTopBar("Hakecord", true, HakecordTheme.HakeGlyph.GEAR,
                        v -> showPage(PAGE_CORE, true)),
                content
        );
    }

    // ---------------------------------------------------------------------------------------
    // Page 2: Core
    // ---------------------------------------------------------------------------------------

    private View buildCorePage() {
        LinearLayout content = new LinearLayout(this);
        content.addView(makeSectionLabel("Integration & Startup"));

        content.addView(makeToggleCard(
                HakecordTheme.HakeGlyph.GEAR, HakecordTheme.getAccentColor(),
                "Floating Quick Button",
                "Optional draggable gear button over Discord. Off by default since Hakecord is integrated inside User Settings.",
                HakecordTheme.isFloatingGearEnabled(),
                checked -> {
                    Prefs.setBoolean(HakecordTheme.KEY_FLOATING_GEAR, checked);
                    markRestartNeeded();
                    ToastUtil.customToast(this, checked
                            ? "Floating gear enabled (restart to show)"
                            : "Floating gear disabled (restart to hide)");
                },
                null
        ));
        content.addView(makeToggleCard(
                HakecordTheme.HakeGlyph.SHIELD, 0xff3b7bf6,
                "Save Settings on Logout",
                "Keep all Hakecord preferences when logging out of Discord.",
                Prefs.getBoolean(PreferenceKeys.PERSIST_PREFS, true),
                checked -> Prefs.setBoolean(PreferenceKeys.PERSIST_PREFS, checked),
                null
        ));
        content.addView(makeToggleCard(
                HakecordTheme.HakeGlyph.BRUSH, 0xff5865f2,
                "Revert Blurple Color",
                "Use classic pre-rebrand Discord accent colors (restart required).",
                Prefs.getBoolean(PreferenceKeys.REMOVE_DISCORD_REBRAND_V2, false),
                checked -> {
                    Prefs.setBoolean(PreferenceKeys.REMOVE_DISCORD_REBRAND_V2, checked);
                    markRestartNeeded();
                },
                null
        ));

        content.addView(makeSectionLabel("Network & Utilities"));
        content.addView(makeToggleCard(
                HakecordTheme.HakeGlyph.SHIELD, 0xff2ad4c8,
                "SNI Check Bypass",
                "Helps connect to Discord on restricted networks.",
                Prefs.getBoolean(PreferenceKeys.SNI_CHECK_BYPASS, false),
                checked -> {
                    Prefs.setBoolean(PreferenceKeys.SNI_CHECK_BYPASS, checked);
                    markRestartNeeded();
                },
                null
        ));
        int backupCount = 0;
        try {
            backupCount = AccountSwitcher.AccountBackup.getBackups(this).size();
        } catch (Throwable ignored) {
        }
        LinearLayout acctGroup = HakecordTheme.makeCategoryGroup(this);
        acctGroup.addView(makeGroupRow("hake_about_icon", HakecordTheme.HakeGlyph.SHIELD, 0xff5ca9ff,
                "Account Switcher", "Backup, restore, delete backups & copy token",
                backupCount > 0 ? backupCount + " SAVED" : null,
                v -> showAccountSwitcherDialog()));
        content.addView(acctGroup);

        TextView restartBtn = HakecordTheme.makeButton3D(
                this, "Restart Hakecord", HakecordTheme.getAccentColor(), 14f, 4f, 15f);
        restartBtn.setPadding(dp(16), dp(11), dp(16), dp(15));
        restartBtn.setOnClickListener(v -> DiscordTools.restartDiscord(this));
        LinearLayout.LayoutParams rLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(52));
        rLp.topMargin = dp(12);
        content.addView(restartBtn, rLp);

        return wrapInScrollPage(buildTopBar("Core", false, 0, null), content);
    }

    // ---------------------------------------------------------------------------------------
    // Page 3: Plugins (with live search + All/Enabled/Disabled pills)
    // ---------------------------------------------------------------------------------------

    private static final class PluginDef {
        final String title;
        final String desc;
        final int glyph;
        final int color;
        final boolean enabled;
        final HakecordTheme.HakeToggle.OnToggleListener onToggle;
        final View.OnClickListener settingsClick;

        PluginDef(String title, String desc, int glyph, int color, boolean enabled,
                  HakecordTheme.HakeToggle.OnToggleListener onToggle,
                  View.OnClickListener settingsClick) {
            this.title = title;
            this.desc = desc;
            this.glyph = glyph;
            this.color = color;
            this.enabled = enabled;
            this.onToggle = onToggle;
            this.settingsClick = settingsClick;
        }
    }

    private View buildPluginsPage() {
        LinearLayout content = new LinearLayout(this);

        // BetterDiscord-style inset search bar
        final EditText searchBox = new EditText(this);
        searchBox.setHint("Search plugins...");
        searchBox.setHintTextColor(HakecordTheme.TEXT_MUTED);
        searchBox.setTextColor(Color.WHITE);
        searchBox.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f);
        searchBox.setSingleLine(true);
        searchBox.setPadding(dp(14), dp(10), dp(14), dp(10));
        searchBox.setBackground(HakecordTheme.cardDrawable(
                this, 0xff10182b, HakecordTheme.getCardBorderColor(), 12f));
        searchBox.setText(pluginQuery);
        LinearLayout.LayoutParams sLp = HakecordTheme.matchWrap();
        sLp.bottomMargin = dp(10);
        content.addView(searchBox, sLp);

        // BetterDiscord-style toolbar row: filter tabs + quick All On / All Off actions
        LinearLayout filterRow = new LinearLayout(this);
        filterRow.setOrientation(LinearLayout.HORIZONTAL);
        filterRow.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout.LayoutParams fLp = HakecordTheme.matchWrap();
        fLp.bottomMargin = dp(10);
        content.addView(filterRow, fLp);

        final LinearLayout listBox = new LinearLayout(this);
        listBox.setOrientation(LinearLayout.VERTICAL);
        content.addView(listBox, HakecordTheme.matchWrap());

        final Runnable[] renderRef = new Runnable[1];
        renderRef[0] = () -> {
            filterRow.removeAllViews();
            String[] tabs = {"All", "Enabled", "Disabled"};
            for (String t : tabs) {
                boolean active = t.equals(pluginFilter);
                TextView pill = HakecordTheme.makeButton3D(
                        this, t,
                        active ? HakecordTheme.getAccentColor() : 0xff2b395c,
                        10f, active ? 3.5f : 3f, 12f
                );
                pill.setPadding(dp(12), dp(6), dp(12), dp(9));
                pill.setOnClickListener(v -> {
                    pluginFilter = t;
                    renderRef[0].run();
                });
                LinearLayout.LayoutParams pLp = HakecordTheme.wrapWrap();
                pLp.setMarginEnd(dp(6));
                filterRow.addView(pill, pLp);
            }

            View flexSpacer = new View(this);
            filterRow.addView(flexSpacer, new LinearLayout.LayoutParams(0, 1, 1f));

            TextView enableAllBtn = HakecordTheme.makeButton3D(
                    this, "All On", 0xff1f78c8, 10f, 3f, 11f);
            enableAllBtn.setPadding(dp(10), dp(6), dp(10), dp(9));
            enableAllBtn.setOnClickListener(v -> setAllPluginsEnabled(true, renderRef[0]));
            LinearLayout.LayoutParams eaLp = HakecordTheme.wrapWrap();
            eaLp.setMarginEnd(dp(5));
            filterRow.addView(enableAllBtn, eaLp);

            TextView disableAllBtn = HakecordTheme.makeButton3D(
                    this, "All Off", 0xff364362, 10f, 3f, 11f);
            disableAllBtn.setPadding(dp(10), dp(6), dp(10), dp(9));
            disableAllBtn.setOnClickListener(v -> setAllPluginsEnabled(false, renderRef[0]));
            filterRow.addView(disableAllBtn, HakecordTheme.wrapWrap());

            listBox.removeAllViews();
            String q = pluginQuery.trim().toLowerCase(Locale.US);
            List<PluginDef> filtered = new ArrayList<>();
            for (PluginDef pd : collectPlugins()) {
                if ("Enabled".equals(pluginFilter) && !pd.enabled) continue;
                if ("Disabled".equals(pluginFilter) && pd.enabled) continue;
                if (!q.isEmpty()
                        && !pd.title.toLowerCase(Locale.US).contains(q)
                        && !pd.desc.toLowerCase(Locale.US).contains(q)) {
                    continue;
                }
                filtered.add(pd);
            }
            addPluginCategory(listBox, "Chat & Privacy", filtered,
                    "Anti Message Delete", "Anti Message Edit", "Anti Reaction Delete");
            addPluginCategory(listBox, "Nitro & Media", filtered,
                    "Nitro Emoji Spoof", "High Quality & Static Icons", "Custom Font");
            addPluginCategory(listBox, "Interface & Fun", filtered,
                    "Rainbow Colors", "Text & Role Colors", "Hide Gift Button",
                    "Hide Call & Invite Buttons", "Marquee Names");
            if (listBox.getChildCount() == 0) {
                TextView empty = HakecordTheme.makeText(this, "No matching plugins.", 13.5f,
                        HakecordTheme.TEXT_SECONDARY, false);
                empty.setGravity(Gravity.CENTER);
                empty.setPadding(0, dp(32), 0, 0);
                listBox.addView(empty);
            }
        };

        searchBox.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence s, int start, int count, int after) {}
            @Override public void onTextChanged(CharSequence s, int start, int before, int count) {}
            @Override public void afterTextChanged(Editable s) {
                pluginQuery = s == null ? "" : s.toString();
                renderRef[0].run();
            }
        });

        renderRef[0].run();

        View topBar = buildTopBar("Plugins", false, HakecordTheme.HakeGlyph.SEARCH, v -> {
            if (searchBox.getText() != null && searchBox.getText().length() > 0) {
                searchBox.setText("");
            } else {
                searchBox.requestFocus();
            }
        });
        return wrapInScrollPage(topBar, content);
    }

    private void setAllPluginsEnabled(boolean enabled, Runnable refresh) {
        Prefs.setString(PreferenceKeys.ANTI_DELETE_MODE, enabled ? "Block Delete" : "Off");
        Prefs.setString(PreferenceKeys.ANTI_EDIT_MODE, enabled ? "Show Edit" : "Off");
        Prefs.setBoolean(PreferenceKeys.HIDE_REACTION_DELETE, enabled);
        Prefs.setString(PreferenceKeys.EMOTE_MODE, enabled ? "Nitro Spoof" : "Off");
        Prefs.setBoolean(PreferenceKeys.COLOR_ANIMATE_MESSAGE, enabled);
        Prefs.setBoolean(PreferenceKeys.COLOR_ANIMATE_TYPING, enabled);
        Prefs.setString(PreferenceKeys.COLOR_MODE, enabled ? "Custom Colors" : "Default");
        Prefs.setBoolean(PreferenceKeys.REMOVE_GIFT_BUTTON, enabled);
        Prefs.setBoolean(PreferenceKeys.HIDE_CALL_BUTTONS, enabled);
        Prefs.setBoolean(PreferenceKeys.HIDE_INVITE_BUTTON, enabled);
        Prefs.setBoolean(PreferenceKeys.RESIZE_ICONS, enabled);
        Prefs.setBoolean(PreferenceKeys.MARQUEE_NAMES, enabled);
        markRestartNeeded();
        ToastUtil.customToast(this, enabled ? "Enabled all plugins" : "Disabled all plugins");
        refresh.run();
    }

    private void addPluginCategory(LinearLayout host, String headerTitle,
                                   List<PluginDef> pool, String... titles) {
        List<PluginDef> items = new ArrayList<>();
        for (String want : titles) {
            for (PluginDef pd : pool) {
                if (want.equals(pd.title)) {
                    items.add(pd);
                    break;
                }
            }
        }
        if (items.isEmpty()) return;
        host.addView(HakecordTheme.makeCategoryHeader(this, headerTitle));
        for (PluginDef pd : items) {
            host.addView(makeBetterDiscordPluginCard(headerTitle, pd));
        }
    }

    /**
     * BetterDiscord-inspired two-tone elevated plugin card: darker top header strip with icon,
     * title, ON/OFF status dot and vector 3D blue toggle; lighter body with description and
     * footer containing category label and tactile 3D Settings button.
     */
    private View makeBetterDiscordPluginCard(String category, PluginDef pd) {
        int cardRadius = Math.max(10, HakecordTheme.getCardRadiusDp() - 2);
        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(HakecordTheme.cardDrawable(
                this, HakecordTheme.getCardColor(), HakecordTheme.getCardBorderColor(), cardRadius));
        if (Build.VERSION.SDK_INT >= 21) {
            card.setClipToOutline(true);
            card.setElevation(dp(2));
        }

        // Darker header strip (matching BetterDiscord #202225 card header contrast)
        LinearLayout header = new LinearLayout(this);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setPadding(dp(12), dp(10), dp(12), dp(10));
        header.setBackgroundColor(HakecordTheme.darken(HakecordTheme.getCardColor(), 0.72f));

        View badge = HakecordTheme.iconBadge(this, pd.glyph,
                HakecordTheme.withAlpha(pd.color, 0x33), pd.color, 30);
        ((LinearLayout.LayoutParams) badge.getLayoutParams()).setMarginEnd(dp(10));
        header.addView(badge);

        LinearLayout titleWrap = new LinearLayout(this);
        titleWrap.setOrientation(LinearLayout.VERTICAL);
        titleWrap.addView(HakecordTheme.makeText(this, pd.title, 14.5f, Color.WHITE, true));
        final TextView stateTv = HakecordTheme.makeText(
                this, pd.enabled ? "ENABLED" : "DISABLED", 9.5f,
                pd.enabled ? HakecordTheme.SKY_HIGHLIGHT : HakecordTheme.TEXT_MUTED, true);
        stateTv.setLetterSpacing(0.06f);
        titleWrap.addView(stateTv);
        header.addView(titleWrap, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        HakecordTheme.HakeToggle toggle = new HakecordTheme.HakeToggle(this, pd.enabled);
        toggle.setOnToggleListener(checked -> {
            stateTv.setText(checked ? "ENABLED" : "DISABLED");
            stateTv.setTextColor(checked ? HakecordTheme.SKY_HIGHLIGHT : HakecordTheme.TEXT_MUTED);
            pd.onToggle.onChanged(checked);
        });
        header.addView(toggle);
        card.addView(header, HakecordTheme.matchWrap());

        // Subtle divider separating header strip from body
        View sep = new View(this);
        sep.setBackgroundColor(HakecordTheme.withAlpha(HakecordTheme.getCardBorderColor(), 0xaa));
        card.addView(sep, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 1));

        // Body with description
        LinearLayout body = new LinearLayout(this);
        body.setOrientation(LinearLayout.VERTICAL);
        body.setPadding(dp(14), dp(10), dp(14), dp(10));
        TextView d = HakecordTheme.makeText(this, pd.desc, 12.2f, HakecordTheme.TEXT_SECONDARY, false);
        body.addView(d, HakecordTheme.matchWrap());

        // Footer row
        LinearLayout footer = new LinearLayout(this);
        footer.setOrientation(LinearLayout.HORIZONTAL);
        footer.setGravity(Gravity.CENTER_VERTICAL);
        footer.setPadding(0, dp(pd.settingsClick != null ? 10 : 6), 0, 0);

        TextView meta = HakecordTheme.makeText(this, category, 11f, HakecordTheme.TEXT_MUTED, false);
        footer.addView(meta, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        if (pd.settingsClick != null) {
            TextView btn = HakecordTheme.makeButton3D(this, "Settings  \u203a",
                    0xff2568c9, 10f, 3f, 11.5f);
            btn.setPadding(dp(14), dp(5), dp(14), dp(8));
            btn.setOnClickListener(pd.settingsClick);
            footer.addView(btn);
        }
        body.addView(footer, HakecordTheme.matchWrap());
        card.addView(body, HakecordTheme.matchWrap());

        LinearLayout.LayoutParams lp = HakecordTheme.matchWrap();
        lp.bottomMargin = dp(11);
        card.setLayoutParams(lp);
        return card;
    }

    private List<PluginDef> collectPlugins() {
        List<PluginDef> list = new ArrayList<>();

        String delMode = Prefs.getString(PreferenceKeys.ANTI_DELETE_MODE, "Off");
        list.add(new PluginDef(
                "Anti Message Delete",
                "Keep deleted messages visible in red with (DELETED) tag.",
                HakecordTheme.HakeGlyph.SHIELD, 0xffd94862,
                delMode.startsWith("Block Delete"),
                on -> {
                    Prefs.setString(PreferenceKeys.ANTI_DELETE_MODE, on ? "Block Delete" : "Off");
                    markRestartNeeded();
                },
                v -> showChoiceDialog("Anti Message Delete",
                        new String[]{"Off", "Block Delete", "Block Delete + Log"},
                        delMode,
                        picked -> {
                            Prefs.setString(PreferenceKeys.ANTI_DELETE_MODE, picked);
                            markRestartNeeded();
                            showPage(PAGE_PLUGINS, false);
                        })
        ));

        String editMode = Prefs.getString(PreferenceKeys.ANTI_EDIT_MODE, "Off");
        list.add(new PluginDef(
                "Anti Message Edit",
                "Stack previous message revisions above edited messages.",
                HakecordTheme.HakeGlyph.CHAT, 0xff4b83f2,
                editMode.startsWith("Show Edit"),
                on -> {
                    Prefs.setString(PreferenceKeys.ANTI_EDIT_MODE, on ? "Show Edit" : "Off");
                    markRestartNeeded();
                },
                v -> showChoiceDialog("Anti Message Edit",
                        new String[]{"Off", "Show Edit", "Show Edit + Log"},
                        editMode,
                        picked -> {
                            Prefs.setString(PreferenceKeys.ANTI_EDIT_MODE, picked);
                            markRestartNeeded();
                            showPage(PAGE_PLUGINS, false);
                        })
        ));

        list.add(new PluginDef(
                "Anti Reaction Delete",
                "Preserve reactions removed by other users in chat.",
                HakecordTheme.HakeGlyph.SPARKLE, 0xff8b6eff,
                Prefs.getBoolean(PreferenceKeys.HIDE_REACTION_DELETE, false),
                on -> {
                    Prefs.setBoolean(PreferenceKeys.HIDE_REACTION_DELETE, on);
                    markRestartNeeded();
                },
                null
        ));

        String emoteMode = Prefs.getString(PreferenceKeys.EMOTE_MODE, "Off");
        list.add(new PluginDef(
                "Nitro Emoji Spoof",
                "Unlock picker perks and send custom/animated emotes as CDN URLs.",
                HakecordTheme.HakeGlyph.EMOTE, 0xffd9a72e,
                emoteMode.startsWith("Nitro Spoof") || emoteMode.equalsIgnoreCase("Old Nitro Spoof"),
                on -> {
                    Prefs.setString(PreferenceKeys.EMOTE_MODE, on ? "Nitro Spoof" : "Off");
                    markRestartNeeded();
                },
                v -> showPage(PAGE_EMOTES, true)
        ));

        list.add(new PluginDef(
                "Rainbow Colors",
                "Animate chat messages and the typing box with smooth rainbow colors.",
                HakecordTheme.HakeGlyph.SPARKLE, 0xffec6fb5,
                Prefs.getBoolean(PreferenceKeys.COLOR_ANIMATE_MESSAGE, false)
                        || Prefs.getBoolean(PreferenceKeys.COLOR_ANIMATE_TYPING, false),
                on -> {
                    Prefs.setBoolean(PreferenceKeys.COLOR_ANIMATE_MESSAGE, on);
                    Prefs.setBoolean(PreferenceKeys.COLOR_ANIMATE_TYPING, on);
                    markRestartNeeded();
                },
                v -> showRainbowDialog()
        ));

        String colorMode = Prefs.getString(PreferenceKeys.COLOR_MODE, "Default");
        list.add(new PluginDef(
                "Text & Role Colors",
                "Customize incoming, outgoing, author, and deleted text colors.",
                HakecordTheme.HakeGlyph.BRUSH, 0xff3b8de8,
                !"Default".equals(colorMode),
                on -> {
                    Prefs.setString(PreferenceKeys.COLOR_MODE, on ? "Custom Colors" : "Default");
                    markRestartNeeded();
                },
                v -> showTextColorsDialog()
        ));

        list.add(new PluginDef(
                "Custom Font",
                "Override Discord typography with bundled or custom TTF fonts.",
                HakecordTheme.HakeGlyph.CODE, 0xff2ad4c8,
                !CustomFont.DEFAULT_VALUE.equals(Prefs.getString(PreferenceKeys.CUSTOM_FONT, CustomFont.DEFAULT_VALUE)),
                on -> {
                    if (!on) {
                        Prefs.setString(PreferenceKeys.CUSTOM_FONT, CustomFont.DEFAULT_VALUE);
                        markRestartNeeded();
                    } else {
                        pickCustomFont();
                    }
                },
                v -> pickCustomFont()
        ));

        list.add(new PluginDef(
                "Hide Gift Button",
                "Remove the Nitro Gift button from the chat composer tray.",
                HakecordTheme.HakeGlyph.EYE, 0xff5865f2,
                Prefs.getBoolean(PreferenceKeys.REMOVE_GIFT_BUTTON, false),
                on -> {
                    Prefs.setBoolean(PreferenceKeys.REMOVE_GIFT_BUTTON, on);
                    markRestartNeeded();
                },
                null
        ));

        list.add(new PluginDef(
                "Hide Call & Invite Buttons",
                "Prevent accidental voice/video calls and invite button taps.",
                HakecordTheme.HakeGlyph.CLOSE, 0xfff28466,
                Prefs.getBoolean(PreferenceKeys.HIDE_CALL_BUTTONS, false)
                        || Prefs.getBoolean(PreferenceKeys.HIDE_INVITE_BUTTON, false),
                on -> {
                    Prefs.setBoolean(PreferenceKeys.HIDE_CALL_BUTTONS, on);
                    Prefs.setBoolean(PreferenceKeys.HIDE_INVITE_BUTTON, on);
                    markRestartNeeded();
                },
                null
        ));

        list.add(new PluginDef(
                "High Quality & Static Icons",
                "Load ?size=512 avatars/icons and optionally freeze animated avatars.",
                HakecordTheme.HakeGlyph.GEAR, 0xff42d6a4,
                Prefs.getBoolean(PreferenceKeys.RESIZE_ICONS, false),
                on -> {
                    Prefs.setBoolean(PreferenceKeys.RESIZE_ICONS, on);
                    markRestartNeeded();
                },
                v -> showIconTweaksDialog()
        ));

        list.add(new PluginDef(
                "Marquee Names",
                "Scroll long channel names and usernames smoothly.",
                HakecordTheme.HakeGlyph.CHEVRON, 0xff3a7bd5,
                Prefs.getBoolean(PreferenceKeys.MARQUEE_NAMES, false),
                on -> {
                    Prefs.setBoolean(PreferenceKeys.MARQUEE_NAMES, on);
                    markRestartNeeded();
                },
                null
        ));

        return list;
    }

    // ---------------------------------------------------------------------------------------
    // Page 4: Themes (Featured | My Themes | More)
    // ---------------------------------------------------------------------------------------

    private View buildThemesPage() {
        LinearLayout content = new LinearLayout(this);

        LinearLayout tabRow = new LinearLayout(this);
        tabRow.setOrientation(LinearLayout.HORIZONTAL);
        LinearLayout.LayoutParams tLp = HakecordTheme.matchWrap();
        tLp.bottomMargin = dp(14);
        content.addView(tabRow, tLp);

        LinearLayout cardList = new LinearLayout(this);
        cardList.setOrientation(LinearLayout.VERTICAL);
        content.addView(cardList, HakecordTheme.matchWrap());

        final Runnable[] renderRef = new Runnable[1];
        renderRef[0] = () -> {
            tabRow.removeAllViews();
            for (String tab : new String[]{"Featured", "My Themes", "More"}) {
                boolean active = tab.equals(themeTab);
                TextView pill = HakecordTheme.makeButton3D(
                        this, tab,
                        active ? HakecordTheme.getAccentColor() : 0xff2b395c,
                        12f, active ? 3.5f : 3f, 12.5f
                );
                pill.setPadding(dp(14), dp(7), dp(14), dp(10));
                pill.setOnClickListener(v -> {
                    themeTab = tab;
                    renderRef[0].run();
                });
                LinearLayout.LayoutParams pLp = HakecordTheme.wrapWrap();
                pLp.setMarginEnd(dp(8));
                tabRow.addView(pill, pLp);
            }

            cardList.removeAllViews();
            String current = HakecordTheme.getThemePreset();

            if ("Featured".equals(themeTab) || "More".equals(themeTab)) {
                cardList.addView(makeThemeCard(HakecordTheme.PRESET_HACKY_BLUE, "Hacky Blue",
                        "By Hakecord Team", "hake_theme_blue", 0xff1b4ed8, 0xff6eb6ff,
                        current.equals(HakecordTheme.PRESET_HACKY_BLUE), renderRef[0]));
                cardList.addView(makeThemeCard(HakecordTheme.PRESET_MIDNIGHT, "Midnight Vibes",
                        "By Community", "hake_theme_midnight", 0xff2b1b52, 0xff9b6bff,
                        current.equals(HakecordTheme.PRESET_MIDNIGHT), renderRef[0]));
                cardList.addView(makeThemeCard(HakecordTheme.PRESET_PASTEL, "Pastel Dream",
                        "By Community", "hake_theme_pastel", 0xffa5d8ff, 0xffffc8e2,
                        current.equals(HakecordTheme.PRESET_PASTEL), renderRef[0]));
                cardList.addView(makeThemeCard(HakecordTheme.PRESET_DARK_MATTER, "Dark Matter",
                        "By Community", "hake_theme_darkmatter", 0xff070a0f, 0xff2ad4c8,
                        current.equals(HakecordTheme.PRESET_DARK_MATTER), renderRef[0]));
                if ("More".equals(themeTab)) {
                    cardList.addView(makeThemeCard(HakecordTheme.PRESET_STOCK, "Stock Discord",
                            "By Discord", null, 0xff1e1f22, 0xff383a40,
                            current.equals(HakecordTheme.PRESET_STOCK), renderRef[0]));
                }
            } else {
                String path = Prefs.getString(PreferenceKeys.BACKGROUND_PATH, "");
                cardList.addView(makeThemeCard(HakecordTheme.PRESET_HACKY_BLUE,
                        path.isEmpty() ? "Active Wallpaper: Built-in" : "Custom Wallpaper",
                        path.isEmpty() ? "hake_background.png" : new File(path).getName(),
                        "hake_background", 0xff3b7bf6, 0xffa9dbff,
                        Prefs.getInt(PreferenceKeys.BACKGROUND_MODE, Background.MODE_OFF) == Background.MODE_FILE,
                        renderRef[0]));
                cardList.addView(makeToggleCard(
                        HakecordTheme.HakeGlyph.EYE, 0xff3b8de8,
                        "Blur Background Wallpaper",
                        "Improves chat text legibility over custom wallpapers.",
                        Prefs.getBoolean(PreferenceKeys.BACKGROUND_BLUR, false),
                        on -> {
                            Prefs.setBoolean(PreferenceKeys.BACKGROUND_BLUR, on);
                            markRestartNeeded();
                        },
                        null
                ));
            }
        };
        renderRef[0].run();

        // Bottom 3D "Pick Custom Wallpaper" button
        LinearLayout folderBtn = new LinearLayout(this);
        folderBtn.setOrientation(LinearLayout.HORIZONTAL);
        folderBtn.setGravity(Gravity.CENTER);
        folderBtn.setPadding(dp(16), dp(11), dp(16), dp(15));
        folderBtn.setBackground(HakecordTheme.button3D(
                this, 0xff3b5280, 0xff2b3d63, 0xff19253f, 14f, 4f));
        if (Build.VERSION.SDK_INT >= 21) {
            folderBtn.setStateListAnimator(null);
        }
        HakecordTheme.HakeGlyph folder = new HakecordTheme.HakeGlyph(
                this, HakecordTheme.HakeGlyph.FOLDER, 0xfff5c84c);
        LinearLayout.LayoutParams fIconLp = new LinearLayout.LayoutParams(dp(20), dp(20));
        fIconLp.setMarginEnd(dp(10));
        folderBtn.addView(folder, fIconLp);
        folderBtn.addView(HakecordTheme.makeText(this, "Pick Custom Wallpaper", 14f, Color.WHITE, true));
        folderBtn.setClickable(true);
        folderBtn.setFocusable(true);
        folderBtn.setOnClickListener(v -> pickWallpaper());
        LinearLayout.LayoutParams btnLp = HakecordTheme.matchWrap();
        btnLp.topMargin = dp(8);
        content.addView(folderBtn, btnLp);

        return wrapInScrollPage(
                buildTopBar("Themes", false, HakecordTheme.HakeGlyph.BRUSH,
                        v -> showPage(PAGE_APPEARANCE, true)),
                content
        );
    }

    private View makeThemeCard(String presetId, String title, String author, String thumbName,
                               int gradA, int gradB, boolean selected, Runnable refresh) {
        int accent = HakecordTheme.getAccentColor();
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(10), dp(10), dp(14), dp(10));
        row.setBackground(HakecordTheme.cardDrawable(
                this,
                selected ? HakecordTheme.withAlpha(accent, 0x28) : HakecordTheme.getCardColor(),
                selected ? accent : HakecordTheme.getCardBorderColor(),
                HakecordTheme.getCardRadiusDp()
        ));

        FrameLayout thumbBox = new FrameLayout(this);
        LinearLayout.LayoutParams tLp = new LinearLayout.LayoutParams(dp(96), dp(58));
        tLp.setMarginEnd(dp(14));
        thumbBox.setLayoutParams(tLp);
        thumbBox.setBackground(HakecordTheme.gradientCardDrawable(this, gradA, gradB, 0, 11f));
        if (Build.VERSION.SDK_INT >= 21) {
            thumbBox.setClipToOutline(true);
        }
        int thumbRes = thumbName != null ? HakecordTheme.resolveDrawable(this, thumbName) : 0;
        if (thumbRes != 0) {
            ImageView iv = new ImageView(this);
            iv.setImageResource(thumbRes);
            iv.setScaleType(ImageView.ScaleType.CENTER_CROP);
            thumbBox.addView(iv, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        }
        row.addView(thumbBox);

        LinearLayout textCol = new LinearLayout(this);
        textCol.setOrientation(LinearLayout.VERTICAL);
        textCol.addView(HakecordTheme.makeText(this, title, 15f, Color.WHITE, true));
        TextView by = HakecordTheme.makeText(this, author, 12f, HakecordTheme.TEXT_SECONDARY, false);
        by.setPadding(0, dp(2), 0, 0);
        textCol.addView(by);
        row.addView(textCol, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        View.OnClickListener apply = v -> {
            Prefs.setString(HakecordTheme.KEY_THEME_PRESET, presetId);
            // Clear CSS overrides so the chosen theme preset takes full effect
            Prefs.setInt(HakecordTheme.KEY_CUSTOM_CSS_BG, 0);
            Prefs.setInt(HakecordTheme.KEY_CUSTOM_CSS_SURFACE, 0);
            Prefs.setInt(HakecordTheme.KEY_CUSTOM_CSS_ACCENT, 0);
            Prefs.setInt(HakecordTheme.KEY_ACCENT_COLOR, 0);
            if (HakecordTheme.PRESET_STOCK.equals(presetId)) {
                Prefs.setInt(PreferenceKeys.BACKGROUND_MODE, Background.MODE_OFF);
            } else if (HakecordTheme.PRESET_HACKY_BLUE.equals(presetId)) {
                Prefs.setInt(PreferenceKeys.BACKGROUND_MODE, Background.MODE_FILE);
                Prefs.setString(PreferenceKeys.BACKGROUND_PATH, HakeRNHooks.BUILTIN_HAKE_BG);
            } else {
                Prefs.setInt(PreferenceKeys.BACKGROUND_MODE, Background.MODE_COLOR);
                Prefs.setInt(PreferenceKeys.BACKGROUND_COLOR, HakecordTheme.getCanvasColor());
            }
            markRestartNeeded();
            ToastUtil.customToast(this, "Applied " + title);
            showPage(PAGE_THEMES, false);
        };

        if (selected) {
            FrameLayout checkCircle = new FrameLayout(this);
            checkCircle.setBackground(HakecordTheme.cardDrawable(this, accent, 0, 999f));
            checkCircle.addView(new HakecordTheme.HakeGlyph(this, HakecordTheme.HakeGlyph.CHECK, Color.WHITE),
                    new FrameLayout.LayoutParams(dp(18), dp(18), Gravity.CENTER));
            row.addView(checkCircle, new LinearLayout.LayoutParams(dp(32), dp(32)));
        } else {
            TextView applyBtn = HakecordTheme.makeButton3D(this, "Apply", accent, 11f, 3.5f, 12.5f);
            applyBtn.setPadding(dp(15), dp(6), dp(15), dp(10));
            applyBtn.setOnClickListener(apply);
            row.addView(applyBtn);
        }
        row.setClickable(true);
        row.setOnClickListener(apply);

        LinearLayout.LayoutParams lp = HakecordTheme.matchWrap();
        lp.bottomMargin = dp(10);
        row.setLayoutParams(lp);
        return row;
    }

    // ---------------------------------------------------------------------------------------
    // Page 5: Custom CSS (mapped natively into HakeRNHooks)
    // ---------------------------------------------------------------------------------------

    private View buildCssPage() {
        LinearLayout content = new LinearLayout(this);

        // Warning callout card
        LinearLayout warn = new LinearLayout(this);
        warn.setOrientation(LinearLayout.HORIZONTAL);
        warn.setGravity(Gravity.CENTER_VERTICAL);
        warn.setPadding(dp(14), dp(12), dp(14), dp(12));
        warn.setBackground(HakecordTheme.cardDrawable(
                this, HakecordTheme.getCardColor(), HakecordTheme.getCardBorderColor(), 14f));
        View infoBadge = HakecordTheme.iconBadge(
                this, HakecordTheme.HakeGlyph.INFO, 0x336eb6ff, HakecordTheme.SKY_HIGHLIGHT, 28);
        ((LinearLayout.LayoutParams) infoBadge.getLayoutParams()).setMarginEnd(dp(12));
        warn.addView(infoBadge);
        warn.addView(HakecordTheme.makeText(this,
                "Be careful! Tokens (--accent, --background, --surface, border-radius) apply natively to Discord 359.",
                12.5f, HakecordTheme.TEXT_SECONDARY, false),
                new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        LinearLayout.LayoutParams wLp = HakecordTheme.matchWrap();
        wLp.bottomMargin = dp(12);
        content.addView(warn, wLp);

        // Editor box with line numbers
        LinearLayout editorCard = new LinearLayout(this);
        editorCard.setOrientation(LinearLayout.HORIZONTAL);
        editorCard.setPadding(dp(10), dp(12), dp(12), dp(12));
        editorCard.setBackground(HakecordTheme.cardDrawable(
                this, 0xff10182b, HakecordTheme.getCardBorderColor(), 16f));

        final TextView lineNums = HakecordTheme.makeText(this, "1\n2\n3\n4\n5\n6\n7\n8",
                13.5f, HakecordTheme.TEXT_MUTED, false);
        lineNums.setTypeface(Typeface.MONOSPACE);
        lineNums.setGravity(Gravity.END);
        lineNums.setLineSpacing(0f, 1.35f);
        lineNums.setPadding(dp(4), dp(2), dp(10), dp(2));
        editorCard.addView(lineNums, HakecordTheme.wrapWrap());

        final EditText editor = new EditText(this);
        editor.setBackground(null);
        editor.setTextColor(0xffe6edf7);
        editor.setTypeface(Typeface.MONOSPACE);
        editor.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.5f);
        editor.setLineSpacing(0f, 1.35f);
        editor.setGravity(Gravity.TOP | Gravity.START);
        editor.setMinLines(10);
        editor.setPadding(0, dp(2), 0, dp(2));
        String savedCss = Prefs.getString(HakecordTheme.KEY_CUSTOM_CSS, HakecordTheme.DEFAULT_CUSTOM_CSS);
        editor.setText(highlightCss(savedCss));

        editor.addTextChangedListener(new TextWatcher() {
            private boolean updating;
            @Override public void beforeTextChanged(CharSequence s, int start, int count, int after) {}
            @Override public void onTextChanged(CharSequence s, int start, int before, int count) {}
            @Override public void afterTextChanged(Editable s) {
                if (updating || s == null) return;
                updating = true;
                int lines = Math.max(1, s.toString().split("\n", -1).length);
                StringBuilder nb = new StringBuilder();
                for (int i = 1; i <= lines; i++) {
                    if (i > 1) nb.append('\n');
                    nb.append(i);
                }
                lineNums.setText(nb.toString());
                updating = false;
            }
        });
        editorCard.addView(editor, new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        LinearLayout.LayoutParams eLp = HakecordTheme.matchWrap();
        eLp.bottomMargin = dp(14);
        content.addView(editorCard, eLp);

        // Split action buttons: Preview | Apply
        LinearLayout actions = new LinearLayout(this);
        actions.setOrientation(LinearLayout.HORIZONTAL);

        LinearLayout previewBtn = new LinearLayout(this);
        previewBtn.setOrientation(LinearLayout.HORIZONTAL);
        previewBtn.setGravity(Gravity.CENTER);
        previewBtn.setPadding(dp(16), dp(11), dp(16), dp(15));
        previewBtn.setBackground(HakecordTheme.button3D(
                this, 0xff40547f, 0xff314163, 0xff1e2940, 14f, 4f));
        if (Build.VERSION.SDK_INT >= 21) {
            previewBtn.setStateListAnimator(null);
        }
        HakecordTheme.HakeGlyph eye = new HakecordTheme.HakeGlyph(this, HakecordTheme.HakeGlyph.EYE, Color.WHITE);
        LinearLayout.LayoutParams eIconLp = new LinearLayout.LayoutParams(dp(18), dp(18));
        eIconLp.setMarginEnd(dp(8));
        previewBtn.addView(eye, eIconLp);
        previewBtn.addView(HakecordTheme.makeText(this, "Preview", 14.5f, Color.WHITE, true));
        previewBtn.setClickable(true);
        previewBtn.setFocusable(true);
        previewBtn.setOnClickListener(v -> {
            String raw = editor.getText().toString();
            editor.setText(highlightCss(raw));
            int a = HakecordTheme.parseCssColor(raw, "--accent");
            int b = HakecordTheme.parseCssColor(raw, "--background");
            if (b != 0) root.setBackgroundColor(b | 0xff000000);
            ToastUtil.customToast(this, a != 0 || b != 0
                    ? "Preview updated" : "No valid tokens found");
        });
        LinearLayout.LayoutParams pLp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        pLp.setMarginEnd(dp(8));
        actions.addView(previewBtn, pLp);

        int cssAccent = HakecordTheme.getAccentColor();
        LinearLayout applyBtn = new LinearLayout(this);
        applyBtn.setOrientation(LinearLayout.HORIZONTAL);
        applyBtn.setGravity(Gravity.CENTER);
        applyBtn.setPadding(dp(16), dp(11), dp(16), dp(15));
        applyBtn.setBackground(HakecordTheme.button3D(
                this,
                HakecordTheme.lighten(cssAccent, 1.12f),
                cssAccent,
                HakecordTheme.darken(cssAccent, 0.68f),
                14f, 4f));
        if (Build.VERSION.SDK_INT >= 21) {
            applyBtn.setStateListAnimator(null);
        }
        HakecordTheme.HakeGlyph chk = new HakecordTheme.HakeGlyph(this, HakecordTheme.HakeGlyph.CHECK, Color.WHITE);
        LinearLayout.LayoutParams cIconLp = new LinearLayout.LayoutParams(dp(18), dp(18));
        cIconLp.setMarginEnd(dp(8));
        applyBtn.addView(chk, cIconLp);
        applyBtn.addView(HakecordTheme.makeText(this, "Apply", 14.5f, Color.WHITE, true));
        applyBtn.setClickable(true);
        applyBtn.setFocusable(true);
        applyBtn.setOnClickListener(v -> {
            String raw = editor.getText().toString();
            boolean ok = HakecordTheme.applyCustomCss(raw, true);
            markRestartNeeded();
            ToastUtil.customToast(this, ok ? "Custom CSS applied!" : "Saved (no matching tokens)");
            showPage(PAGE_CSS, false);
        });
        actions.addView(applyBtn, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        content.addView(actions, HakecordTheme.matchWrap());

        return wrapInScrollPage(buildTopBar("Custom CSS", false, HakecordTheme.HakeGlyph.CODE, null), content);
    }

    private static CharSequence highlightCss(String raw) {
        SpannableString ss = new SpannableString(raw);
        Matcher keys = Pattern.compile("(--[a-z-]+|border-radius|color|background)").matcher(raw);
        while (keys.find()) {
            ss.setSpan(new ForegroundColorSpan(0xff7ec8ff), keys.start(), keys.end(),
                    Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        }
        Matcher hex = Pattern.compile("#[0-9a-fA-F]{6,8}").matcher(raw);
        while (hex.find()) {
            ss.setSpan(new ForegroundColorSpan(0xfff5c84c), hex.start(), hex.end(),
                    Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        }
        Matcher nums = Pattern.compile("\\b\\d+px\\b").matcher(raw);
        while (nums.find()) {
            ss.setSpan(new ForegroundColorSpan(0xff97f2c3), nums.start(), nums.end(),
                    Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        }
        return ss;
    }

    // ---------------------------------------------------------------------------------------
    // Page 6: Appearance (Accent Swatches, App Icon, Transparency/Blur, Rounded Corners)
    // ---------------------------------------------------------------------------------------

    private View buildAppearancePage() {
        LinearLayout content = new LinearLayout(this);

        // Accent Color swatches card
        content.addView(makeSectionLabel("Accent Color"));
        LinearLayout swatchCard = new LinearLayout(this);
        swatchCard.setOrientation(LinearLayout.VERTICAL);
        swatchCard.setPadding(dp(12), dp(14), dp(12), dp(14));
        swatchCard.setBackground(HakecordTheme.cardDrawable(
                this, HakecordTheme.getCardColor(), HakecordTheme.getCardBorderColor(),
                HakecordTheme.getCardRadiusDp()));

        HorizontalScrollView hsv = new HorizontalScrollView(this);
        hsv.setHorizontalScrollBarEnabled(false);
        LinearLayout swatches = new LinearLayout(this);
        swatches.setOrientation(LinearLayout.HORIZONTAL);
        int curAccent = HakecordTheme.getAccentColor();
        for (int color : HakecordTheme.ACCENT_SWATCHES) {
            boolean sel = (color & 0x00ffffff) == (curAccent & 0x00ffffff);
            FrameLayout ring = new FrameLayout(this);
            if (sel) {
                ring.setBackground(HakecordTheme.cardDrawable(this, Color.TRANSPARENT, Color.WHITE, 999f));
                ring.setPadding(dp(3), dp(3), dp(3), dp(3));
            } else {
                ring.setPadding(dp(3), dp(3), dp(3), dp(3));
            }
            View dot = new View(this);
            dot.setBackground(HakecordTheme.cardDrawable(this, color, 0, 999f));
            ring.addView(dot, new FrameLayout.LayoutParams(dp(34), dp(34), Gravity.CENTER));
            ring.setClickable(true);
            ring.setOnClickListener(v -> {
                Prefs.setInt(HakecordTheme.KEY_ACCENT_COLOR, color);
                Prefs.setInt(HakecordTheme.KEY_CUSTOM_CSS_ACCENT, 0);
                markRestartNeeded();
                showPage(PAGE_APPEARANCE, false);
            });
            LinearLayout.LayoutParams dLp = new LinearLayout.LayoutParams(dp(40), dp(40));
            dLp.setMarginEnd(dp(10));
            swatches.addView(ring, dLp);
        }
        hsv.addView(swatches);
        swatchCard.addView(hsv, HakecordTheme.matchWrap());
        LinearLayout.LayoutParams scLp = HakecordTheme.matchWrap();
        scLp.bottomMargin = dp(10);
        content.addView(swatchCard, scLp);

        // App Icon selector (uses real manifest activity-aliases!)
        content.addView(makeSectionLabel("App Icon"));
        LinearLayout iconRow = new LinearLayout(this);
        iconRow.setOrientation(LinearLayout.HORIZONTAL);
        iconRow.setGravity(Gravity.CENTER_VERTICAL);
        String activeAlias = getActiveLauncherAlias();
        for (int i = 0; i < APP_ICON_ALIASES.length; i++) {
            final String alias = APP_ICON_ALIASES[i];
            final String label = APP_ICON_LABELS[i];
            boolean sel = alias.equals(activeAlias);

            LinearLayout tile = new LinearLayout(this);
            tile.setOrientation(LinearLayout.VERTICAL);
            tile.setGravity(Gravity.CENTER);
            tile.setPadding(dp(8), dp(10), dp(8), dp(8));
            tile.setBackground(HakecordTheme.rippleCard(
                    this,
                    sel ? HakecordTheme.withAlpha(HakecordTheme.getAccentColor(), 0x35) : HakecordTheme.getCardColor(),
                    sel ? HakecordTheme.getAccentColor() : HakecordTheme.getCardBorderColor(),
                    14f
            ));
            int[] glyphs = {
                    HakecordTheme.HakeGlyph.CROWN,
                    HakecordTheme.HakeGlyph.SPARKLE,
                    HakecordTheme.HakeGlyph.BRUSH,
                    HakecordTheme.HakeGlyph.PUZZLE,
                    HakecordTheme.HakeGlyph.EMOTE
            };
            tile.addView(new HakecordTheme.HakeGlyph(this, glyphs[i],
                    sel ? Color.WHITE : HakecordTheme.TEXT_SECONDARY),
                    new LinearLayout.LayoutParams(dp(26), dp(26)));
            TextView lbl = HakecordTheme.makeText(this, label, 10.5f,
                    sel ? Color.WHITE : HakecordTheme.TEXT_SECONDARY, sel);
            lbl.setPadding(0, dp(4), 0, 0);
            tile.addView(lbl);
            tile.setClickable(true);
            tile.setOnClickListener(v -> {
                if (alias.equals(activeAlias)) {
                    ToastUtil.customToast(this, label + " icon is already active");
                    return;
                }
                Dialogs.newBuilder(this)
                        .setTitle("Switch App Icon?")
                        .setMessage("Change the launcher icon to " + label + "? Some launchers (like MIUI) may briefly close or refresh Hakecord when updating the icon.")
                        .setNegativeButton("Cancel")
                        .setPositiveButton("Switch", (d, w) -> {
                            boolean ok = switchLauncherAlias(alias);
                            ToastUtil.customToast(this, ok
                                    ? "App icon set to " + label
                                    : "Could not switch icon on this device");
                            pageHost.postDelayed(() -> showPage(PAGE_APPEARANCE, false), 120L);
                        })
                        .showSafely();
            });
            LinearLayout.LayoutParams tlLp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            if (i < APP_ICON_ALIASES.length - 1) tlLp.setMarginEnd(dp(6));
            iconRow.addView(tile, tlLp);
        }
        LinearLayout.LayoutParams irLp = HakecordTheme.matchWrap();
        irLp.bottomMargin = dp(12);
        content.addView(iconRow, irLp);

        // Opacity / transparency slider
        content.addView(makeSectionLabel("Background Opacity"));
        LinearLayout sliderCard = new LinearLayout(this);
        sliderCard.setOrientation(LinearLayout.VERTICAL);
        sliderCard.setPadding(dp(16), dp(14), dp(16), dp(14));
        sliderCard.setBackground(HakecordTheme.cardDrawable(
                this, HakecordTheme.getCardColor(), HakecordTheme.getCardBorderColor(),
                HakecordTheme.getCardRadiusDp()));

        int curOpacity = Prefs.getInt(HakecordTheme.KEY_BG_OPACITY, 80);
        final TextView pctTv = HakecordTheme.makeText(this, curOpacity + "%", 14f, Color.WHITE, true);
        LinearLayout sTop = new LinearLayout(this);
        sTop.setOrientation(LinearLayout.HORIZONTAL);
        sTop.addView(HakecordTheme.makeText(this, "Scrim / Surface Transparency", 13.5f,
                HakecordTheme.TEXT_SECONDARY, false),
                new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        sTop.addView(pctTv);
        sliderCard.addView(sTop, HakecordTheme.matchWrap());

        SeekBar sb = new SeekBar(this);
        sb.setMax(100);
        sb.setProgress(curOpacity);
        if (Build.VERSION.SDK_INT >= 21) {
            try {
                sb.setProgressTintList(android.content.res.ColorStateList.valueOf(HakecordTheme.getAccentColor()));
                sb.setThumbTintList(android.content.res.ColorStateList.valueOf(Color.WHITE));
            } catch (Throwable t) {
                LogUtils.log(TAG, "SeekBar tint failed", t);
            }
        }
        sb.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                pctTv.setText(progress + "%");
                if (fromUser) {
                    Prefs.setInt(HakecordTheme.KEY_BG_OPACITY, progress);
                }
            }
            @Override public void onStartTrackingTouch(SeekBar seekBar) {}
            @Override public void onStopTrackingTouch(SeekBar seekBar) {
                markRestartNeeded();
            }
        });
        LinearLayout.LayoutParams sbLp = HakecordTheme.matchWrap();
        sbLp.topMargin = dp(8);
        sliderCard.addView(sb, sbLp);
        LinearLayout.LayoutParams slLp = HakecordTheme.matchWrap();
        slLp.bottomMargin = dp(12);
        content.addView(sliderCard, slLp);

        // Rounded corners toggle (synced with square.pics!)
        content.addView(makeToggleCard(
                HakecordTheme.HakeGlyph.BRUSH, HakecordTheme.getAccentColor(),
                "Rounded Corners",
                "Keep rounded avatars, images, and cards throughout Hakecord.",
                Prefs.getBoolean(HakecordTheme.KEY_ROUNDED_CORNERS, true),
                on -> {
                    Prefs.setBoolean(HakecordTheme.KEY_ROUNDED_CORNERS, on);
                    Prefs.setBoolean(PreferenceKeys.SQUARE_PICTURES, !on);
                    markRestartNeeded();
                    pageHost.postDelayed(() -> showPage(PAGE_APPEARANCE, false), 190L);
                },
                null
        ));

        return wrapInScrollPage(buildTopBar("Appearance", false, 0, null), content);
    }

    private String getActiveLauncherAlias() {
        try {
            String saved = Prefs.getString("hake.app.icon.alias", null);
            if (saved != null) {
                for (String alias : APP_ICON_ALIASES) {
                    if (alias.equals(saved)) {
                        return saved;
                    }
                }
            }
            PackageManager pm = getPackageManager();
            String pkg = getPackageName();
            for (String alias : APP_ICON_ALIASES) {
                int state = pm.getComponentEnabledSetting(new ComponentName(pkg, alias));
                if (state == PackageManager.COMPONENT_ENABLED_STATE_ENABLED) {
                    return alias;
                }
            }
        } catch (Throwable t) {
            LogUtils.log(TAG, "getActiveLauncherAlias failed", t);
        }
        return APP_ICON_ALIASES[0];
    }

    private boolean switchLauncherAlias(String targetAlias) {
        try {
            PackageManager pm = getPackageManager();
            String pkg = getPackageName();
            // Always enable target FIRST so the package never briefly has 0 launcher aliases
            pm.setComponentEnabledSetting(
                    new ComponentName(pkg, targetAlias),
                    PackageManager.COMPONENT_ENABLED_STATE_ENABLED,
                    PackageManager.DONT_KILL_APP);
            Prefs.setString("hake.app.icon.alias", targetAlias);
            for (String alias : APP_ICON_ALIASES) {
                if (alias.equals(targetAlias)) continue;
                ComponentName cn = new ComponentName(pkg, alias);
                if (pm.getComponentEnabledSetting(cn) != PackageManager.COMPONENT_ENABLED_STATE_DISABLED) {
                    pm.setComponentEnabledSetting(
                            cn,
                            PackageManager.COMPONENT_ENABLED_STATE_DISABLED,
                            PackageManager.DONT_KILL_APP);
                }
            }
            return true;
        } catch (Throwable t) {
            LogUtils.log(TAG, "switchLauncherAlias failed", t);
            return false;
        }
    }

    // ---------------------------------------------------------------------------------------
    // Page 7: Emotes
    // ---------------------------------------------------------------------------------------

    private View buildEmotesPage() {
        LinearLayout content = new LinearLayout(this);

        content.addView(makeToggleCard(
                HakecordTheme.HakeGlyph.EMOTE, 0xffd9a72e,
                "Nitro Sticker Spoof",
                "Send locked stickers as CDN image URLs when clicked.",
                Prefs.getBoolean(PreferenceKeys.STICKER_SPOOF, true),
                on -> {
                    Prefs.setBoolean(PreferenceKeys.STICKER_SPOOF, on);
                    markRestartNeeded();
                },
                null
        ));

        content.addView(makeSectionLabel("Emote Mode"));
        String curMode = Prefs.getString(PreferenceKeys.EMOTE_MODE, "Off");
        String[][] modes = {
                {"Nitro Spoof", "Converts locked static & animated emotes to 48px CDN URLs."},
                {"Nitro Spoof (Bigger Emotes)", "Converts locked emotes to 64px CDN URLs."},
                {"Nitro Spoof (Full Size)", "Full resolution PNG/GIF URLs without size cap."},
                {"Old Nitro Spoof", "Legacy zero-width format (visible only to Hakecord/CTC)."},
                {"Hide Locked Emotes", "Hides emojis you don't have Nitro for."},
                {"Off", "Default Discord behavior (use if you own real Nitro)."}
        };
        for (String[] m : modes) {
            boolean sel = m[0].equalsIgnoreCase(curMode);
            LinearLayout row = new LinearLayout(this);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setPadding(dp(14), dp(12), dp(14), dp(12));
            row.setBackground(HakecordTheme.rippleCard(
                    this,
                    sel ? HakecordTheme.withAlpha(HakecordTheme.getAccentColor(), 0x28) : HakecordTheme.getCardColor(),
                    sel ? HakecordTheme.getAccentColor() : HakecordTheme.getCardBorderColor(),
                    14f
            ));
            LinearLayout col = new LinearLayout(this);
            col.setOrientation(LinearLayout.VERTICAL);
            col.addView(HakecordTheme.makeText(this, m[0], 14.5f, Color.WHITE, true));
            TextView d = HakecordTheme.makeText(this, m[1], 12f, HakecordTheme.TEXT_SECONDARY, false);
            d.setPadding(0, dp(2), 0, 0);
            col.addView(d);
            row.addView(col, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            if (sel) {
                row.addView(new HakecordTheme.HakeGlyph(this, HakecordTheme.HakeGlyph.CHECK,
                        HakecordTheme.getAccentColor()), new LinearLayout.LayoutParams(dp(20), dp(20)));
            }
            row.setClickable(true);
            row.setOnClickListener(v -> {
                Prefs.setString(PreferenceKeys.EMOTE_MODE, m[0]);
                markRestartNeeded();
                ToastUtil.customToast(this, "Emote mode: " + m[0]);
                showPage(PAGE_EMOTES, false);
            });
            LinearLayout.LayoutParams rLp = HakecordTheme.matchWrap();
            rLp.bottomMargin = dp(8);
            content.addView(row, rLp);
        }

        return wrapInScrollPage(buildTopBar("Emotes", false, 0, null), content);
    }

    // ---------------------------------------------------------------------------------------
    // Page 8: About
    // ---------------------------------------------------------------------------------------

    private View buildAboutPage() {
        LinearLayout content = new LinearLayout(this);
        content.setGravity(Gravity.CENTER_HORIZONTAL);

        int iconSize = dp(88);
        FrameLayout iconBox = new FrameLayout(this);
        LinearLayout.LayoutParams iLp = new LinearLayout.LayoutParams(iconSize, iconSize);
        iLp.topMargin = dp(10);
        iLp.bottomMargin = dp(12);
        iconBox.setLayoutParams(iLp);
        iconBox.setBackground(HakecordTheme.gradientCardDrawable(this, 0xff3b7bf6, 0xff67b7ff, 0, 22f));
        if (Build.VERSION.SDK_INT >= 21) {
            iconBox.setClipToOutline(true);
            iconBox.setElevation(dp(4));
        }
        int aboutRes = getResources().getIdentifier("ic_logo_square", "mipmap", getPackageName());
        if (aboutRes == 0) aboutRes = HakecordTheme.resolveDrawable(this, "hake_orig_logo");
        if (aboutRes == 0) aboutRes = HakecordTheme.resolveDrawable(this, "hake_about_icon");
        if (aboutRes != 0) {
            ImageView iv = new ImageView(this);
            iv.setImageResource(aboutRes);
            iv.setScaleType(ImageView.ScaleType.FIT_CENTER);
            iconBox.addView(iv, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        }
        content.addView(iconBox);

        TextView appName = HakecordTheme.makeText(this, "Hakecord", 22f, Color.WHITE, true);
        content.addView(appName);
        TextView ver = HakecordTheme.makeText(this, "v1.0.0 \u00b7 Discord 359.24", 13f,
                HakecordTheme.SKY_HIGHLIGHT, true);
        ver.setPadding(0, dp(2), 0, dp(4));
        content.addView(ver);
        TextView desc = HakecordTheme.makeText(this,
                "A powerful and customizable Discord modification.", 13f,
                HakecordTheme.TEXT_SECONDARY, false);
        desc.setGravity(Gravity.CENTER);
        desc.setPadding(dp(16), 0, dp(16), dp(18));
        content.addView(desc);

        content.addView(makeExternalRow(HakecordTheme.HakeGlyph.CODE, "GitHub",
                v -> openUrl(GITHUB_URL)));
        content.addView(makeExternalRow(HakecordTheme.HakeGlyph.CHAT, "Releases & Test Builds",
                v -> openUrl(RELEASES_URL)));
        content.addView(makeExternalRow(HakecordTheme.HakeGlyph.SPARKLE, "Report Bug / Feature Request",
                v -> openUrl(ISSUES_URL)));
        content.addView(makeExternalRow(HakecordTheme.HakeGlyph.INFO, "Patch Notes",
                v -> Dialogs.basicAlert(this, "Hakecord 1.0.0 (Discord 359.24)",
                        "• Integrated Hakecord Settings card directly inside Discord User Settings.\n"
                                + "• Full redesigned Hub, Core, Plugins, Themes, Custom CSS, Appearance, Emotes & About screens.\n"
                                + "• Deleted message red text & rainbow spans on MessageContentView & PreparedLayoutTextView.\n"
                                + "• Nitro perk bitmask spoof + CDN animated emoji/sticker fallback.\n"
                                + "• Anti Reaction Delete, custom fonts, background presets & button hiding.")));

        return wrapInScrollPage(buildTopBar("About", false, 0, null), content);
    }

    private View makeExternalRow(int glyph, String label, View.OnClickListener onClick) {
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(16), dp(14), dp(16), dp(14));
        row.setBackground(HakecordTheme.rippleCard(
                this, HakecordTheme.getCardColor(), HakecordTheme.getCardBorderColor(), 14f));
        HakecordTheme.HakeGlyph left = new HakecordTheme.HakeGlyph(this, glyph, Color.WHITE);
        LinearLayout.LayoutParams lLp = new LinearLayout.LayoutParams(dp(20), dp(20));
        lLp.setMarginEnd(dp(14));
        row.addView(left, lLp);
        row.addView(HakecordTheme.makeText(this, label, 15f, Color.WHITE, true),
                new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        row.addView(new HakecordTheme.HakeGlyph(this, HakecordTheme.HakeGlyph.EXTERNAL,
                HakecordTheme.TEXT_SECONDARY), new LinearLayout.LayoutParams(dp(18), dp(18)));
        row.setClickable(true);
        row.setOnClickListener(onClick);
        LinearLayout.LayoutParams lp = HakecordTheme.matchWrap();
        lp.bottomMargin = dp(10);
        row.setLayoutParams(lp);
        return row;
    }

    // ---------------------------------------------------------------------------------------
    // Helpers & Dialogs
    // ---------------------------------------------------------------------------------------

    private interface StringCallback {
        void onPick(String value);
    }

    private void showChoiceDialog(String title, String[] options, String current, StringCallback cb) {
        int checked = 0;
        for (int i = 0; i < options.length; i++) {
            if (options[i].equalsIgnoreCase(current)) checked = i;
        }
        Dialogs.newBuilder(this)
                .setTitle(title)
                .setSingleChoiceItems(options, checked, (d, which) -> {
                    d.dismiss();
                    cb.onPick(options[which]);
                })
                .setNegativeButton("Cancel")
                .showSafely();
    }

    private void showRainbowDialog() {
        String[] items = {
                "Toggle Rainbow Messages (" + (Prefs.getBoolean(PreferenceKeys.COLOR_ANIMATE_MESSAGE, false) ? "ON" : "OFF") + ")",
                "Toggle Rainbow Typing Box (" + (Prefs.getBoolean(PreferenceKeys.COLOR_ANIMATE_TYPING, false) ? "ON" : "OFF") + ")",
                "Speed: Slowest", "Speed: Normal", "Speed: Fast", "Speed: Fastest"
        };
        Dialogs.newBuilder(this)
                .setTitle("Rainbow Settings")
                .setItems(items, (d, which) -> {
                    if (which == 0) Prefs.setBoolean(PreferenceKeys.COLOR_ANIMATE_MESSAGE,
                            !Prefs.getBoolean(PreferenceKeys.COLOR_ANIMATE_MESSAGE, false));
                    else if (which == 1) Prefs.setBoolean(PreferenceKeys.COLOR_ANIMATE_TYPING,
                            !Prefs.getBoolean(PreferenceKeys.COLOR_ANIMATE_TYPING, false));
                    else if (which == 2) Prefs.setInt(PreferenceKeys.RAINBOW_CYCLE_SPEED, 0);
                    else if (which == 3) Prefs.setInt(PreferenceKeys.RAINBOW_CYCLE_SPEED, 2);
                    else if (which == 4) Prefs.setInt(PreferenceKeys.RAINBOW_CYCLE_SPEED, 3);
                    else if (which == 5) Prefs.setInt(PreferenceKeys.RAINBOW_CYCLE_SPEED, 4);
                    markRestartNeeded();
                    showPage(PAGE_PLUGINS, false);
                })
                .setPositiveButton("Done")
                .showSafely();
    }

    private void showTextColorsDialog() {
        String[] items = {
                "Mode: Default",
                "Mode: Custom Colors",
                "Mode: Match Role Color",
                "Pick Incoming Text Color",
                "Pick Outgoing Text Color",
                "Pick Deleted Message Color",
                "Toggle Custom Name Colors (" + (Prefs.getBoolean(PreferenceKeys.COLOR_AUTHORS_ENABLE, false) ? "ON" : "OFF") + ")"
        };
        Dialogs.newBuilder(this)
                .setTitle("Text & Role Colors")
                .setItems(items, (d, which) -> {
                    if (which == 0) { Prefs.setString(PreferenceKeys.COLOR_MODE, "Default"); markRestartNeeded(); }
                    else if (which == 1) { Prefs.setString(PreferenceKeys.COLOR_MODE, "Custom Colors"); markRestartNeeded(); }
                    else if (which == 2) { Prefs.setString(PreferenceKeys.COLOR_MODE, "Match Role Color"); markRestartNeeded(); }
                    else if (which == 3) openColorPicker("Incoming Text Color", PreferenceKeys.COLOR_TEXT_INCOMING, Color.WHITE);
                    else if (which == 4) openColorPicker("Outgoing Text Color", PreferenceKeys.COLOR_TEXT_OUTGOING, Color.WHITE);
                    else if (which == 5) openColorPicker("Deleted Message Color", PreferenceKeys.COLOR_DELETED_MESSAGE, 0xffe00404);
                    else if (which == 6) {
                        Prefs.setBoolean(PreferenceKeys.COLOR_AUTHORS_ENABLE,
                                !Prefs.getBoolean(PreferenceKeys.COLOR_AUTHORS_ENABLE, false));
                        markRestartNeeded();
                    }
                    showPage(PAGE_PLUGINS, false);
                })
                .setPositiveButton("Done")
                .showSafely();
    }

    private void showIconTweaksDialog() {
        String[] items = {
                "High Quality Icons (?size=512): " + (Prefs.getBoolean(PreferenceKeys.RESIZE_ICONS, false) ? "ON" : "OFF"),
                "Remove Animated Icons: " + (Prefs.getBoolean(PreferenceKeys.REMOVE_ANIMATED_ICONS, false) ? "ON" : "OFF"),
                "Square Pictures: " + (Prefs.getBoolean(PreferenceKeys.SQUARE_PICTURES, false) ? "ON" : "OFF")
        };
        Dialogs.newBuilder(this)
                .setTitle("Icon Settings")
                .setItems(items, (d, which) -> {
                    if (which == 0) Prefs.setBoolean(PreferenceKeys.RESIZE_ICONS,
                            !Prefs.getBoolean(PreferenceKeys.RESIZE_ICONS, false));
                    else if (which == 1) Prefs.setBoolean(PreferenceKeys.REMOVE_ANIMATED_ICONS,
                            !Prefs.getBoolean(PreferenceKeys.REMOVE_ANIMATED_ICONS, false));
                    else if (which == 2) {
                        boolean sq = !Prefs.getBoolean(PreferenceKeys.SQUARE_PICTURES, false);
                        Prefs.setBoolean(PreferenceKeys.SQUARE_PICTURES, sq);
                        Prefs.setBoolean(HakecordTheme.KEY_ROUNDED_CORNERS, !sq);
                    }
                    markRestartNeeded();
                    showPage(PAGE_PLUGINS, false);
                })
                .setPositiveButton("Done")
                .showSafely();
    }

    private void openColorPicker(String title, String key, int defColor) {
        ColorPickerDialogBuilder.with(this)
                .setTitle(title)
                .initialColor(Prefs.getInt(key, defColor))
                .wheelType(ColorPickerView.WHEEL_TYPE.CIRCLE)
                .density(12)
                .showColorEdit(true)
                .setNegativeButton("Cancel", null)
                .setPositiveButton("OK", (di, selectedColor, arr) -> {
                    Prefs.setInt(key, selectedColor);
                    markRestartNeeded();
                    ToastUtil.customToast(this, "Color updated");
                })
                .build()
                .show();
    }

    private void pickWallpaper() {
        if (!StoragePermissionUtils.hasStoragePermission(this)) return;
        startActivityForResult(
                Intent.createChooser(
                        new Intent().setType("image/*").setAction(Intent.ACTION_PICK),
                        "Select wallpaper..."),
                REQ_PICK_WALLPAPER
        );
    }

    private void showAccountSwitcherDialog() {
        Dialogs.newBuilder(this)
                .setTitle("Account Switcher")
                .setItems(new String[]{
                        "Backup Current Account",
                        "Restore Account Backup",
                        "Delete Backups",
                        "Copy Current Token"
                }, (dialog, which) -> {
                    switch (which) {
                        case 0: createAccountBackup(); break;
                        case 1: AccountSwitcher.restoreBackup(this); break;
                        case 2: deleteAccountBackups(); break;
                        case 3: copyCurrentToken(); break;
                    }
                })
                .setPositiveButton("Close")
                .showSafely();
    }

    private void createAccountBackup() {
        try {
            final MeUser self = StoreUtils.getSelf();
            final String token = StoreUtils.getAuthToken();
            final String fingerprint = StoreStream.getAuthentication().getFingerprint$app_productionGoogleRelease();
            if (self == null || token == null || token.isEmpty()) {
                Dialogs.basicAlert(this, "Account Switcher",
                        "Could not read your live account session on Discord 359's React Native store yet. Existing backups can still be restored or deleted.");
                return;
            }
            final String name = DisplayNameUtils.getUsernameWithDiscriminator(self);
            Dialogs.newBuilder(this)
                    .setTitle("Backup " + name + "?")
                    .setMessage("Saves your account name and token locally inside Hakecord's private storage. Never share your token with anyone.")
                    .setNegativeButton("Cancel")
                    .setPositiveButton("Backup", (dialog, which) -> {
                        new AccountSwitcher.AccountBackup(
                                String.valueOf(self.getId()),
                                name,
                                System.currentTimeMillis(),
                                token,
                                fingerprint,
                                self.getMfaEnabled()
                        ).addBackup(this);
                        ToastUtil.customToast(this, "Backup saved");
                        showPage(currentPage, false);
                    })
                    .showSafely();
        } catch (Throwable t) {
            LogUtils.log(TAG, "createAccountBackup failed", t);
            Dialogs.basicAlert(this, "Account Switcher",
                    "Live session backup is unavailable on Discord 359's React Native store. Existing backups can still be restored or deleted.");
        }
    }

    private void deleteAccountBackups() {
        final ArrayList<AccountSwitcher.AccountBackup> backups = AccountSwitcher.AccountBackup.getBackups(this);
        if (backups.isEmpty()) {
            Dialogs.basicAlert(this, "Account Switcher", "There are no backups to delete.");
            return;
        }
        final CharSequence[] names = new CharSequence[backups.size()];
        for (int i = 0; i < backups.size(); i++) {
            AccountSwitcher.AccountBackup b = backups.get(i);
            names[i] = b.getAccountName() + "\n(backed up at " + DiscordTools.formatDate(b.getBackupTime()) + ")";
        }
        final boolean[] checked = new boolean[backups.size()];
        Dialogs.newBuilder(this)
                .setTitle("Select backups to delete")
                .setMultiChoiceItems(names, checked, (dialog, which, isChecked) -> checked[which] = isChecked)
                .setNeutralButton("Delete All", (dialog, which) -> {
                    AccountSwitcher.AccountBackup.clearBackups(this);
                    ToastUtil.customToast(this, "Backups cleared");
                    showPage(currentPage, false);
                })
                .setNegativeButton("Cancel")
                .setPositiveButton("Confirm", (dialog, which) -> {
                    int count = 0;
                    for (int i = 0; i < checked.length; i++) {
                        if (checked[i]) {
                            backups.get(i).deleteBackup(this);
                            count++;
                        }
                    }
                    ToastUtil.customToast(this, count == 0
                            ? "No backups selected"
                            : StringUtils.plural("backup", count) + " deleted.");
                    showPage(currentPage, false);
                })
                .showSafely();
    }

    private void copyCurrentToken() {
        try {
            final String token = StoreUtils.getAuthToken();
            if (token == null || token.isEmpty()) {
                Dialogs.basicAlert(this, "Account Switcher",
                        "Could not read your current auth token on Discord 359's React Native store.");
                return;
            }
            StandardAlerts.showCopyTokenWarning(this, () -> {
                ClipboardUtil.copy(token);
                ToastUtil.toast("Token copied to clipboard. DO NOT SHARE YOUR TOKEN!");
            }, () -> {
                try {
                    MeUser self = StoreUtils.getSelf();
                    String fingerprint = StoreStream.getAuthentication().getFingerprint$app_productionGoogleRelease();
                    ClipboardUtil.copy(new JSONObject()
                            .put("id", self != null ? self.getId() : 0)
                            .put("username", self != null ? self.getUsername() : "")
                            .put("token", token)
                            .put("fingerprint", fingerprint)
                            .toString(1));
                    ToastUtil.toast("Account data copied to clipboard. DO NOT SHARE!");
                } catch (Throwable ignore) {
                    ToastUtil.toast("Failed to serialize account data");
                }
            });
        } catch (Throwable t) {
            LogUtils.log(TAG, "copyCurrentToken failed", t);
            Dialogs.basicAlert(this, "Account Switcher",
                    "Reading your current token is unavailable on Discord 359's React Native store.");
        }
    }

    private void pickCustomFont() {
        String[] opts = {"Pre-installed Fonts", "Select Font File (.ttf / .otf)", "Default (Reset)"};
        Dialogs.newBuilder(this)
                .setTitle("Custom Font")
                .setItems(opts, (d, which) -> {
                    if (which == 0) {
                        showBundledFontsDialog();
                    } else if (which == 1) {
                        try {
                            Intent intent = IntentUtils.createGetFileIntent(
                                    "Choose a font...",
                                    FileUtils.isUsingSaf()
                                            ? android.provider.MediaStore.Downloads.INTERNAL_CONTENT_URI
                                            : Uri.fromFile(FileUtils.getDownloadsDir()));
                            startActivityForResult(intent, REQ_PICK_FONT);
                        } catch (Throwable t) {
                            LogUtils.log(TAG, "pick font intent failed", t);
                            ToastUtil.customToast(this, "Could not open file picker");
                        }
                    } else {
                        CustomFont.reset();
                        markRestartNeeded();
                        ToastUtil.customToast(this, "Font reset to default");
                        showPage(PAGE_PLUGINS, false);
                    }
                })
                .setNegativeButton("Cancel")
                .showSafely();
    }

    private void showBundledFontsDialog() {
        List<String> assetPaths = new ArrayList<>();
        List<String> displayNames = new ArrayList<>();
        assetPaths.add(CustomFont.DEFAULT_VALUE);
        displayNames.add("Default");

        Map<String, String> labels = new HashMap<>();
        labels.put("ggsans-Normal.ttf", "Discord Sans (Normal)");
        labels.put("ggsans-Medium.ttf", "Discord Sans (Medium)");
        labels.put("ggsans-Semibold.ttf", "Discord Sans (Semibold)");
        labels.put("ggsans-Bold.ttf", "Discord Sans (Bold)");
        labels.put("ggsans-ExtraBold.ttf", "Discord Sans (ExtraBold)");
        labels.put("ggsans-NormalItalic.ttf", "Discord Sans (Italic)");
        labels.put("ggsans-MediumItalic.ttf", "Discord Sans (Medium Italic)");
        labels.put("ggsans-SemiboldItalic.ttf", "Discord Sans (Semibold Italic)");
        labels.put("ggsans-BoldItalic.ttf", "Discord Sans (Bold Italic)");
        labels.put("ggsans-ExtraBoldItalic.ttf", "Discord Sans (ExtraBold Italic)");
        labels.put("ggmono-Normal.ttf", "Discord Mono");
        labels.put("ggmono-Bold.ttf", "Discord Mono (Bold)");
        labels.put("ABCGintoNord-ExtraBold.ttf", "Ginto Nord (ExtraBold)");
        labels.put("ABCGintoNord-ExtraBoldItalic.ttf", "Ginto Nord (ExtraBold Italic)");
        labels.put("ABCGintoDiscordNord-Bold.ttf", "Ginto Discord (Bold)");
        labels.put("ABCGintoDiscordNord-BoldItalic.ttf", "Ginto Discord (Bold Italic)");
        labels.put("ABCGintoDiscordNord-BlackItalic.ttf", "Ginto Discord (Black Italic)");
        labels.put("SourceCodePro-Normal.ttf", "Source Code Pro");
        labels.put("SourceCodePro-Bold.ttf", "Source Code Pro (Bold)");
        labels.put("sourcecodepro_semibold.ttf", "Source Code Pro (Semibold)");
        labels.put("ginto_regular.ttf", "Ginto (Regular)");
        labels.put("ginto_medium.ttf", "Ginto (Medium)");
        labels.put("ginto_bold.ttf", "Ginto (Bold)");
        labels.put("whitney_medium.ttf", "Whitney (Medium)");
        labels.put("whitney_semibold.ttf", "Whitney (Semibold)");
        labels.put("whitney_bold.ttf", "Whitney (Bold)");

        try {
            String[] found = getAssets().list("fonts");
            if (found != null) {
                Arrays.sort(found, String.CASE_INSENSITIVE_ORDER);
                for (String name : found) {
                    if (name.endsWith(".ttf") || name.endsWith(".otf")) {
                        assetPaths.add("fonts/" + name);
                        String nice = labels.get(name);
                        if (nice == null) {
                            nice = name.replaceFirst("\\.(ttf|otf)$", "").replace('_', ' ').replace('-', ' ');
                        }
                        displayNames.add(nice);
                    }
                }
            }
        } catch (Throwable t) {
            LogUtils.log(TAG, "listing bundled fonts failed", t);
        }

        String current = Prefs.getString(PreferenceKeys.CUSTOM_FONT, CustomFont.DEFAULT_VALUE);
        int selected = 0;
        for (int i = 0; i < assetPaths.size(); i++) {
            if (assetPaths.get(i).equals(current)) {
                selected = i;
                break;
            }
        }

        Dialogs.newBuilder(this)
                .setTitle("Choose a Font")
                .setSingleChoiceItems(displayNames.toArray(new String[0]), selected, (d, which) -> {
                    d.dismiss();
                    if (which == 0) {
                        CustomFont.reset();
                        ToastUtil.customToast(this, "Font reset to default");
                    } else {
                        CustomFont.setPreInstalledFont(
                                new CustomFont.FontAsset(assetPaths.get(which), displayNames.get(which)));
                        ToastUtil.customToast(this, "Font set to " + displayNames.get(which));
                    }
                    markRestartNeeded();
                    showPage(PAGE_PLUGINS, false);
                })
                .setNegativeButton("Cancel")
                .showSafely();
    }

    private void openUrl(String url) {
        try {
            startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(url)));
        } catch (Throwable t) {
            ToastUtil.customToast(this, "Could not open link");
        }
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (resultCode != RESULT_OK || data == null) return;
        if (requestCode == REQ_CROP_WALLPAPER) {
            Uri out = UCropUtils.getOutput(data);
            if (out != null) {
                try {
                    String dest = UCropUtils.getCroppedImagePath(false).getAbsolutePath();
                    FileUtils.copyFile(out.getPath(), dest);
                    Prefs.setInt(PreferenceKeys.BACKGROUND_MODE, Background.MODE_FILE);
                    Prefs.setString(PreferenceKeys.BACKGROUND_PATH, dest);
                    markRestartNeeded();
                    ToastUtil.customToast(this, "Wallpaper updated!");
                    showPage(PAGE_THEMES, false);
                } catch (Throwable t) {
                    LogUtils.logException(t);
                    ToastUtil.customToast(this, "Wallpaper error");
                }
            }
            return;
        }
        File file = IntentUtils.getPathFromResult(this, data);
        if (file != null && requestCode == REQ_PICK_WALLPAPER) {
            UCropUtils.cropCustomBackground(this, Uri.fromFile(file));
        } else if (file != null && requestCode == REQ_PICK_FONT) {
            CustomFont.setCustomFont(file);
            markRestartNeeded();
        }
    }

    private int dp(float v) {
        return HakecordTheme.dp(this, v);
    }
}
