.class public final Ltq/j;
.super Lym/b;
.source "SourceFile"


# static fields
.field public static final g0:Landroid/graphics/Matrix;


# instance fields
.field public final I:Lrm/f;

.field public final J:Ljava/lang/Object;

.field public final K:Ljava/util/ArrayList;

.field public L:Luq/a;

.field public M:Luq/a;

.field public N:Landroid/graphics/drawable/Drawable;

.field public O:Lum/b;

.field public P:I

.field public Q:Lum/o;

.field public R:Landroid/graphics/Shader$TileMode;

.field public S:Z

.field public T:Z

.field public U:Lmf/a;

.field public V:Lfo/a;

.field public W:Ltq/i;

.field public a0:Lrm/h;

.field public b0:I

.field public c0:Z

.field public d0:Lcom/facebook/react/bridge/ReadableMap;

.field public e0:F

.field public f0:Ltq/c;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    sput-object v0, Ltq/j;->g0:Landroid/graphics/Matrix;

    return-void
.end method

.method public constructor <init>(Lcom/facebook/react/uimanager/k0;Lrm/f;Ljava/lang/Object;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lvm/b;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1}, Lvm/b;-><init>(Landroid/content/res/Resources;)V

    const/4 v1, 0x0

    invoke-static {v1}, Lvm/d;->a(F)Lvm/d;

    move-result-object v1

    const/4 v2, 0x1

    iput-boolean v2, v1, Lvm/d;->h:Z

    iput-object v1, v0, Lvm/b;->q:Lvm/d;

    invoke-virtual {v0}, Lvm/b;->a()Lvm/a;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lym/b;-><init>(Landroid/content/Context;Lvm/a;)V

    iput-object p2, p0, Ltq/j;->I:Lrm/f;

    iput-object p3, p0, Ltq/j;->J:Ljava/lang/Object;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ltq/j;->K:Ljava/util/ArrayList;

    sget-object p1, Lum/p;->c:Lum/p;

    iput-object p1, p0, Ltq/j;->Q:Lum/o;

    sget-object p1, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    iput-object p1, p0, Ltq/j;->R:Landroid/graphics/Shader$TileMode;

    const/4 p1, -0x1

    iput p1, p0, Ltq/j;->b0:I

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Ltq/j;->e0:F

    sget-object p1, Ltq/c;->e:Ltq/c;

    iput-object p1, p0, Ltq/j;->f0:Ltq/c;

    invoke-virtual {p0, v2}, Lym/a;->setLegacyVisibilityHandlingEnabled(Z)V

    return-void
.end method

.method public static d(Ltq/j;Landroid/graphics/Canvas;)V
    .locals 11

    :try_start_0
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    move-object p1, v0

    iget-object v0, p0, Ltq/j;->W:Ltq/i;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.facebook.react.bridge.ReactContext"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/facebook/react/bridge/ReactContext;

    invoke-static {v0}, Lcom/facebook/react/uimanager/s0;->f(Lcom/facebook/react/bridge/ReactContext;)Lcom/facebook/react/uimanager/events/EventDispatcher;

    move-result-object v0

    invoke-static {p0}, Lcom/facebook/react/uimanager/s0;->j(Landroid/view/View;)I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v3

    new-instance v1, Ltq/b;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v4, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v1 .. v10}, Ltq/b;-><init>(IIILjava/lang/String;Ljava/lang/String;IIII)V

    invoke-interface {v0, v1}, Lcom/facebook/react/uimanager/events/EventDispatcher;->c(Lkq/f;)V

    :cond_0
    return-void
.end method

.method private final getResizeOptions()Lun/d;
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Ltq/j;->e0:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Ltq/j;->e0:F

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    if-lez v0, :cond_1

    if-gtz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v2, Lun/d;

    invoke-direct {v2, v0, v1}, Lun/d;-><init>(II)V

    return-object v2

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public final e()V
    .locals 25

    move-object/from16 v0, p0

    sget-object v1, Lgo/b;->e:Lgo/b;

    sget-object v2, Lgo/b;->d:Lgo/b;

    iget-boolean v3, v0, Ltq/j;->S:Z

    if-nez v3, :cond_0

    goto/16 :goto_8

    :cond_0
    iget-object v3, v0, Ltq/j;->K:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    if-le v3, v4, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v3

    if-lez v3, :cond_14

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v3

    if-gtz v3, :cond_1

    goto/16 :goto_8

    :cond_1
    const/4 v3, 0x0

    iput-object v3, v0, Ltq/j;->L:Luq/a;

    iget-object v5, v0, Ltq/j;->K:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    const-string v8, "getContext(...)"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v8, Luq/a;

    sget-object v9, Lqp/b;->d:Lqp/b;

    const/16 v10, 0x2c

    const-string v11, "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNkYAAAAAYAAjCB0C8AAAAASUVORK5CYII="

    invoke-direct {v8, v6, v11, v9, v10}, Luq/a;-><init>(Landroid/content/Context;Ljava/lang/String;Lqp/b;I)V

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    move-object v4, v3

    move v3, v7

    goto/16 :goto_4

    :cond_3
    iget-object v6, v0, Ltq/j;->K:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-le v6, v4, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v8

    const-string v9, "sources"

    invoke-static {v5, v9}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_4

    new-instance v5, Lsz/b;

    const/16 v6, 0x10

    invoke-direct {v5, v3, v6, v3}, Lsz/b;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    move-object v4, v3

    goto/16 :goto_3

    :cond_4
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-ne v9, v4, :cond_5

    new-instance v6, Lsz/b;

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Luq/a;

    const/16 v8, 0x10

    invoke-direct {v6, v5, v8, v3}, Lsz/b;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    move-object v4, v3

    move-object v5, v6

    goto/16 :goto_3

    :cond_5
    if-lez v6, :cond_e

    if-gtz v8, :cond_6

    goto/16 :goto_2

    :cond_6
    invoke-static {}, Lvn/j;->g()Lvn/j;

    move-result-object v9

    invoke-virtual {v9}, Lvn/j;->f()Lvn/g;

    move-result-object v9

    const-string v10, "getImagePipeline(...)"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    mul-int/2addr v6, v8

    int-to-double v10, v6

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    mul-double/2addr v10, v12

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const-wide v14, 0x7fefffffffffffffL    # Double.MAX_VALUE

    move-object v6, v3

    move-object v8, v6

    move-wide/from16 v16, v14

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    move-wide/from16 v19, v12

    move-object/from16 v12, v18

    check-cast v12, Luq/a;

    move-object/from16 v18, v5

    iget-wide v4, v12, Luq/a;->e:D

    iget-object v13, v12, Luq/a;->d:Landroid/net/Uri;

    iget-boolean v7, v12, Luq/a;->c:Z

    div-double/2addr v4, v10

    sub-double v4, v19, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    cmpg-double v22, v4, v14

    if-gez v22, :cond_7

    if-nez v7, :cond_7

    move-wide v14, v4

    move-object v8, v12

    :cond_7
    cmpg-double v22, v4, v16

    if-gez v22, :cond_a

    iget-object v3, v12, Luq/a;->b:Lqp/b;

    move-wide/from16 v23, v4

    sget-object v4, Lqp/b;->e:Lqp/b;

    if-eq v3, v4, :cond_a

    if-nez v13, :cond_8

    const/4 v3, 0x0

    goto :goto_1

    :cond_8
    new-instance v3, Lmc/f2;

    const/16 v4, 0xf

    invoke-direct {v3, v4, v13}, Lmc/f2;-><init>(ILjava/lang/Object;)V

    iget-object v4, v9, Lvn/g;->f:Ltn/h;

    invoke-interface {v4, v3}, Ltn/h;->i(Lmc/f2;)Z

    move-result v3

    :goto_1
    if-nez v3, :cond_9

    invoke-virtual {v9, v13, v2}, Lvn/g;->d(Landroid/net/Uri;Lgo/b;)Z

    move-result v3

    if-nez v3, :cond_9

    invoke-virtual {v9, v13, v1}, Lvn/g;->d(Landroid/net/Uri;Lgo/b;)Z

    move-result v3

    if-nez v3, :cond_9

    sget-object v3, Lgo/b;->i:Lgo/b;

    invoke-virtual {v9, v13, v3}, Lvn/g;->d(Landroid/net/Uri;Lgo/b;)Z

    move-result v3

    if-eqz v3, :cond_a

    :cond_9
    move-object v6, v12

    move-wide/from16 v16, v23

    :cond_a
    if-eqz v7, :cond_b

    const-wide/16 v16, 0x0

    move-object v6, v12

    :cond_b
    move-object/from16 v5, v18

    move-wide/from16 v12, v19

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v7, 0x0

    goto :goto_0

    :cond_c
    if-eqz v6, :cond_d

    if-eqz v8, :cond_d

    iget-object v3, v6, Luq/a;->a:Ljava/lang/String;

    iget-object v4, v8, Luq/a;->a:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    const/4 v6, 0x0

    :cond_d
    new-instance v5, Lsz/b;

    const/16 v3, 0x10

    invoke-direct {v5, v8, v3, v6}, Lsz/b;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    const/4 v4, 0x0

    goto :goto_3

    :cond_e
    :goto_2
    new-instance v5, Lsz/b;

    const/16 v3, 0x10

    const/4 v4, 0x0

    invoke-direct {v5, v4, v3, v4}, Lsz/b;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    :goto_3
    iget-object v3, v5, Lsz/b;->e:Ljava/lang/Object;

    check-cast v3, Luq/a;

    iput-object v3, v0, Ltq/j;->L:Luq/a;

    iget-object v3, v5, Lsz/b;->i:Ljava/lang/Object;

    check-cast v3, Luq/a;

    iput-object v3, v0, Ltq/j;->M:Luq/a;

    goto :goto_5

    :goto_4
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Luq/a;

    iput-object v5, v0, Ltq/j;->L:Luq/a;

    :goto_5
    iget-object v3, v0, Ltq/j;->L:Luq/a;

    if-nez v3, :cond_f

    goto :goto_8

    :cond_f
    iget-object v5, v0, Ltq/j;->f0:Ltq/c;

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    if-eqz v5, :cond_12

    const/4 v13, 0x1

    if-eq v5, v13, :cond_11

    :cond_10
    const/16 v21, 0x0

    goto :goto_7

    :cond_11
    :goto_6
    const/16 v21, 0x1

    goto :goto_7

    :cond_12
    iget-object v5, v3, Luq/a;->d:Landroid/net/Uri;

    invoke-static {v5}, Lhm/a;->b(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "content"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_11

    iget-object v5, v3, Luq/a;->d:Landroid/net/Uri;

    invoke-static {v5}, Lhm/a;->b(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "file"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_10

    goto :goto_6

    :goto_7
    if-eqz v21, :cond_13

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v5

    if-lez v5, :cond_14

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v5

    if-gtz v5, :cond_13

    goto :goto_8

    :cond_13
    iget-object v5, v0, Ltq/j;->R:Landroid/graphics/Shader$TileMode;

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    if-eq v5, v6, :cond_15

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v5

    if-lez v5, :cond_14

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v5

    if-gtz v5, :cond_15

    :cond_14
    :goto_8
    return-void

    :cond_15
    invoke-virtual {v0}, Lym/a;->getHierarchy()Lwm/b;

    move-result-object v5

    check-cast v5, Lvm/a;

    iget-object v6, v0, Ltq/j;->Q:Lum/o;

    invoke-virtual {v5, v6}, Lvm/a;->h(Lum/o;)V

    iget-object v6, v0, Ltq/j;->N:Landroid/graphics/drawable/Drawable;

    if-eqz v6, :cond_17

    iget-object v7, v0, Ltq/j;->Q:Lum/o;

    const/4 v13, 0x1

    invoke-virtual {v5, v13, v6}, Lvm/a;->i(ILandroid/graphics/drawable/Drawable;)V

    invoke-virtual {v5, v13}, Lvm/a;->f(I)Lum/n;

    move-result-object v6

    const-string v8, "scaleType"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v8, v6, Lum/n;->v:Lum/o;

    invoke-static {v8, v7}, Lzl/j;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_16

    goto :goto_9

    :cond_16
    iput-object v7, v6, Lum/n;->v:Lum/o;

    invoke-virtual {v6}, Lum/n;->v()V

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    :cond_17
    :goto_9
    iget-object v6, v0, Ltq/j;->O:Lum/b;

    if-eqz v6, :cond_19

    sget-object v7, Lum/p;->b:Lum/p;

    const/4 v13, 0x1

    invoke-virtual {v5, v13, v6}, Lvm/a;->i(ILandroid/graphics/drawable/Drawable;)V

    invoke-virtual {v5, v13}, Lvm/a;->f(I)Lum/n;

    move-result-object v6

    iget-object v8, v6, Lum/n;->v:Lum/o;

    invoke-static {v8, v7}, Lzl/j;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_18

    goto :goto_a

    :cond_18
    iput-object v7, v6, Lum/n;->v:Lum/o;

    invoke-virtual {v6}, Lum/n;->v()V

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    :cond_19
    :goto_a
    iget-object v6, v5, Lvm/a;->c:Lvm/d;

    if-eqz v6, :cond_1b

    iget v7, v0, Ltq/j;->P:I

    if-eqz v7, :cond_1a

    iput v7, v6, Lvm/d;->d:I

    const/4 v13, 0x1

    iput v13, v6, Lvm/d;->a:I

    goto :goto_b

    :cond_1a
    const/4 v7, 0x2

    iput v7, v6, Lvm/d;->a:I

    :goto_b
    invoke-virtual {v5, v6}, Lvm/a;->n(Lvm/d;)V

    :cond_1b
    iget v6, v0, Ltq/j;->b0:I

    if-ltz v6, :cond_1c

    move v3, v6

    goto :goto_c

    :cond_1c
    iget-boolean v3, v3, Luq/a;->f:Z

    if-eqz v3, :cond_1d

    const/4 v3, 0x0

    goto :goto_c

    :cond_1d
    const/16 v3, 0x12c

    :goto_c
    invoke-virtual {v5, v3}, Lvm/a;->j(I)V

    iget-object v3, v0, Ltq/j;->L:Luq/a;

    if-nez v3, :cond_1e

    :goto_d
    const/4 v3, 0x0

    goto/16 :goto_14

    :cond_1e
    iget-object v5, v3, Luq/a;->d:Landroid/net/Uri;

    iget-object v3, v3, Luq/a;->b:Lqp/b;

    sget-object v6, Ltq/h;->a:[I

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v7

    aget v6, v6, v7

    const/4 v13, 0x1

    if-ne v6, v13, :cond_1f

    sget-object v6, Lgo/c;->i:Lgo/c;

    goto :goto_e

    :cond_1f
    sget-object v6, Lgo/c;->e:Lgo/c;

    :goto_e
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iget-object v8, v0, Ltq/j;->V:Lfo/a;

    if-eqz v8, :cond_20

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_20
    iget-object v8, v0, Ltq/j;->U:Lmf/a;

    if-eqz v8, :cond_21

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_21
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-eqz v8, :cond_23

    const/4 v13, 0x1

    if-eq v8, v13, :cond_22

    new-instance v8, Ltq/d;

    invoke-direct {v8, v7}, Ltq/d;-><init>(Ljava/util/ArrayList;)V

    goto :goto_f

    :cond_22
    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lgo/f;

    goto :goto_f

    :cond_23
    move-object v8, v4

    :goto_f
    if-eqz v21, :cond_24

    invoke-direct {v0}, Ltq/j;->getResizeOptions()Lun/d;

    move-result-object v4

    :cond_24
    sget-object v7, Lqp/b;->e:Lqp/b;

    if-ne v3, v7, :cond_25

    invoke-static {}, Lom/b;->y()Lvn/g;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v9, "uri"

    invoke-static {v5, v9}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v9, Lmc/f2;

    const/16 v10, 0xf

    invoke-direct {v9, v10, v5}, Lmc/f2;-><init>(ILjava/lang/Object;)V

    iget-object v10, v7, Lvn/g;->f:Ltn/h;

    invoke-interface {v10, v9}, Ltn/h;->h(Lzl/g;)I

    iget-object v10, v7, Lvn/g;->g:Ltn/h;

    invoke-interface {v10, v9}, Ltn/h;->h(Lzl/g;)I

    invoke-static {v5}, Lgo/e;->d(Landroid/net/Uri;)Lgo/e;

    move-result-object v9

    invoke-virtual {v9}, Lgo/e;->a()Lgo/d;

    move-result-object v9

    iget-object v10, v7, Lvn/g;->h:Ltn/f;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v9, v9, Lgo/d;->b:Landroid/net/Uri;

    invoke-virtual {v10, v9}, Ltn/f;->A(Landroid/net/Uri;)Lul/e;

    move-result-object v9

    iget-object v7, v7, Lvn/g;->c:Lzl/h;

    invoke-interface {v7}, Lzl/h;->get()Ljava/lang/Object;

    move-result-object v7

    const-string v10, "get(...)"

    invoke-static {v7, v10}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Lvn/c;

    invoke-virtual {v7}, Lvn/c;->b()Ltn/b;

    move-result-object v10

    invoke-virtual {v10, v9}, Ltn/b;->d(Lul/e;)V

    invoke-virtual {v7}, Lvn/c;->c()Ltn/b;

    move-result-object v10

    invoke-virtual {v10, v9}, Ltn/b;->d(Lul/e;)V

    invoke-virtual {v7}, Lvn/c;->a()Lzl/e;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_10
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_25

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map$Entry;

    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ltn/b;

    invoke-virtual {v10, v9}, Ltn/b;->d(Lul/e;)V

    goto :goto_10

    :cond_25
    invoke-static {v5}, Lgo/e;->d(Landroid/net/Uri;)Lgo/e;

    move-result-object v7

    iput-object v8, v7, Lgo/e;->k:Lgo/f;

    iput-object v4, v7, Lgo/e;->d:Lun/d;

    sget-object v9, Lun/e;->c:Lun/e;

    iput-object v9, v7, Lgo/e;->e:Lun/e;

    iget-boolean v10, v0, Ltq/j;->c0:Z

    iput-boolean v10, v7, Lgo/e;->h:Z

    iput-object v6, v7, Lgo/e;->b:Lgo/c;

    iget-object v6, v0, Ltq/j;->f0:Ltq/c;

    sget-object v10, Ltq/c;->w:Ltq/c;

    if-ne v6, v10, :cond_26

    sget-object v6, Lvn/e;->i:Lvn/e;

    iput-object v6, v7, Lgo/e;->m:Lvn/e;

    :cond_26
    iget-boolean v6, v0, Ltq/j;->T:Z

    if-eqz v6, :cond_27

    iput-object v2, v7, Lgo/e;->g:Lgo/b;

    goto :goto_11

    :cond_27
    iput-object v1, v7, Lgo/e;->g:Lgo/b;

    :goto_11
    sget-object v6, Lcom/facebook/imagepipeline/nativecode/c;->l:Lgs/g1;

    if-eqz v6, :cond_28

    invoke-static {v7, v5}, Lh90/n;->I(Lgo/e;Landroid/net/Uri;)V

    :cond_28
    iget-object v5, v0, Ltq/j;->d0:Lcom/facebook/react/bridge/ReadableMap;

    new-instance v6, Lqp/c;

    invoke-direct {v6, v7, v5, v3}, Lqp/c;-><init>(Lgo/e;Lcom/facebook/react/bridge/ReadableMap;Lqp/b;)V

    iget-object v3, v0, Ltq/j;->I:Lrm/f;

    const-string v5, "null cannot be cast to non-null type com.facebook.drawee.controller.AbstractDraweeControllerBuilder<*, com.facebook.imagepipeline.request.ImageRequest, com.facebook.common.references.CloseableReference<com.facebook.imagepipeline.image.CloseableImage>, com.facebook.imagepipeline.image.ImageInfo>"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3}, Lrm/f;->b()V

    iput-object v6, v3, Lrm/f;->d:Lgo/d;

    const/4 v13, 0x1

    iput-boolean v13, v3, Lrm/f;->g:Z

    invoke-virtual {v0}, Lym/a;->getController()Lwm/a;

    move-result-object v5

    iput-object v5, v3, Lrm/f;->i:Lwm/a;

    iget-object v5, v0, Ltq/j;->J:Ljava/lang/Object;

    if-eqz v5, :cond_29

    iput-object v5, v3, Lrm/f;->c:Ljava/lang/Object;

    :cond_29
    iget-object v5, v0, Ltq/j;->M:Luq/a;

    if-eqz v5, :cond_2d

    iget-object v6, v5, Luq/a;->d:Landroid/net/Uri;

    invoke-static {v6}, Lgo/e;->d(Landroid/net/Uri;)Lgo/e;

    move-result-object v6

    iput-object v8, v6, Lgo/e;->k:Lgo/f;

    iput-object v4, v6, Lgo/e;->d:Lun/d;

    iput-object v9, v6, Lgo/e;->e:Lun/e;

    iget-boolean v4, v0, Ltq/j;->c0:Z

    iput-boolean v4, v6, Lgo/e;->h:Z

    iget-object v4, v0, Ltq/j;->f0:Ltq/c;

    if-ne v4, v10, :cond_2a

    sget-object v4, Lvn/e;->i:Lvn/e;

    iput-object v4, v6, Lgo/e;->m:Lvn/e;

    :cond_2a
    iget-boolean v4, v0, Ltq/j;->T:Z

    if-eqz v4, :cond_2b

    iput-object v2, v6, Lgo/e;->g:Lgo/b;

    goto :goto_12

    :cond_2b
    iput-object v1, v6, Lgo/e;->g:Lgo/b;

    :goto_12
    iget-object v1, v5, Luq/a;->d:Landroid/net/Uri;

    const-string v2, "sourceUri"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lcom/facebook/imagepipeline/nativecode/c;->l:Lgs/g1;

    if-eqz v2, :cond_2c

    invoke-static {v6, v1}, Lh90/n;->I(Lgo/e;Landroid/net/Uri;)V

    :cond_2c
    invoke-virtual {v6}, Lgo/e;->a()Lgo/d;

    move-result-object v1

    iput-object v1, v3, Lrm/f;->e:Lgo/d;

    :cond_2d
    iget-object v1, v0, Ltq/j;->W:Ltq/i;

    if-eqz v1, :cond_2e

    iget-object v2, v0, Ltq/j;->a0:Lrm/h;

    if-eqz v2, :cond_2e

    new-instance v1, Lrm/i;

    invoke-direct {v1}, Lrm/i;-><init>()V

    iget-object v2, v0, Ltq/j;->W:Ltq/i;

    invoke-virtual {v1, v2}, Lrm/i;->b(Lrm/h;)V

    iget-object v2, v0, Ltq/j;->a0:Lrm/h;

    invoke-virtual {v1, v2}, Lrm/i;->b(Lrm/h;)V

    iput-object v1, v3, Lrm/f;->f:Lrm/h;

    goto :goto_13

    :cond_2e
    iget-object v2, v0, Ltq/j;->a0:Lrm/h;

    if-eqz v2, :cond_2f

    iput-object v2, v3, Lrm/f;->f:Lrm/h;

    goto :goto_13

    :cond_2f
    if-eqz v1, :cond_30

    iput-object v1, v3, Lrm/f;->f:Lrm/h;

    :cond_30
    :goto_13
    iget-object v1, v0, Ltq/j;->W:Ltq/i;

    if-eqz v1, :cond_31

    invoke-virtual {v0}, Lym/a;->getHierarchy()Lwm/b;

    move-result-object v1

    check-cast v1, Lvm/a;

    iget-object v2, v0, Ltq/j;->W:Ltq/i;

    const/4 v4, 0x3

    invoke-virtual {v1, v4, v2}, Lvm/a;->i(ILandroid/graphics/drawable/Drawable;)V

    :cond_31
    invoke-virtual {v3}, Lrm/f;->a()Lom/c;

    move-result-object v1

    invoke-virtual {v0, v1}, Lym/a;->setController(Lwm/a;)V

    invoke-virtual {v3}, Lrm/f;->b()V

    goto/16 :goto_d

    :goto_14
    iput-boolean v3, v0, Ltq/j;->S:Z

    return-void
.end method

.method public final f(Lcom/facebook/react/bridge/ReadableMap;Z)Luq/a;
    .locals 11

    const-string v0, "cache"

    invoke-interface {p1, v0}, Lcom/facebook/react/bridge/ReadableMap;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    const-string v1, "default"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_1

    :sswitch_1
    const-string v1, "only-if-cached"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    sget-object v0, Lqp/b;->v:Lqp/b;

    :goto_0
    move-object v8, v0

    goto :goto_2

    :sswitch_2
    const-string v1, "reload"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    sget-object v0, Lqp/b;->e:Lqp/b;

    goto :goto_0

    :sswitch_3
    const-string v1, "force-cache"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    :goto_1
    sget-object v0, Lqp/b;->d:Lqp/b;

    goto :goto_0

    :cond_2
    sget-object v0, Lqp/b;->i:Lqp/b;

    goto :goto_0

    :cond_3
    sget-object v0, Lqp/b;->d:Lqp/b;

    goto :goto_0

    :goto_2
    const-string v0, "uri"

    invoke-interface {p1, v0}, Lcom/facebook/react/bridge/ReadableMap;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lmods/rn/HakeRNHooks;->processImageUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v0, 0x2c

    const-string v10, "getContext(...)"

    if-eqz p2, :cond_7

    const-string p2, "width"

    invoke-interface {p1, p2}, Lcom/facebook/react/bridge/ReadableMap;->hasKey(Ljava/lang/String;)Z

    move-result v1

    const-wide/16 v4, 0x0

    if-eqz v1, :cond_4

    invoke-interface {p1, p2}, Lcom/facebook/react/bridge/ReadableMap;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    goto :goto_3

    :cond_4
    move-wide v1, v4

    :goto_3
    const-string p2, "height"

    invoke-interface {p1, p2}, Lcom/facebook/react/bridge/ReadableMap;->hasKey(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {p1, p2}, Lcom/facebook/react/bridge/ReadableMap;->getDouble(Ljava/lang/String;)D

    move-result-wide v4

    :cond_5
    move-wide v6, v4

    const-string p2, "isForceCached"

    invoke-interface {p1, p2}, Lcom/facebook/react/bridge/ReadableMap;->hasKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {p1, p2}, Lcom/facebook/react/bridge/ReadableMap;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    :goto_4
    move v9, p1

    move-wide v4, v1

    goto :goto_5

    :cond_6
    const/4 p1, 0x0

    goto :goto_4

    :goto_5
    new-instance v1, Luq/a;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v10}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {v1 .. v9}, Luq/a;-><init>(Landroid/content/Context;Ljava/lang/String;DDLqp/b;Z)V

    goto :goto_6

    :cond_7
    new-instance v1, Luq/a;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v10}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, p1, v3, v8, v0}, Luq/a;-><init>(Landroid/content/Context;Ljava/lang/String;Lqp/b;I)V

    :goto_6
    sget-object p1, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    iget-object p2, v1, Luq/a;->d:Landroid/net/Uri;

    invoke-static {p1, p2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v10}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p2, Luq/a;

    const-string v1, "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNkYAAAAAYAAjCB0C8AAAAASUVORK5CYII="

    sget-object v2, Lqp/b;->d:Lqp/b;

    invoke-direct {p2, p1, v1, v2, v0}, Luq/a;-><init>(Landroid/content/Context;Ljava/lang/String;Lqp/b;I)V

    return-object p2

    :cond_8
    return-object v1

    :sswitch_data_0
    .sparse-switch
        -0x5d3acde0 -> :sswitch_3
        -0x37b57e67 -> :sswitch_2
        0x2a216ef1 -> :sswitch_1
        0x5c13d641 -> :sswitch_0
    .end sparse-switch
.end method

.method public final getImageSource$ReactAndroid_release()Luq/a;
    .locals 1

    iget-object v0, p0, Ltq/j;->L:Luq/a;

    return-object v0
.end method

.method public final hasOverlappingRendering()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lmc/h1;

    const/16 v1, 0x1b

    invoke-direct {v0, p0, v1, p1}, Lmc/h1;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {p0, p1, v0}, Lcom/facebook/imagepipeline/nativecode/c;->i(Landroid/view/View;Landroid/graphics/Canvas;Lmc/h1;)V

    return-void
.end method

.method public final onSizeChanged(IIII)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    if-lez p1, :cond_3

    if-lez p2, :cond_3

    iget-boolean p1, p0, Ltq/j;->S:Z

    const/4 p2, 0x1

    if-nez p1, :cond_2

    iget-object p1, p0, Ltq/j;->K:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-le p1, p2, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Ltq/j;->R:Landroid/graphics/Shader$TileMode;

    sget-object p3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    if-eq p1, p3, :cond_1

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    :cond_2
    :goto_0
    iput-boolean p2, p0, Ltq/j;->S:Z

    invoke-virtual {p0}, Ltq/j;->e()V

    :cond_3
    return-void
.end method

.method public setBackgroundColor(I)V
    .locals 0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/facebook/imagepipeline/nativecode/c;->e0(Landroid/view/View;Ljava/lang/Integer;)V

    return-void
.end method

.method public final setBlurRadius(F)V
    .locals 1

    invoke-static {p1}, Lho/a;->K(F)F

    move-result p1

    float-to-int p1, p1

    div-int/lit8 p1, p1, 0x2

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    new-instance v0, Lfo/a;

    invoke-direct {v0, p1}, Lfo/a;-><init>(I)V

    move-object p1, v0

    :goto_0
    iput-object p1, p0, Ltq/j;->V:Lfo/a;

    const/4 p1, 0x1

    iput-boolean p1, p0, Ltq/j;->S:Z

    return-void
.end method

.method public final setBorderColor(I)V
    .locals 1

    sget-object v0, Llq/h0;->e:Llq/v;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/facebook/imagepipeline/nativecode/c;->f0(Landroid/view/View;Llq/h0;Ljava/lang/Integer;)V

    return-void
.end method

.method public final setBorderRadius(F)V
    .locals 2

    invoke-static {p1}, Lmods/rn/HakeRNHooks;->fixImageRadius(F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/facebook/react/uimanager/l;

    invoke-static {p1}, Lho/a;->J(F)F

    move-result p1

    sget-object v1, Lcom/facebook/react/uimanager/m;->d:Lcom/facebook/react/uimanager/m;

    invoke-direct {v0, p1, v1}, Lcom/facebook/react/uimanager/l;-><init>(FLcom/facebook/react/uimanager/m;)V

    move-object p1, v0

    :goto_0
    sget-object v0, Llq/i;->d:Llq/i;

    invoke-static {p0, v0, p1}, Lcom/facebook/imagepipeline/nativecode/c;->g0(Landroid/view/View;Llq/i;Lcom/facebook/react/uimanager/l;)V

    return-void
.end method

.method public final setBorderWidth(F)V
    .locals 1

    sget-object v0, Llq/h0;->e:Llq/v;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/facebook/imagepipeline/nativecode/c;->i0(Landroid/view/View;Llq/h0;Ljava/lang/Float;)V

    return-void
.end method

.method public final setControllerListener(Lrm/h;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lrm/h;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Ltq/j;->a0:Lrm/h;

    const/4 p1, 0x1

    iput-boolean p1, p0, Ltq/j;->S:Z

    invoke-virtual {p0}, Ltq/j;->e()V

    return-void
.end method

.method public final setDefaultSource(Lcom/facebook/react/bridge/ReadableMap;)V
    .locals 5

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1}, Ltq/j;->f(Lcom/facebook/react/bridge/ReadableMap;Z)Luq/a;

    move-result-object p1

    iget-boolean v1, p1, Luq/a;->f:Z

    xor-int/2addr v1, v0

    iget-object v2, p1, Luq/a;->d:Landroid/net/Uri;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "ReactImageView: Only local resources can be used as default image. Uri: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/facebook/react/bridge/SoftAssertions;->assertCondition(ZLjava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Luq/a;->a:Ljava/lang/String;

    invoke-static {v1, p1}, Luq/b;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iget-object v1, p0, Ltq/j;->N:Landroid/graphics/drawable/Drawable;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    iput-object p1, p0, Ltq/j;->N:Landroid/graphics/drawable/Drawable;

    iput-boolean v0, p0, Ltq/j;->S:Z

    :cond_1
    return-void
.end method

.method public final setFadeDuration(I)V
    .locals 0

    iput p1, p0, Ltq/j;->b0:I

    return-void
.end method

.method public final setHeaders(Lcom/facebook/react/bridge/ReadableMap;)V
    .locals 0

    iput-object p1, p0, Ltq/j;->d0:Lcom/facebook/react/bridge/ReadableMap;

    return-void
.end method

.method public final setImageSource$ReactAndroid_release(Luq/a;)V
    .locals 0

    iput-object p1, p0, Ltq/j;->L:Luq/a;

    return-void
.end method

.method public final setLoadingIndicatorSource(Lcom/facebook/react/bridge/ReadableMap;)V
    .locals 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2}, Ltq/j;->f(Lcom/facebook/react/bridge/ReadableMap;Z)Luq/a;

    move-result-object p1

    iget-boolean v2, p1, Luq/a;->f:Z

    xor-int/2addr v2, v0

    iget-object v3, p1, Luq/a;->d:Landroid/net/Uri;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "ReactImageView: Only local resources can be used as default image. Uri: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/facebook/react/bridge/SoftAssertions;->assertCondition(ZLjava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Luq/a;->a:Ljava/lang/String;

    invoke-static {v2, p1}, Luq/b;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v1

    :goto_0
    if-eqz p1, :cond_1

    new-instance v1, Lum/b;

    const/16 v2, 0x3e8

    invoke-direct {v1, v2, p1}, Lum/b;-><init>(ILandroid/graphics/drawable/Drawable;)V

    :cond_1
    iget-object p1, p0, Ltq/j;->O:Lum/b;

    invoke-static {p1, v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    iput-object v1, p0, Ltq/j;->O:Lum/b;

    iput-boolean v0, p0, Ltq/j;->S:Z

    :cond_2
    return-void
.end method

.method public final setOverlayColor(I)V
    .locals 1

    iget v0, p0, Ltq/j;->P:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Ltq/j;->P:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Ltq/j;->S:Z

    :cond_0
    return-void
.end method

.method public final setProgressiveRenderingEnabled(Z)V
    .locals 0

    iput-boolean p1, p0, Ltq/j;->c0:Z

    return-void
.end method

.method public final setResizeMethod(Ltq/c;)V
    .locals 1

    const-string v0, "resizeMethod"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Ltq/j;->f0:Ltq/c;

    if-eq v0, p1, :cond_0

    iput-object p1, p0, Ltq/j;->f0:Ltq/c;

    const/4 p1, 0x1

    iput-boolean p1, p0, Ltq/j;->S:Z

    :cond_0
    return-void
.end method

.method public final setResizeMultiplier(F)V
    .locals 4

    iget v0, p0, Ltq/j;->e0:F

    sub-float/2addr v0, p1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x3f1a36e2e0000000L    # 9.999999747378752E-5

    cmpl-double v0, v0, v2

    if-lez v0, :cond_0

    iput p1, p0, Ltq/j;->e0:F

    const/4 p1, 0x1

    iput-boolean p1, p0, Ltq/j;->S:Z

    :cond_0
    return-void
.end method

.method public final setScaleType(Lum/o;)V
    .locals 1

    const-string v0, "scaleType"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Ltq/j;->Q:Lum/o;

    if-eq v0, p1, :cond_0

    iput-object p1, p0, Ltq/j;->Q:Lum/o;

    const/4 p1, 0x1

    iput-boolean p1, p0, Ltq/j;->S:Z

    :cond_0
    return-void
.end method

.method public final setShouldNotifyLoadEvents(Z)V
    .locals 2

    iget-object v0, p0, Ltq/j;->W:Ltq/i;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-ne p1, v0, :cond_1

    return-void

    :cond_1
    if-nez p1, :cond_2

    const/4 p1, 0x0

    iput-object p1, p0, Ltq/j;->W:Ltq/i;

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type com.facebook.react.bridge.ReactContext"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/facebook/react/bridge/ReactContext;

    invoke-static {p1}, Lcom/facebook/react/uimanager/s0;->f(Lcom/facebook/react/bridge/ReactContext;)Lcom/facebook/react/uimanager/events/EventDispatcher;

    move-result-object p1

    new-instance v0, Ltq/i;

    invoke-direct {v0, p1, p0}, Ltq/i;-><init>(Lcom/facebook/react/uimanager/events/EventDispatcher;Ltq/j;)V

    iput-object v0, p0, Ltq/j;->W:Ltq/i;

    :goto_1
    iput-boolean v1, p0, Ltq/j;->S:Z

    return-void
.end method

.method public final setSource(Lcom/facebook/react/bridge/ReadableArray;)V
    .locals 6

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x1

    if-eqz p1, :cond_4

    invoke-interface {p1}, Lcom/facebook/react/bridge/ReadableArray;->size()I

    move-result v2

    if-nez v2, :cond_0

    goto :goto_2

    :cond_0
    invoke-interface {p1}, Lcom/facebook/react/bridge/ReadableArray;->size()I

    move-result v2

    const/4 v3, 0x0

    if-ne v2, v1, :cond_2

    invoke-interface {p1, v3}, Lcom/facebook/react/bridge/ReadableArray;->getMap(I)Lcom/facebook/react/bridge/ReadableMap;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p0, p1, v3}, Ltq/j;->f(Lcom/facebook/react/bridge/ReadableMap;Z)Luq/a;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Required value was null."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-interface {p1}, Lcom/facebook/react/bridge/ReadableArray;->size()I

    move-result v2

    :goto_0
    if-ge v3, v2, :cond_5

    invoke-interface {p1, v3}, Lcom/facebook/react/bridge/ReadableArray;->getMap(I)Lcom/facebook/react/bridge/ReadableMap;

    move-result-object v4

    if-nez v4, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {p0, v4, v1}, Ltq/j;->f(Lcom/facebook/react/bridge/ReadableMap;Z)Luq/a;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    :goto_2
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v2, "getContext(...)"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Luq/a;

    sget-object v3, Lqp/b;->d:Lqp/b;

    const/16 v4, 0x2c

    const-string v5, "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNkYAAAAAYAAjCB0C8AAAAASUVORK5CYII="

    invoke-direct {v2, p1, v5, v3, v4}, Luq/a;-><init>(Landroid/content/Context;Ljava/lang/String;Lqp/b;I)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    :goto_3
    iget-object p1, p0, Ltq/j;->K:Ljava/util/ArrayList;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    return-void

    :cond_6
    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iput-boolean v1, p0, Ltq/j;->S:Z

    return-void
.end method

.method public final setTileMode(Landroid/graphics/Shader$TileMode;)V
    .locals 1

    const-string v0, "tileMode"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Ltq/j;->R:Landroid/graphics/Shader$TileMode;

    if-eq v0, p1, :cond_1

    iput-object p1, p0, Ltq/j;->R:Landroid/graphics/Shader$TileMode;

    sget-object v0, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    if-eq p1, v0, :cond_0

    new-instance p1, Lmf/a;

    const/4 v0, 0x3

    invoke-direct {p1, v0, p0}, Lmf/a;-><init>(ILjava/lang/Object;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Ltq/j;->U:Lmf/a;

    const/4 p1, 0x1

    iput-boolean p1, p0, Ltq/j;->S:Z

    :cond_1
    return-void
.end method

.method public final setUseSmallCache(Z)V
    .locals 1

    iget-boolean v0, p0, Ltq/j;->T:Z

    if-eq v0, p1, :cond_0

    iput-boolean p1, p0, Ltq/j;->T:Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Ltq/j;->S:Z

    :cond_0
    return-void
.end method
