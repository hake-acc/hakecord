package mods.activity;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.FrameLayout;
import android.widget.ImageView;

import androidx.fragment.app.Fragment;

import java.io.File;

import mods.DiscordTools;
import mods.ThemingTools;
import mods.anti.AntiDiscordRebrand;
import mods.constants.PreferenceKeys;
import mods.dialog.Dialogs;
import mods.preference.CustomFont;
import mods.preference.Prefs;
import mods.ucrop.UCropUtils;
import mods.utils.FileUtils;
import mods.utils.IntentUtils;
import mods.utils.LogUtils;
import mods.utils.StoragePermissionUtils;
import mods.utils.ThreadUtils;
import mods.utils.ToastUtil;

@SuppressWarnings({"unused", "deprecation"})
public class BlueSettingsActivity extends Activity implements SharedPreferences.OnSharedPreferenceChangeListener {

    public static final int CODE_REQUEST_CROP = 6000;
    public static final int CODE_RESULT_ERROR = 6001;
    public static final int CODE_R_STORAGE_ACCESS = 6002;

    public static final int REQUEST_CODE_PICK_BACKGROUND_FILE = 10;
    public static final int REQUEST_CODE_SET_BACKGROUND_UCROP = 7701;
    public static final int REQUEST_CODE_PICK_FONT_FILE = 7702;
    public static final String EXTRA_PREF_KEY = "pref";

    private static final String STATE_CONTAINER_ID = "hake_settings_container_id";

    private static boolean needsActivityRefresh;
    public static boolean needsFragmentRefresh;

    private boolean needsRestart = false;
    private int fragmentContainerId = View.NO_ID;

    @SuppressLint("ResourceType")
    public static void init(final Fragment fragment) {
        View settingsView = fragment.getView();
        if (settingsView != null) {
            View settingsButton = settingsView.findViewById(android.R.id.text1);
            if (settingsButton != null) {
                settingsButton.setOnClickListener(v -> {
                    fragment.startActivity(new Intent(fragment.getActivity(), BlueSettingsActivity.class)
                            .addFlags(Intent.FLAG_ACTIVITY_REORDER_TO_FRONT));
                });
            }
        }
    }

    public static void refreshIfNeeded(final Activity activity) {
        if (needsActivityRefresh) {
            needsActivityRefresh = false;
            ThemingTools.init(activity);
            ThreadUtils.runOnUiThread(activity::recreate);
        }
    }

    @Override
    protected void onSaveInstanceState(Bundle outState) {
        super.onSaveInstanceState(outState);
        if (fragmentContainerId != View.NO_ID) {
            outState.putInt(STATE_CONTAINER_ID, fragmentContainerId);
        }
    }

    @Override
    protected void onCreate(Bundle bundle) {
        Intent incoming = getIntent();
        boolean legacy = incoming != null && (incoming.getBooleanExtra("legacy", false)
                || incoming.getIntExtra(EXTRA_PREF_KEY, 0) != 0);
        if (!legacy) {
            super.onCreate(bundle);
            try {
                startActivity(new Intent(this, mods.ui.HakecordSettingsActivity.class)
                        .addFlags(Intent.FLAG_ACTIVITY_REORDER_TO_FRONT));
            } catch (Throwable t) {
                LogUtils.log("BlueSettingsActivity", "failed to open HakecordSettingsActivity", t);
            }
            finish();
            return;
        }
        setTheme(AntiDiscordRebrand.isEnabled() ? com.bluecord.R.style.PrefsTheme_NoRebrand : com.bluecord.R.style.PrefsTheme);
        super.onCreate(bundle);

        Window window = getWindow();
        if (window != null && Build.VERSION.SDK_INT >= 21) {
            window.getDecorView().setSystemUiVisibility(
                    View.SYSTEM_UI_FLAG_LAYOUT_STABLE
                            | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                            | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
            );
            window.setStatusBarColor(Color.TRANSPARENT);
            window.setNavigationBarColor(Color.TRANSPARENT);
        }

        Prefs.getPreferences().registerOnSharedPreferenceChangeListener(this);

        if (bundle != null) {
            fragmentContainerId = bundle.getInt(STATE_CONTAINER_ID, View.NO_ID);
        }
        if (fragmentContainerId == View.NO_ID) {
            fragmentContainerId = View.generateViewId();
        }

        FrameLayout root = new FrameLayout(this);
        root.setBackgroundColor(0xff09111e);

        ImageView backdrop = new ImageView(this);
        backdrop.setScaleType(ImageView.ScaleType.CENTER_CROP);
        int bgResId = getResources().getIdentifier("hake_background", "drawable", getPackageName());
        if (bgResId != 0) {
            backdrop.setImageResource(bgResId);
        }
        root.addView(backdrop, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT
        ));

        View scrim = new View(this);
        scrim.setBackgroundColor(0xc809111e);
        root.addView(scrim, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT
        ));

        FrameLayout fragmentContainer = new FrameLayout(this);
        fragmentContainer.setId(fragmentContainerId);
        fragmentContainer.setBackgroundColor(Color.TRANSPARENT);
        root.addView(fragmentContainer, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT
        ));

        setContentView(root);

        needsActivityRefresh = false;
        needsFragmentRefresh = false;

        try {
            if (getFragmentManager().findFragmentById(fragmentContainerId) == null) {
                BlueSettingsFragment fragment = new BlueSettingsFragment();
                fragment.setArguments(getIntent().getExtras());
                getFragmentManager().beginTransaction()
                        .replace(fragmentContainerId, fragment, BlueSettingsFragment.FRAGMENT_TAG)
                        .commitNow();
            }
        } catch (Throwable t) {
            LogUtils.log("BlueSettingsActivity", "failed to show settings", t);
            android.widget.TextView error = new android.widget.TextView(this);
            error.setText("Hakecord settings failed to load:\n" + t);
            error.setTextColor(0xfff1f5fb);
            error.setPadding(48, 96, 48, 48);
            error.setTextSize(14f);
            setContentView(error);
        }
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);

        if (resultCode != RESULT_OK) {
            return;
        }

        if (requestCode == REQUEST_CODE_SET_BACKGROUND_UCROP) {
            Uri output = UCropUtils.getOutput(data);
            if (output == null) {
                ToastUtil.customToast(this, "Couldn't find the image file, please try again.");
                return;
            }
            try {
                String newPath = UCropUtils.getCroppedImagePath(false).getAbsolutePath();
                FileUtils.copyFile(output.getPath(), newPath);
                Prefs.setString(PreferenceKeys.BACKGROUND_PATH, newPath);
                Prefs.setBoolean(PreferenceKeys.BACKGROUND_UCROP_UPGRADED, true);
                ToastUtil.customToast(this, "Background changed successfully");
                Dialogs.promptRestart(this);
            } catch (Exception e) {
                LogUtils.logException(e);
                ToastUtil.customToast(this, "Something went wrong");
            }
            return;
        }

        File path = IntentUtils.getPathFromResult(this, data);

        if (path != null) {
            if (requestCode == REQUEST_CODE_PICK_BACKGROUND_FILE) {
                UCropUtils.cropCustomBackground(this, Uri.fromFile(path));
            } else if (requestCode == REQUEST_CODE_PICK_FONT_FILE) {
                CustomFont.setCustomFont(path);
            }
        }
    }

    @Override
    public void onBackPressed() {
        super.onBackPressed();
        finish();
    }

    @Override
    protected void onDestroy() {
        try {
            Prefs.getPreferences().unregisterOnSharedPreferenceChangeListener(this);
        } catch (Throwable ignored) {
        }
        super.onDestroy();
    }

    @Override
    public void finish() {
        if (this.needsRestart) {
            DiscordTools.restartDiscord(this);
            this.needsRestart = false;
        }
        super.finish();
    }

    @Override
    public void onSharedPreferenceChanged(SharedPreferences sp, String s) {
        needsActivityRefresh = true;
        needsFragmentRefresh = true;
        try {
            mods.rn.HakeRNHooks.refreshConfig();
        } catch (Throwable ignored) {
        }

        if (StoragePermissionUtils.needsPermissionForKey(s) && !StoragePermissionUtils.hasStoragePermission(this)) {
            ToastUtil.customToast(this, "Storage permissions are needed to use this feature!");
        } else if (!this.needsRestart && StoragePermissionUtils.needsRestartForKey(s)) {
            this.needsRestart = true;
            ToastUtil.customToast(this, "Hakecord will restart to apply changes after exiting");
        }
    }
}
