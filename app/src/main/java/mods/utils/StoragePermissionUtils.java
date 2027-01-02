package mods.utils;

import android.Manifest;
import android.app.Activity;
import android.content.Context;
import android.content.pm.PackageManager;

import androidx.core.app.ActivityCompat;

import mods.DiscordTools;
import mods.constants.PreferenceKeys;

public class StoragePermissionUtils {

    public static boolean hasStoragePermission(Activity activity) {
        if (activity == null) return false;

        int permissionResult = ActivityCompat.checkSelfPermission(activity, Manifest.permission.READ_EXTERNAL_STORAGE) +
                ActivityCompat.checkSelfPermission(activity, Manifest.permission.WRITE_EXTERNAL_STORAGE);

        LogUtils.log("PermissionUtils", "storage permission result = " + permissionResult);

        boolean hasPermission = permissionResult == PackageManager.PERMISSION_GRANTED;

        if (!hasPermission) {
            ActivityCompat.requestPermissions(
                    activity,
                    new String[]{
                            Manifest.permission.READ_EXTERNAL_STORAGE,
                            Manifest.permission.WRITE_EXTERNAL_STORAGE
                    },
                    420
            );
        }
        return hasPermission;
    }

    /** Only usable in the Preference menu, otherwise you will crash */
    public static boolean hasStoragePermission(Context context) {
        return hasStoragePermission(DiscordTools.getActivity(context));
    }

    public static boolean needsPermissionForKey(String key) {
        if (StringUtils.isEmpty(key)) return false;
        return PreferenceKeys.ANTI_DELETE_MODE.equals(key) ||
                PreferenceKeys.ANTI_EDIT_MODE.equals(key);
    }

    public static boolean needsRestartForKey(String key) {
        if (StringUtils.isEmpty(key)) return false;
        return PreferenceKeys.BACKGROUND_MODE.equals(key) ||
                PreferenceKeys.BACKGROUND_COLOR.equals(key) ||
                PreferenceKeys.BACKGROUND_PATH.equals(key) ||
                PreferenceKeys.BACKGROUND_BLUR.equals(key) ||
                PreferenceKeys.BACKGROUND_BLUR_LEVEL.equals(key) ||
                PreferenceKeys.CUSTOM_FONT.equals(key) ||
                PreferenceKeys.CUSTOM_FONT_PATH.equals(key) ||
                PreferenceKeys.SNI_CHECK_BYPASS.equals(key) ||
                PreferenceKeys.SQUARE_PICTURES.equals(key) ||
                PreferenceKeys.MARQUEE_NAMES.equals(key) ||
                PreferenceKeys.RESIZE_ICONS.equals(key) ||
                PreferenceKeys.REMOVE_ANIMATED_ICONS.equals(key) ||
                PreferenceKeys.REMOVE_GIFT_BUTTON.equals(key) ||
                PreferenceKeys.HIDE_CALL_BUTTONS.equals(key) ||
                PreferenceKeys.HIDE_INVITE_BUTTON.equals(key) ||
                PreferenceKeys.COLOR_MODE.equals(key) ||
                PreferenceKeys.COLOR_TEXT_INCOMING.equals(key) ||
                PreferenceKeys.COLOR_TEXT_OUTGOING.equals(key) ||
                PreferenceKeys.COLOR_DELETED_MESSAGE.equals(key) ||
                PreferenceKeys.COLOR_AUTHORS_ENABLE.equals(key) ||
                PreferenceKeys.COLOR_AUTHORS_INCOMING.equals(key) ||
                PreferenceKeys.COLOR_AUTHORS_OUTGOING.equals(key) ||
                PreferenceKeys.COLOR_ANIMATE_TYPING.equals(key) ||
                PreferenceKeys.COLOR_ANIMATE_MESSAGE.equals(key) ||
                PreferenceKeys.RAINBOW_CYCLE_SPEED.equals(key);
    }
}
