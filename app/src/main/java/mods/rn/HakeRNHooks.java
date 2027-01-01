package mods.rn;

import android.app.Activity;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.view.Gravity;
import android.view.View;
import android.view.Window;
import android.widget.TextView;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.File;
import java.io.FileOutputStream;
import java.io.OutputStreamWriter;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import mods.constants.PreferenceKeys;
import mods.preference.Background;
import mods.preference.CustomFont;
import mods.preference.Prefs;
import mods.utils.FileUtils;
import mods.utils.LogUtils;

/**
 * Native hooks for the Discord 359 React Native shell.
 *
 * The 359 client keeps its gateway and REST logic in the Hermes bundle, so instead of
 * patching the bundle we intercept the small number of native bridge calls it makes:
 *
 * - WebSocketModule.sendEvent (incoming gateway JSON)
 * - NetworkingModule.sendRequestInternalReal (outgoing REST request bodies)
 *
 * All state kept here is self contained and only depends on Android + mods.preference.
 */
@SuppressWarnings("unused")
public final class HakeRNHooks {

    private static final String TAG = HakeRNHooks.class.getSimpleName();

    private static final String KEY_EMOTE_MODE = PreferenceKeys.EMOTE_MODE;
    private static final String KEY_ANTI_DELETE = PreferenceKeys.ANTI_DELETE_MODE;
    private static final String KEY_ANTI_EDIT = PreferenceKeys.ANTI_EDIT_MODE;
    private static final String KEY_STICKER_SPOOF = PreferenceKeys.STICKER_SPOOF;
    private static final String KEY_CDN = "https://cdn.discordapp.com";

    private static final int MAX_CACHE = 2500;

    private static final Pattern EMOJI_PATTERN =
            Pattern.compile("<(a?):([^:>]+):(\\d+)>");

    private static final Object LOCK = new Object();
    private static final LinkedHashMap<String, MessageInfo> MESSAGE_CACHE =
            new LinkedHashMap<String, MessageInfo>(MAX_CACHE, 0.75f, true) {
                @Override
                protected boolean removeEldestEntry(Map.Entry<String, MessageInfo> eldest) {
                    return size() > MAX_CACHE;
                }
            };
    private static final LinkedHashMap<String, String> STICKER_EXTENSIONS =
            new LinkedHashMap<String, String>(256, 0.75f, true);
    private static final LinkedHashMap<String, Boolean> EMOJI_ANIMATED =
            new LinkedHashMap<String, Boolean>(512, 0.75f, true);
    private static final LinkedHashMap<Integer, String> REQUEST_URLS =
            new LinkedHashMap<Integer, String>(256, 0.75f, true);

    private static volatile String selfUserId = "";
    private static volatile int actualPremiumType = 0;
    private static volatile boolean backgroundImageReady = false;
    private static volatile Typeface cachedCustomFont;
    private static volatile String cachedCustomFontKey = "";

    // Discord 359 dark theme surface colors. Only neutral surfaces are remapped so
    // buttons, badges and accent colors keep their original appearance.
    private static final int[] SURFACE_COLORS = {
            0xff313338, 0xff2b2d31, 0xff1e1f22, 0xff232428, 0xff383a40,
            0xff404249, 0xff111214, 0xff26272a, 0xff2e3035, 0xff36393f,
            0xff202225, 0xff292b2f, 0xff242529, 0xff393c41, 0xff35373c,
            0xff121214, 0xff0f1012, 0xff000000,
            0xffffffff, 0xfff2f3f5, 0xffe3e5e8, 0xffebedef
    };

    private HakeRNHooks() {
    }

    private static final class MessageInfo {
        final String id;
        final String channelId;
        final String author;
        final String attachments;
        String lastContent;
        String displayContent;

        MessageInfo(String id, String channelId, String author, String content, String attachments) {
            this.id = id;
            this.channelId = channelId;
            this.author = author;
            this.lastContent = content == null ? "" : content;
            this.displayContent = this.lastContent;
            this.attachments = attachments == null ? "" : attachments;
        }
    }

    /**
     * Called from WebSocketModule.sendEvent for every websocketMessage event.
     * Returning null tells the smali hook to drop the event entirely.
     */
    public static String processGateway(String json) {
        try {
            if (json == null || json.isEmpty()) {
                return json;
            }

            // Cheap pre-filter so high frequency events don't pay for JSON parsing.
            if (!containsAny(json,
                    "\"MESSAGE_CREATE\"", "\"MESSAGE_UPDATE\"", "\"MESSAGE_DELETE\"",
                    "\"MESSAGE_DELETE_BULK\"", "\"READY\"", "\"USER_UPDATE\"",
                    "\"GUILD_CREATE\"", "\"premium_type\"")) {
                return json;
            }

            JSONObject root = new JSONObject(json);
            String type = root.optString("t", "");
            if (type.isEmpty()) {
                return json;
            }
            JSONObject data = root.optJSONObject("d");
            if (data == null) {
                return json;
            }

            switch (type) {
                case "READY":
                    return handleReady(root, data);
                case "USER_UPDATE":
                    return handleUserUpdate(root, data);
                case "GUILD_CREATE":
                    cacheGuildStickers(data);
                    return json;
                case "MESSAGE_CREATE":
                    cacheMessage(data, false);
                    return json;
                case "MESSAGE_UPDATE":
                    return handleMessageUpdate(root, data);
                case "MESSAGE_DELETE":
                    return handleMessageDelete(root, data);
                case "MESSAGE_DELETE_BULK":
                    return handleMessageDeleteBulk(root, data);
                default:
                    return json;
            }
        } catch (Throwable e) {
            LogUtils.log(TAG, "processGateway failed", e);
            return json;
        }
    }

    /**
     * Called at the start of NetworkingModule.sendRequestInternalReal so we can associate
     * React Native request ids with their URL when the response arrives.
     */
    public static void trackRequest(String url, int requestId) {
        try {
            if (url == null || !url.contains("/channels/") || !url.contains("/messages")) {
                return;
            }
            synchronized (REQUEST_URLS) {
                REQUEST_URLS.put(requestId, url);
                if (REQUEST_URLS.size() > 512) {
                    Iterator<Map.Entry<Integer, String>> it = REQUEST_URLS.entrySet().iterator();
                    if (it.hasNext()) {
                        it.next();
                        it.remove();
                    }
                }
            }
        } catch (Throwable e) {
            LogUtils.log(TAG, "trackRequest failed", e);
        }
    }

    /**
     * Called from s50/f0.D before a REST response body is emitted to JavaScript.
     * Message history is cached here so anti-delete/anti-edit also work for messages that
     * were loaded over REST instead of arriving as gateway MESSAGE_CREATE events.
     */
    public static String processResponse(int requestId, String data) {
        try {
            if (data == null) {
                return null;
            }
            String url;
            synchronized (REQUEST_URLS) {
                url = REQUEST_URLS.remove(requestId);
            }
            if (url == null || !url.contains("/messages")) {
                return data;
            }
            String trimmed = data.trim();
            if (trimmed.isEmpty() || (trimmed.charAt(0) != '[' && trimmed.charAt(0) != '{')) {
                return data;
            }
            if (trimmed.charAt(0) == '[') {
                JSONArray array = new JSONArray(trimmed);
                for (int i = 0; i < array.length(); i++) {
                    JSONObject message = array.optJSONObject(i);
                    if (message != null) {
                        cacheRestMessage(message);
                    }
                }
            } else {
                JSONObject message = new JSONObject(trimmed);
                if (message.has("id")
                        && (message.has("author") || message.has("channel_id") || message.has("content"))) {
                    cacheRestMessage(message);
                }
            }
        } catch (Throwable e) {
            LogUtils.log(TAG, "processResponse failed", e);
        }
        return data;
    }

    private static void cacheRestMessage(JSONObject data) {
        String id = data.optString("id", "");
        if (id.isEmpty()) {
            return;
        }
        String content = data.has("content") && !data.isNull("content")
                ? data.optString("content", "")
                : "";
        synchronized (LOCK) {
            if (MESSAGE_CACHE.containsKey(id)) {
                return;
            }
            MESSAGE_CACHE.put(id, new MessageInfo(
                    id,
                    data.optString("channel_id", ""),
                    getAuthorName(data),
                    content,
                    buildAttachmentSummary(data)));
        }
    }

    /**
     * Called from NetworkingModule.sendRequestInternalReal for string request bodies.
     */
    public static String processRequestBody(String url, String body) {
        try {
            if (url == null || body == null || body.length() < 2) {
                return body;
            }
            if (!url.contains("/channels/") || !url.contains("/messages")) {
                return body;
            }
            if (body.charAt(0) != '{') {
                return body;
            }

            JSONObject obj = new JSONObject(body);
            boolean changed = false;

            String content = null;
            if (obj.has("content") && !obj.isNull("content")) {
                content = obj.optString("content", null);
            }

            if (content != null) {
                String spoofed = spoofContent(content);
                if (!spoofed.equals(content)) {
                    obj.put("content", spoofed);
                    changed = true;
                }
            }

            if (obj.has("sticker_ids")
                    && Prefs.getBoolean(KEY_STICKER_SPOOF, true)
                    && actualPremiumType != 2) {
                JSONArray stickerIds = obj.optJSONArray("sticker_ids");
                if (stickerIds != null && stickerIds.length() > 0) {
                    String stickerId = stickerIds.optString(0, "");
                    if (!stickerId.isEmpty()) {
                        String ext = getStickerExtension(stickerId);
                        String stickerUrl = KEY_CDN + "/stickers/" + stickerId + ext;
                        String existing = obj.has("content") && !obj.isNull("content")
                                ? obj.optString("content", "")
                                : "";
                        if (existing.isEmpty()) {
                            obj.put("content", stickerUrl);
                        } else {
                            obj.put("content", existing + "\n" + stickerUrl);
                        }
                        obj.remove("sticker_ids");
                        changed = true;
                    }
                }
            }

            return changed ? obj.toString() : body;
        } catch (Throwable e) {
            LogUtils.log(TAG, "processRequestBody failed", e);
            return body;
        }
    }

    // ---------------------------------------------------------------------------------------
    // Native UI theming (React Native Fabric views)
    // ---------------------------------------------------------------------------------------

    /**
     * Called from ay/p.D after every React Native typeface resolution.
     */
    public static Typeface applyCustomFontToTypeface(Typeface original) {
        try {
            Typeface custom = getCustomTypeface();
            if (custom == null) {
                return original;
            }
            int style = original == null ? 0 : original.getStyle();
            if (style == 0 || style == custom.getStyle()) {
                return custom;
            }
            return Typeface.create(custom, style);
        } catch (Throwable e) {
            LogUtils.log(TAG, "applyCustomFontToTypeface failed", e);
            return original;
        }
    }

    /**
     * Called after br.r.o sets up the base React Native TextPaint.
     */
    public static void applyCustomFontToPaint(Paint paint) {
        if (paint == null) {
            return;
        }
        try {
            Typeface custom = getCustomTypeface();
            if (custom != null) {
                Typeface current = paint.getTypeface();
                int style = current == null ? 0 : current.getStyle();
                paint.setTypeface(style == 0 || style == custom.getStyle()
                        ? custom
                        : Typeface.create(custom, style));
            }
        } catch (Throwable e) {
            LogUtils.log(TAG, "applyCustomFontToPaint failed", e);
        }
    }

    /**
     * Called when ReactTextInputManager creates/configures EditTexts.
     */
    public static void applyCustomFontToTextView(TextView view) {
        if (view == null) {
            return;
        }
        try {
            Typeface custom = getCustomTypeface();
            if (custom != null) {
                Typeface current = view.getTypeface();
                int style = current == null ? 0 : current.getStyle();
                view.setTypeface(style == 0 || style == custom.getStyle()
                        ? custom
                        : Typeface.create(custom, style));
            }
        } catch (Throwable e) {
            LogUtils.log(TAG, "applyCustomFontToTextView failed", e);
        }
    }

    private static Typeface getCustomTypeface() {
        String font = Prefs.getString(PreferenceKeys.CUSTOM_FONT, CustomFont.DEFAULT_VALUE);
        String path = Prefs.getString(PreferenceKeys.CUSTOM_FONT_PATH, "");
        String key = font + "|" + path;
        if (!key.equals(cachedCustomFontKey)) {
            cachedCustomFontKey = key;
            cachedCustomFont = null;
            cachedCustomFont = CustomFont.load();
        }
        return cachedCustomFont;
    }

    /**
     * Called from BaseViewManager.setBackgroundColor for every React Native view that
     * sets a backgroundColor prop.
     */
    public static int mapBackgroundColor(View view, int color) {
        try {
            int alpha = color >>> 24;
            if (alpha == 0) {
                return color;
            }
            int mode = Prefs.getInt(PreferenceKeys.BACKGROUND_MODE, Background.MODE_OFF);
            if (mode == Background.MODE_OFF || !isDiscordSurfaceColor(color)) {
                return color;
            }
            if (mode == Background.MODE_COLOR) {
                int custom = Prefs.getInt(PreferenceKeys.BACKGROUND_COLOR, Color.BLACK);
                return Color.rgb(Color.red(custom), Color.green(custom), Color.blue(custom));
            }
            if (mode == Background.MODE_FILE
                    && (backgroundImageReady || hasBackgroundImage())) {
                return color & 0x00ffffff;
            }
        } catch (Throwable e) {
            LogUtils.log(TAG, "mapBackgroundColor failed", e);
        }
        return color;
    }

    private static boolean hasBackgroundImage() {
        try {
            String path = Prefs.getString(PreferenceKeys.BACKGROUND_PATH, null);
            return path != null && !path.isEmpty() && new java.io.File(path).exists();
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static boolean isDiscordSurfaceColor(int color) {
        int rgb = color & 0x00ffffff;
        for (int surface : SURFACE_COLORS) {
            if ((surface & 0x00ffffff) == rgb) {
                return true;
            }
        }
        // React Native exposes many more neutral surface shades than the handful of
        // palette constants above. Treat dark/light neutral grays as surfaces as well so
        // chat panes, server list, sheets and header backgrounds are all covered.
        int r = (rgb >> 16) & 0xff;
        int g = (rgb >> 8) & 0xff;
        int b = rgb & 0xff;
        int max = Math.max(r, Math.max(g, b));
        int min = Math.min(r, Math.min(g, b));
        int diff = max - min;
        if (diff <= 20) {
            if (max <= 118) {
                return true;
            }
            if (min >= 215 && diff <= 14) {
                return true;
            }
        }
        return false;
    }

    /**
     * Applies the custom background color/image to the activity window and decor. The
     * React Native surface views are made transparent (for image mode) or recolored (for
     * color mode) by mapBackgroundColor.
     */
    public static void applyActivityBackground(Activity activity) {
        if (activity == null) {
            return;
        }
        try {
            int mode = Prefs.getInt(PreferenceKeys.BACKGROUND_MODE, Background.MODE_OFF);
            Window window = activity.getWindow();
            View decor = window == null ? null : window.getDecorView();
            if (mode == Background.MODE_OFF) {
                backgroundImageReady = false;
                return;
            }
            View content = activity.findViewById(android.R.id.content);
            if (content != null) {
                content.setBackgroundColor(Color.TRANSPARENT);
            }
            if (mode == Background.MODE_COLOR) {
                int custom = Prefs.getInt(PreferenceKeys.BACKGROUND_COLOR, Color.BLACK);
                int opaque = Color.rgb(Color.red(custom), Color.green(custom), Color.blue(custom));
                if (window != null) {
                    window.setBackgroundDrawable(new ColorDrawable(opaque));
                }
                if (decor != null) {
                    decor.setBackgroundColor(opaque);
                }
                backgroundImageReady = false;
                return;
            }
            if (mode == Background.MODE_FILE) {
                String path = Prefs.getString(PreferenceKeys.BACKGROUND_PATH, null);
                Bitmap bitmap = loadBackgroundBitmap(path);
                if (bitmap == null) {
                    backgroundImageReady = false;
                    return;
                }
                if (window != null) {
                    Drawable d1 = new BitmapDrawable(activity.getResources(), bitmap);
                    if (d1 instanceof BitmapDrawable) {
                        ((BitmapDrawable) d1).setGravity(Gravity.FILL);
                    }
                    window.setBackgroundDrawable(d1);
                }
                if (decor != null) {
                    Drawable d2 = new BitmapDrawable(activity.getResources(), bitmap);
                    if (d2 instanceof BitmapDrawable) {
                        ((BitmapDrawable) d2).setGravity(Gravity.FILL);
                    }
                    decor.setBackground(d2);
                }
                backgroundImageReady = true;
            }
        } catch (Throwable e) {
            LogUtils.log(TAG, "applyActivityBackground failed", e);
        }
    }

    private static Bitmap loadBackgroundBitmap(String path) {
        try {
            if (path == null || path.isEmpty()) {
                return null;
            }
            Bitmap bitmap = BitmapFactory.decodeFile(path);
            if (bitmap == null) {
                return null;
            }
            if (Prefs.getBoolean(PreferenceKeys.BACKGROUND_BLUR, false)) {
                float level = Prefs.getFloat(PreferenceKeys.BACKGROUND_BLUR_LEVEL, 12.5f);
                if (level > 0) {
                    int scale = Math.max(2, Math.min(24, Math.round(level)));
                    int w = Math.max(1, bitmap.getWidth() / scale);
                    int h = Math.max(1, bitmap.getHeight() / scale);
                    Bitmap small = Bitmap.createScaledBitmap(bitmap, w, h, true);
                    Bitmap blurred = Bitmap.createScaledBitmap(
                            small, bitmap.getWidth(), bitmap.getHeight(), true);
                    if (small != bitmap) {
                        small.recycle();
                    }
                    if (blurred != bitmap) {
                        bitmap.recycle();
                    }
                    bitmap = blurred;
                }
            }
            return bitmap;
        } catch (Throwable e) {
            LogUtils.log(TAG, "loadBackgroundBitmap failed", e);
            return null;
        }
    }

    // ---------------------------------------------------------------------------------------
    // Gateway handlers
    // ---------------------------------------------------------------------------------------

    private static String handleReady(JSONObject root, JSONObject data) throws Exception {
        JSONObject user = data.optJSONObject("user");
        if (user != null) {
            String id = user.optString("id", "");
            if (!id.isEmpty()) {
                selfUserId = id;
            }
            actualPremiumType = user.optInt("premium_type", 0);
        }

        boolean changed = false;
        if (shouldSpoofPremium() && actualPremiumType != 2) {
            if (user != null && user.optInt("premium_type", 0) != 2) {
                user.put("premium_type", 2);
                changed = true;
            } else if (data.has("premium_type") && data.optInt("premium_type", 0) != 2) {
                data.put("premium_type", 2);
                changed = true;
            }
        }

        // READY can also contain guild objects with their sticker metadata.
        JSONArray guilds = data.optJSONArray("guilds");
        if (guilds != null) {
            for (int i = 0; i < guilds.length(); i++) {
                JSONObject guild = guilds.optJSONObject(i);
                if (guild != null) {
                    cacheStickersFromGuild(guild);
                }
            }
        }

        return root.toString();
    }

    private static String handleUserUpdate(JSONObject root, JSONObject data) throws Exception {
        JSONObject user = data.optJSONObject("user");
        JSONObject target = user != null ? user : data;
        String id = target.optString("id", "");
        if (id.isEmpty() || id.equals(selfUserId)) {
            if (target.has("premium_type") || id.equals(selfUserId)) {
                actualPremiumType = target.optInt("premium_type", actualPremiumType);
            }
            if (shouldSpoofPremium() && actualPremiumType != 2
                    && target.optInt("premium_type", 0) != 2) {
                target.put("premium_type", 2);
                if (user != null) {
                    data.put("user", user);
                }
                return root.toString();
            }
        }
        return root.toString();
    }

    private static void cacheGuildStickers(JSONObject data) {
        cacheStickersFromGuild(data);
    }

    private static void cacheStickersFromGuild(JSONObject guild) {
        JSONArray stickers = guild.optJSONArray("stickers");
        if (stickers != null) {
            synchronized (LOCK) {
                for (int i = 0; i < stickers.length(); i++) {
                    JSONObject sticker = stickers.optJSONObject(i);
                    if (sticker == null) {
                        continue;
                    }
                    String id = sticker.optString("id", "");
                    if (id.isEmpty()) {
                        continue;
                    }
                    int format = sticker.optInt("format_type", 1);
                    // 1 = png, 2 = apng, 3 = lottie, 4 = gif
                    STICKER_EXTENSIONS.put(id, format == 4 ? ".gif" : ".png");
                }
            }
        }
        JSONArray emojis = guild.optJSONArray("emojis");
        if (emojis != null) {
            synchronized (LOCK) {
                for (int i = 0; i < emojis.length(); i++) {
                    JSONObject emoji = emojis.optJSONObject(i);
                    if (emoji == null) {
                        continue;
                    }
                    String id = emoji.optString("id", "");
                    if (!id.isEmpty()) {
                        EMOJI_ANIMATED.put(id, emoji.optBoolean("animated", false));
                    }
                }
            }
        }
    }

    private static boolean isEmojiAnimated(String id) {
        synchronized (LOCK) {
            Boolean animated = EMOJI_ANIMATED.get(id);
            return animated != null && animated;
        }
    }

    private static void cacheMessage(JSONObject data, boolean updateOnly) {
        String id = data.optString("id", "");
        if (id.isEmpty()) {
            return;
        }

        String username = getAuthorName(data);
        String content = data.has("content") && !data.isNull("content")
                ? data.optString("content", "")
                : "";
        String attachmentSummary = buildAttachmentSummary(data);

        synchronized (LOCK) {
            MessageInfo existing = MESSAGE_CACHE.get(id);
            if (existing == null) {
                if (updateOnly) {
                    return;
                }
                MessageInfo info = new MessageInfo(
                        id,
                        data.optString("channel_id", ""),
                        username,
                        content,
                        attachmentSummary);
                MESSAGE_CACHE.put(id, info);
            } else if (data.has("content")) {
                existing.lastContent = content;
                existing.displayContent = content;
            }
        }
    }

    private static String getAuthorName(JSONObject data) {
        JSONObject author = data.optJSONObject("author");
        if (author != null) {
            String username = author.optString("username", "");
            if (username.isEmpty()) {
                username = author.optString("global_name", "");
            }
            if (!username.isEmpty()) {
                return username;
            }
        }
        return "unknown";
    }

    private static String buildAttachmentSummary(JSONObject data) {
        JSONArray attachments = data.optJSONArray("attachments");
        if (attachments == null || attachments.length() == 0) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < attachments.length(); i++) {
            JSONObject attachment = attachments.optJSONObject(i);
            if (attachment == null) {
                continue;
            }
            if (sb.length() > 0) {
                sb.append(", ");
            }
            String filename = attachment.optString("filename", "attachment");
            String url = attachment.optString("proxy_url", "");
            if (url.isEmpty()) {
                url = attachment.optString("url", "");
            }
            sb.append(filename);
            if (!url.isEmpty()) {
                sb.append(" (").append(url).append(')');
            }
        }
        return sb.toString();
    }

    private static String handleMessageUpdate(JSONObject root, JSONObject data) throws Exception {
        String id = data.optString("id", "");
        if (id.isEmpty()) {
            return root.toString();
        }

        if (!data.has("content") || data.isNull("content")) {
            return root.toString();
        }

        String newContent = data.optString("content", "");
        String editMode = Prefs.getString(KEY_ANTI_EDIT, "Off");
        boolean log = editMode.equalsIgnoreCase("Show Edit + Log");
        boolean enabled = editMode.equalsIgnoreCase("Show Edit") || log;
        String display = null;

        synchronized (LOCK) {
            MessageInfo info = MESSAGE_CACHE.get(id);
            if (info == null) {
                info = new MessageInfo(
                        id,
                        data.optString("channel_id", ""),
                        getAuthorName(data),
                        newContent,
                        buildAttachmentSummary(data));
                MESSAGE_CACHE.put(id, info);
                return root.toString();
            }

            String oldRaw = info.lastContent == null ? "" : info.lastContent;
            if (newContent.equals(oldRaw)) {
                return root.toString();
            }

            if (enabled) {
                if (log) {
                    logEditedMessage(info, oldRaw, newContent);
                }

                // Keep the whole visible history stacked above the newest edit. This mirrors
                // the old pre-React-UI anti-edit rendering without needing JS changes.
                if (info.displayContent == null || info.displayContent.isEmpty()) {
                    display = newContent;
                } else {
                    display = info.displayContent + "\n" + newContent;
                }
                info.displayContent = display;
            }
            info.lastContent = newContent;
        }

        if (display != null) {
            data.put("content", display);
        }
        return root.toString();
    }

    private static String handleMessageDelete(JSONObject root, JSONObject data) {
        String mode = Prefs.getString(KEY_ANTI_DELETE, "Off");
        boolean block = mode.startsWith("Block Delete");
        String id = data.optString("id", "");

        MessageInfo info;
        synchronized (LOCK) {
            info = MESSAGE_CACHE.remove(id);
        }

        if (block) {
            if (mode.equalsIgnoreCase("Block Delete + Log") && info != null) {
                logDeletedMessage(info);
            }
            return null;
        }
        return root.toString();
    }

    private static String handleMessageDeleteBulk(JSONObject root, JSONObject data) {
        String mode = Prefs.getString(KEY_ANTI_DELETE, "Off");
        boolean block = mode.startsWith("Block Delete");
        boolean log = mode.equalsIgnoreCase("Block Delete + Log");
        JSONArray ids = data.optJSONArray("ids");

        if (ids != null) {
            for (int i = 0; i < ids.length(); i++) {
                String id = ids.optString(i, "");
                if (id.isEmpty()) {
                    continue;
                }
                MessageInfo info;
                synchronized (LOCK) {
                    info = MESSAGE_CACHE.remove(id);
                }
                if (block && log && info != null) {
                    logDeletedMessage(info);
                }
            }
        }

        if (block) {
            return null;
        }
        return root.toString();
    }

    // ---------------------------------------------------------------------------------------
    // Outgoing content transformations
    // ---------------------------------------------------------------------------------------

    private static String spoofContent(String content) {
        if (content == null || content.indexOf('<') < 0) {
            return content;
        }
        String mode = Prefs.getString(KEY_EMOTE_MODE, "Off");
        boolean newSpoof = mode.startsWith("Nitro Spoof");
        boolean oldSpoof = mode.equalsIgnoreCase("Old Nitro Spoof");
        if (!newSpoof && !oldSpoof) {
            return content;
        }
        if (actualPremiumType == 2) {
            return content;
        }

        int px = 48;
        if (mode.equalsIgnoreCase("Nitro Spoof (Bigger Emotes)")) {
            px = 64;
        } else if (mode.equalsIgnoreCase("Nitro Spoof (Full Size)")) {
            px = -1;
        }

        Matcher matcher = EMOJI_PATTERN.matcher(content);
        StringBuffer sb = new StringBuffer();
        boolean matched = false;
        while (matcher.find()) {
            matched = true;
            String animated = matcher.group(1);
            String emojiId = matcher.group(3);
            if (newSpoof) {
                boolean isGif = "a".equals(animated) || isEmojiAnimated(emojiId);
                String ext = isGif ? "gif" : "png";
                String url = KEY_CDN + "/emojis/" + emojiId + "." + ext + "?v=1";
                if (px > 0) {
                    url = url + "&size=" + px + (isGif ? "" : "&quality=lossless");
                }
                matcher.appendReplacement(sb, Matcher.quoteReplacement(url));
            } else {
                String replacement = "a".equals(animated)
                        ? "<\u200ba:" + matcher.group(2) + ":" + emojiId + ">"
                        : "<\u200b:" + matcher.group(2) + ":" + emojiId + ">";
                matcher.appendReplacement(sb, Matcher.quoteReplacement(replacement));
            }
        }
        if (!matched) {
            return content;
        }
        matcher.appendTail(sb);
        return sb.toString();
    }

    private static String getStickerExtension(String stickerId) {
        synchronized (LOCK) {
            String ext = STICKER_EXTENSIONS.get(stickerId);
            if (ext != null) {
                return ext;
            }
        }
        return ".png";
    }

    private static boolean shouldSpoofPremium() {
        String mode = Prefs.getString(KEY_EMOTE_MODE, "Off");
        boolean emoteSpoof = mode.startsWith("Nitro Spoof") || mode.equalsIgnoreCase("Old Nitro Spoof");
        boolean stickerSpoof = Prefs.getBoolean(KEY_STICKER_SPOOF, true);
        return emoteSpoof || stickerSpoof;
    }

    // ---------------------------------------------------------------------------------------
    // Logging helpers (same storage/Hakecord layout as the old FileLogger)
    // ---------------------------------------------------------------------------------------

    private static void logDeletedMessage(MessageInfo info) {
        String date = formatNow();
        String author = info.author == null || info.author.isEmpty() ? "unknown" : info.author;
        if (info.lastContent != null && !info.lastContent.isEmpty()) {
            String line = "[" + date + "]: A message from @" + author
                    + " was deleted (" + info.lastContent + ")";
            appendLog("Deleted Messages", "messages", line);
        }
        if (info.attachments != null && !info.attachments.isEmpty()) {
            String line = "[" + date + "]: An attachment from @" + author
                    + " was deleted (" + info.attachments + ")";
            appendLog("Deleted Messages", "attachments", line);
        }
    }

    private static void logEditedMessage(MessageInfo info, String oldContent, String newContent) {
        String date = formatNow();
        String author = info.author == null || info.author.isEmpty() ? "unknown" : info.author;
        String line = "[" + date + "]: A message from @" + author
                + " was edited ('" + oldContent + "' was changed to '" + newContent + "')";
        appendLog("Edited Messages", "messages", line);
    }

    private static String formatNow() {
        try {
            return new SimpleDateFormat("M/d/yy, hh:mm:ss a", Locale.US).format(new Date());
        } catch (Throwable ignored) {
            return Long.toString(System.currentTimeMillis());
        }
    }

    private static void appendLog(String dirName, String fileName, String line) {
        try {
            File directory = new File(FileUtils.getBluecordDir(), dirName);
            if (!directory.exists()) {
                directory.mkdirs();
            }
            File target = FileUtils.getSafSafePath(new File(directory, fileName + ".txt"));
            OutputStreamWriter writer = new OutputStreamWriter(
                    new FileOutputStream(target, true), "UTF-8");
            try {
                writer.append(line);
                writer.append("\r\n");
                writer.flush();
            } finally {
                writer.close();
            }
        } catch (Throwable e) {
            LogUtils.log(TAG, "failed to write " + dirName + "/" + fileName, e);
        }
    }

    private static String modeString(String value) {
        return value == null ? "" : value;
    }

    private static String getEditMode(String value) {
        return value;
    }

    private static boolean containsAny(String haystack, String... needles) {
        for (String needle : needles) {
            if (haystack.contains(needle)) {
                return true;
            }
        }
        return false;
    }
}
