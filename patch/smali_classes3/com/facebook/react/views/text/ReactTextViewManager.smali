.class public Lcom/facebook/react/views/text/ReactTextViewManager;
.super Lcom/facebook/react/uimanager/BaseViewManager;
.source "SourceFile"

# interfaces
.implements Lcom/facebook/react/uimanager/e;
.implements Lbr/k;


# annotations
.annotation runtime Lcp/a;
    name = "RCTText"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/facebook/react/uimanager/BaseViewManager<",
        "Lbr/d;",
        "Lcom/facebook/react/uimanager/j;",
        ">;",
        "Lcom/facebook/react/uimanager/e;",
        "Lbr/k;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0090\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0000\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010%\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0013\n\u0002\u0010\u0007\n\u0002\u0008\u001e\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\t\u0008\u0017\u0018\u0000 r2\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u00012\u00020\u00042\u00020\u0005:\u0001sB\u0015\u0008\u0007\u0012\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J!\u0010\u000c\u001a\u0004\u0018\u00010\u00022\u0006\u0010\n\u001a\u00020\t2\u0006\u0010\u000b\u001a\u00020\u0002H\u0014\u00a2\u0006\u0004\u0008\u000c\u0010\rJ\u000f\u0010\u000f\u001a\u00020\u000eH\u0016\u00a2\u0006\u0004\u0008\u000f\u0010\u0010J\u0017\u0010\u0012\u001a\u00020\u00112\u0006\u0010\u000b\u001a\u00020\u0002H\u0014\u00a2\u0006\u0004\u0008\u0012\u0010\u0013J\u0017\u0010\u0015\u001a\u00020\u00022\u0006\u0010\u0014\u001a\u00020\tH\u0016\u00a2\u0006\u0004\u0008\u0015\u0010\u0016J\u001f\u0010\u0019\u001a\u00020\u00112\u0006\u0010\u000b\u001a\u00020\u00022\u0006\u0010\u0018\u001a\u00020\u0017H\u0016\u00a2\u0006\u0004\u0008\u0019\u0010\u001aJ\u000f\u0010\u001b\u001a\u00020\u0003H\u0016\u00a2\u0006\u0004\u0008\u001b\u0010\u001cJ\u0017\u0010\u001b\u001a\u00020\u00032\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0004\u0008\u001b\u0010\u001dJ\u0015\u0010\u001f\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u001eH\u0016\u00a2\u0006\u0004\u0008\u001f\u0010 J\u0017\u0010!\u001a\u00020\u00112\u0006\u0010\u000b\u001a\u00020\u0002H\u0014\u00a2\u0006\u0004\u0008!\u0010\u0013J\u000f\u0010#\u001a\u00020\"H\u0016\u00a2\u0006\u0004\u0008#\u0010$J)\u0010)\u001a\u0004\u0018\u00010\u00172\u0006\u0010\u000b\u001a\u00020\u00022\u0006\u0010&\u001a\u00020%2\u0006\u0010(\u001a\u00020\'H\u0016\u00a2\u0006\u0004\u0008)\u0010*J\u001d\u0010,\u001a\u0010\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u0017\u0018\u00010+H\u0016\u00a2\u0006\u0004\u0008,\u0010-J\u0017\u00100\u001a\u00020\u00112\u0006\u0010/\u001a\u00020.H\u0016\u00a2\u0006\u0004\u00080\u00101J7\u00107\u001a\u00020\u00112\u0006\u0010\u000b\u001a\u00020\u00022\u0006\u00103\u001a\u0002022\u0006\u00104\u001a\u0002022\u0006\u00105\u001a\u0002022\u0006\u00106\u001a\u000202H\u0016\u00a2\u0006\u0004\u00087\u00108J!\u0010:\u001a\u00020\u00112\u0006\u0010\u000b\u001a\u00020\u00022\u0008\u00109\u001a\u0004\u0018\u00010\u000eH\u0007\u00a2\u0006\u0004\u0008:\u0010;J\u001f\u0010=\u001a\u00020\u00112\u0006\u0010\u000b\u001a\u00020\u00022\u0006\u0010<\u001a\u00020\"H\u0007\u00a2\u0006\u0004\u0008=\u0010>J\u001f\u0010@\u001a\u00020\u00112\u0006\u0010\u000b\u001a\u00020\u00022\u0006\u0010?\u001a\u000202H\u0007\u00a2\u0006\u0004\u0008@\u0010AJ!\u0010C\u001a\u00020\u00112\u0006\u0010\u000b\u001a\u00020\u00022\u0008\u0010B\u001a\u0004\u0018\u00010\u000eH\u0007\u00a2\u0006\u0004\u0008C\u0010;J\u001f\u0010E\u001a\u00020\u00112\u0006\u0010\u000b\u001a\u00020\u00022\u0006\u0010D\u001a\u00020\"H\u0007\u00a2\u0006\u0004\u0008E\u0010>J\u001f\u0010H\u001a\u00020\u00112\u0006\u0010\u000b\u001a\u00020\u00022\u0006\u0010G\u001a\u00020FH\u0007\u00a2\u0006\u0004\u0008H\u0010IJ\u001f\u0010K\u001a\u00020\u00112\u0006\u0010\u000b\u001a\u00020\u00022\u0006\u0010J\u001a\u00020FH\u0007\u00a2\u0006\u0004\u0008K\u0010IJ!\u0010M\u001a\u00020\u00112\u0006\u0010\u000b\u001a\u00020\u00022\u0008\u0010L\u001a\u0004\u0018\u00010\u000eH\u0007\u00a2\u0006\u0004\u0008M\u0010;J\u001f\u0010O\u001a\u00020\u00112\u0006\u0010\u000b\u001a\u00020\u00022\u0006\u0010N\u001a\u00020\"H\u0007\u00a2\u0006\u0004\u0008O\u0010>J!\u0010Q\u001a\u00020\u00112\u0006\u0010\u000b\u001a\u00020\u00022\u0008\u0010P\u001a\u0004\u0018\u000102H\u0007\u00a2\u0006\u0004\u0008Q\u0010RJ!\u0010T\u001a\u00020\u00112\u0006\u0010\u000b\u001a\u00020\u00022\u0008\u0010S\u001a\u0004\u0018\u00010\u000eH\u0007\u00a2\u0006\u0004\u0008T\u0010;J\'\u0010W\u001a\u00020\u00112\u0006\u0010\u000b\u001a\u00020\u00022\u0006\u0010U\u001a\u0002022\u0006\u0010V\u001a\u00020FH\u0007\u00a2\u0006\u0004\u0008W\u0010XJ!\u0010Z\u001a\u00020\u00112\u0006\u0010\u000b\u001a\u00020\u00022\u0008\u0010Y\u001a\u0004\u0018\u00010\u000eH\u0007\u00a2\u0006\u0004\u0008Z\u0010;J\'\u0010\\\u001a\u00020\u00112\u0006\u0010\u000b\u001a\u00020\u00022\u0006\u0010U\u001a\u0002022\u0006\u0010[\u001a\u00020FH\u0007\u00a2\u0006\u0004\u0008\\\u0010XJ)\u0010]\u001a\u00020\u00112\u0006\u0010\u000b\u001a\u00020\u00022\u0006\u0010U\u001a\u0002022\u0008\u0010P\u001a\u0004\u0018\u000102H\u0007\u00a2\u0006\u0004\u0008]\u0010^J\u001f\u0010`\u001a\u00020\u00112\u0006\u0010\u000b\u001a\u00020\u00022\u0006\u0010_\u001a\u00020\"H\u0007\u00a2\u0006\u0004\u0008`\u0010>J\u001f\u0010b\u001a\u00020\u00112\u0006\u0010\u000b\u001a\u00020\u00022\u0006\u0010a\u001a\u00020\"H\u0007\u00a2\u0006\u0004\u0008b\u0010>J!\u0010d\u001a\u00020\u00112\u0006\u0010\u000b\u001a\u00020\u00022\u0008\u0010c\u001a\u0004\u0018\u00010\u000eH\u0007\u00a2\u0006\u0004\u0008d\u0010;J\'\u0010g\u001a\u00020\u00172\u0006\u0010\u000b\u001a\u00020\u00022\u0006\u0010&\u001a\u00020%2\u0006\u0010f\u001a\u00020eH\u0002\u00a2\u0006\u0004\u0008g\u0010hJ\u001f\u0010l\u001a\u00020k2\u0006\u0010\u000b\u001a\u00020\u00022\u0006\u0010j\u001a\u00020iH\u0002\u00a2\u0006\u0004\u0008l\u0010mR$\u0010\u0006\u001a\u0004\u0018\u00010\u00058\u0004@\u0004X\u0084\u000e\u00a2\u0006\u0012\n\u0004\u0008\u0006\u0010n\u001a\u0004\u0008o\u0010p\"\u0004\u0008q\u0010\u0008\u00a8\u0006t"
    }
    d2 = {
        "Lcom/facebook/react/views/text/ReactTextViewManager;",
        "Lcom/facebook/react/uimanager/BaseViewManager;",
        "Lbr/d;",
        "Lcom/facebook/react/uimanager/j;",
        "Lcom/facebook/react/uimanager/e;",
        "Lbr/k;",
        "reactTextViewManagerCallback",
        "<init>",
        "(Lbr/k;)V",
        "Lcom/facebook/react/uimanager/k0;",
        "reactContext",
        "view",
        "prepareToRecycleView",
        "(Lcom/facebook/react/uimanager/k0;Lbr/d;)Lbr/d;",
        "",
        "getName",
        "()Ljava/lang/String;",
        "Lw40/b0;",
        "updateViewAccessibility",
        "(Lbr/d;)V",
        "context",
        "createViewInstance",
        "(Lcom/facebook/react/uimanager/k0;)Lbr/d;",
        "",
        "extraData",
        "updateExtraData",
        "(Lbr/d;Ljava/lang/Object;)V",
        "createShadowNodeInstance",
        "()Lcom/facebook/react/uimanager/j;",
        "(Lbr/k;)Lcom/facebook/react/uimanager/j;",
        "Ljava/lang/Class;",
        "getShadowNodeClass",
        "()Ljava/lang/Class;",
        "onAfterUpdateTransaction",
        "",
        "needsCustomLayoutForChildren",
        "()Z",
        "Lcom/facebook/react/uimanager/e0;",
        "props",
        "Lcom/facebook/react/uimanager/StateWrapper;",
        "stateWrapper",
        "updateState",
        "(Lbr/d;Lcom/facebook/react/uimanager/e0;Lcom/facebook/react/uimanager/StateWrapper;)Ljava/lang/Object;",
        "",
        "getExportedCustomDirectEventTypeConstants",
        "()Ljava/util/Map;",
        "Landroid/text/Spannable;",
        "text",
        "onPostProcessSpannable",
        "(Landroid/text/Spannable;)V",
        "",
        "left",
        "top",
        "right",
        "bottom",
        "setPadding",
        "(Lbr/d;IIII)V",
        "overflow",
        "setOverflow",
        "(Lbr/d;Ljava/lang/String;)V",
        "accessible",
        "setAccessible",
        "(Lbr/d;Z)V",
        "numberOfLines",
        "setNumberOfLines",
        "(Lbr/d;I)V",
        "ellipsizeMode",
        "setEllipsizeMode",
        "adjustsFontSizeToFit",
        "setAdjustFontSizeToFit",
        "",
        "fontSize",
        "setFontSize",
        "(Lbr/d;F)V",
        "letterSpacing",
        "setLetterSpacing",
        "textAlignVertical",
        "setTextAlignVertical",
        "isSelectable",
        "setSelectable",
        "color",
        "setSelectionColor",
        "(Lbr/d;Ljava/lang/Integer;)V",
        "frequency",
        "setAndroidHyphenationFrequency",
        "index",
        "borderRadius",
        "setBorderRadius",
        "(Lbr/d;IF)V",
        "borderStyle",
        "setBorderStyle",
        "width",
        "setBorderWidth",
        "setBorderColor",
        "(Lbr/d;ILjava/lang/Integer;)V",
        "includepad",
        "setIncludeFontPadding",
        "disabled",
        "setDisabled",
        "type",
        "setDataDetectorType",
        "Lto/d;",
        "state",
        "getReactTextUpdate",
        "(Lbr/d;Lcom/facebook/react/uimanager/e0;Lto/d;)Ljava/lang/Object;",
        "Lcom/facebook/react/views/text/PreparedLayout;",
        "preparedLayout",
        "Lbr/c;",
        "getReactTextUpdateFromPreparedLayout",
        "(Lbr/d;Lcom/facebook/react/views/text/PreparedLayout;)Lbr/c;",
        "Lbr/k;",
        "getReactTextViewManagerCallback",
        "()Lbr/k;",
        "setReactTextViewManagerCallback",
        "Companion",
        "br/i",
        "ReactAndroid_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final Companion:Lbr/i;

.field public static final REACT_CLASS:Ljava/lang/String; = "RCTText"

.field private static final TX_STATE_KEY_ATTRIBUTED_STRING:S = 0x0s

.field private static final TX_STATE_KEY_PARAGRAPH_ATTRIBUTES:S = 0x1s


# instance fields
.field private reactTextViewManagerCallback:Lbr/k;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lbr/i;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/facebook/react/views/text/ReactTextViewManager;->Companion:Lbr/i;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/facebook/react/views/text/ReactTextViewManager;-><init>(Lbr/k;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lbr/k;)V
    .locals 0

    invoke-direct {p0}, Lcom/facebook/react/uimanager/BaseViewManager;-><init>()V

    iput-object p1, p0, Lcom/facebook/react/views/text/ReactTextViewManager;->reactTextViewManagerCallback:Lbr/k;

    sget-object p1, Lzo/a;->a:Lzo/b;

    check-cast p1, Lzo/c;

    invoke-virtual {p1}, Lzo/c;->enableViewRecyclingForText()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/facebook/react/uimanager/ViewManager;->setupViewRecycling()V

    :cond_0
    return-void
.end method

.method public synthetic constructor <init>(Lbr/k;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    :cond_0
    invoke-direct {p0, p1}, Lcom/facebook/react/views/text/ReactTextViewManager;-><init>(Lbr/k;)V

    return-void
.end method

.method private final getReactTextUpdate(Lbr/d;Lcom/facebook/react/uimanager/e0;Lto/d;)Ljava/lang/Object;
    .locals 11

    const/4 v0, 0x0

    invoke-interface {p3, v0}, Lto/d;->S(I)Lto/d;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {p3, v2}, Lto/d;->S(I)Lto/d;

    move-result-object p3

    sget-object v3, Lbr/r;->a:Lav/h0;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    const-string v4, "getAssets(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/facebook/react/views/text/ReactTextViewManager;->reactTextViewManagerCallback:Lbr/k;

    invoke-static {v3, v1, v4}, Lbr/r;->i(Landroid/content/res/AssetManager;Lto/d;Lbr/k;)Landroid/text/Spannable;

    move-result-object v6

    invoke-virtual {p1, v6}, Lbr/d;->setSpanned(Landroid/text/Spannable;)V

    const/4 v3, 0x6

    invoke-interface {p3, v3}, Lto/d;->getDouble(I)D

    move-result-wide v3

    double-to-float v3, v3

    invoke-virtual {p1, v3}, Lbr/d;->setMinimumFontSize(F)V

    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Lbr/d;->setPreparedLayout(Lcom/facebook/react/views/text/PreparedLayout;)V

    const/4 v3, 0x2

    invoke-interface {p3, v3}, Lto/d;->getString(I)Ljava/lang/String;

    move-result-object p3

    const-string v4, "simple"

    invoke-virtual {p3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v9, v0

    goto :goto_0

    :cond_0
    const-string v4, "balanced"

    invoke-virtual {p3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    move v9, v3

    goto :goto_0

    :cond_1
    move v9, v2

    :goto_0
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1a

    if-ge p3, v4, :cond_2

    move p1, v0

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Landroid/widget/TextView;->getJustificationMode()I

    move-result p1

    :goto_1
    new-instance v5, Lbr/c;

    invoke-static {v1}, Lbr/r;->k(Lto/d;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v6, v7}, Lbr/r;->j(Lto/d;Landroid/text/Spannable;Ljava/lang/String;)Landroid/text/Layout$Alignment;

    move-result-object v1

    sget-object v7, Landroid/text/TextDirectionHeuristics;->FIRSTSTRONG_LTR:Landroid/text/TextDirectionHeuristic;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v8

    invoke-interface {v7, v6, v0, v8}, Landroid/text/TextDirectionHeuristic;->isRtl(Ljava/lang/CharSequence;II)Z

    move-result v7

    sget-object v8, Lbr/q;->a:[I

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v1, v8, v1

    const/4 v8, 0x5

    const/4 v10, 0x3

    if-eq v1, v2, :cond_6

    if-eq v1, v3, :cond_4

    if-ne v1, v10, :cond_3

    move v8, v2

    goto :goto_2

    :cond_3
    new-instance p1, Landroidx/datastore/preferences/protobuf/e1;

    invoke-direct {p1, v0}, Landroidx/datastore/preferences/protobuf/e1;-><init>(Z)V

    throw p1

    :cond_4
    if-eqz v7, :cond_7

    :cond_5
    move v8, v10

    goto :goto_2

    :cond_6
    if-eqz v7, :cond_5

    :cond_7
    :goto_2
    const-string v1, "props"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p2, p2, Lcom/facebook/react/uimanager/e0;->a:Lcom/facebook/react/bridge/ReadableMap;

    const-string v1, "textAlign"

    invoke-interface {p2, v1}, Lcom/facebook/react/bridge/ReadableMap;->hasKey(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_8

    move v10, p1

    goto :goto_3

    :cond_8
    invoke-interface {p2, v1}, Lcom/facebook/react/bridge/ReadableMap;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "justify"

    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    if-lt p3, v4, :cond_9

    move v10, v2

    goto :goto_3

    :cond_9
    move v10, v0

    :goto_3
    const/4 v7, -0x1

    invoke-direct/range {v5 .. v10}, Lbr/c;-><init>(Landroid/text/Spannable;IIII)V

    return-object v5
.end method

.method private final getReactTextUpdateFromPreparedLayout(Lbr/d;Lcom/facebook/react/views/text/PreparedLayout;)Lbr/c;
    .locals 9

    iget-object v0, p2, Lcom/facebook/react/views/text/PreparedLayout;->a:Landroid/text/Layout;

    invoke-virtual {v0}, Landroid/text/Layout;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    const-string v2, "getText(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v2, v1, Landroid/text/Spannable;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/text/Spannable;

    move-object v4, v1

    goto :goto_0

    :cond_0
    new-instance v2, Landroid/text/SpannableString;

    invoke-direct {v2, v1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    move-object v4, v2

    :goto_0
    invoke-virtual {p1, v4}, Lbr/d;->setSpanned(Landroid/text/Spannable;)V

    invoke-virtual {p1, p2}, Lbr/d;->setPreparedLayout(Lcom/facebook/react/views/text/PreparedLayout;)V

    invoke-virtual {v0}, Landroid/text/Layout;->getAlignment()Landroid/text/Layout$Alignment;

    move-result-object p1

    sget-object v0, Lbr/j;->a:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const v0, 0x800003

    :cond_1
    :goto_1
    move v6, v0

    goto :goto_2

    :cond_2
    const v0, 0x800005

    goto :goto_1

    :goto_2
    new-instance v3, Lbr/c;

    iget v7, p2, Lcom/facebook/react/views/text/PreparedLayout;->e:I

    iget v8, p2, Lcom/facebook/react/views/text/PreparedLayout;->f:I

    const/4 v5, -0x1

    invoke-direct/range {v3 .. v8}, Lbr/c;-><init>(Landroid/text/Spannable;IIII)V

    return-object v3
.end method


# virtual methods
.method public bridge synthetic createShadowNodeInstance()Lcom/facebook/react/uimanager/c0;
    .locals 1

    invoke-virtual {p0}, Lcom/facebook/react/views/text/ReactTextViewManager;->createShadowNodeInstance()Lcom/facebook/react/uimanager/j;

    move-result-object v0

    return-object v0
.end method

.method public createShadowNodeInstance()Lcom/facebook/react/uimanager/j;
    .locals 1

    new-instance v0, Lcom/facebook/react/uimanager/j;

    invoke-direct {v0}, Lcom/facebook/react/uimanager/j;-><init>()V

    return-object v0
.end method

.method public final createShadowNodeInstance(Lbr/k;)Lcom/facebook/react/uimanager/j;
    .locals 0

    new-instance p1, Lcom/facebook/react/uimanager/j;

    invoke-direct {p1}, Lcom/facebook/react/uimanager/j;-><init>()V

    return-object p1
.end method

.method public bridge synthetic createViewInstance(Lcom/facebook/react/uimanager/k0;)Landroid/view/View;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/facebook/react/views/text/ReactTextViewManager;->createViewInstance(Lcom/facebook/react/uimanager/k0;)Lbr/d;

    move-result-object p1

    return-object p1
.end method

.method public createViewInstance(Lcom/facebook/react/uimanager/k0;)Lbr/d;
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lbr/d;

    invoke-direct {v0, p1}, Landroidx/appcompat/widget/AppCompatTextView;-><init>(Landroid/content/Context;)V

    sget-object p1, Llq/j0;->e:Llq/j0;

    iput-object p1, v0, Lbr/d;->R:Llq/j0;

    invoke-virtual {v0}, Lbr/d;->s()V

    return-object v0
.end method

.method public getExportedCustomDirectEventTypeConstants()Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    invoke-super {p0}, Lcom/facebook/react/uimanager/BaseViewManager;->getExportedCustomDirectEventTypeConstants()Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    :cond_0
    const-string v1, "registrationName"

    const-string v2, "onTextLayout"

    invoke-static {v1, v2}, Landroid/support/v4/media/session/a;->r(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    new-instance v2, Lw40/k;

    const-string v3, "topTextLayout"

    invoke-direct {v2, v3, v1}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v2}, Lx40/v;->V(Lw40/k;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    const-string v0, "RCTText"

    return-object v0
.end method

.method public final getReactTextViewManagerCallback()Lbr/k;
    .locals 1

    iget-object v0, p0, Lcom/facebook/react/views/text/ReactTextViewManager;->reactTextViewManagerCallback:Lbr/k;

    return-object v0
.end method

.method public getShadowNodeClass()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Lcom/facebook/react/uimanager/j;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/facebook/react/uimanager/j;

    return-object v0
.end method

.method public needsCustomLayoutForChildren()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public bridge synthetic onAfterUpdateTransaction(Landroid/view/View;)V
    .locals 0

    check-cast p1, Lbr/d;

    invoke-virtual {p0, p1}, Lcom/facebook/react/views/text/ReactTextViewManager;->onAfterUpdateTransaction(Lbr/d;)V

    return-void
.end method

.method public onAfterUpdateTransaction(Lbr/d;)V
    .locals 2

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/facebook/react/uimanager/BaseViewManager;->onAfterUpdateTransaction(Landroid/view/View;)V

    iget v0, p1, Lbr/d;->I:I

    const v1, 0x7fffffff

    if-eq v0, v1, :cond_1

    iget-boolean v0, p1, Lbr/d;->K:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p1, Lbr/d;->J:Landroid/text/TextUtils$TruncateAt;

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-static {p1}, Lmods/rn/HakeRNHooks;->applyMarquee(Landroid/widget/TextView;)V

    return-void
.end method

.method public onPostProcessSpannable(Landroid/text/Spannable;)V
    .locals 1

    const-string v0, "text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/facebook/react/views/text/ReactTextViewManager;->reactTextViewManagerCallback:Lbr/k;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lbr/k;->onPostProcessSpannable(Landroid/text/Spannable;)V

    :cond_0
    invoke-static {p1}, Lmods/rn/HakeRNHooks;->postProcessSpannable(Landroid/text/Spannable;)V

    return-void
.end method

.method public bridge synthetic prepareToRecycleView(Lcom/facebook/react/uimanager/k0;Landroid/view/View;)Landroid/view/View;
    .locals 0

    check-cast p2, Lbr/d;

    invoke-virtual {p0, p1, p2}, Lcom/facebook/react/views/text/ReactTextViewManager;->prepareToRecycleView(Lcom/facebook/react/uimanager/k0;Lbr/d;)Lbr/d;

    move-result-object p1

    return-object p1
.end method

.method public prepareToRecycleView(Lcom/facebook/react/uimanager/k0;Lbr/d;)Lbr/d;
    .locals 1

    const-string v0, "reactContext"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "view"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1, p2}, Lcom/facebook/react/uimanager/BaseViewManager;->prepareToRecycleView(Lcom/facebook/react/uimanager/k0;Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lbr/d;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lbr/d;->t()V

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/facebook/react/views/text/ReactTextViewManager;->setSelectionColor(Lbr/d;Ljava/lang/Integer;)V

    :cond_0
    return-object p1
.end method

.method public final setAccessible(Lbr/d;Z)V
    .locals 1
    .annotation runtime Liq/a;
        name = "accessible"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setFocusable(Z)V

    return-void
.end method

.method public final setAdjustFontSizeToFit(Lbr/d;Z)V
    .locals 1
    .annotation runtime Liq/a;
        name = "adjustsFontSizeToFit"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lbr/d;->setAdjustFontSizeToFit(Z)V

    return-void
.end method

.method public final setAndroidHyphenationFrequency(Lbr/d;Ljava/lang/String;)V
    .locals 3
    .annotation runtime Liq/a;
        name = "android_hyphenationFrequency"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, -0x3df94319

    if-eq v1, v2, :cond_3

    const v2, 0x30228f

    if-eq v1, v2, :cond_1

    const v2, 0x33af38

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "none"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    goto :goto_0

    :cond_1
    const-string v1, "full"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Lbr/d;->setHyphenationFrequency(I)V

    return-void

    :cond_3
    const-string v1, "normal"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    :goto_0
    const-string v1, "Invalid android_hyphenationFrequency: "

    invoke-virtual {v1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v1, "ReactNative"

    invoke-static {v1, p2}, Lam/a;->r(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lbr/d;->setHyphenationFrequency(I)V

    return-void

    :cond_4
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lbr/d;->setHyphenationFrequency(I)V

    return-void

    :cond_5
    invoke-virtual {p1, v0}, Lbr/d;->setHyphenationFrequency(I)V

    return-void
.end method

.method public final setBorderColor(Lbr/d;ILjava/lang/Integer;)V
    .locals 1
    .annotation runtime Liq/b;
        customType = "Color"
        names = {
            "borderColor",
            "borderLeftColor",
            "borderRightColor",
            "borderTopColor",
            "borderBottomColor"
        }
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Llq/h0;->values()[Llq/h0;

    move-result-object v0

    aget-object p2, v0, p2

    invoke-static {p1, p2, p3}, Lcom/facebook/imagepipeline/nativecode/c;->f0(Landroid/view/View;Llq/h0;Ljava/lang/Integer;)V

    return-void
.end method

.method public final setBorderRadius(Lbr/d;IF)V
    .locals 2
    .annotation runtime Liq/b;
        defaultFloat = NaNf
        names = {
            "borderRadius",
            "borderTopLeftRadius",
            "borderTopRightRadius",
            "borderBottomRightRadius",
            "borderBottomLeftRadius"
        }
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p3, 0x0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/facebook/react/uimanager/l;

    sget-object v1, Lcom/facebook/react/uimanager/m;->d:Lcom/facebook/react/uimanager/m;

    invoke-direct {v0, p3, v1}, Lcom/facebook/react/uimanager/l;-><init>(FLcom/facebook/react/uimanager/m;)V

    move-object p3, v0

    :goto_0
    invoke-static {}, Llq/i;->values()[Llq/i;

    move-result-object v0

    aget-object p2, v0, p2

    invoke-static {p1, p2, p3}, Lcom/facebook/imagepipeline/nativecode/c;->g0(Landroid/view/View;Llq/i;Lcom/facebook/react/uimanager/l;)V

    return-void
.end method

.method public final setBorderStyle(Lbr/d;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Liq/a;
        name = "borderStyle"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    sget-object v0, Llq/k;->d:Lul/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Lul/c;->g(Ljava/lang/String;)Llq/k;

    move-result-object p2

    :goto_0
    invoke-static {p1, p2}, Lcom/facebook/imagepipeline/nativecode/c;->h0(Landroid/view/View;Llq/k;)V

    return-void
.end method

.method public final setBorderWidth(Lbr/d;IF)V
    .locals 1
    .annotation runtime Liq/b;
        defaultFloat = NaNf
        names = {
            "borderWidth",
            "borderLeftWidth",
            "borderRightWidth",
            "borderTopWidth",
            "borderBottomWidth",
            "borderStartWidth",
            "borderEndWidth"
        }
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Llq/h0;->values()[Llq/h0;

    move-result-object v0

    aget-object p2, v0, p2

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    invoke-static {p1, p2, p3}, Lcom/facebook/imagepipeline/nativecode/c;->i0(Landroid/view/View;Llq/h0;Ljava/lang/Float;)V

    return-void
.end method

.method public final setDataDetectorType(Lbr/d;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Liq/a;
        name = "dataDetectorType"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_4

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "email"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Lbr/d;->setLinkifyMask(I)V

    return-void

    :sswitch_1
    const-string v0, "link"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lbr/d;->setLinkifyMask(I)V

    return-void

    :sswitch_2
    const-string v0, "all"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    goto :goto_0

    :cond_2
    const/16 p2, 0xf

    invoke-virtual {p1, p2}, Lbr/d;->setLinkifyMask(I)V

    return-void

    :sswitch_3
    const-string v0, "phoneNumber"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    goto :goto_0

    :cond_3
    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Lbr/d;->setLinkifyMask(I)V

    return-void

    :cond_4
    :goto_0
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lbr/d;->setLinkifyMask(I)V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x471b45a9 -> :sswitch_3
        0x179a1 -> :sswitch_2
        0x32affa -> :sswitch_1
        0x5c24b9c -> :sswitch_0
    .end sparse-switch
.end method

.method public final setDisabled(Lbr/d;Z)V
    .locals 1
    .annotation runtime Liq/a;
        defaultBoolean = false
        name = "disabled"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    xor-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, p2}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method public final setEllipsizeMode(Lbr/d;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Liq/a;
        name = "ellipsizeMode"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "tail"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :sswitch_1
    const-string v0, "head"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->START:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Lbr/d;->setEllipsizeLocation(Landroid/text/TextUtils$TruncateAt;)V

    return-void

    :sswitch_2
    const-string v0, "clip"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lbr/d;->setEllipsizeLocation(Landroid/text/TextUtils$TruncateAt;)V

    return-void

    :sswitch_3
    const-string v0, "middle"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    :goto_0
    const-string v0, "Invalid ellipsizeMode: "

    invoke-virtual {v0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "ReactNative"

    invoke-static {v0, p2}, Lam/a;->r(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Lbr/d;->setEllipsizeLocation(Landroid/text/TextUtils$TruncateAt;)V

    return-void

    :cond_2
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Lbr/d;->setEllipsizeLocation(Landroid/text/TextUtils$TruncateAt;)V

    return-void

    :cond_3
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Lbr/d;->setEllipsizeLocation(Landroid/text/TextUtils$TruncateAt;)V

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x4009266b -> :sswitch_3
        0x2ea350 -> :sswitch_2
        0x30cde0 -> :sswitch_1
        0x363450 -> :sswitch_0
    .end sparse-switch
.end method

.method public final setFontSize(Lbr/d;F)V
    .locals 1
    .annotation runtime Liq/a;
        name = "fontSize"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lbr/d;->setFontSize(F)V

    return-void
.end method

.method public final setIncludeFontPadding(Lbr/d;Z)V
    .locals 1
    .annotation runtime Liq/a;
        defaultBoolean = true
        name = "includeFontPadding"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lbr/d;->setIncludeFontPadding(Z)V

    return-void
.end method

.method public final setLetterSpacing(Lbr/d;F)V
    .locals 1
    .annotation runtime Liq/a;
        defaultFloat = 0.0f
        name = "letterSpacing"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lbr/d;->setLetterSpacing(F)V

    return-void
.end method

.method public final setNumberOfLines(Lbr/d;I)V
    .locals 1
    .annotation runtime Liq/a;
        defaultInt = 0x7fffffff
        name = "numberOfLines"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lbr/d;->setNumberOfLines(I)V

    return-void
.end method

.method public final setOverflow(Lbr/d;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Liq/a;
        name = "overflow"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lbr/d;->setOverflow(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic setPadding(Landroid/view/View;IIII)V
    .locals 0

    check-cast p1, Lbr/d;

    invoke-virtual/range {p0 .. p5}, Lcom/facebook/react/views/text/ReactTextViewManager;->setPadding(Lbr/d;IIII)V

    return-void
.end method

.method public setPadding(Lbr/d;IIII)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

.method public final setReactTextViewManagerCallback(Lbr/k;)V
    .locals 0

    iput-object p1, p0, Lcom/facebook/react/views/text/ReactTextViewManager;->reactTextViewManagerCallback:Lbr/k;

    return-void
.end method

.method public final setSelectable(Lbr/d;Z)V
    .locals 1
    .annotation runtime Liq/a;
        name = "selectable"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lbr/d;->setTextIsSelectable(Z)V

    return-void
.end method

.method public final setSelectionColor(Lbr/d;Ljava/lang/Integer;)V
    .locals 1
    .annotation runtime Liq/a;
        customType = "Color"
        name = "selectionColor"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    const-string v0, "getContext(...)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, La/a;->x(Landroid/content/Context;)I

    move-result p2

    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setHighlightColor(I)V

    return-void
.end method

.method public final setTextAlignVertical(Lbr/d;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Liq/a;
        name = "textAlignVertical"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "auto"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_0

    :sswitch_1
    const-string v1, "top"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/16 p2, 0x30

    invoke-virtual {p1, p2}, Lbr/d;->setGravityVertical(I)V

    return-void

    :sswitch_2
    const-string v1, "center"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/16 p2, 0x10

    invoke-virtual {p1, p2}, Lbr/d;->setGravityVertical(I)V

    return-void

    :sswitch_3
    const-string v1, "bottom"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    :goto_0
    const-string v1, "Invalid textAlignVertical: "

    invoke-virtual {v1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v1, "ReactNative"

    invoke-static {v1, p2}, Lam/a;->r(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lbr/d;->setGravityVertical(I)V

    return-void

    :cond_2
    const/16 p2, 0x50

    invoke-virtual {p1, p2}, Lbr/d;->setGravityVertical(I)V

    return-void

    :cond_3
    invoke-virtual {p1, v0}, Lbr/d;->setGravityVertical(I)V

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x527265d5 -> :sswitch_3
        -0x514d33ab -> :sswitch_2
        0x1c155 -> :sswitch_1
        0x2dddaf -> :sswitch_0
    .end sparse-switch
.end method

.method public bridge synthetic updateExtraData(Landroid/view/View;Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lbr/d;

    invoke-virtual {p0, p1, p2}, Lcom/facebook/react/views/text/ReactTextViewManager;->updateExtraData(Lbr/d;Ljava/lang/Object;)V

    return-void
.end method

.method public updateExtraData(Lbr/d;Ljava/lang/Object;)V
    .locals 4

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "extraData"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lyo/b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const-string v1, "ReactTextViewManager.updateExtraData"

    invoke-static {v1}, La7/a;->b(Ljava/lang/String;)V

    :try_start_0
    check-cast p2, Lbr/c;

    iget-object v1, p2, Lbr/c;->a:Landroid/text/Spannable;

    invoke-virtual {p1, p2}, Lbr/d;->setText(Lbr/c;)V

    new-instance p2, Lbr/g;

    invoke-direct {p2, v1}, Lbr/g;-><init>(Landroid/text/Spanned;)V

    iget-object v1, p2, Lbr/g;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_0

    goto :goto_0

    :cond_0
    move-object p2, v2

    :goto_0
    const v1, 0x7f0a0052

    invoke-virtual {p1, v1, p2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    sget p2, Lbr/h;->i:I

    invoke-virtual {p1}, Landroid/view/View;->isFocusable()Z

    move-result p2

    invoke-virtual {p1}, Landroid/view/View;->getImportantForAccessibility()I

    move-result v1

    new-instance v3, Lbr/h;

    invoke-direct {v3, p1, v1, p2}, Lbr/h;-><init>(Landroid/view/View;IZ)V

    invoke-static {p1, v3}, Landroidx/core/view/f1;->v(Landroid/view/View;Landroidx/core/view/b;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v0, v2}, Ld10/a;->c(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p2

    invoke-static {v0, p1}, Ld10/a;->c(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public bridge synthetic updateState(Landroid/view/View;Lcom/facebook/react/uimanager/e0;Lcom/facebook/react/uimanager/StateWrapper;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lbr/d;

    invoke-virtual {p0, p1, p2, p3}, Lcom/facebook/react/views/text/ReactTextViewManager;->updateState(Lbr/d;Lcom/facebook/react/uimanager/e0;Lcom/facebook/react/uimanager/StateWrapper;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public updateState(Lbr/d;Lcom/facebook/react/uimanager/e0;Lcom/facebook/react/uimanager/StateWrapper;)Ljava/lang/Object;
    .locals 4

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "props"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "stateWrapper"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lyo/b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const-string v1, "ReactTextViewManager.updateState"

    invoke-static {v1}, La7/a;->b(Ljava/lang/String;)V

    :try_start_0
    instance-of v1, p3, Lcom/facebook/react/uimanager/g0;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move-object v1, p3

    check-cast v1, Lcom/facebook/react/uimanager/g0;

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_3

    :cond_0
    move-object v1, v2

    :goto_0
    if-eqz v1, :cond_1

    invoke-interface {v1}, Lcom/facebook/react/uimanager/g0;->getStateDataReference()Ljava/lang/Object;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    instance-of v3, v1, Lcom/facebook/react/views/text/PreparedLayout;

    if-eqz v3, :cond_2

    check-cast v1, Lcom/facebook/react/views/text/PreparedLayout;

    invoke-direct {p0, p1, v1}, Lcom/facebook/react/views/text/ReactTextViewManager;->getReactTextUpdateFromPreparedLayout(Lbr/d;Lcom/facebook/react/views/text/PreparedLayout;)Lbr/c;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v0, v2}, Ld10/a;->c(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    return-object p1

    :cond_2
    :try_start_1
    invoke-interface {p3}, Lcom/facebook/react/uimanager/StateWrapper;->getStateDataMapBuffer()Lcom/facebook/react/common/mapbuffer/ReadableMapBuffer;

    move-result-object p3

    if-eqz p3, :cond_3

    invoke-direct {p0, p1, p2, p3}, Lcom/facebook/react/views/text/ReactTextViewManager;->getReactTextUpdate(Lbr/d;Lcom/facebook/react/uimanager/e0;Lto/d;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :cond_3
    move-object p1, v2

    :goto_2
    invoke-static {v0, v2}, Ld10/a;->c(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    return-object p1

    :goto_3
    :try_start_2
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p2

    invoke-static {v0, p1}, Ld10/a;->c(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public bridge synthetic updateViewAccessibility(Landroid/view/View;)V
    .locals 0

    check-cast p1, Lbr/d;

    invoke-virtual {p0, p1}, Lcom/facebook/react/views/text/ReactTextViewManager;->updateViewAccessibility(Lbr/d;)V

    return-void
.end method

.method public updateViewAccessibility(Lbr/d;)V
    .locals 2

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    sget v0, Lbr/h;->i:I

    invoke-virtual {p1}, Landroid/view/View;->isFocusable()Z

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getImportantForAccessibility()I

    move-result v1

    invoke-static {p1, v1, v0}, Landroid/support/v4/media/session/c;->H(Landroid/view/View;IZ)V

    return-void
.end method
