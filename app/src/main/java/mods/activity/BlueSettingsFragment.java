package mods.activity;

import android.app.Activity;
import android.content.Context;
import android.graphics.Color;
import android.graphics.Outline;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Bundle;
import android.preference.Preference;
import android.preference.PreferenceFragment;
import android.preference.PreferenceScreen;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.WindowInsets;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.TextView;

import com.bluecord.R;

import java.util.HashMap;

import mods.constants.PreferenceKeys;
import mods.preference.Background;
import mods.preference.Prefs;
import mods.view.ActionBar;

@SuppressWarnings("deprecation")
public class BlueSettingsFragment extends PreferenceFragment {

    public static final String FRAGMENT_TAG = "BLUE_SETTINGS_FRAGMENT";

    private final HashMap<String, Preference> hiddenPreferences = new HashMap<>();
    private final Object lock = new Object();
    private int overrideXml = 0;

    @Override
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        overrideXml = this.getArguments() == null ? 0 : this.getArguments().getInt(BlueSettingsActivity.EXTRA_PREF_KEY, 0);
        addPreferencesFromResource(overrideXml == 0 ? R.xml.prefs_base : overrideXml);
        handleBackgroundState();
    }

    @Override
    public void onResume() {
        super.onResume();
    }

    public void handleBackgroundState() {
        Preference file = findPreference(PreferenceKeys.BACKGROUND_PATH);
        Preference blur = findPreference(PreferenceKeys.BACKGROUND_BLUR);
        Preference color = findPreference(PreferenceKeys.BACKGROUND_COLOR);

        if (file == null || blur == null || color == null) return;

        PreferenceScreen screen = getPreferenceScreen();

        switch (Prefs.getInt(PreferenceKeys.BACKGROUND_MODE, Background.MODE_OFF)) {
            case Background.MODE_OFF: {
                removePreference(file);
                removePreference(blur);
                removePreference(color);
                break;
            }
            case Background.MODE_FILE: {
                screen.addPreference(file);
                screen.addPreference(blur);
                removePreference(color);
                file.setOrder(2);
                blur.setOrder(3);
                break;
            }
            case Background.MODE_COLOR: {
                removePreference(file);
                removePreference(blur);
                screen.addPreference(color);
                color.setOrder(2);
                break;
            }
        }
    }

    private Preference findPreference(String key) {
        Preference preference = getPreferenceScreen().findPreference(key);
        if (preference == null) preference = hiddenPreferences.get(key);
        return preference;
    }

    private void removePreference(Preference preference) {
        if (preference == null) return;
        synchronized (lock) {
            hiddenPreferences.put(preference.getKey(), preference);
        }
        getPreferenceScreen().removePreference(preference);
    }

    @Override
    public void onViewCreated(View v, Bundle sis) {
        super.onViewCreated(v, sis);

        if (v != null && v.getParent() != null) {
            final Context ctx = getActivity();
            final float density = getResources().getDisplayMetrics().density;

            v.setBackgroundColor(Color.TRANSPARENT);

            final LinearLayout toolBarContainer = new LinearLayout(ctx);
            toolBarContainer.setOrientation(LinearLayout.VERTICAL);
            toolBarContainer.setBackgroundColor(Color.TRANSPARENT);

            CharSequence rawTitle = getPreferenceScreen() != null ? getPreferenceScreen().getTitle() : "Hakecord";
            String title = rawTitle == null ? "Hakecord" : rawTitle.toString();

            ActionBar actionBar = new ActionBar(ctx, title, null);
            actionBar.setBackgroundColor(0xe60d1a2e);
            actionBar.setTitleTextColor(0xfff1f5fb);
            ImageView backButton = actionBar.getBackButtonView();
            backButton.setColorFilter(0xff6bb8ff);
            toolBarContainer.addView(actionBar, new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT
            ));

            View toolbarDivider = new View(ctx);
            toolbarDivider.setBackgroundColor(0x386bb8ff);
            toolbarDivider.setLayoutParams(new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT,
                    Math.max(1, Math.round(density))
            ));
            toolBarContainer.addView(toolbarDivider);

            if (overrideXml == 0) {
                toolBarContainer.addView(createHeaderBannerCard(ctx, density));
            }

            ViewGroup viewGroup = (ViewGroup) v.getParent();
            viewGroup.removeView(v);
            toolBarContainer.addView(v, new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT,
                    0,
                    1f
            ));

            final int padH = Math.round(12 * density);
            final int padTop = Math.round(6 * density);
            final int padBottom = Math.round(20 * density);

            final ListView listView = v.findViewById(android.R.id.list);
            if (listView != null) {
                listView.setDivider(null);
                listView.setDividerHeight(0);
                listView.setCacheColorHint(Color.TRANSPARENT);
                listView.setSelector(android.R.color.transparent);
                listView.setClipToPadding(false);
                listView.setPadding(padH, padTop, padH, padBottom);
            }

            toolBarContainer.setLayoutParams(new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT,
                    LinearLayout.LayoutParams.MATCH_PARENT
            ));
            viewGroup.addView(toolBarContainer);

            if (Build.VERSION.SDK_INT >= 21) {
                toolBarContainer.setOnApplyWindowInsetsListener((view, insets) -> {
                    int left = 0;
                    int top = 0;
                    int right = 0;
                    int bottom = 0;
                    if (Build.VERSION.SDK_INT >= 30) {
                        android.graphics.Insets sys = insets.getInsets(
                                WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout()
                        );
                        left = sys.left;
                        top = sys.top;
                        right = sys.right;
                        bottom = sys.bottom;
                    } else {
                        left = insets.getSystemWindowInsetLeft();
                        top = insets.getSystemWindowInsetTop();
                        right = insets.getSystemWindowInsetRight();
                        bottom = insets.getSystemWindowInsetBottom();
                    }
                    view.setPadding(left, top, right, 0);
                    if (listView != null) {
                        listView.setPadding(padH, padTop, padH, padBottom + bottom);
                    }
                    return insets;
                });
                toolBarContainer.requestApplyInsets();
            }

            backButton.setOnClickListener(view -> {
                Activity act = getActivity();
                if (act != null) {
                    act.finish();
                }
            });
        }
    }

    private View createHeaderBannerCard(Context ctx, float density) {
        final int marginH = Math.round(12 * density);
        final int marginTop = Math.round(12 * density);
        final int marginBottom = Math.round(4 * density);
        final int minHeightPx = Math.round(76 * density);
        final float radiusPx = 16f * density;

        final LinearLayout content = new LinearLayout(ctx);
        content.setOrientation(LinearLayout.HORIZONTAL);
        content.setGravity(Gravity.CENTER_VERTICAL);
        int padH = Math.round(14 * density);
        int padV = Math.round(12 * density);
        content.setPadding(padH, padV, padH, padV);

        FrameLayout card = new FrameLayout(ctx) {
            @Override
            protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
                int w = MeasureSpec.getSize(widthMeasureSpec);
                int exactW = MeasureSpec.makeMeasureSpec(w, MeasureSpec.EXACTLY);
                int unspecH = MeasureSpec.makeMeasureSpec(0, MeasureSpec.UNSPECIFIED);
                content.measure(exactW, unspecH);
                int h = Math.max(minHeightPx, content.getMeasuredHeight());
                super.onMeasure(exactW, MeasureSpec.makeMeasureSpec(h, MeasureSpec.EXACTLY));
            }
        };
        LinearLayout.LayoutParams cardLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
        );
        cardLp.setMargins(marginH, marginTop, marginH, marginBottom);
        card.setLayoutParams(cardLp);

        String pkg = ctx.getPackageName();
        int headerBgId = ctx.getResources().getIdentifier("hake_settings_header_bg", "drawable", pkg);
        int headerArtId = ctx.getResources().getIdentifier("hake_settings_header", "drawable", pkg);

        if (headerBgId != 0) {
            card.setBackgroundResource(headerBgId);
        } else {
            GradientDrawable fallbackBg = new GradientDrawable();
            fallbackBg.setColor(0xe6101e34);
            fallbackBg.setCornerRadius(radiusPx);
            fallbackBg.setStroke(Math.max(1, Math.round(density)), 0x4d6bb8ff);
            card.setBackground(fallbackBg);
        }

        if (Build.VERSION.SDK_INT >= 21) {
            card.setOutlineProvider(new ViewOutlineProvider() {
                @Override
                public void getOutline(View view, Outline outline) {
                    outline.setRoundRect(0, 0, view.getWidth(), view.getHeight(), radiusPx);
                }
            });
            card.setClipToOutline(true);
            card.setElevation(4f * density);
        }

        if (headerArtId != 0) {
            ImageView art = new ImageView(ctx);
            art.setImageResource(headerArtId);
            art.setScaleType(ImageView.ScaleType.CENTER_CROP);
            card.addView(art, new FrameLayout.LayoutParams(
                    FrameLayout.LayoutParams.MATCH_PARENT,
                    FrameLayout.LayoutParams.MATCH_PARENT
            ));

            View tint = new View(ctx);
            tint.setBackgroundColor(0x5509111e);
            card.addView(tint, new FrameLayout.LayoutParams(
                    FrameLayout.LayoutParams.MATCH_PARENT,
                    FrameLayout.LayoutParams.MATCH_PARENT
            ));
        }

        View borderOverlay = new View(ctx);
        GradientDrawable borderDrawable = new GradientDrawable();
        borderDrawable.setColor(Color.TRANSPARENT);
        borderDrawable.setCornerRadius(radiusPx);
        borderDrawable.setStroke(Math.max(1, Math.round(density)), 0x4d6bb8ff);
        borderOverlay.setBackground(borderDrawable);
        card.addView(borderOverlay, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT
        ));

        ImageView mascot = new ImageView(ctx);
        mascot.setImageResource(R.drawable.bluecord_logo_big);
        mascot.setScaleType(ImageView.ScaleType.FIT_CENTER);
        int mascotSize = Math.round(52 * density);
        LinearLayout.LayoutParams mascotLp = new LinearLayout.LayoutParams(mascotSize, mascotSize);
        mascotLp.setMarginEnd(Math.round(14 * density));
        content.addView(mascot, mascotLp);

        LinearLayout textCol = new LinearLayout(ctx);
        textCol.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams textColLp = new LinearLayout.LayoutParams(
                0,
                LinearLayout.LayoutParams.WRAP_CONTENT,
                1f
        );
        textCol.setLayoutParams(textColLp);

        TextView titleTv = new TextView(ctx);
        titleTv.setText("Hakecord 1.0.0");
        titleTv.setTextColor(0xfff1f5fb);
        titleTv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 17f);
        titleTv.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        titleTv.setSingleLine(true);
        titleTv.setEllipsize(TextUtils.TruncateAt.END);
        textCol.addView(titleTv);

        TextView subTv = new TextView(ctx);
        subTv.setText("Discord 359.24 \u00b7 Settings");
        subTv.setTextColor(0xff9fb6d4);
        subTv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
        subTv.setSingleLine(true);
        subTv.setEllipsize(TextUtils.TruncateAt.END);
        subTv.setPadding(0, Math.round(2 * density), 0, 0);
        textCol.addView(subTv);

        content.addView(textCol);

        TextView pill = new TextView(ctx);
        pill.setText("PORT 359");
        pill.setTextColor(0xffa9dbff);
        pill.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
        pill.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        pill.setLetterSpacing(0.06f);
        pill.setPadding(Math.round(10 * density), Math.round(4 * density),
                Math.round(10 * density), Math.round(4 * density));
        GradientDrawable pillBg = new GradientDrawable();
        pillBg.setColor(0x383d8cff);
        pillBg.setCornerRadius(999f * density);
        pillBg.setStroke(Math.max(1, Math.round(density)), 0x806bb8ff);
        pill.setBackground(pillBg);
        LinearLayout.LayoutParams pillLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
        );
        pillLp.setMarginStart(Math.round(8 * density));
        content.addView(pill, pillLp);

        card.addView(content, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.WRAP_CONTENT
        ));

        return card;
    }
}
