package mods.preference;

import android.content.Context;
import android.content.Intent;
import android.preference.Preference;
import android.util.AttributeSet;
import android.view.View;
import android.widget.ImageView;

import com.bluecord.R;
import mods.activity.BlueSettingsActivity;

public class Tab extends Preference {

    private final int prefXml;
    private final int prefIcon;

    public Tab(Context context, AttributeSet attrs) {
        super(context, attrs);
        setLayoutResource(R.layout.blue_preference_layout_tab);

        String title = attrs.getAttributeValue("http://schemas.android.com/apk/res/android", "title");
        if (title == null) {
            title = "";
        }

        switch (title) {
            case "Update + Developer Info":
                this.prefXml = R.xml.prefs_info;
                this.prefIcon = resolveIcon(context, "hake_tab_info", R.drawable.ic_settings_white_a60_24dp);
                break;
            case "Chat":
                this.prefXml = R.xml.prefs_chat;
                this.prefIcon = resolveIcon(context, "hake_tab_chat", R.drawable.ic_text_channel_white_24dp);
                break;
            case "Theme":
                this.prefXml = R.xml.prefs_theme;
                this.prefIcon = resolveIcon(context, "hake_tab_theme", R.drawable.ic_theme_24dp);
                break;
            case "Proxy Configurations":
                this.prefXml = R.xml.prefs_proxy;
                this.prefIcon = resolveIcon(context, "hake_tab_proxy", R.drawable.ic_voice_quality_unknown);
                break;
            default:
                throw new IllegalArgumentException("unknown tab title in prefs_base.xml");
        }

        setOnPreferenceClickListener(preference -> {
            preference.getContext().startActivity(
                    new Intent(preference.getContext(), BlueSettingsActivity.class)
                            .putExtra(BlueSettingsActivity.EXTRA_PREF_KEY, prefXml)
                            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            );
            return true;
        });
    }

    private static int resolveIcon(Context context, String name, int fallback) {
        int id = context.getResources().getIdentifier(name, "drawable", context.getPackageName());
        return id != 0 ? id : fallback;
    }

    @Override
    protected void onBindView(View view) {
        super.onBindView(view);
        ImageView iv = view.findViewById(android.R.id.icon1);
        if (iv != null) {
            iv.setImageResource(prefIcon);
            iv.setVisibility(View.VISIBLE);
        }
    }
}
