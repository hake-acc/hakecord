@file:Suppress("DEPRECATION")
package mods.preference

import android.annotation.SuppressLint
import android.content.Context
import android.net.Uri
import android.preference.Preference
import android.text.InputType
import android.util.AttributeSet
import android.widget.CheckBox
import android.widget.EditText
import android.widget.LinearLayout
import android.widget.ScrollView
import mods.DiscordTools
import mods.DiscordTools.extractActivity
import mods.constants.Constants
import mods.constants.URLConstants
import mods.dialog.Dialogs
import mods.utils.StoreUtils
import mods.utils.ToastUtil
import org.json.JSONObject

class FeatureRequest @SuppressLint("SetTextI18n") constructor(
    context: Context?,
    attrs: AttributeSet?
) : Preference(context, attrs) {

    init {
        onPreferenceClickListener = OnPreferenceClickListener { preference: Preference ->
            val root = ScrollView(preference.context)
            root.isFillViewport = true

            val layout = LinearLayout(context)
            layout.orientation = LinearLayout.VERTICAL

            val input = EditText(preference.context)
            input.hint = "Write a suggestion..."
            input.inputType = InputType.TYPE_CLASS_TEXT or InputType.TYPE_TEXT_FLAG_CAP_SENTENCES or InputType.TYPE_TEXT_FLAG_MULTI_LINE
            layout.addView(input)

            val cb = CheckBox(preference.context)
            cb.text = "Include Username"
            cb.isChecked = true
            layout.addView(cb)

            root.addView(layout)

            Dialogs.newBuilder(preference.context)
                .setTitle("Feature Request")
                .setView(root)
                .setNegativeButton("Discard", null)
                .setPositiveButton("Send") { _, _ ->
                    val feedbackText = input.text.toString().trim()
                    val sendUsername = cb.isChecked

                    if (feedbackText.isEmpty()) {
                        ToastUtil.customToast(
                            getContext().extractActivity!!,
                            "Please write something!"
                        )
                    } else {
                        openGitHubIssue(feedbackText, sendUsername)
                    }
                }
                .showSafely()
            true
        }
    }

    private fun openGitHubIssue(feedbackText: String, includeAccount: Boolean) {
        val body = StringBuilder(feedbackText)
        if (includeAccount && StoreUtils.getAuthToken() != null) {
            runCatching {
                val self = StoreUtils.getSelf()
                if (self.username != null) {
                    body.append("\n\n---\n")
                    body.append("Requested by: ")
                    body.append(self.username)
                    if (self.id != null) {
                        body.append(" (")
                        body.append(self.id)
                        body.append(")")
                    }
                }
            }
        }
        body.append("\n\nSent from Hakecord ")
        body.append(Constants.VERSION_NAME)

        val url = URLConstants.GITHUB_ISSUES_URL +
                "/new?title=" + Uri.encode("Feature request: " + feedbackText.take(60)) +
                "&body=" + Uri.encode(body.toString()) +
                "&labels=enhancement"

        val ctx = context ?: return
        DiscordTools.openUrlInBrowser(ctx, url)
    }
}
