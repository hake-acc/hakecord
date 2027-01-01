package mods.constants;

import org.intellij.lang.annotations.Language;

public final class Constants {

    // used to make it easier to find
    // where I patched boolean values in .smali
    public static final boolean TRUE = true;
    public static final boolean FALSE = false;

    // Hakecord version. This is changed on release
    // and is used for checking if Hakecord needs an update.
    public static final int    VERSION_CODE = 1000000;
    public static final String VERSION_NAME = "1.0.0";

    // Stock Discord base bundled by the current build.
    public static final String DISCORD_VERSION_NAME = "126.21 - Stable";
    public static final int    DISCORD_VERSION_CODE = 126021;

    // Adds support for Bluecord emotes and other systems that use a '.'
    @Language("Regexp")
    public static final String VALID_UNICODE_EMOJI_PATTERN = "^<&?\u200b?(a)?[:|\\.]([a-zA-Z_0-9]+)[:|\\.](\\d+)>";

    // Currently used for launching it in the Play Store
    public static final String ORIGINAL_PACKAGE_NAME = "com.discord";
    public static final String GOOGLE_TRANSLATE_API_KEY = "";

    public static final int CODE_RECORD_ACCESS = 7019;
    public static final int CODE_INSTALL_APK_UPDATE = 7020;
}