package mods.preference;

import android.content.Context;
import android.preference.Preference;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.widget.TextView;

public class EmptyPreference extends Preference {

    public EmptyPreference(Context context, AttributeSet attrs) {
        super(context, attrs);
        setLayoutResource(com.bluecord.R.layout.blue_preference_layout_empty);
        setEnabled(false);
        setSelectable(false);
    }

    @Override
    protected void onBindView(View view) {
        super.onBindView(view);

        TextView titleView = view.findViewById(android.R.id.title);
        if (titleView == null || getTitle() == null) return;

        // Multi-line entries are the footer credit; keep them centered and quiet.
        if (getTitle().toString().contains("\n")) {
            float density = getContext().getResources().getDisplayMetrics().density;
            titleView.setAllCaps(false);
            titleView.setGravity(Gravity.CENTER);
            titleView.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f);
            titleView.setLetterSpacing(0.02f);
            titleView.setPadding(
                    Math.round(16 * density),
                    Math.round(20 * density),
                    Math.round(16 * density),
                    Math.round(24 * density)
            );
            titleView.setLineSpacing(0f, 1.25f);
        }
    }
}
