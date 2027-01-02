@file:Suppress("DEPRECATION")

package mods.preference

import android.content.Context
import android.graphics.Typeface
import android.net.Uri
import android.os.Build
import android.preference.Preference
import android.provider.MediaStore
import android.text.SpannableStringBuilder
import android.text.Spanned
import android.text.style.TypefaceSpan
import android.util.AttributeSet
import mods.DiscordTools
import mods.DiscordTools.extractActivity
import mods.activity.BlueSettingsActivity
import mods.constants.PreferenceKeys.CUSTOM_FONT_PATH
import mods.constants.PreferenceKeys.CUSTOM_FONT
import mods.dialog.Dialogs
import mods.promise.runCatchingOrLog
import mods.utils.FileUtils
import mods.utils.IntentUtils
import mods.utils.LRUCache
import mods.utils.LogUtils
import mods.utils.RefreshUtils
import mods.utils.ToastUtil
import java.io.File
import java.util.UUID

class CustomFont(context: Context?, attrs: AttributeSet?)
    : Preference(context, attrs), Preference.OnPreferenceClickListener {

    init {
        onPreferenceClickListener = this
    }

    @Deprecated("Deprecated in Java")
    override fun onPreferenceClick(preference: Preference?): Boolean {
        Dialogs.newBuilder(context)
            .setTitle("Pick an option")
            .setItems(arrayOf(
                "Pre-installed fonts",
                "Select from file",
                "Reset To Default"
            )) { _, w ->
                when (w) {
                    0 -> loadPreInstalledFont(context)
                    1 -> {
                        val intent = IntentUtils.createGetFileIntent(
                            title = "Choose a font...",
                            initialUri = if (FileUtils.isUsingSaf) {
                                MediaStore.Downloads.INTERNAL_CONTENT_URI
                            } else {
                                Uri.fromFile(FileUtils.downloadsDir)
                            },
                            // remove mime types to fix a reported issue
                        )
                        context.extractActivity!!
                            .startActivityForResult(intent, BlueSettingsActivity.REQUEST_CODE_PICK_FONT_FILE)
                    }
                    2 -> reset()
                }
            }
            .setPositiveButton("Exit", null)
            .show()
        return true
    }

    private fun loadPreInstalledFont(cont: Context) {
        val selectedFile = Prefs.getString(CUSTOM_FONT, DEFAULT_VALUE)
        val selectedItem = fonts.indexOfFirst { selectedFile == it.assetName }

        Dialogs.newBuilder(cont).apply {
            setTitle("Choose a font")
            setSingleChoiceItems(
                fonts.map { it.displayName }.toTypedArray(),
                selectedItem
            ) { _, w ->
                if (w == 0) {
                    reset()
                } else {
                    setPreInstalledFont(fonts[w])
                }
            }
            setNeutralButton("Close", null)
        }.show()
    }

    data class FontAsset(
        val assetName: String,
        val displayName: String
    )

    companion object {
        const val DEFAULT_VALUE = "Default"
        private const val CUSTOM_VALUE = "Custom"

        // Discord 359 bundles these font assets. Older Bluecord font names referenced
        // assets that are no longer shipped, which made Typeface.createFromAsset fail and
        // silently reset the preference to Default.
        private val fonts = listOf(
            FontAsset("-", "Default"),
            FontAsset("fonts/ggsans-Normal.ttf", "Discord Sans (Normal)"),
            FontAsset("fonts/ggsans-Medium.ttf", "Discord Sans (Medium)"),
            FontAsset("fonts/ggsans-Semibold.ttf", "Discord Sans (Semibold)"),
            FontAsset("fonts/ggsans-Bold.ttf", "Discord Sans (Bold)"),
            FontAsset("fonts/ggsans-ExtraBold.ttf", "Discord Sans (ExtraBold)"),
            FontAsset("fonts/ggsans-NormalItalic.ttf", "Discord Sans (Italic)"),
            FontAsset("fonts/ggsans-MediumItalic.ttf", "Discord Sans (Medium Italic)"),
            FontAsset("fonts/ggsans-SemiboldItalic.ttf", "Discord Sans (Semibold Italic)"),
            FontAsset("fonts/ggsans-BoldItalic.ttf", "Discord Sans (Bold Italic)"),
            FontAsset("fonts/ggsans-ExtraBoldItalic.ttf", "Discord Sans (ExtraBold Italic)"),
            FontAsset("fonts/ggmono-Normal.ttf", "Discord Mono"),
            FontAsset("fonts/ggmono-Bold.ttf", "Discord Mono (Bold)"),
            FontAsset("fonts/ABCGintoNord-ExtraBold.ttf", "Ginto Nord (ExtraBold)"),
            FontAsset("fonts/ABCGintoNord-ExtraBoldItalic.ttf", "Ginto Nord (ExtraBold Italic)"),
            FontAsset("fonts/ABCGintoDiscordNord-Bold.ttf", "Ginto Discord (Bold)"),
            FontAsset("fonts/ABCGintoDiscordNord-BoldItalic.ttf", "Ginto Discord (Bold Italic)"),
            FontAsset("fonts/ABCGintoDiscordNord-BlackItalic.ttf", "Ginto Discord (Black Italic)"),
            FontAsset("fonts/SourceCodePro-Normal.ttf", "Source Code Pro"),
            FontAsset("fonts/SourceCodePro-Bold.ttf", "Source Code Pro (Bold)"),
            FontAsset("fonts/sourcecodepro_semibold.ttf", "Source Code Pro (Semibold)"),
            FontAsset("fonts/ginto_regular.ttf", "Ginto (Regular)"),
            FontAsset("fonts/ginto_medium.ttf", "Ginto (Medium)"),
            FontAsset("fonts/ginto_bold.ttf", "Ginto (Bold)"),
            FontAsset("fonts/whitney_medium.ttf", "Whitney (Medium)"),
            FontAsset("fonts/whitney_semibold.ttf", "Whitney (Semibold)"),
            FontAsset("fonts/whitney_bold.ttf", "Whitney (Bold)"),
        )

        // Prevent loading the typeface each time it is requested
        private val fontCache = LRUCache<String, Typeface>(4)

        @JvmStatic
        fun load(): Typeface? {
            val font = Prefs.getString(CUSTOM_FONT, DEFAULT_VALUE)

            return if (font.isNullOrEmpty() || font == DEFAULT_VALUE) {
                null
            } else if (font == CUSTOM_VALUE) {
                try {
                    val path = Prefs.getString(CUSTOM_FONT_PATH, null)!!
                    synchronized(fontCache) {
                        fontCache.getOrPut("CUSTOM_$path") {
                            Typeface.createFromFile(path)
                        }
                    }
                } catch (e: Exception) {
                    reset(e)
                    null
                }
            } else {
                try {
                    synchronized(fontCache) {
                        fontCache.getOrPut(font) {
                            Typeface.createFromAsset(DiscordTools.context.assets, font)
                        }
                    }
                } catch (e: Exception) {
                    reset(e)
                    null
                }
            }
        }

        @JvmStatic
        fun setCustomFont(file: File) {
            fun persist() {
                // Since we might have the file in a temporary place, copy it to internalFontDir
                // where it's left alone
                val new = File(FileUtils.internalFontDir, UUID.randomUUID().toString() + "." + file.extension)
                file.copyTo(new)

                Prefs.setString(CUSTOM_FONT, CUSTOM_VALUE)
                Prefs.setString(CUSTOM_FONT_PATH, new.absolutePath)
                synchronized(fontCache) {
                    fontCache.clear()
                }
                ToastUtil.toastShort("Custom font set")
            }

            runCatchingOrLog {
                // Implicitly validates the font file
                val face = Typeface.createFromFile(file)

                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                    // Create a preview
                    Dialogs.newBuilder(RefreshUtils.WIDGET_CHAT_LIST.requireActivity()).apply {
                        setTitle("Use Font?")
                        setMessage(SpannableStringBuilder().apply {
                            append("Here's a preview of what the font looks like:\n\n")
                            val l = length
                            append("The quick brown fox jumped over the lazy dog.")
                            setSpan(TypefaceSpan(face), l, length, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE)
                        })
                        setNegativeButton("No", null)
                        setPositiveButton("Yes") { _, _ -> persist() }
                    }.show()
                } else {
                    // Users on old devices don't get a preview
                    persist()
                }
            }.onFailure {
                ToastUtil.toastShort("Font file was invalid or unreadable.")
            }
        }

        @JvmStatic
        fun setPreInstalledFont(asset: FontAsset) {
            Prefs.setString(CUSTOM_FONT, asset.assetName)
            Prefs.remove(CUSTOM_FONT_PATH)
            synchronized(fontCache) {
                fontCache.clear()
            }
        }

        @JvmStatic
        @JvmOverloads
        fun reset(cause: Throwable? = null) {
            cause?.let {
                LogUtils.logException(cause)
                ToastUtil.toast("There was an error with your custom font. The font was reset to default.")
            }
            Prefs.setString(CUSTOM_FONT, DEFAULT_VALUE)
            Prefs.remove(CUSTOM_FONT_PATH)
            synchronized(fontCache) {
                fontCache.clear()
            }
        }
    }
}


