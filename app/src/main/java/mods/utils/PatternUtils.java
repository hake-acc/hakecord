package mods.utils;

import java.util.regex.Pattern;

public class PatternUtils {

    private static final Pattern APP_NAME_PATTERN = Pattern.compile("hakecord|bluecord", Pattern.CASE_INSENSITIVE);

    public static String removeAppName(String text) {
        if (StringUtils.isEmpty(text)) return "";
        return APP_NAME_PATTERN.matcher(text).replaceAll("Discord");
    }
}