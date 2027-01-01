.class public final Lcom/discord/R$styleable;
.super Ljava/lang/Object;

# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/discord/R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "styleable"
.end annotation


# static fields
.field public static AbsCustomSlider:[I

.field public static AbsCustomSlider_inVerticalOrientation:I = 0x0

.field public static ColorPickerPreference:[I

.field public static ColorPickerPreference_alphaSlider:I = 0x0

.field public static ColorPickerPreference_alphaSliderView:I = 0x1

.field public static ColorPickerPreference_border:I = 0x2

.field public static ColorPickerPreference_density:I = 0x3

.field public static ColorPickerPreference_initialColor:I = 0x4

.field public static ColorPickerPreference_lightnessSlider:I = 0x5

.field public static ColorPickerPreference_lightnessSliderView:I = 0x6

.field public static ColorPickerPreference_pickerButtonCancel:I = 0x7

.field public static ColorPickerPreference_pickerButtonOk:I = 0x8

.field public static ColorPickerPreference_pickerColorEdit:I = 0x9

.field public static ColorPickerPreference_pickerColorEditTextColor:I = 0xa

.field public static ColorPickerPreference_pickerTitle:I = 0xb

.field public static ColorPickerPreference_wheelType:I = 0xc


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    const v3, 0x7f04017a

    aput v3, v1, v2

    sput-object v1, Lcom/discord/R$styleable;->AbsCustomSlider:[I

    const/16 v0, 0xd

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lcom/discord/R$styleable;->ColorPickerPreference:[I

    return-void

    :array_0
    .array-data 4
        0x7f040174
        0x7f040175
        0x7f040176
        0x7f040178
        0x7f040185
        0x7f040188
        0x7f04018b
        0x7f04019b
        0x7f04019c
        0x7f0401a1
        0x7f0401a2
        0x7f0401a5
        0x7f0401b5
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
