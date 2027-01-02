.class public final Lcom/facebook/react/views/image/ReactImageManager;
.super Lcom/facebook/react/uimanager/SimpleViewManager;
.source "SourceFile"


# annotations
.annotation runtime Lcp/a;
    name = "RCTImageView"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/facebook/react/uimanager/SimpleViewManager<",
        "Ltq/j;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000n\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0007\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u001c\n\u0002\u0010%\n\u0002\u0008\u000b\u0008\u0007\u0018\u0000 U2\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001VB=\u0008\u0007\u0012\u001a\u0008\u0002\u0010\u0004\u001a\u0014\u0012\u0002\u0008\u0003\u0012\u0002\u0008\u0003\u0012\u0002\u0008\u0003\u0012\u0002\u0008\u0003\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0004\u0008\t\u0010\nB-\u0008\u0017\u0012\u0018\u0010\u0004\u001a\u0014\u0012\u0002\u0008\u0003\u0012\u0002\u0008\u0003\u0012\u0002\u0008\u0003\u0012\u0002\u0008\u0003\u0018\u00010\u0003\u0012\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u000b\u00a2\u0006\u0004\u0008\t\u0010\rB7\u0008\u0017\u0012\u0018\u0010\u0004\u001a\u0014\u0012\u0002\u0008\u0003\u0012\u0002\u0008\u0003\u0012\u0002\u0008\u0003\u0012\u0002\u0008\u0003\u0018\u00010\u0003\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u000b\u00a2\u0006\u0004\u0008\t\u0010\u000eJ\u0017\u0010\u0011\u001a\u00020\u00022\u0006\u0010\u0010\u001a\u00020\u000fH\u0016\u00a2\u0006\u0004\u0008\u0011\u0010\u0012J\u000f\u0010\u0014\u001a\u00020\u0013H\u0016\u00a2\u0006\u0004\u0008\u0014\u0010\u0015J\u001f\u0010\u001a\u001a\u00020\u00192\u0006\u0010\u0016\u001a\u00020\u00022\u0006\u0010\u0018\u001a\u00020\u0017H\u0007\u00a2\u0006\u0004\u0008\u001a\u0010\u001bJ\u001f\u0010\u001d\u001a\u00020\u00192\u0006\u0010\u0016\u001a\u00020\u00022\u0006\u0010\u001c\u001a\u00020\u0017H\u0007\u00a2\u0006\u0004\u0008\u001d\u0010\u001bJ!\u0010 \u001a\u00020\u00192\u0006\u0010\u0016\u001a\u00020\u00022\u0008\u0010\u001f\u001a\u0004\u0018\u00010\u001eH\u0007\u00a2\u0006\u0004\u0008 \u0010!J!\u0010\"\u001a\u00020\u00192\u0006\u0010\u0016\u001a\u00020\u00022\u0008\u0010\u001f\u001a\u0004\u0018\u00010\u001eH\u0007\u00a2\u0006\u0004\u0008\"\u0010!J\u001f\u0010%\u001a\u00020\u00192\u0006\u0010\u0016\u001a\u00020\u00022\u0006\u0010$\u001a\u00020#H\u0007\u00a2\u0006\u0004\u0008%\u0010&J!\u0010(\u001a\u00020\u00192\u0006\u0010\u0016\u001a\u00020\u00022\u0008\u0010\'\u001a\u0004\u0018\u00010\u0013H\u0007\u00a2\u0006\u0004\u0008(\u0010)J!\u0010,\u001a\u00020\u00192\u0006\u0010\u0016\u001a\u00020\u00022\u0008\u0010+\u001a\u0004\u0018\u00010*H\u0007\u00a2\u0006\u0004\u0008,\u0010-J!\u0010.\u001a\u00020\u00192\u0006\u0010\u0016\u001a\u00020\u00022\u0008\u0010+\u001a\u0004\u0018\u00010*H\u0007\u00a2\u0006\u0004\u0008.\u0010-J!\u00101\u001a\u00020\u00192\u0006\u0010\u0016\u001a\u00020\u00022\u0008\u00100\u001a\u0004\u0018\u00010/H\u0007\u00a2\u0006\u0004\u00081\u00102J!\u00104\u001a\u00020\u00192\u0006\u0010\u0016\u001a\u00020\u00022\u0008\u00103\u001a\u0004\u0018\u00010/H\u0007\u00a2\u0006\u0004\u00084\u00102J\u001f\u00106\u001a\u00020\u00192\u0006\u0010\u0016\u001a\u00020\u00022\u0006\u00105\u001a\u00020#H\u0007\u00a2\u0006\u0004\u00086\u0010&J\'\u00109\u001a\u00020\u00192\u0006\u0010\u0016\u001a\u00020\u00022\u0006\u00107\u001a\u00020/2\u0006\u00108\u001a\u00020#H\u0007\u00a2\u0006\u0004\u00089\u0010:J!\u0010<\u001a\u00020\u00192\u0006\u0010\u0016\u001a\u00020\u00022\u0008\u0010;\u001a\u0004\u0018\u00010\u0013H\u0007\u00a2\u0006\u0004\u0008<\u0010)J!\u0010>\u001a\u00020\u00192\u0006\u0010\u0016\u001a\u00020\u00022\u0008\u0010=\u001a\u0004\u0018\u00010\u0013H\u0007\u00a2\u0006\u0004\u0008>\u0010)J\u001f\u0010@\u001a\u00020\u00192\u0006\u0010\u0016\u001a\u00020\u00022\u0006\u0010?\u001a\u00020#H\u0007\u00a2\u0006\u0004\u0008@\u0010&J!\u0010B\u001a\u00020\u00192\u0006\u0010\u0016\u001a\u00020\u00022\u0008\u0010A\u001a\u0004\u0018\u00010/H\u0007\u00a2\u0006\u0004\u0008B\u00102J\u001f\u0010D\u001a\u00020\u00192\u0006\u0010\u0016\u001a\u00020\u00022\u0006\u0010C\u001a\u00020\u0017H\u0007\u00a2\u0006\u0004\u0008D\u0010\u001bJ\u001f\u0010F\u001a\u00020\u00192\u0006\u0010\u0016\u001a\u00020\u00022\u0006\u0010E\u001a\u00020/H\u0007\u00a2\u0006\u0004\u0008F\u0010GJ\u001f\u0010I\u001a\u00020\u00192\u0006\u0010\u0016\u001a\u00020\u00022\u0006\u0010H\u001a\u00020\u0017H\u0007\u00a2\u0006\u0004\u0008I\u0010\u001bJ!\u0010K\u001a\u00020\u00192\u0006\u0010\u0016\u001a\u00020\u00022\u0008\u0010J\u001a\u0004\u0018\u00010*H\u0007\u00a2\u0006\u0004\u0008K\u0010-J\u001b\u0010M\u001a\u000e\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u000b0LH\u0016\u00a2\u0006\u0004\u0008M\u0010NJ\u0017\u0010O\u001a\u00020\u00192\u0006\u0010\u0016\u001a\u00020\u0002H\u0014\u00a2\u0006\u0004\u0008O\u0010PR&\u0010\u0004\u001a\u0014\u0012\u0002\u0008\u0003\u0012\u0002\u0008\u0003\u0012\u0002\u0008\u0003\u0012\u0002\u0008\u0003\u0018\u00010\u00038\u0002X\u0082\u0004\u00a2\u0006\u0006\n\u0004\u0008\u0004\u0010QR\u0016\u0010\u0006\u001a\u0004\u0018\u00010\u00058\u0002X\u0082\u0004\u00a2\u0006\u0006\n\u0004\u0008\u0006\u0010RR\u0016\u0010\u0008\u001a\u0004\u0018\u00010\u00078\u0002X\u0082\u0004\u00a2\u0006\u0006\n\u0004\u0008\u0008\u0010SR\u0018\u0010\u000c\u001a\u0004\u0018\u00010\u000b8\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0006\n\u0004\u0008\u000c\u0010T\u00a8\u0006W"
    }
    d2 = {
        "Lcom/facebook/react/views/image/ReactImageManager;",
        "Lcom/facebook/react/uimanager/SimpleViewManager;",
        "Ltq/j;",
        "Lrm/f;",
        "draweeControllerBuilder",
        "Ltq/a;",
        "globalImageLoadListener",
        "Ltq/e;",
        "callerContextFactory",
        "<init>",
        "(Lrm/f;Ltq/a;Ltq/e;)V",
        "",
        "callerContext",
        "(Lrm/f;Ljava/lang/Object;)V",
        "(Lrm/f;Ltq/a;Ljava/lang/Object;)V",
        "Lcom/facebook/react/uimanager/k0;",
        "context",
        "createViewInstance",
        "(Lcom/facebook/react/uimanager/k0;)Ltq/j;",
        "",
        "getName",
        "()Ljava/lang/String;",
        "view",
        "",
        "useSmallCache",
        "Lw40/b0;",
        "setUseSmallCache",
        "(Ltq/j;Z)V",
        "accessible",
        "setAccessible",
        "Lcom/facebook/react/bridge/ReadableArray;",
        "sources",
        "setSrc",
        "(Ltq/j;Lcom/facebook/react/bridge/ReadableArray;)V",
        "setSource",
        "",
        "blurRadius",
        "setBlurRadius",
        "(Ltq/j;F)V",
        "analyticTag",
        "setInternal_AnalyticsTag",
        "(Ltq/j;Ljava/lang/String;)V",
        "Lcom/facebook/react/bridge/ReadableMap;",
        "source",
        "setDefaultSource",
        "(Ltq/j;Lcom/facebook/react/bridge/ReadableMap;)V",
        "setLoadingIndicatorSource",
        "",
        "borderColor",
        "setBorderColor",
        "(Ltq/j;Ljava/lang/Integer;)V",
        "overlayColor",
        "setOverlayColor",
        "borderWidth",
        "setBorderWidth",
        "index",
        "borderRadius",
        "setBorderRadius",
        "(Ltq/j;IF)V",
        "resizeMode",
        "setResizeMode",
        "resizeMethod",
        "setResizeMethod",
        "resizeMultiplier",
        "setResizeMultiplier",
        "tintColor",
        "setTintColor",
        "enabled",
        "setProgressiveRenderingEnabled",
        "durationMs",
        "setFadeDuration",
        "(Ltq/j;I)V",
        "shouldNotifyLoadEvents",
        "setLoadHandlersRegistered",
        "headers",
        "setHeaders",
        "",
        "getExportedCustomDirectEventTypeConstants",
        "()Ljava/util/Map;",
        "onAfterUpdateTransaction",
        "(Ltq/j;)V",
        "Lrm/f;",
        "Ltq/a;",
        "Ltq/e;",
        "Ljava/lang/Object;",
        "Companion",
        "tq/g",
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
.field public static final Companion:Ltq/g;

.field private static final ON_ERROR:Ljava/lang/String; = "onError"

.field private static final ON_LOAD:Ljava/lang/String; = "onLoad"

.field private static final ON_LOAD_END:Ljava/lang/String; = "onLoadEnd"

.field private static final ON_LOAD_START:Ljava/lang/String; = "onLoadStart"

.field private static final ON_PROGRESS:Ljava/lang/String; = "onProgress"

.field public static final REACT_CLASS:Ljava/lang/String; = "RCTImageView"

.field private static final REGISTRATION_NAME:Ljava/lang/String; = "registrationName"


# instance fields
.field private callerContext:Ljava/lang/Object;

.field private final callerContextFactory:Ltq/e;

.field private final draweeControllerBuilder:Lrm/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lrm/f;"
        }
    .end annotation
.end field

.field private final globalImageLoadListener:Ltq/a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ltq/g;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/facebook/react/views/image/ReactImageManager;->Companion:Ltq/g;

    return-void
.end method

.method public constructor <init>()V
    .locals 6

    const/4 v4, 0x7

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/facebook/react/views/image/ReactImageManager;-><init>(Lrm/f;Ltq/a;Ltq/e;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lrm/f;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lrm/f;",
            ")V"
        }
    .end annotation

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/facebook/react/views/image/ReactImageManager;-><init>(Lrm/f;Ltq/a;Ltq/e;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lrm/f;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lrm/f;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .annotation runtime Lw40/c;
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, v0}, Lcom/facebook/react/views/image/ReactImageManager;-><init>(Lrm/f;Ltq/a;Ltq/e;)V

    iput-object p2, p0, Lcom/facebook/react/views/image/ReactImageManager;->callerContext:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lrm/f;Ltq/a;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lrm/f;",
            "Ltq/a;",
            ")V"
        }
    .end annotation

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/facebook/react/views/image/ReactImageManager;-><init>(Lrm/f;Ltq/a;Ltq/e;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lrm/f;Ltq/a;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lrm/f;",
            "Ltq/a;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .annotation runtime Lw40/c;
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/facebook/react/views/image/ReactImageManager;-><init>(Lrm/f;Ltq/a;Ltq/e;)V

    iput-object p3, p0, Lcom/facebook/react/views/image/ReactImageManager;->callerContext:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lrm/f;Ltq/a;Ltq/e;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lrm/f;",
            "Ltq/a;",
            "Ltq/e;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/facebook/react/uimanager/SimpleViewManager;-><init>()V

    iput-object p1, p0, Lcom/facebook/react/views/image/ReactImageManager;->draweeControllerBuilder:Lrm/f;

    return-void
.end method

.method public synthetic constructor <init>(Lrm/f;Ltq/a;Ltq/e;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 1

    and-int/lit8 p5, p4, 0x1

    const/4 v0, 0x0

    if-eqz p5, :cond_0

    move-object p1, v0

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    move-object p2, v0

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    move-object p3, v0

    :cond_2
    invoke-direct {p0, p1, p2, p3}, Lcom/facebook/react/views/image/ReactImageManager;-><init>(Lrm/f;Ltq/a;Ltq/e;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic createViewInstance(Lcom/facebook/react/uimanager/k0;)Landroid/view/View;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/facebook/react/views/image/ReactImageManager;->createViewInstance(Lcom/facebook/react/uimanager/k0;)Ltq/j;

    move-result-object p1

    return-object p1
.end method

.method public createViewInstance(Lcom/facebook/react/uimanager/k0;)Ltq/j;
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/facebook/react/views/image/ReactImageManager;->callerContext:Ljava/lang/Object;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :cond_0
    new-instance v1, Ltq/j;

    iget-object v2, p0, Lcom/facebook/react/views/image/ReactImageManager;->draweeControllerBuilder:Lrm/f;

    if-nez v2, :cond_1

    sget-object v2, Lom/b;->d:Lom/e;

    invoke-virtual {v2}, Lom/e;->a()Lom/d;

    move-result-object v2

    :cond_1
    invoke-direct {v1, p1, v2, v0}, Ltq/j;-><init>(Lcom/facebook/react/uimanager/k0;Lrm/f;Ljava/lang/Object;)V

    return-object v1
.end method

.method public getExportedCustomDirectEventTypeConstants()Ljava/util/Map;
    .locals 5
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

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    :cond_0
    const/4 v1, 0x4

    invoke-static {v1}, Lcom/facebook/imagepipeline/nativecode/b;->z(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lw40/k;

    const-string v3, "registrationName"

    const-string v4, "onLoadStart"

    invoke-direct {v2, v3, v4}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v2}, Lx40/v;->V(Lw40/k;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x5

    invoke-static {v1}, Lcom/facebook/imagepipeline/nativecode/b;->z(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lw40/k;

    const-string v4, "onProgress"

    invoke-direct {v2, v3, v4}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v2}, Lx40/v;->V(Lw40/k;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lw40/k;

    const-string v2, "onLoad"

    invoke-direct {v1, v3, v2}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1}, Lx40/v;->V(Lw40/k;)Ljava/util/Map;

    move-result-object v1

    const-string v2, "topLoad"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lw40/k;

    const-string v2, "onError"

    invoke-direct {v1, v3, v2}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1}, Lx40/v;->V(Lw40/k;)Ljava/util/Map;

    move-result-object v1

    const-string v2, "topError"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lw40/k;

    const-string v2, "onLoadEnd"

    invoke-direct {v1, v3, v2}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1}, Lx40/v;->V(Lw40/k;)Ljava/util/Map;

    move-result-object v1

    const-string v2, "topLoadEnd"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    const-string v0, "RCTImageView"

    return-object v0
.end method

.method public bridge synthetic onAfterUpdateTransaction(Landroid/view/View;)V
    .locals 0

    check-cast p1, Ltq/j;

    invoke-virtual {p0, p1}, Lcom/facebook/react/views/image/ReactImageManager;->onAfterUpdateTransaction(Ltq/j;)V

    return-void
.end method

.method public onAfterUpdateTransaction(Ltq/j;)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/facebook/react/uimanager/BaseViewManager;->onAfterUpdateTransaction(Landroid/view/View;)V

    invoke-virtual {p1}, Ltq/j;->e()V

    return-void
.end method

.method public final setAccessible(Ltq/j;Z)V
    .locals 1
    .annotation runtime Liq/a;
        name = "accessible"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setFocusable(Z)V

    return-void
.end method

.method public final setBlurRadius(Ltq/j;F)V
    .locals 1
    .annotation runtime Liq/a;
        name = "blurRadius"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ltq/j;->setBlurRadius(F)V

    return-void
.end method

.method public final setBorderColor(Ltq/j;Ljava/lang/Integer;)V
    .locals 1
    .annotation runtime Liq/a;
        customType = "Color"
        name = "borderColor"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Llq/h0;->e:Llq/v;

    invoke-static {p1, v0, p2}, Lcom/facebook/imagepipeline/nativecode/c;->f0(Landroid/view/View;Llq/h0;Ljava/lang/Integer;)V

    return-void
.end method

.method public final setBorderRadius(Ltq/j;IF)V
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

    invoke-static {p3}, Lmods/rn/HakeRNHooks;->fixImageRadius(F)F

    move-result p3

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

.method public final setBorderWidth(Ltq/j;F)V
    .locals 1
    .annotation runtime Liq/a;
        name = "borderWidth"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Llq/h0;->e:Llq/v;

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-static {p1, v0, p2}, Lcom/facebook/imagepipeline/nativecode/c;->i0(Landroid/view/View;Llq/h0;Ljava/lang/Float;)V

    return-void
.end method

.method public final setDefaultSource(Ltq/j;Lcom/facebook/react/bridge/ReadableMap;)V
    .locals 1
    .annotation runtime Liq/a;
        name = "defaultSource"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ltq/j;->setDefaultSource(Lcom/facebook/react/bridge/ReadableMap;)V

    return-void
.end method

.method public final setFadeDuration(Ltq/j;I)V
    .locals 1
    .annotation runtime Liq/a;
        name = "fadeDuration"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ltq/j;->setFadeDuration(I)V

    return-void
.end method

.method public final setHeaders(Ltq/j;Lcom/facebook/react/bridge/ReadableMap;)V
    .locals 1
    .annotation runtime Liq/a;
        name = "headers"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    invoke-virtual {p1, p2}, Ltq/j;->setHeaders(Lcom/facebook/react/bridge/ReadableMap;)V

    :cond_0
    return-void
.end method

.method public final setInternal_AnalyticsTag(Ltq/j;Ljava/lang/String;)V
    .locals 0
    .annotation runtime Liq/a;
        name = "internal_analyticTag"
    .end annotation

    const-string p2, "view"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final setLoadHandlersRegistered(Ltq/j;Z)V
    .locals 1
    .annotation runtime Liq/a;
        name = "shouldNotifyLoadEvents"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ltq/j;->setShouldNotifyLoadEvents(Z)V

    return-void
.end method

.method public final setLoadingIndicatorSource(Ltq/j;Lcom/facebook/react/bridge/ReadableMap;)V
    .locals 1
    .annotation runtime Liq/a;
        name = "loadingIndicatorSrc"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ltq/j;->setLoadingIndicatorSource(Lcom/facebook/react/bridge/ReadableMap;)V

    return-void
.end method

.method public final setOverlayColor(Ltq/j;Ljava/lang/Integer;)V
    .locals 1
    .annotation runtime Liq/a;
        customType = "Color"
        name = "overlayColor"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p2, :cond_0

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ltq/j;->setOverlayColor(I)V

    return-void

    :cond_0
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p1, p2}, Ltq/j;->setOverlayColor(I)V

    return-void
.end method

.method public final setProgressiveRenderingEnabled(Ltq/j;Z)V
    .locals 1
    .annotation runtime Liq/a;
        name = "progressiveRenderingEnabled"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ltq/j;->setProgressiveRenderingEnabled(Z)V

    return-void
.end method

.method public final setResizeMethod(Ltq/j;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Liq/a;
        name = "resizeMethod"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Ltq/c;->d:Ls7/f;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p2, :cond_8

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x37b2634c

    if-eq v0, v1, :cond_6

    if-eqz v0, :cond_5

    const v1, 0x2dddaf

    if-eq v0, v1, :cond_4

    const v1, 0x33af38

    if-eq v0, v1, :cond_2

    const v1, 0x683094a

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "scale"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    sget-object p2, Ltq/c;->v:Ltq/c;

    goto :goto_1

    :cond_2
    const-string v0, "none"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    sget-object p2, Ltq/c;->w:Ltq/c;

    goto :goto_1

    :cond_4
    const-string v0, "auto"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto :goto_0

    :cond_5
    const-string v0, ""

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto :goto_0

    :cond_6
    const-string v0, "resize"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid resize method: \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\'"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "ReactNative"

    invoke-static {v0, p2}, Lam/a;->r(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p2, Ltq/c;->e:Ltq/c;

    goto :goto_1

    :cond_7
    sget-object p2, Ltq/c;->i:Ltq/c;

    goto :goto_1

    :cond_8
    sget-object p2, Ltq/c;->e:Ltq/c;

    :goto_1
    invoke-virtual {p1, p2}, Ltq/j;->setResizeMethod(Ltq/c;)V

    return-void
.end method

.method public final setResizeMode(Ltq/j;Ljava/lang/String;)V
    .locals 12
    .annotation runtime Liq/a;
        name = "resizeMode"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lum/p;->c:Lum/p;

    const-string v1, "\'"

    const-string v2, "Invalid resize mode: \'"

    const-string v3, "ReactNative"

    const-string v4, "stretch"

    const-string v5, "center"

    const-string v6, "repeat"

    const-string v7, "none"

    const-string v8, "cover"

    const-string v9, "contain"

    if-eqz p2, :cond_4

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v10

    sget-object v11, Ltq/k;->a:Ltq/k;

    sparse-switch v10, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    invoke-virtual {p2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lum/p;->f:Lum/p;

    goto :goto_1

    :sswitch_1
    invoke-virtual {p2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_5

    goto :goto_0

    :sswitch_2
    invoke-virtual {p2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_1

    goto :goto_0

    :cond_1
    move-object v0, v11

    goto :goto_1

    :sswitch_3
    invoke-virtual {p2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_1

    goto :goto_0

    :sswitch_4
    invoke-virtual {p2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_2

    goto :goto_0

    :cond_2
    sget-object v0, Lum/p;->d:Lum/p;

    goto :goto_1

    :sswitch_5
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_3

    goto :goto_0

    :cond_3
    sget-object v0, Lum/p;->i:Lum/p;

    goto :goto_1

    :cond_4
    :goto_0
    if-eqz p2, :cond_5

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v3, v10}, Lam/a;->r(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_1
    invoke-virtual {p1, v0}, Ltq/j;->setScaleType(Lum/o;)V

    invoke-virtual {v9, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    invoke-virtual {v8, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    invoke-virtual {v4, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    invoke-virtual {v5, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    invoke-virtual {v7, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_2

    :cond_6
    invoke-virtual {v6, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    sget-object p2, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    goto :goto_3

    :cond_7
    if-eqz p2, :cond_8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Lam/a;->r(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    sget-object p2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    goto :goto_3

    :cond_9
    :goto_2
    sget-object p2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    :goto_3
    invoke-virtual {p1, p2}, Ltq/j;->setTileMode(Landroid/graphics/Shader$TileMode;)V

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x702b18fb -> :sswitch_5
        -0x514d33ab -> :sswitch_4
        -0x37b3d265 -> :sswitch_3
        0x33af38 -> :sswitch_2
        0x5a753b7 -> :sswitch_1
        0x38b724d4 -> :sswitch_0
    .end sparse-switch
.end method

.method public final setResizeMultiplier(Ltq/j;F)V
    .locals 2
    .annotation runtime Liq/a;
        name = "resizeMultiplier"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x3c23d70a    # 0.01f

    cmpg-float v0, p2, v0

    if-gez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid resize multiplier: \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ReactNative"

    invoke-static {v1, v0}, Lam/a;->r(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p1, p2}, Ltq/j;->setResizeMultiplier(F)V

    return-void
.end method

.method public final setSource(Ltq/j;Lcom/facebook/react/bridge/ReadableArray;)V
    .locals 1
    .annotation runtime Liq/a;
        name = "source"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ltq/j;->setSource(Lcom/facebook/react/bridge/ReadableArray;)V

    return-void
.end method

.method public final setSrc(Ltq/j;Lcom/facebook/react/bridge/ReadableArray;)V
    .locals 1
    .annotation runtime Liq/a;
        name = "src"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Lcom/facebook/react/views/image/ReactImageManager;->setSource(Ltq/j;Lcom/facebook/react/bridge/ReadableArray;)V

    return-void
.end method

.method public final setTintColor(Ltq/j;Ljava/lang/Integer;)V
    .locals 1
    .annotation runtime Liq/a;
        customType = "Color"
        name = "tintColor"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p2, :cond_0

    invoke-virtual {p1}, Landroid/widget/ImageView;->clearColorFilter()V

    return-void

    :cond_0
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, p2, v0}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    return-void
.end method

.method public final setUseSmallCache(Ltq/j;Z)V
    .locals 1
    .annotation runtime Liq/a;
        name = "useSmallCache"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ltq/j;->setUseSmallCache(Z)V

    return-void
.end method
