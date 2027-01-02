package mods.preference;

import android.app.Activity;
import android.app.Fragment;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.preference.Preference;
import android.util.AttributeSet;

import mods.DiscordTools;
import mods.activity.BlueSettingsActivity;
import mods.activity.BlueSettingsFragment;
import mods.constants.PreferenceKeys;
import mods.dialog.Dialogs;
import mods.rn.HakeRNHooks;
import mods.ucrop.UCropUtils;
import mods.utils.StoragePermissionUtils;
import mods.utils.ToastUtil;

@SuppressWarnings("deprecation")
public class Background extends Preference {

    public static final int MODE_OFF = 0;
    public static final int MODE_FILE = 1;
    public static final int MODE_COLOR = 2;

    public Background(Context ctx, AttributeSet attrs) {
        super(ctx, attrs);

        setOnPreferenceClickListener(preference -> {
            if (Prefs.getInt(PreferenceKeys.BACKGROUND_MODE, MODE_OFF) == MODE_OFF) {
                ToastUtil.customToast(
                        DiscordTools.getActivity(ctx),
                        "Enable toggle before choosing a background!"
                );
                return true;
            }

            Dialogs.newBuilder(getContext())
                    .setTitle("Pick an action")
                    .setItems(
                            new String[]{
                                    "Hakecord Default (Cloud Wallpaper)",
                                    "Custom (pick from your files)",
                                    "Random (image from unsplash.com)"
                            },
                            (dialog, which) -> {
                                if (which == 0) {
                                    Prefs.setInt(PreferenceKeys.BACKGROUND_MODE, MODE_FILE);
                                    Prefs.setString(PreferenceKeys.BACKGROUND_PATH, HakeRNHooks.BUILTIN_HAKE_BG);
                                    try {
                                        HakeRNHooks.refreshConfig();
                                    } catch (Throwable ignored) {
                                    }
                                    Activity activity = DiscordTools.getActivity(ctx);
                                    if (activity != null) {
                                        Fragment fragment = activity.getFragmentManager()
                                                .findFragmentByTag(BlueSettingsFragment.FRAGMENT_TAG);
                                        if (fragment instanceof BlueSettingsFragment) {
                                            ((BlueSettingsFragment) fragment).handleBackgroundState();
                                        }
                                        ToastUtil.customToast(activity, "Hakecord background applied");
                                        Dialogs.promptRestart(activity);
                                    } else {
                                        ToastUtil.toast("Hakecord background applied");
                                    }
                                } else if (which == 1) {
                                    if (StoragePermissionUtils.hasStoragePermission(ctx)) {
                                        Activity activity = DiscordTools.getActivity(ctx);
                                        if (activity != null) {
                                            activity.startActivityForResult(
                                                    Intent.createChooser(
                                                            new Intent().setType("image/*").setAction("android.intent.action.PICK"),
                                                            "Select an image..."
                                                    ),
                                                    BlueSettingsActivity.REQUEST_CODE_PICK_BACKGROUND_FILE
                                            );
                                        }
                                    }
                                } else if (which == 2) {
                                    if (StoragePermissionUtils.hasStoragePermission(ctx)) {
                                        UCropUtils.cropCustomBackground(
                                                DiscordTools.getActivity(ctx),
                                                Uri.parse("https://picsum.photos/800/1200.jpg")
                                        );
                                    }
                                }
                            })
                    .setPositiveButton("Exit")
                    .showSafely();
            return true;
        });
    }
}
