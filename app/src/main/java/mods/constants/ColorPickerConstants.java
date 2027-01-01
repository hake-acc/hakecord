package mods.constants;

public final class ColorPickerConstants {

    public static final int ATTR_ALPHA_SLIDER = 0x7f040174;
    public static final int ATTR_LIGHTNESS_SLIDER = 0x7f040188;
    public static final int ATTR_BORDER = 0x7f040176;
    public static final int ATTR_DENSITY = 0x7f040178;
    public static final int ATTR_INITIAL_COLOR = 0x7f040185;
    public static final int ATTR_WHEEL_TYPE = 0x7f0401b5;
    public static final int ATTR_LIGHTNESS_SLIDER_VIEW = 0x7f04018b;
    public static final int ATTR_ALPHA_SLIDER_VIEW = 0x7f040175;
    public static final int ATTR_PICKER_COLOR_EDIT = 0x7f0401a1;
    public static final int ATTR_PICKER_ET_COLOR = 0x7f0401a2;
    public static final int ATTR_PICKER_TITLE = 0x7f0401a5;
    public static final int ATTR_BUTTON_OK = 0x7f04019c;
    public static final int ATTR_BUTTON_CANCEL = 0x7f04019b;
    public static final int ATTR_IN_VERTICAL_ORIENTATION = 0x7f04017a;

    // layout/blue_color_edit
    public static final int LAYOUT_COLOR_EDIT = 0x7f0d0007;

    // layout/blue_color_preview
    public static final int LAYOUT_COLOR_PREVIEW = 0x7f0d0025;

    // layout/blue_color_selector
    public static final int LAYOUT_COLOR_SELECTOR = 0x7f0d0028;

    // layout/blue_color_widget
    public static final int LAYOUT_COLOR_WIDGET = 0x7f0d0029;

    public static int[] getDeclaredPickerAttributes() {
        // Order must match the indices declared in com.discord.R$styleable.
        return new int[]{
                ATTR_ALPHA_SLIDER,            // 0
                ATTR_ALPHA_SLIDER_VIEW,       // 1
                ATTR_BORDER,                  // 2
                ATTR_DENSITY,                 // 3
                ATTR_INITIAL_COLOR,           // 4
                ATTR_LIGHTNESS_SLIDER,        // 5
                ATTR_LIGHTNESS_SLIDER_VIEW,   // 6
                ATTR_BUTTON_CANCEL,           // 7
                ATTR_BUTTON_OK,               // 8
                ATTR_PICKER_COLOR_EDIT,       // 9
                ATTR_PICKER_ET_COLOR,         // 10
                ATTR_PICKER_TITLE,            // 11
                ATTR_WHEEL_TYPE               // 12
        };
    }

    public static int[] getDeclaredSliderAttributes() {
        return new int[]{
                ATTR_IN_VERTICAL_ORIENTATION
        };
    }
}

