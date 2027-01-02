package mods.view

import android.content.Context
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Color
import android.graphics.Typeface
import android.text.TextUtils
import android.util.AttributeSet
import android.util.TypedValue
import android.view.Gravity
import android.view.ViewGroup
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.TextView
import com.bluecord.R

class ActionBar : LinearLayout {
    lateinit var backButtonView: ImageView
    private lateinit var titleView: TextView

    constructor(context: Context, attrs: AttributeSet) : super(context, attrs) {
        val title = attrs.getAttributeValue("http://schemas.android.com/apk/res/android", "title") ?: ""
        init(title, null)
    }

    @JvmOverloads
    constructor(context: Context, title: String, confirm: String? = null) : super(context) {
        init(title, confirm)
    }

    private fun init(title: String, confirmText: String?) {
        orientation = HORIZONTAL
        gravity = Gravity.CENTER_VERTICAL
        setBackgroundColor(Color.parseColor("#E60D1A2E"))

        val iconSize = 22.dp()
        val rawArrow = BitmapFactory.decodeResource(resources, R.drawable.blue_back_arrow)
        val scaledArrow = if (rawArrow != null) {
            Bitmap.createScaledBitmap(rawArrow, iconSize, iconSize, true)
        } else {
            null
        }

        backButtonView = ImageView(context).apply {
            if (scaledArrow != null) {
                setImageBitmap(scaledArrow)
            } else {
                setImageResource(R.drawable.blue_back_arrow)
            }
            setColorFilter(Color.parseColor("#FF6BB8FF"))
            scaleType = ImageView.ScaleType.CENTER
            layoutParams = LayoutParams(48.dp(), 56.dp())
        }
        addView(backButtonView)

        titleView = TextView(context).apply {
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 17.0f)
            setTextColor(Color.parseColor("#FFF1F5FB"))
            typeface = Typeface.create("sans-serif-medium", Typeface.NORMAL)
            layoutParams = LayoutParams(0, 56.dp(), 1f)
            gravity = Gravity.CENTER_VERTICAL or Gravity.START
            includeFontPadding = false
            isSingleLine = true
            ellipsize = TextUtils.TruncateAt.END
            setPadding(0, 0, 16.dp(), 0)
            text = title
        }
        addView(titleView)

        if (confirmText != null) {
            val confirmTextView = TextView(context).apply {
                layoutParams = LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, 56.dp())
                setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.0f)
                setTextColor(Color.parseColor("#FF6BB8FF"))
                typeface = Typeface.create("sans-serif-medium", Typeface.NORMAL)
                gravity = Gravity.END or Gravity.CENTER_VERTICAL
                includeFontPadding = false
                setPadding(0, 0, 16.dp(), 0)
                text = confirmText
            }
            addView(confirmTextView)
        }
        elevation = 0f
    }

    fun setTitleTextColor(color: Int) = titleView.setTextColor(color)
}
