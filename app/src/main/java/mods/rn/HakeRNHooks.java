package mods.rn;

import android.animation.ArgbEvaluator;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.SystemClock;
import android.text.Spannable;
import android.text.Spanned;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.style.ForegroundColorSpan;
import android.text.style.MetricAffectingSpan;
import android.text.style.UpdateAppearance;
import android.util.DisplayMetrics;
import android.view.Gravity;
import android.view.View;
import android.view.ViewParent;
import android.view.Window;
import android.widget.TextView;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.File;
import java.io.FileOutputStream;
import java.io.OutputStreamWriter;
import java.lang.reflect.Method;
import java.math.BigInteger;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.WeakHashMap;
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
 * - React Native text/image/view managers for the theme mods
 *
 * All state kept here is self contained and only depends on Android + mods.preference.
 */
@SuppressWarnings("unused")
public final class HakeRNHooks {

    public static final String BUILTIN_HAKE_BG = "builtin:hake_background";

    private static final String TAG = HakeRNHooks.class.getSimpleName();

    private static final String KEY_EMOTE_MODE = PreferenceKeys.EMOTE_MODE;
    private static final String KEY_ANTI_DELETE = PreferenceKeys.ANTI_DELETE_MODE;
    private static final String KEY_ANTI_EDIT = PreferenceKeys.ANTI_EDIT_MODE;
    private static final String KEY_STICKER_SPOOF = PreferenceKeys.STICKER_SPOOF;
    private static final String KEY_CDN = "https://cdn.discordapp.com";
    private static final String DELETED_SUFFIX = " (DELETED)";
    private static final int TAG_ORIG_TEXT_COLOR = 0x48414b45;

    private static final int MAX_CACHE = 2500;
    private static final int MAX_INDEX = 6000;

    private static final Pattern EMOJI_PATTERN =
            Pattern.compile("<(a?):([^:>]+):(\\d+)>");
    private static final Pattern SIZE_PARAM =
            Pattern.compile("([?&])size=\\d+");

    private static final int[] RAINBOW_COLORS = {
            0xffe5e5ea, 0xfffea7b9, 0xffcd9aec, 0xffb5b8f8, 0xff87beff,
            0xff97f2c3, 0xffbbe061, 0xfff9e560, 0xffffb43f, 0xffcfa075,
            0xffe5e5ea
    };
    private static final ArgbEvaluator ARGB_EVALUATOR = new ArgbEvaluator();

    private static final Object LOCK = new Object();
    private static final LinkedHashMap<String, MessageInfo> MESSAGE_CACHE =
            new LinkedHashMap<String, MessageInfo>(MAX_CACHE, 0.75f, true) {
                @Override
                protected boolean removeEldestEntry(Map.Entry<String, MessageInfo> eldest) {
                    return size() > MAX_CACHE;
                }
            };
    // Text shown by a message -> owning message (for native text color/rainbow hooks).
    private static final LinkedHashMap<String, MessageInfo> TEXT_INDEX =
            new LinkedHashMap<String, MessageInfo>(MAX_CACHE * 2, 0.75f, false) {
                @Override
                protected boolean removeEldestEntry(Map.Entry<String, MessageInfo> eldest) {
                    return size() > MAX_INDEX;
                }
            };
    // Author display name -> owning message (for author color hook).
    private static final LinkedHashMap<String, MessageInfo> AUTHOR_INDEX =
            new LinkedHashMap<String, MessageInfo>(1024, 0.75f, false) {
                @Override
                protected boolean removeEldestEntry(Map.Entry<String, MessageInfo> eldest) {
                    return size() > MAX_INDEX;
                }
            };
    private static final LinkedHashMap<String, String> STICKER_EXTENSIONS =
            new LinkedHashMap<String, String>(256, 0.75f, true);
    private static final LinkedHashMap<String, Boolean> EMOJI_ANIMATED =
            new LinkedHashMap<String, Boolean>(512, 0.75f, true);
    // Guild role id -> packed (position << 24) | rgb color for Match Role Color.
    private static final LinkedHashMap<String, Integer> ROLE_COLORS =
            new LinkedHashMap<String, Integer>(1024, 0.75f, true);
    private static final LinkedHashMap<Integer, String> REQUEST_URLS =
            new LinkedHashMap<Integer, String>(256, 0.75f, true);
    private static final WeakHashMap<TextView, ValueAnimator> TYPING_ANIMATORS =
            new WeakHashMap<TextView, ValueAnimator>();

    private static volatile Object reactContext;
    private static volatile String selfUserId = "";
    private static volatile int actualPremiumType = 0;
    private static volatile boolean backgroundImageReady = false;
    private static volatile Typeface cachedCustomFont;
    private static volatile String cachedCustomFontKey = "";

    // Cached preference values (refreshed by HakecordInit / BlueSettingsActivity).
    private static volatile String textColorMode = "Default";
    private static volatile int incomingTextColor = 0xffffffff;
    private static volatile int outgoingTextColor = 0xffffffff;
    private static volatile int deletedMessageColor = 0xffe00404;
    private static volatile boolean customAuthorColors = false;
    private static volatile int incomingAuthorTextColor = 0xffffffff;
    private static volatile int outgoingAuthorTextColor = 0xffffffff;
    private static volatile boolean animateTypingBox = false;
    private static volatile boolean animateTextMessages = false;
    private static volatile int rainbowDuration = 2500;
    private static volatile boolean squarePictures = false;
    private static volatile boolean marqueeNames = false;
    private static volatile boolean resizeIcons = false;
    private static volatile boolean removeAnimatedIcons = false;
    private static volatile boolean removeGiftButton = false;
    private static volatile boolean removeCallButtons = false;
    private static volatile boolean removeInviteButton = false;
    private static volatile boolean hideReactionDelete = false;

    // Discord 359 dark theme surface colors only. White/light-grey pills and badges
    // (such as "EARLY ACCESS") are intentionally excluded so dark text on light pills
    // stays crisp and readable.
    private static final int[] SURFACE_COLORS = {
            0xff313338, 0xff2b2d31, 0xff1e1f22, 0xff232428, 0xff383a40,
            0xff404249, 0xff111214, 0xff26272a, 0xff2e3035, 0xff36393f,
            0xff202225, 0xff292b2f, 0xff242529, 0xff393c41, 0xff35373c,
            0xff121214, 0xff0f1012, 0xff000000
    };

    private HakeRNHooks() {
    }

    /**
     * Reloads the cached pref values. Called from HakecordInit and whenever a setting changes.
     */
    public static void refreshConfig() {
        try {
            textColorMode = Prefs.getString(PreferenceKeys.COLOR_MODE, "Default");
            incomingTextColor = Prefs.getInt(PreferenceKeys.COLOR_TEXT_INCOMING, Color.WHITE);
            outgoingTextColor = Prefs.getInt(PreferenceKeys.COLOR_TEXT_OUTGOING, Color.WHITE);
            deletedMessageColor = Prefs.getInt(
                    PreferenceKeys.COLOR_DELETED_MESSAGE, Color.parseColor("#e00404"));
            customAuthorColors = Prefs.getBoolean(PreferenceKeys.COLOR_AUTHORS_ENABLE, false);
            incomingAuthorTextColor = Prefs.getInt(PreferenceKeys.COLOR_AUTHORS_INCOMING, Color.WHITE);
            outgoingAuthorTextColor = Prefs.getInt(PreferenceKeys.COLOR_AUTHORS_OUTGOING, Color.WHITE);
            animateTypingBox = Prefs.getBoolean(PreferenceKeys.COLOR_ANIMATE_TYPING, false);
            animateTextMessages = Prefs.getBoolean(PreferenceKeys.COLOR_ANIMATE_MESSAGE, false);
            switch (Prefs.getInt(PreferenceKeys.RAINBOW_CYCLE_SPEED, 3)) {
                case 0: rainbowDuration = 10000; break;
                case 1: rainbowDuration = 7500; break;
                case 2: rainbowDuration = 5000; break;
                case 3: rainbowDuration = 2500; break;
                case 4: rainbowDuration = 1000; break;
                default: rainbowDuration = 5000; break;
            }
            squarePictures = Prefs.getBoolean(PreferenceKeys.SQUARE_PICTURES, false);
            marqueeNames = Prefs.getBoolean(PreferenceKeys.MARQUEE_NAMES, false);
            resizeIcons = Prefs.getBoolean(PreferenceKeys.RESIZE_ICONS, false);
            removeAnimatedIcons = Prefs.getBoolean(PreferenceKeys.REMOVE_ANIMATED_ICONS, false);
            removeGiftButton = Prefs.getBoolean(PreferenceKeys.REMOVE_GIFT_BUTTON, false);
            removeCallButtons = Prefs.getBoolean(PreferenceKeys.HIDE_CALL_BUTTONS, false);
            removeInviteButton = Prefs.getBoolean(PreferenceKeys.HIDE_INVITE_BUTTON, false);
            hideReactionDelete = Prefs.getBoolean(PreferenceKeys.HIDE_REACTION_DELETE, false);
        } catch (Throwable e) {
            LogUtils.log(TAG, "refreshConfig failed", e);
        }
    }

    private static final class MessageInfo {
        final String id;
        final String channelId;
        final String author;
        final String authorAlt;
        final String authorId;
        final String attachments;
        final String rawJson;
        String lastContent;
        String displayContent;
        boolean deleted;
        int roleColor;

        MessageInfo(String id, String channelId, String author, String authorAlt, String authorId,
                    String content, String attachments, String rawJson) {
            this.id = id;
            this.channelId = channelId;
            this.author = author == null ? "" : author;
            this.authorAlt = authorAlt == null ? "" : authorAlt;
            this.authorId = authorId == null ? "" : authorId;
            this.lastContent = content == null ? "" : content;
            this.displayContent = this.lastContent;
            this.attachments = attachments == null ? "" : attachments;
            this.rawJson = rawJson == null ? "" : rawJson;
        }

        boolean isSelf() {
            String self = selfUserId;
            return self != null && !self.isEmpty() && self.equals(authorId);
        }
    }

    private static final class HakeTextColorSpan extends ForegroundColorSpan {
        HakeTextColorSpan(int color) {
            super(color);
        }

        @Override
        public void updateDrawState(TextPaint paint) {
            if (paint != null) {
                paint.setShader(null);
            }
            super.updateDrawState(paint);
        }
    }

    private static final class HakeFontSpan extends MetricAffectingSpan {
        private final Typeface typeface;

        HakeFontSpan(Typeface typeface) {
            this.typeface = typeface;
        }

        @Override
        public void updateDrawState(TextPaint paint) {
            apply(paint);
        }

        @Override
        public void updateMeasureState(TextPaint paint) {
            apply(paint);
        }

        private void apply(TextPaint paint) {
            try {
                Typeface current = paint.getTypeface();
                int style = current == null ? 0 : current.getStyle();
                paint.setTypeface(style == 0 || style == typeface.getStyle()
                        ? typeface
                        : Typeface.create(typeface, style));
            } catch (Throwable ignored) {
            }
        }
    }

    private static final class RainbowSpan extends android.text.style.CharacterStyle
            implements UpdateAppearance {
        @Override
        public void updateDrawState(TextPaint paint) {
            if (paint == null) {
                return;
            }
            try {
                paint.setShader(null);
                paint.setColor(currentRainbowColor());
            } catch (Throwable ignored) {
            }
        }
    }

    private static int currentRainbowColor() {
        int duration = rainbowDuration;
        if (duration <= 0) {
            duration = 2500;
        }
        long cycle = (long) duration * 2L;
        long t = SystemClock.uptimeMillis() % cycle;
        float phase = (float) t / (float) duration;
        if (phase > 1f) {
            phase = 2f - phase;
        }
        float pos = phase * (RAINBOW_COLORS.length - 1);
        int index = (int) pos;
        if (index >= RAINBOW_COLORS.length - 1) {
            return RAINBOW_COLORS[RAINBOW_COLORS.length - 1];
        }
        float frac = pos - index;
        return (Integer) ARGB_EVALUATOR.evaluate(
                frac, RAINBOW_COLORS[index], RAINBOW_COLORS[index + 1]);
    }

    /**
     * Called from WebSocketModule.sendEvent so bulk delete can emit synthetic message updates.
     */
    public static void captureReactContext(Context context) {
        if (context != null) {
            reactContext = context;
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
                    "\"MESSAGE_DELETE_BULK\"", "\"MESSAGE_REACTION_REMOVE\"", "\"READY\"",
                    "\"USER_UPDATE\"", "\"CURRENT_USER_UPDATE\"", "\"GUILD_CREATE\"",
                    "\"premium_type\"")) {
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
                case "CURRENT_USER_UPDATE":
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
                case "MESSAGE_REACTION_REMOVE":
                    if (hideReactionDelete) {
                        String userId = data.optString("user_id", "");
                        if (!userId.isEmpty() && !userId.equals(selfUserId)) {
                            return null;
                        }
                    }
                    return json;
                default:
                    return json;
            }
        } catch (Throwable e) {
            LogUtils.log(TAG, "processGateway failed", e);
            return json;
        }
    }

    private static String extractUrlPath(String url) {
        if (url == null || url.isEmpty()) {
            return "";
        }
        int end = url.length();
        int q = url.indexOf('?');
        if (q >= 0 && q < end) {
            end = q;
        }
        int hash = url.indexOf('#');
        if (hash >= 0 && hash < end) {
            end = hash;
        }
        String path = url.substring(0, end);
        while (path.length() > 1 && path.endsWith("/")) {
            path = path.substring(0, path.length() - 1);
        }
        return path;
    }

    private static boolean isSelfUserEndpoint(String url) {
        String path = extractUrlPath(url);
        if (path.endsWith("/users/@me") || path.endsWith("/users/@me/profile")) {
            return true;
        }
        String self = selfUserId;
        return self != null && !self.isEmpty() && path.endsWith("/users/" + self + "/profile");
    }

    /**
     * Called at the start of NetworkingModule.sendRequestInternalReal so we can associate
     * React Native request ids with their URL when the response arrives.
     */
    public static void trackRequest(String url, int requestId) {
        try {
            if (url == null) {
                return;
            }
            String path = extractUrlPath(url);
            boolean isMessages = path.contains("/channels/") && path.contains("/messages");
            if (!isMessages && !isSelfUserEndpoint(url)) {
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
            if (url == null) {
                return data;
            }
            if (isSelfUserEndpoint(url)) {
                return spoofUserResponse(data);
            }
            if (!extractUrlPath(url).contains("/messages")) {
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

    private static String spoofUserResponse(String data) {
        try {
            String trimmed = data.trim();
            if (trimmed.isEmpty() || trimmed.charAt(0) != '{') {
                return data;
            }
            JSONObject obj = new JSONObject(trimmed);
            JSONObject wrapperUser = obj.optJSONObject("user");
            boolean hasWrapper = wrapperUser != null;
            JSONObject user = hasWrapper ? wrapperUser : obj;
            boolean hasUserIdentity = user != null
                    && (hasWrapper || user.has("username") || user.has("discriminator"));
            if (!hasUserIdentity && !obj.has("perks") && !obj.has("premium_type")) {
                return data;
            }
            if (user != null && hasUserIdentity) {
                String id = user.optString("id", "");
                if (!id.isEmpty() && (!hasWrapper || selfUserId.isEmpty() || id.equals(selfUserId))) {
                    selfUserId = id;
                }
                if (user.has("premium_type")) {
                    actualPremiumType = !user.isNull("premium_type")
                            ? user.optInt("premium_type", actualPremiumType)
                            : 0;
                }
            } else if (obj.has("premium_type")) {
                actualPremiumType = !obj.isNull("premium_type")
                        ? obj.optInt("premium_type", actualPremiumType)
                        : 0;
            }

            boolean changed = false;
            StringBuilder diag = new StringBuilder();
            if (shouldSpoofPremium() && actualPremiumType != 2) {
                if (user != null && (hasUserIdentity || user.has("perks") || user.has("premium_type"))) {
                    changed |= spoofPremiumAndPerks(user, diag);
                }
                if (user != obj && (obj.has("perks") || obj.has("premium_type"))) {
                    changed |= spoofPremiumAndPerks(obj, diag.length() == 0 ? diag : null);
                }
            }
            LogUtils.log(TAG, "spoofUserResponse actualPremiumType=" + actualPremiumType
                    + (diag.length() > 0 ? " " + diag : " perks=untouched")
                    + " changed=" + changed);
            return changed ? obj.toString() : data;
        } catch (Throwable e) {
            LogUtils.log(TAG, "spoofUserResponse failed", e);
        }
        return data;
    }

    private static void cacheRestMessage(JSONObject data) {
        cacheMessage(data, false);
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
            startRainbowTyping(view);
        } catch (Throwable e) {
            LogUtils.log(TAG, "applyCustomFontToTextView failed", e);
        }
    }

    private static void startRainbowTyping(final TextView view) {
        if (!animateTypingBox) {
            return;
        }
        synchronized (TYPING_ANIMATORS) {
            if (TYPING_ANIMATORS.containsKey(view)) {
                return;
            }
            ValueAnimator va = new ValueAnimator();
            va.setIntValues(RAINBOW_COLORS);
            va.setEvaluator(new ArgbEvaluator());
            va.addUpdateListener(animation ->
                    view.setTextColor((Integer) animation.getAnimatedValue()));
            va.setRepeatMode(ValueAnimator.REVERSE);
            va.setRepeatCount(-1);
            va.setDuration(rainbowDuration);
            view.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
                @Override
                public void onViewAttachedToWindow(View v) {
                }

                @Override
                public void onViewDetachedFromWindow(View v) {
                    synchronized (TYPING_ANIMATORS) {
                        ValueAnimator anim = TYPING_ANIMATORS.remove(v);
                        if (anim != null) {
                            anim.cancel();
                        }
                    }
                }
            });
            TYPING_ANIMATORS.put(view, va);
            va.start();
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
     * Called from com.discord.chat.presentation.message.view.MessageContentView before
     * setDraweeSpanStringBuilder(SpannableStringBuilder). Gives us the exact messageId.
     */
    public static void onMessageContent(TextView view, Spannable spannable, String messageId) {
        if (spannable == null) {
            return;
        }
        try {
            MessageInfo direct = null;
            if (messageId != null && !messageId.isEmpty()) {
                synchronized (LOCK) {
                    direct = MESSAGE_CACHE.get(messageId);
                }
            }
            applySpannableTheme(spannable, direct, view);
        } catch (Throwable e) {
            LogUtils.log(TAG, "onMessageContent failed", e);
        }
    }

    /**
     * Alias for onMessageContent for API completeness.
     */
    public static void postProcessMessageSpannable(TextView view, Spannable spannable, String messageId) {
        onMessageContent(view, spannable, messageId);
    }

    /**
     * Called from br.r.h branches / ReactTextViewManager / PreparedLayoutTextViewManager / br.d
     * for every text spannable. Applies message text colors, author colors, deleted color,
     * rainbow and custom font.
     */
    public static void postProcessSpannable(Spannable spannable) {
        if (spannable == null) {
            return;
        }
        try {
            applySpannableTheme(spannable, null, null);
        } catch (Throwable e) {
            LogUtils.log(TAG, "postProcessSpannable failed", e);
        }
    }

    private static void applySpannableTheme(Spannable spannable, MessageInfo directMessage, TextView view) {
        int length = spannable.length();
        removeSpans(spannable, HakeTextColorSpan.class);
        removeSpans(spannable, RainbowSpan.class);
        removeSpans(spannable, HakeFontSpan.class);
        if (length == 0) {
            restoreOriginalTextColor(view);
            return;
        }

        String raw = spannable.toString();
        String trimmed = raw.trim();
        if (trimmed.isEmpty()) {
            restoreOriginalTextColor(view);
            return;
        }

        Object span = null;
        boolean deleted = (directMessage != null && directMessage.deleted)
                || raw.contains(DELETED_SUFFIX);
        if (deleted) {
            span = new HakeTextColorSpan(deletedMessageColor);
        } else {
            MessageInfo message = directMessage != null ? directMessage : lookupMessage(trimmed);
            if (message != null) {
                if (animateTextMessages) {
                    span = new RainbowSpan();
                } else if ("Custom Colors".equals(textColorMode)) {
                    int color = message.isSelf() ? outgoingTextColor : incomingTextColor;
                    span = new HakeTextColorSpan(color);
                } else if ("Match Role Color".equals(textColorMode)
                        && message.roleColor != 0) {
                    span = new HakeTextColorSpan(message.roleColor);
                }
            } else if (customAuthorColors) {
                MessageInfo author = lookupAuthor(trimmed);
                if (author != null) {
                    int color = author.isSelf() ? outgoingAuthorTextColor : incomingAuthorTextColor;
                    span = new HakeTextColorSpan(color);
                }
            }
        }
        if (span != null) {
            // Remove existing ForegroundColorSpan (including RN's cr.i subclass) and
            // cr.e gradient spans so Discord/RN spans cannot override our text color/rainbow.
            removeConflictingColorSpans(spannable);
            spannable.setSpan(span, 0, length, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        }
        if (view != null) {
            if (span instanceof HakeTextColorSpan) {
                if (!(view.getTag(TAG_ORIG_TEXT_COLOR) instanceof Integer)) {
                    view.setTag(TAG_ORIG_TEXT_COLOR, view.getCurrentTextColor());
                }
                view.setTextColor(((HakeTextColorSpan) span).getForegroundColor());
            } else {
                restoreOriginalTextColor(view);
            }
            if (span instanceof RainbowSpan) {
                view.postInvalidateOnAnimation();
            }
        }
        Typeface custom = getCustomTypeface();
        if (custom != null) {
            spannable.setSpan(new HakeFontSpan(custom), 0, length,
                    Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        }
    }

    private static void restoreOriginalTextColor(TextView view) {
        if (view == null) {
            return;
        }
        Object saved = view.getTag(TAG_ORIG_TEXT_COLOR);
        if (saved instanceof Integer) {
            view.setTextColor((Integer) saved);
            view.setTag(TAG_ORIG_TEXT_COLOR, null);
        }
    }

    private static void removeConflictingColorSpans(Spannable spannable) {
        int length = spannable.length();
        ForegroundColorSpan[] colorSpans = spannable.getSpans(0, length, ForegroundColorSpan.class);
        if (colorSpans != null) {
            for (ForegroundColorSpan cs : colorSpans) {
                spannable.removeSpan(cs);
            }
        }
        Object[] allSpans = spannable.getSpans(0, length, Object.class);
        if (allSpans != null) {
            for (Object s : allSpans) {
                if (s != null) {
                    String name = s.getClass().getName();
                    if ("cr.e".equals(name)) {
                        spannable.removeSpan(s);
                    }
                }
            }
        }
    }

    private static void removeSpans(Spannable spannable, Class<?> type) {
        Object[] spans = spannable.getSpans(0, spannable.length(), type);
        for (Object span : spans) {
            spannable.removeSpan(span);
        }
    }

    private static MessageInfo lookupMessage(String text) {
        if (text.isEmpty()) {
            return null;
        }
        String stripped = stripMarkdown(text);
        synchronized (LOCK) {
            MessageInfo info = TEXT_INDEX.get(text);
            if (info == null && !stripped.equals(text)) {
                info = TEXT_INDEX.get(stripped);
            }
            if (info == null && text.length() >= 8) {
                // Fallback for messages with mentions/emoji transformed by the JS renderer.
                for (MessageInfo candidate : MESSAGE_CACHE.values()) {
                    String content = candidate.displayContent;
                    if (content != null && content.length() >= 8
                            && (text.contains(content) || content.contains(text))) {
                        return candidate;
                    }
                }
            }
            return info;
        }
    }

    private static MessageInfo lookupAuthor(String text) {
        if (text.isEmpty()) {
            return null;
        }
        synchronized (LOCK) {
            return AUTHOR_INDEX.get(text);
        }
    }

    private static String stripMarkdown(String value) {
        try {
            String out = value;
            out = out.replace("**", "").replace("__", "").replace("~~", "")
                    .replace("||", "").replace("`", "").replace("*", "")
                    .replace("_", "");
            return out;
        } catch (Throwable e) {
            return value;
        }
    }

    /**
     * Called from br.d.onDraw so rainbow spans repaint smoothly and marquee stays enabled.
     */
    public static void onTextViewDraw(TextView view) {
        if (view == null) {
            return;
        }
        try {
            if (marqueeNames && view.getMaxLines() == 1) {
                if (view.getEllipsize() != TextUtils.TruncateAt.MARQUEE) {
                    view.setEllipsize(TextUtils.TruncateAt.MARQUEE);
                    view.setMarqueeRepeatLimit(-1);
                }
                if (!view.isSelected()) {
                    view.setSelected(true);
                }
            }
            if (animateTextMessages) {
                CharSequence cs = view.getText();
                if (cs instanceof Spanned) {
                    RainbowSpan[] spans = ((Spanned) cs).getSpans(
                            0, cs.length(), RainbowSpan.class);
                    if (spans != null && spans.length > 0) {
                        view.postInvalidateOnAnimation();
                    }
                }
            }
        } catch (Throwable e) {
            LogUtils.log(TAG, "onTextViewDraw failed", e);
        }
    }

    /**
     * Called from PreparedLayoutTextView.onDraw so Fabric text views also animate rainbow spans.
     */
    public static void onPreparedTextDraw(View view, CharSequence text) {
        if (view == null || !animateTextMessages || !(text instanceof Spanned)) {
            return;
        }
        try {
            RainbowSpan[] spans = ((Spanned) text).getSpans(
                    0, text.length(), RainbowSpan.class);
            if (spans != null && spans.length > 0) {
                view.postInvalidateOnAnimation();
            }
        } catch (Throwable e) {
            LogUtils.log(TAG, "onPreparedTextDraw failed", e);
        }
    }

    /**
     * Called from ReactTextViewManager.onAfterUpdateTransaction to apply marquee.
     */
    public static void applyMarquee(TextView view) {
        if (view == null || !marqueeNames) {
            return;
        }
        try {
            if (view.getMaxLines() == 1) {
                view.setEllipsize(TextUtils.TruncateAt.MARQUEE);
                view.setMarqueeRepeatLimit(-1);
                view.setSelected(true);
            }
        } catch (Throwable e) {
            LogUtils.log(TAG, "applyMarquee failed", e);
        }
    }

    // ---------------------------------------------------------------------------------------
    // Image / button mods
    // ---------------------------------------------------------------------------------------

    /**
     * Called from tq/j.f after the image source URI is read from the React props.
     */
    public static String processImageUri(String uri) {
        try {
            if (uri == null || uri.isEmpty()) {
                return uri;
            }
            if (!isDiscordIconUri(uri)) {
                return uri;
            }
            String result = uri;
            if (removeAnimatedIcons) {
                int q = result.indexOf('?');
                String base = q >= 0 ? result.substring(0, q) : result;
                String query = q >= 0 ? result.substring(q) : "";
                int hash = base.indexOf('#');
                if (hash >= 0) {
                    query = base.substring(hash) + query;
                    base = base.substring(0, hash);
                }
                if (base.endsWith(".gif") || base.endsWith(".webp")) {
                    base = base.substring(0, base.length() - 4) + ".png";
                    result = base + query;
                }
            }
            if (resizeIcons) {
                Matcher matcher = SIZE_PARAM.matcher(result);
                if (matcher.find()) {
                    result = matcher.replaceFirst("$1size=512");
                } else {
                    result = result + (result.contains("?") ? "&" : "?") + "size=512";
                }
            }
            return result;
        } catch (Throwable e) {
            LogUtils.log(TAG, "processImageUri failed", e);
            return uri;
        }
    }

    private static boolean isDiscordIconUri(String uri) {
        if (!(uri.contains("discordapp.com") || uri.contains("discord.com"))) {
            return false;
        }
        return uri.contains("/avatars/")
                || uri.contains("/icons/")
                || uri.contains("/emojis/")
                || uri.contains("/app-icons/")
                || uri.contains("/embed/avatars/")
                || uri.contains("/banners/");
    }

    /**
     * Called from the React Native image border radius setters.
     */
    public static float fixImageRadius(float radius) {
        if (squarePictures) {
            return 0f;
        }
        int cssRadius = Prefs.getInt(mods.ui.HakecordTheme.KEY_CUSTOM_CSS_RADIUS, -1);
        if (cssRadius >= 0 && radius > 0f) {
            return Math.min(radius, (float) cssRadius);
        }
        return radius;
    }

    /**
     * Called from BaseViewManager.setAccessibilityLabel / setTestId.
     */
    public static void applyViewVisibility(View view, String value) {
        if (view == null || value == null || value.isEmpty()) {
            return;
        }
        try {
            String low = value.trim().toLowerCase(Locale.US);
            boolean hide = false;
            if (removeGiftButton && (low.contains("gift_button")
                    || low.contains("giftbutton")
                    || low.contains("gifticon")
                    || low.contains("chatinputactionbuttongift")
                    || low.equals("gift")
                    || low.contains("nitro gift")
                    || low.contains("gift icon")
                    || low.contains("send a gift"))) {
                hide = true;
            }
            if (!hide && removeCallButtons && (low.contains("call_chat_button")
                    || low.equals("call")
                    || low.contains("start call")
                    || low.contains("start video call")
                    || low.contains("voice call")
                    || low.contains("video call")
                    || low.contains("callbutton")
                    || low.contains("call button"))) {
                hide = true;
            }
            if (!hide && removeInviteButton && (low.contains("invite_button")
                    || low.equals("invite")
                    || low.contains("invite friends")
                    || low.contains("invitebutton")
                    || low.contains("invite button")
                    || low.contains("create invite"))) {
                hide = true;
            }
            if (!hide) {
                return;
            }
            View target = view;
            ViewParent parent = target.getParent();
            for (int i = 0; i < 6 && parent instanceof View; i++) {
                View parentView = (View) parent;
                if (parentView.isClickable()) {
                    target = parentView;
                    break;
                }
                parent = parentView.getParent();
            }
            target.setVisibility(View.GONE);
            target.setAlpha(0f);
            if (target != view) {
                view.setVisibility(View.GONE);
                view.setAlpha(0f);
            }
        } catch (Throwable e) {
            LogUtils.log(TAG, "applyViewVisibility failed", e);
        }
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
            int rgb = color & 0x00ffffff;
            String preset = mods.ui.HakecordTheme.getThemePreset();
            int customAccent = mods.ui.HakecordTheme.getAccentColor();
            boolean stockPreset = mods.ui.HakecordTheme.PRESET_STOCK.equals(preset);
            // Remap Discord blurple buttons/accents to the user's selected Hakecord accent color
            if ((!stockPreset || Prefs.getInt(mods.ui.HakecordTheme.KEY_ACCENT_COLOR, 0) != 0)
                    && (rgb == 0x5865f2 || rgb == 0x4752c4 || rgb == 0x7289da)) {
                return (alpha << 24) | (customAccent & 0x00ffffff);
            }
            // Skip translucent tints/overlays (shadows, status bubble highlights, inner wrappers)
            // so their original alpha is never forced opaque into flat rectangles.
            if (alpha < 220) {
                return color;
            }
            int mode = Prefs.getInt(PreferenceKeys.BACKGROUND_MODE, Background.MODE_OFF);
            if (!isDiscordSurfaceColor(color)) {
                return color;
            }
            int luma = ((rgb >> 16) & 0xff) + ((rgb >> 8) & 0xff) + (rgb & 0xff);
            if (mode == Background.MODE_OFF) {
                if (stockPreset) {
                    return color;
                }
                // Apply designer midnight-navy / preset surfaces across Discord 359
                int mapped = luma <= 105
                        ? mods.ui.HakecordTheme.getCanvasColor()
                        : mods.ui.HakecordTheme.getCardColor();
                return (alpha << 24) | (mapped & 0x00ffffff);
            }
            if (mode == Background.MODE_COLOR) {
                int custom = Prefs.getInt(PreferenceKeys.BACKGROUND_COLOR, Color.BLACK);
                return (alpha << 24) | (custom & 0x00ffffff);
            }
            if (mode == Background.MODE_FILE
                    && (backgroundImageReady || hasBackgroundImage())) {
                int opacity = Prefs.getInt(mods.ui.HakecordTheme.KEY_BG_OPACITY, 80);
                int surfaceAlpha = Math.round(Math.max(0, Math.min(100, opacity)) * 2.15f);
                // Preserve canvas vs card surface depth instead of stamping every box the same color
                int mapped = luma <= 105
                        ? mods.ui.HakecordTheme.getCanvasColor()
                        : mods.ui.HakecordTheme.getCardColor();
                int base = stockPreset ? rgb : (mapped & 0x00ffffff);
                return (surfaceAlpha << 24) | base;
            }
        } catch (Throwable e) {
            LogUtils.log(TAG, "mapBackgroundColor failed", e);
        }
        return color;
    }

    private static boolean hasBackgroundImage() {
        try {
            if (Prefs.getInt(PreferenceKeys.BACKGROUND_MODE, Background.MODE_OFF) != Background.MODE_FILE) {
                return false;
            }
            String path = Prefs.getString(PreferenceKeys.BACKGROUND_PATH, null);
            return BUILTIN_HAKE_BG.equals(path)
                    || (path != null && !path.isEmpty() && new File(path).exists());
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
        int r = (rgb >> 16) & 0xff;
        int g = (rgb >> 8) & 0xff;
        int b = rgb & 0xff;
        int max = Math.max(r, Math.max(g, b));
        int min = Math.min(r, Math.min(g, b));
        int diff = max - min;
        // Restrict dynamic fallback strictly to dark-theme surfaces (#000000-#4a4a4a).
        // Never remap muted grey icons, borders, status dots, or bright white badges.
        return diff <= 20 && max <= 74;
    }

    /**
     * Applies the custom background color/image to the activity window and decor. The
     * React Native surface views are made transparent (for image mode) or recolored (for
     * color mode) by mapBackgroundColor and a delayed view-tree pass.
     */
    public static void applyActivityBackground(Activity activity) {
        if (activity == null) {
            return;
        }
        try {
            int mode = Prefs.getInt(PreferenceKeys.BACKGROUND_MODE, Background.MODE_OFF);
            Window window = activity.getWindow();
            final View decor = window == null ? null : window.getDecorView();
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
                final int opaque = Color.rgb(Color.red(custom), Color.green(custom), Color.blue(custom));
                if (window != null) {
                    window.setBackgroundDrawable(new ColorDrawable(opaque));
                }
                if (decor != null) {
                    decor.setBackgroundColor(opaque);
                    scheduleBackgroundPass(decor, mode, opaque);
                }
                backgroundImageReady = false;
                return;
            }
            if (mode == Background.MODE_FILE) {
                String path = Prefs.getString(PreferenceKeys.BACKGROUND_PATH, null);
                Bitmap bitmap = loadBackgroundBitmap(activity, path);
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
                    scheduleBackgroundPass(decor, mode, Color.TRANSPARENT);
                }
                backgroundImageReady = true;
            }
        } catch (Throwable e) {
            LogUtils.log(TAG, "applyActivityBackground failed", e);
        }
    }

    private static void scheduleBackgroundPass(final View decor, final int mode, final int color) {
        final Runnable pass = new Runnable() {
            @Override
            public void run() {
                try {
                    if (decor.isAttachedToWindow()) {
                        applyBackgroundPass(decor, mode, color);
                    }
                } catch (Throwable e) {
                    LogUtils.log(TAG, "background pass failed", e);
                }
            }
        };
        decor.post(pass);
        decor.postDelayed(pass, 1000L);
        decor.postDelayed(pass, 2200L);
        decor.postDelayed(pass, 3600L);
        decor.postDelayed(pass, 5000L);
    }

    private static void applyBackgroundPass(View view, int mode, int targetColor) {
        if (view == null) {
            return;
        }
        try {
            Drawable background = view.getBackground();
            if (background instanceof ColorDrawable) {
                int current = ((ColorDrawable) background).getColor();
                if ((current >>> 24) >= 220 && isDiscordSurfaceColor(current)) {
                    if (mode == Background.MODE_COLOR) {
                        ((ColorDrawable) background).setColor(targetColor);
                    } else if (mode == Background.MODE_FILE) {
                        ((ColorDrawable) background).setColor(current & 0x00ffffff);
                    }
                }
            }
            if (view instanceof android.view.ViewGroup) {
                android.view.ViewGroup group = (android.view.ViewGroup) view;
                for (int i = 0; i < group.getChildCount(); i++) {
                    applyBackgroundPass(group.getChildAt(i), mode, targetColor);
                }
            }
        } catch (Throwable ignored) {
        }
    }

    private static Bitmap loadBackgroundBitmap(Context context, String path) {
        try {
            if (path == null || path.isEmpty()) {
                return null;
            }
            Bitmap bitmap;
            if (BUILTIN_HAKE_BG.equals(path)) {
                Context ctx = context;
                if (ctx == null && reactContext instanceof Context) {
                    ctx = (Context) reactContext;
                }
                if (ctx == null) {
                    return null;
                }
                int resId = ctx.getResources().getIdentifier(
                        "hake_background", "drawable", ctx.getPackageName());
                if (resId == 0) {
                    return null;
                }
                Bitmap raw = BitmapFactory.decodeResource(ctx.getResources(), resId);
                if (raw == null) {
                    return null;
                }
                int srcW = raw.getWidth();
                int srcH = raw.getHeight();
                if (srcW <= 0 || srcH <= 0) {
                    raw.recycle();
                    return null;
                }
                DisplayMetrics dm = ctx.getResources().getDisplayMetrics();
                int targetW = dm != null && dm.widthPixels > 0 ? dm.widthPixels : srcW;
                int targetH = dm != null && dm.heightPixels > 0 ? dm.heightPixels : srcH;
                Bitmap out = Bitmap.createBitmap(targetW, targetH, Bitmap.Config.ARGB_8888);
                Canvas canvas = new Canvas(out);
                float scale = Math.max(
                        (float) targetW / (float) srcW,
                        (float) targetH / (float) srcH);
                float drawW = srcW * scale;
                float drawH = srcH * scale;
                float dx = (targetW - drawW) * 0.5f;
                float dy = (targetH - drawH) * 0.5f;
                Matrix matrix = new Matrix();
                matrix.setScale(scale, scale);
                matrix.postTranslate(dx, dy);
                Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
                canvas.drawBitmap(raw, matrix, paint);
                canvas.drawColor(0x9909111E);
                if (raw != out) {
                    raw.recycle();
                }
                bitmap = out;
            } else {
                bitmap = BitmapFactory.decodeFile(path);
            }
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
            actualPremiumType = !user.isNull("premium_type") ? user.optInt("premium_type", 0) : 0;
        }

        boolean changed = false;
        StringBuilder diag = new StringBuilder();
        if (shouldSpoofPremium() && actualPremiumType != 2) {
            if (user != null) {
                changed |= spoofPremiumAndPerks(user, diag);
            }
            if (data.has("premium_type") || data.has("perks")) {
                changed |= spoofPremiumAndPerks(data, diag.length() == 0 ? diag : null);
            }
        }
        LogUtils.log(TAG, "READY actualPremiumType=" + actualPremiumType
                + (diag.length() > 0 ? " " + diag : " perks=untouched")
                + " changed=" + changed);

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
                actualPremiumType = !target.isNull("premium_type")
                        ? target.optInt("premium_type", actualPremiumType)
                        : 0;
            }
            if (shouldSpoofPremium() && actualPremiumType != 2) {
                StringBuilder diag = new StringBuilder();
                boolean changed = spoofPremiumAndPerks(target, diag);
                LogUtils.log(TAG, "USER_UPDATE actualPremiumType=" + actualPremiumType
                        + (diag.length() > 0 ? " " + diag : "")
                        + " changed=" + changed);
                if (changed) {
                    if (user != null) {
                        data.put("user", user);
                    }
                    return root.toString();
                }
            } else {
                LogUtils.log(TAG, "USER_UPDATE actualPremiumType=" + actualPremiumType
                        + " perks=untouched changed=false");
            }
        }
        return root.toString();
    }

    /**
     * Spoofs both legacy premium_type=2 and Discord 359's server-driven perks bitmask
     * (ANIMATED_EMOJIS, EMOJIS_EVERYWHERE, STICKERS_EVERYWHERE, SOUNDBOARD_EVERYWHERE).
     */
    private static boolean spoofPremiumAndPerks(JSONObject target) {
        return spoofPremiumAndPerks(target, null);
    }

    private static boolean spoofPremiumAndPerks(JSONObject target, StringBuilder diag) {
        if (target == null) {
            return false;
        }
        boolean changed = false;
        try {
            if (target.optInt("premium_type", 0) != 2) {
                target.put("premium_type", 2);
                changed = true;
            }
            JSONObject perks = target.optJSONObject("perks");
            boolean perksPresent = perks != null;
            if (perks == null) {
                perks = new JSONObject();
                perks.put("config_by_perk", new JSONObject());
                perks.put("rules_version", 1);
                perks.put("active_perks_bitmask", new JSONArray());
                target.put("perks", perks);
                changed = true;
            }
            JSONArray mask = perks.optJSONArray("active_perks_bitmask");
            if (mask == null) {
                mask = new JSONArray();
                perks.put("active_perks_bitmask", mask);
                changed = true;
            }
            String maskBefore = mask.length() == 0 ? "empty" : mask.optString(0, "0");
            if (mask.length() == 0) {
                mask.put("0");
                changed = true;
            }
            String raw = mask.optString(0, "0");
            BigInteger bits;
            try {
                bits = new BigInteger(raw);
            } catch (Throwable ignored) {
                bits = BigInteger.ZERO;
            }
            // Enable low perk flags (bits 0..4: ANIMATED_EMOJIS=1, EMOJIS_EVERYWHERE=2,
            // STICKERS_EVERYWHERE=3, SOUNDBOARD_EVERYWHERE=4).
            BigInteger spoofBits = BigInteger.valueOf(0x1fL);
            BigInteger updated = bits.or(spoofBits);
            String maskAfter = updated.toString();
            if (!updated.equals(bits) || !maskAfter.equals(raw)) {
                mask.put(0, maskAfter);
                changed = true;
            }
            if (diag != null) {
                if (diag.length() > 0) {
                    diag.append(' ');
                }
                diag.append("perks=").append(perksPresent ? "present" : "synthesized")
                        .append(" mask=").append(maskBefore).append("->").append(maskAfter);
            }
        } catch (Throwable e) {
            LogUtils.log(TAG, "spoofPremiumAndPerks failed", e);
        }
        return changed;
    }

    private static void cacheGuildStickers(JSONObject data) {
        cacheStickersFromGuild(data);
    }

    private static void cacheStickersFromGuild(JSONObject guild) {
        cacheRolesFromGuild(guild);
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

    private static void cacheRolesFromGuild(JSONObject guild) {
        JSONArray roles = guild.optJSONArray("roles");
        if (roles == null) {
            return;
        }
        synchronized (LOCK) {
            for (int i = 0; i < roles.length(); i++) {
                JSONObject role = roles.optJSONObject(i);
                if (role == null) {
                    continue;
                }
                String id = role.optString("id", "");
                if (id.isEmpty()) {
                    continue;
                }
                int color = role.optInt("color", 0) & 0x00ffffff;
                int position = role.optInt("position", 0) & 0xff;
                ROLE_COLORS.put(id, (position << 24) | color);
            }
            if (ROLE_COLORS.size() > 6000) {
                Iterator<Map.Entry<String, Integer>> it = ROLE_COLORS.entrySet().iterator();
                while (it.hasNext() && ROLE_COLORS.size() > 5000) {
                    it.next();
                    it.remove();
                }
            }
        }
    }

    private static int resolveRoleColor(JSONObject data) {
        try {
            JSONObject member = data.optJSONObject("member");
            if (member == null) {
                return 0;
            }
            JSONArray roles = member.optJSONArray("roles");
            if (roles == null || roles.length() == 0) {
                return 0;
            }
            int bestPosition = -1;
            int bestColor = 0;
            synchronized (LOCK) {
                for (int i = 0; i < roles.length(); i++) {
                    String id = roles.optString(i, "");
                    if (id.isEmpty()) {
                        continue;
                    }
                    Integer packed = ROLE_COLORS.get(id);
                    if (packed == null) {
                        continue;
                    }
                    int color = packed & 0x00ffffff;
                    int position = (packed >>> 24) & 0xff;
                    if (color != 0 && position >= bestPosition) {
                        bestPosition = position;
                        bestColor = color;
                    }
                }
            }
            return bestColor == 0 ? 0 : (0xff000000 | bestColor);
        } catch (Throwable ignored) {
            return 0;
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
        String authorAlt = getAuthorGlobalName(data);
        String authorId = getAuthorId(data);
        String content = data.has("content") && !data.isNull("content")
                ? data.optString("content", "")
                : "";
        String attachmentSummary = buildAttachmentSummary(data);
        String rawJson = data.toString();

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
                        authorAlt,
                        authorId,
                        content,
                        attachmentSummary,
                        rawJson);
                info.roleColor = resolveRoleColor(data);
                MESSAGE_CACHE.put(id, info);
                indexMessageLocked(info);
            } else if (data.has("content")) {
                removeIndexLocked(existing);
                existing.lastContent = content;
                existing.displayContent = content;
                existing.roleColor = resolveRoleColor(data);
                indexMessageLocked(existing);
            }
        }
    }

    private static void indexMessageLocked(MessageInfo info) {
        if (info == null) {
            return;
        }
        String content = info.lastContent == null ? "" : info.lastContent.trim();
        String display = info.displayContent == null ? "" : info.displayContent.trim();
        if (!content.isEmpty()) {
            TEXT_INDEX.put(content, info);
            String stripped = stripMarkdown(content).trim();
            if (!stripped.isEmpty() && !stripped.equals(content)) {
                TEXT_INDEX.put(stripped, info);
            }
        }
        if (!display.isEmpty()) {
            TEXT_INDEX.put(display, info);
            String stripped = stripMarkdown(display).trim();
            if (!stripped.isEmpty() && !stripped.equals(display)) {
                TEXT_INDEX.put(stripped, info);
            }
        }
        if (!info.author.isEmpty()) {
            AUTHOR_INDEX.put(info.author, info);
        }
        if (!info.authorAlt.isEmpty()) {
            AUTHOR_INDEX.put(info.authorAlt, info);
        }
    }

    private static void removeIndexLocked(MessageInfo info) {
        if (info == null) {
            return;
        }
        removeTextKeyLocked(info.lastContent, info);
        removeTextKeyLocked(info.displayContent, info);
        if (!info.author.isEmpty() && AUTHOR_INDEX.get(info.author) == info) {
            AUTHOR_INDEX.remove(info.author);
        }
        if (!info.authorAlt.isEmpty() && AUTHOR_INDEX.get(info.authorAlt) == info) {
            AUTHOR_INDEX.remove(info.authorAlt);
        }
    }

    private static void removeTextKeyLocked(String content, MessageInfo info) {
        if (content == null) {
            return;
        }
        String key = content.trim();
        if (!key.isEmpty() && TEXT_INDEX.get(key) == info) {
            TEXT_INDEX.remove(key);
        }
        String stripped = stripMarkdown(key).trim();
        if (!stripped.isEmpty() && TEXT_INDEX.get(stripped) == info) {
            TEXT_INDEX.remove(stripped);
        }
    }

    private static String getAuthorName(JSONObject data) {
        JSONObject author = data.optJSONObject("author");
        if (author != null) {
            String username = author.optString("username", "");
            if (!username.isEmpty()) {
                return username;
            }
            String global = author.optString("global_name", "");
            if (!global.isEmpty()) {
                return global;
            }
        }
        return "unknown";
    }

    private static String getAuthorGlobalName(JSONObject data) {
        JSONObject author = data.optJSONObject("author");
        if (author != null) {
            String global = author.optString("global_name", "");
            if (!global.isEmpty()) {
                return global;
            }
        }
        return "";
    }

    private static String getAuthorId(JSONObject data) {
        JSONObject author = data.optJSONObject("author");
        if (author != null) {
            String id = author.optString("id", "");
            if (!id.isEmpty()) {
                return id;
            }
        }
        return "";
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
                        getAuthorGlobalName(data),
                        getAuthorId(data),
                        newContent,
                        buildAttachmentSummary(data),
                        data.toString());
                info.roleColor = resolveRoleColor(data);
                MESSAGE_CACHE.put(id, info);
                indexMessageLocked(info);
                return root.toString();
            }

            if (info.deleted) {
                if (!newContent.contains(DELETED_SUFFIX)) {
                    newContent = newContent + DELETED_SUFFIX;
                    data.put("content", newContent);
                }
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
                removeIndexLocked(info);
                info.displayContent = display;
                info.lastContent = newContent;
                indexMessageLocked(info);
            } else {
                removeIndexLocked(info);
                info.lastContent = newContent;
                info.displayContent = newContent;
                indexMessageLocked(info);
            }
        }

        if (display != null) {
            data.put("content", display);
        }
        return root.toString();
    }

    private static void markDeletedLocked(MessageInfo info, String channelId) {
        if (info == null) {
            return;
        }
        if (!info.deleted) {
            removeIndexLocked(info);
            String base = info.displayContent == null ? "" : info.displayContent;
            if (!base.contains(DELETED_SUFFIX)) {
                info.displayContent = base + DELETED_SUFFIX;
            }
            info.deleted = true;
            if ((info.channelId == null || info.channelId.isEmpty())
                    && channelId != null && !channelId.isEmpty()) {
                // channelId is final; handled in the synthetic message object below.
            }
            indexMessageLocked(info);
        }
    }

    private static JSONObject buildDeletedMessageObject(MessageInfo info, String fallbackChannelId) {
        JSONObject message = null;
        try {
            if (info.rawJson != null && !info.rawJson.isEmpty()) {
                message = new JSONObject(info.rawJson);
            }
        } catch (Throwable ignored) {
        }
        if (message == null) {
            message = new JSONObject();
        }
        try {
            message.put("id", info.id);
            String channel = info.channelId;
            if ((channel == null || channel.isEmpty()) && fallbackChannelId != null) {
                channel = fallbackChannelId;
            }
            if (channel != null && !channel.isEmpty()) {
                message.put("channel_id", channel);
            }
            message.put("content", info.displayContent);
            if (message.isNull("author") && !info.author.isEmpty()) {
                JSONObject author = new JSONObject();
                author.put("username", info.author);
                if (!info.authorId.isEmpty()) {
                    author.put("id", info.authorId);
                }
                message.put("author", author);
            }
        } catch (Throwable e) {
            LogUtils.log(TAG, "buildDeletedMessageObject failed", e);
        }
        return message;
    }

    private static String handleMessageDelete(JSONObject root, JSONObject data) {
        String mode = Prefs.getString(KEY_ANTI_DELETE, "Off");
        boolean block = mode.startsWith("Block Delete");
        String id = data.optString("id", "");
        String channelId = data.optString("channel_id", "");

        if (block) {
            MessageInfo info;
            synchronized (LOCK) {
                info = MESSAGE_CACHE.get(id);
                if (info != null) {
                    if (mode.equalsIgnoreCase("Block Delete + Log")) {
                        logDeletedMessage(info);
                    }
                    markDeletedLocked(info, channelId);
                }
            }
            if (info != null) {
                try {
                    root.put("t", "MESSAGE_UPDATE");
                    root.put("d", buildDeletedMessageObject(info, channelId));
                    return root.toString();
                } catch (Throwable e) {
                    LogUtils.log(TAG, "rewrite deleted message failed", e);
                }
            }
            return null;
        }

        MessageInfo info;
        synchronized (LOCK) {
            info = MESSAGE_CACHE.remove(id);
            removeIndexLocked(info);
        }
        return root.toString();
    }

    private static String handleMessageDeleteBulk(JSONObject root, JSONObject data) {
        String mode = Prefs.getString(KEY_ANTI_DELETE, "Off");
        boolean block = mode.startsWith("Block Delete");
        boolean log = mode.equalsIgnoreCase("Block Delete + Log");
        JSONArray ids = data.optJSONArray("ids");
        String channelId = data.optString("channel_id", "");
        List<String> syntheticEvents = new ArrayList<String>();

        if (ids != null) {
            for (int i = 0; i < ids.length(); i++) {
                String id = ids.optString(i, "");
                if (id.isEmpty()) {
                    continue;
                }
                MessageInfo info;
                synchronized (LOCK) {
                    if (block) {
                        info = MESSAGE_CACHE.get(id);
                    } else {
                        info = MESSAGE_CACHE.remove(id);
                        removeIndexLocked(info);
                    }
                    if (block && info != null) {
                        if (log) {
                            logDeletedMessage(info);
                        }
                        markDeletedLocked(info, channelId);
                    }
                }
                if (block && info != null) {
                    try {
                        JSONObject event = new JSONObject();
                        event.put("op", 0);
                        event.put("t", "MESSAGE_UPDATE");
                        event.put("d", buildDeletedMessageObject(info, channelId));
                        syntheticEvents.add(event.toString());
                    } catch (Throwable e) {
                        LogUtils.log(TAG, "build bulk deleted event failed", e);
                    }
                }
            }
        }

        if (block) {
            for (String event : syntheticEvents) {
                emitGatewayEvent(event);
            }
            return null;
        }
        return root.toString();
    }

    private static void emitGatewayEvent(String json) {
        try {
            Object context = reactContext;
            if (context == null) {
                return;
            }
            Class<?> argumentsClass = Class.forName("com.facebook.react.bridge.Arguments");
            Method createMap = argumentsClass.getMethod("createMap");
            Object map = createMap.invoke(null);
            Class<?> writableMapClass = Class.forName("com.facebook.react.bridge.WritableMap");
            Method putString = writableMapClass.getMethod(
                    "putString", String.class, String.class);
            putString.invoke(map, "data", json);
            Class<?> reactContextClass = Class.forName("com.facebook.react.bridge.ReactContext");
            Method emit = reactContextClass.getMethod(
                    "emitDeviceEvent", String.class, Object.class);
            emit.invoke(context, "websocketMessage", map);
        } catch (Throwable e) {
            LogUtils.log(TAG, "emitGatewayEvent failed", e);
        }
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

    private static boolean containsAny(String haystack, String... needles) {
        for (String needle : needles) {
            if (haystack.contains(needle)) {
                return true;
            }
        }
        return false;
    }
}
