.class public abstract Lbr/r;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lav/h0;

.field public static final b:Ljava/util/concurrent/ConcurrentHashMap;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lav/h0;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lav/h0;-><init>(I)V

    sput-object v0, Lbr/r;->a:Lav/h0;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lbr/r;->b:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v0, Lba/c5;

    const/16 v1, 0xb

    invoke-direct {v0, v1}, Lba/c5;-><init>(I)V

    invoke-static {v0}, Lv90/d;->D(Lkotlin/jvm/functions/Function0;)Lw40/p;

    return-void
.end method

.method public static a(Landroid/text/Spannable;)V
    .locals 6

    sget v0, Lcr/t;->i:I

    invoke-static {p0}, Lay/p;->j0(Landroid/text/Spanned;)Lcr/t;

    move-result-object v0

    sget v1, Lcr/s;->w:I

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const-class v2, Lcr/s;

    const/4 v3, 0x0

    invoke-interface {p0, v3, v1, v2}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcr/s;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;)V

    invoke-static {v1}, Lx40/k;->r0([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcr/s;

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget v4, v0, Lcr/t;->d:F

    cmpl-float v5, v4, v2

    if-lez v5, :cond_0

    iget v0, v0, Lcr/t;->e:I

    if-eqz v0, :cond_0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v4, v0

    goto :goto_0

    :cond_0
    move v4, v2

    :goto_0
    if-eqz v1, :cond_1

    iget v0, v1, Lcr/s;->i:F

    iget v1, v1, Lcr/s;->d:F

    sub-float/2addr v0, v1

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v2

    :cond_1
    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    float-to-int v0, v0

    if-lez v0, :cond_2

    new-instance v1, Landroid/text/style/LeadingMarginSpan$Standard;

    invoke-direct {v1, v0}, Landroid/text/style/LeadingMarginSpan$Standard;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/16 v2, 0x12

    invoke-interface {p0, v1, v3, v0, v2}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    :cond_2
    return-void
.end method

.method public static final b(Landroid/text/Spannable;FFLmr/a;FIZIILandroid/text/Layout$Alignment;ILandroid/text/TextPaint;)V
    .locals 18

    move-object/from16 v0, p0

    move/from16 v12, p5

    move-object/from16 v11, p11

    const-string v1, "alignment"

    move-object/from16 v7, p9

    invoke-static {v7, v1}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "paint"

    invoke-static {v11, v1}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v11}, Lbr/r;->l(Landroid/text/Spannable;Landroid/text/TextPaint;)Landroid/text/BoringLayout$Metrics;

    move-result-object v1

    invoke-static/range {p4 .. p4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    int-to-float v2, v2

    invoke-static {v2}, Lho/a;->K(F)F

    move-result v2

    goto :goto_0

    :cond_0
    move/from16 v2, p4

    :goto_0
    float-to-int v13, v2

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    const/4 v14, 0x0

    const-class v15, Lcr/f;

    invoke-interface {v0, v14, v2, v15}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcr/f;

    invoke-static {v2}, Lkotlin/jvm/internal/k;->n([Ljava/lang/Object;)Landroidx/core/view/m1;

    move-result-object v2

    move v3, v13

    :goto_1
    invoke-virtual {v2}, Landroidx/core/view/m1;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v2}, Landroidx/core/view/m1;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcr/f;

    invoke-virtual {v4}, Landroid/text/style/AbsoluteSizeSpan;->getSize()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    goto :goto_1

    :cond_1
    move v2, v3

    move v4, v13

    :goto_2
    add-int v5, v4, v3

    const/4 v6, 0x1

    add-int/2addr v5, v6

    div-int/lit8 v5, v5, 0x2

    int-to-float v8, v5

    int-to-float v2, v2

    div-float/2addr v8, v2

    invoke-virtual {v11}, Landroid/graphics/Paint;->getTextSize()F

    move-result v2

    mul-float/2addr v2, v8

    float-to-int v2, v2

    invoke-static {v2, v13}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v11, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    invoke-interface {v0, v14, v2, v15}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcr/f;

    invoke-static {v2}, Lkotlin/jvm/internal/k;->n([Ljava/lang/Object;)Landroidx/core/view/m1;

    move-result-object v2

    :goto_3
    invoke-virtual {v2}, Landroidx/core/view/m1;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-virtual {v2}, Landroidx/core/view/m1;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcr/f;

    new-instance v10, Lcr/f;

    invoke-virtual {v9}, Landroid/text/style/AbsoluteSizeSpan;->getSize()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v8

    float-to-int v6, v6

    invoke-static {v6, v13}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-direct {v10, v6}, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V

    invoke-interface {v0, v9}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v6

    invoke-interface {v0, v9}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v14

    move-object/from16 v16, v1

    invoke-interface {v0, v9}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result v1

    invoke-interface {v0, v10, v6, v14, v1}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    invoke-interface {v0, v9}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    move-object/from16 v1, v16

    const/4 v6, 0x1

    const/4 v14, 0x0

    goto :goto_3

    :cond_2
    move-object/from16 v16, v1

    if-eqz v16, :cond_3

    invoke-static {v0, v11}, Lbr/r;->l(Landroid/text/Spannable;Landroid/text/TextPaint;)Landroid/text/BoringLayout$Metrics;

    move-result-object v1

    goto :goto_4

    :cond_3
    move-object/from16 v1, v16

    :goto_4
    const/4 v9, 0x0

    const/4 v10, -0x1

    move v2, v3

    sget-object v3, Lmr/a;->e:Lmr/a;

    move/from16 v6, p8

    move/from16 v8, p10

    move v14, v4

    move/from16 v17, v5

    move-object/from16 p4, v15

    move/from16 v4, p6

    move/from16 v5, p7

    move v15, v2

    move/from16 v2, p1

    invoke-static/range {v0 .. v11}, Lbr/r;->e(Landroid/text/Spannable;Landroid/text/BoringLayout$Metrics;FLmr/a;ZIILandroid/text/Layout$Alignment;ILandroid/text/TextUtils$TruncateAt;ILandroid/text/TextPaint;)Landroid/text/Layout;

    move-result-object v3

    if-ne v14, v15, :cond_4

    return-void

    :cond_4
    invoke-interface/range {p0 .. p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_5

    const/4 v0, 0x0

    invoke-virtual {v3, v0}, Landroid/text/Layout;->getLineWidth(I)F

    move-result v2

    cmpl-float v2, v2, p1

    if-lez v2, :cond_6

    const/4 v6, 0x1

    goto :goto_5

    :cond_5
    const/4 v0, 0x0

    :cond_6
    move v6, v0

    :goto_5
    sget-object v2, Lmr/a;->d:Lmr/a;

    move-object/from16 v4, p3

    if-eq v4, v2, :cond_7

    invoke-virtual {v3}, Landroid/text/Layout;->getHeight()I

    move-result v2

    int-to-float v2, v2

    cmpl-float v2, v2, p2

    if-lez v2, :cond_7

    const/4 v2, 0x1

    goto :goto_6

    :cond_7
    move v2, v0

    :goto_6
    const/4 v5, -0x1

    if-eq v12, v5, :cond_8

    if-eqz v12, :cond_8

    invoke-virtual {v3}, Landroid/text/Layout;->getLineCount()I

    move-result v3

    if-le v3, v12, :cond_8

    const/4 v3, 0x1

    :goto_7
    move/from16 v5, v17

    goto :goto_8

    :cond_8
    move v3, v0

    goto :goto_7

    :goto_8
    if-le v5, v13, :cond_b

    if-nez v3, :cond_9

    if-nez v2, :cond_9

    if-eqz v6, :cond_b

    :cond_9
    sub-int v3, v15, v14

    const/4 v2, 0x1

    if-ne v3, v2, :cond_a

    move v2, v14

    goto :goto_9

    :cond_a
    move v2, v5

    :goto_9
    move v3, v2

    goto :goto_a

    :cond_b
    move v14, v5

    move v3, v15

    :goto_a
    move-object/from16 v15, p4

    move-object/from16 v7, p9

    move-object/from16 v11, p11

    move v2, v5

    move v4, v14

    move v14, v0

    move-object/from16 v0, p0

    goto/16 :goto_2
.end method

.method public static c(Landroid/text/Layout;FLmr/a;I)F
    .locals 1

    sget-object v0, Lmr/a;->e:Lmr/a;

    if-eq p2, v0, :cond_1

    add-int/lit8 p3, p3, -0x1

    invoke-virtual {p0, p3}, Landroid/text/Layout;->getLineBottom(I)I

    move-result p0

    int-to-float p0, p0

    sget-object p3, Lmr/a;->i:Lmr/a;

    if-ne p2, p3, :cond_0

    cmpl-float p2, p0, p1

    if-lez p2, :cond_0

    goto :goto_0

    :cond_0
    return p0

    :cond_1
    :goto_0
    return p1
.end method

.method public static d(Landroid/text/Layout;I)I
    .locals 1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroid/text/Layout;->getLineCount()I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p0}, Landroid/text/Layout;->getLineCount()I

    move-result p0

    return p0
.end method

.method public static e(Landroid/text/Spannable;Landroid/text/BoringLayout$Metrics;FLmr/a;ZIILandroid/text/Layout$Alignment;ILandroid/text/TextUtils$TruncateAt;ILandroid/text/TextPaint;)Landroid/text/Layout;
    .locals 3

    if-eqz p1, :cond_0

    sget-object v0, Lmr/a;->d:Lmr/a;

    if-eq p3, v0, :cond_1

    iget v0, p1, Landroid/text/BoringLayout$Metrics;->width:I

    int-to-float v0, v0

    float-to-double v1, p2

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    move p1, p4

    move-object p4, p7

    move-object p7, p11

    goto :goto_3

    :cond_1
    :goto_0
    sget-object p5, Lmr/a;->e:Lmr/a;

    if-ne p3, p5, :cond_2

    float-to-double p2, p2

    invoke-static {p2, p3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p2

    double-to-float p2, p2

    float-to-int p2, p2

    :goto_1
    move p5, p2

    move-object p6, p7

    goto :goto_2

    :cond_2
    iget p2, p1, Landroid/text/BoringLayout$Metrics;->width:I

    goto :goto_1

    :goto_2
    const/high16 p7, 0x3f800000    # 1.0f

    const/4 p8, 0x0

    move-object p3, p0

    move-object p9, p1

    move p10, p4

    move-object p4, p11

    invoke-static/range {p3 .. p10}, Landroid/text/BoringLayout;->make(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFLandroid/text/BoringLayout$Metrics;Z)Landroid/text/BoringLayout;

    move-result-object p0

    const-string p1, "make(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    :goto_3
    invoke-static {p0, p7}, Landroid/text/Layout;->getDesiredWidth(Ljava/lang/CharSequence;Landroid/text/TextPaint;)F

    move-result p11

    float-to-double v0, p11

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-float p11, v0

    float-to-int p11, p11

    invoke-virtual {p3}, Ljava/lang/Enum;->ordinal()I

    move-result p3

    const/4 v0, 0x1

    if-eq p3, v0, :cond_4

    const/4 v1, 0x2

    if-eq p3, v1, :cond_3

    goto :goto_4

    :cond_3
    float-to-double p2, p2

    invoke-static {p2, p3}, Ljava/lang/Math;->floor(D)D

    move-result-wide p2

    double-to-float p2, p2

    float-to-int p2, p2

    invoke-static {p11, p2}, Ljava/lang/Math;->min(II)I

    move-result p11

    goto :goto_4

    :cond_4
    float-to-double p2, p2

    invoke-static {p2, p3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p2

    double-to-float p2, p2

    float-to-int p11, p2

    :goto_4
    const/4 p2, 0x0

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result p3

    invoke-static {p0, p2, p3, p7, p11}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    invoke-virtual {p0, p4}, Landroid/text/StaticLayout$Builder;->setAlignment(Landroid/text/Layout$Alignment;)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    const/4 p2, 0x0

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-virtual {p0, p2, p3}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    invoke-virtual {p0, p5}, Landroid/text/StaticLayout$Builder;->setBreakStrategy(I)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    invoke-virtual {p0, p6}, Landroid/text/StaticLayout$Builder;->setHyphenationFrequency(I)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    const-string p1, "setHyphenationFrequency(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, -0x1

    if-eq p10, p1, :cond_5

    if-eqz p10, :cond_5

    invoke-virtual {p0, p9}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    move-result-object p1

    invoke-virtual {p1, p10}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    :cond_5
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1a

    if-lt p1, p2, :cond_6

    invoke-virtual {p0, p8}, Landroid/text/StaticLayout$Builder;->setJustificationMode(I)Landroid/text/StaticLayout$Builder;

    :cond_6
    const/16 p2, 0x1c

    if-lt p1, p2, :cond_7

    invoke-virtual {p0, v0}, Landroid/text/StaticLayout$Builder;->setUseLineSpacingFromFallbacks(Z)Landroid/text/StaticLayout$Builder;

    :cond_7
    invoke-virtual {p0}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object p0

    const-string p1, "build(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public static f(Landroid/text/Spannable;Landroid/text/TextPaint;Lto/d;Lto/d;FLmr/a;FLmr/a;)Lbr/a;
    .locals 19

    move-object/from16 v0, p3

    invoke-static/range {p0 .. p1}, Lbr/r;->l(Landroid/text/Spannable;Landroid/text/TextPaint;)Landroid/text/BoringLayout$Metrics;

    move-result-object v1

    const/4 v2, 0x2

    invoke-interface {v0, v2}, Lto/d;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "simple"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_0

    move v14, v5

    goto :goto_0

    :cond_0
    const-string v4, "balanced"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    move v14, v2

    goto :goto_0

    :cond_1
    move v14, v6

    :goto_0
    const/4 v3, 0x4

    invoke-interface {v0, v3}, Lto/d;->l(I)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v0, v3}, Lto/d;->getBoolean(I)Z

    move-result v3

    move v13, v3

    goto :goto_1

    :cond_2
    move v13, v6

    :goto_1
    const/4 v3, 0x5

    invoke-interface {v0, v3}, Lto/d;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "none"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    move v15, v5

    goto :goto_2

    :cond_3
    const-string v4, "normal"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    move v15, v6

    goto :goto_2

    :cond_4
    move v15, v2

    :goto_2
    const/4 v2, 0x3

    invoke-interface {v0, v2}, Lto/d;->l(I)Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v0, v2}, Lto/d;->getBoolean(I)Z

    move-result v2

    goto :goto_3

    :cond_5
    move v2, v5

    :goto_3
    invoke-interface {v0, v5}, Lto/d;->l(I)Z

    move-result v3

    const/4 v4, -0x1

    if-eqz v3, :cond_6

    invoke-interface {v0, v5}, Lto/d;->getInt(I)I

    move-result v3

    move v10, v3

    goto :goto_4

    :cond_6
    move v10, v4

    :goto_4
    invoke-interface {v0, v6}, Lto/d;->l(I)Z

    move-result v3

    const/4 v7, 0x0

    if-eqz v3, :cond_a

    invoke-interface {v0, v6}, Lto/d;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v8

    sparse-switch v8, :sswitch_data_0

    goto :goto_5

    :sswitch_0
    const-string v8, "tail"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    goto :goto_5

    :cond_7
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    goto :goto_5

    :sswitch_1
    const-string v8, "head"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    goto :goto_5

    :cond_8
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->START:Landroid/text/TextUtils$TruncateAt;

    goto :goto_5

    :sswitch_2
    const-string v8, "clip"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    goto :goto_5

    :sswitch_3
    const-string v8, "middle"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    goto :goto_5

    :cond_9
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    :cond_a
    :goto_5
    move-object v3, v7

    invoke-static/range {p2 .. p2}, Lbr/r;->k(Lto/d;)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v8, p0

    move-object/from16 v9, p2

    invoke-static {v9, v8, v7}, Lbr/r;->j(Lto/d;Landroid/text/Spannable;Ljava/lang/String;)Landroid/text/Layout$Alignment;

    move-result-object v16

    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v11, 0x1a

    if-ge v9, v11, :cond_b

    move/from16 v17, v4

    goto :goto_6

    :cond_b
    if-eqz v7, :cond_c

    const-string v4, "justified"

    invoke-virtual {v7, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    move/from16 v17, v6

    goto :goto_6

    :cond_c
    move/from16 v17, v5

    :goto_6
    if-eqz v2, :cond_e

    const/4 v2, 0x6

    invoke-interface {v0, v2}, Lto/d;->l(I)Z

    move-result v4

    if-eqz v4, :cond_d

    invoke-interface {v0, v2}, Lto/d;->getDouble(I)D

    move-result-wide v4

    double-to-float v0, v4

    :goto_7
    move-object/from16 v18, p1

    move/from16 v9, p6

    move v11, v0

    move-object v7, v8

    move v12, v10

    move/from16 v8, p4

    move-object/from16 v10, p7

    goto :goto_8

    :cond_d
    const/high16 v0, 0x7fc00000    # Float.NaN

    goto :goto_7

    :goto_8
    invoke-static/range {v7 .. v18}, Lbr/r;->b(Landroid/text/Spannable;FFLmr/a;FIZIILandroid/text/Layout$Alignment;ILandroid/text/TextPaint;)V

    move v10, v12

    :cond_e
    move/from16 v8, v17

    new-instance v12, Lbr/a;

    move-object/from16 v0, p0

    move-object/from16 v11, p1

    move/from16 v2, p4

    move-object v9, v3

    move v4, v13

    move v5, v14

    move v6, v15

    move-object/from16 v7, v16

    move-object/from16 v3, p5

    invoke-static/range {v0 .. v11}, Lbr/r;->e(Landroid/text/Spannable;Landroid/text/BoringLayout$Metrics;FLmr/a;ZIILandroid/text/Layout$Alignment;ILandroid/text/TextUtils$TruncateAt;ILandroid/text/TextPaint;)Landroid/text/Layout;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {v12, v0, v14, v8, v1}, Lbr/a;-><init>(Ljava/lang/Object;III)V

    return-object v12

    :sswitch_data_0
    .sparse-switch
        -0x4009266b -> :sswitch_3
        0x2ea350 -> :sswitch_2
        0x30cde0 -> :sswitch_1
        0x363450 -> :sswitch_0
    .end sparse-switch
.end method

.method public static g(Landroid/content/res/AssetManager;Lcom/facebook/react/common/mapbuffer/ReadableMapBuffer;Lcom/facebook/react/common/mapbuffer/ReadableMapBuffer;FLmr/a;FLmr/a;Lbr/k;)Landroid/text/Layout;
    .locals 5

    invoke-static {p0, p1, p7}, Lbr/r;->i(Landroid/content/res/AssetManager;Lto/d;Lbr/k;)Landroid/text/Spannable;

    move-result-object p7

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Lcom/facebook/react/common/mapbuffer/ReadableMapBuffer;->l(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-class p0, Lcr/p;

    invoke-interface {p7, v1, v1, p0}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcr/p;

    aget-object p0, p0, v1

    iget-object p0, p0, Lcr/p;->d:Landroid/text/TextPaint;

    move-object v4, p1

    move-object p1, p0

    move-object p0, p7

    move-object p7, p6

    move p6, p5

    move-object p5, p4

    move p4, p3

    move-object p3, p2

    move-object p2, v4

    goto :goto_0

    :cond_0
    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/facebook/react/common/mapbuffer/ReadableMapBuffer;->S(I)Lto/d;

    move-result-object v0

    invoke-static {v0}, Lay/t;->t(Lto/d;)Lbr/m;

    move-result-object v0

    sget-object v2, Lbr/r;->a:Lav/h0;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    check-cast v2, Landroid/text/TextPaint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    const/4 v1, 0x0

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setTextSkewX(F)V

    invoke-static {v2, v0, p0}, Lbr/r;->o(Landroid/text/TextPaint;Lbr/m;Landroid/content/res/AssetManager;)V

    move-object p0, p7

    move-object p7, p6

    move p6, p5

    move-object p5, p4

    move p4, p3

    move-object p3, p2

    move-object p2, p1

    move-object p1, v2

    :goto_0
    invoke-static/range {p0 .. p7}, Lbr/r;->f(Landroid/text/Spannable;Landroid/text/TextPaint;Lto/d;Lto/d;FLmr/a;FLmr/a;)Lbr/a;

    move-result-object p0

    iget-object p0, p0, Lbr/a;->v:Ljava/lang/Object;

    check-cast p0, Landroid/text/Layout;

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Required value was null."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static h(Landroid/content/res/AssetManager;Lto/d;Lbr/k;[I)Landroid/text/Spannable;
    .locals 35

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    sget-object v2, Lzo/a;->a:Lzo/b;

    check-cast v2, Lzo/c;

    invoke-virtual {v2}, Lzo/c;->enableAndroidTextMeasurementOptimizations()Z

    move-result v2

    const/4 v5, 0x5

    const/4 v7, -0x1

    const/4 v8, 0x2

    const/4 v9, 0x3

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-eqz v2, :cond_1e

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v13, Ljava/util/ArrayList;

    invoke-interface {v0}, Lto/d;->getCount()I

    move-result v14

    invoke-direct {v13, v14}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Lto/d;->getCount()I

    move-result v14

    move v15, v11

    :goto_0
    if-ge v15, v14, :cond_4

    invoke-interface {v0, v15}, Lto/d;->S(I)Lto/d;

    move-result-object v3

    invoke-interface {v3, v5}, Lto/d;->S(I)Lto/d;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Lay/t;->t(Lto/d;)Lbr/m;

    move-result-object v4

    sget-object v16, Lbr/s;->d:Lio/sentry/hints/j;

    const/16 v26, 0x0

    invoke-interface {v3, v11}, Lto/d;->getString(I)Ljava/lang/String;

    move-result-object v6

    iget-object v11, v4, Lbr/m;->k:Lbr/s;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v6, v11}, Lio/sentry/hints/j;->j(Ljava/lang/String;Lbr/s;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v17, Lbr/p;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v19

    invoke-interface {v3, v12}, Lto/d;->l(I)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v3, v12}, Lto/d;->getInt(I)I

    move-result v6

    move/from16 v20, v6

    goto :goto_1

    :cond_0
    move/from16 v20, v7

    :goto_1
    invoke-interface {v3, v8}, Lto/d;->l(I)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v3, v8}, Lto/d;->getBoolean(I)Z

    move-result v6

    if-eqz v6, :cond_1

    move/from16 v21, v12

    goto :goto_2

    :cond_1
    const/16 v21, 0x0

    :goto_2
    invoke-interface {v3, v9}, Lto/d;->l(I)Z

    move-result v6

    const-wide/high16 v22, 0x7ff8000000000000L    # Double.NaN

    if-eqz v6, :cond_2

    invoke-interface {v3, v9}, Lto/d;->getDouble(I)D

    move-result-wide v24

    goto :goto_3

    :cond_2
    move-wide/from16 v24, v22

    :goto_3
    invoke-interface {v3, v10}, Lto/d;->l(I)Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v3, v10}, Lto/d;->getDouble(I)D

    move-result-wide v22

    :cond_3
    move-wide/from16 v33, v24

    move-wide/from16 v24, v22

    move-wide/from16 v22, v33

    move-object/from16 v18, v4

    invoke-direct/range {v17 .. v25}, Lbr/p;-><init>(Lbr/m;IIZDD)V

    move-object/from16 v3, v17

    invoke-virtual {v13, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v15, v15, 0x1

    const/4 v11, 0x0

    goto :goto_0

    :cond_4
    const/16 v26, 0x0

    new-instance v0, Landroid/text/SpannableString;

    invoke-direct {v0, v2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    invoke-virtual {v13}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v11, 0x0

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1c

    add-int/lit8 v4, v11, 0x1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lbr/p;

    iget v6, v5, Lbr/p;->b:I

    iget v9, v5, Lbr/p;->c:I

    iget-object v10, v5, Lbr/p;->a:Lbr/m;

    add-int/2addr v6, v3

    if-nez v3, :cond_5

    const/16 v12, 0x12

    goto :goto_5

    :cond_5
    const/16 v12, 0x22

    :goto_5
    iget-boolean v13, v5, Lbr/p;->d:Z

    if-eqz v13, :cond_6

    new-instance v9, Lcr/u;

    iget-wide v10, v5, Lbr/p;->e:D

    invoke-static {v10, v11}, Lho/a;->L(D)F

    move-result v10

    float-to-int v10, v10

    iget-wide v13, v5, Lbr/p;->f:D

    invoke-static {v13, v14}, Lho/a;->L(D)F

    move-result v5

    float-to-int v5, v5

    invoke-direct {v9, v10, v5}, Lcr/u;-><init>(II)V

    invoke-virtual {v0, v9, v3, v6, v12}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto/16 :goto_c

    :cond_6
    iget-object v5, v10, Lbr/m;->o:Lcom/facebook/react/uimanager/r;

    if-eqz v5, :cond_7

    sget-object v13, Lcom/facebook/react/uimanager/r;->e:Lcom/facebook/react/uimanager/r;

    if-ne v5, v13, :cond_9

    goto :goto_6

    :cond_7
    iget-object v5, v10, Lbr/m;->n:Lcom/facebook/react/uimanager/q;

    sget-object v13, Lcom/facebook/react/uimanager/q;->v:Lcom/facebook/react/uimanager/q;

    if-ne v5, v13, :cond_9

    :goto_6
    invoke-static {}, Lzo/a;->f()Z

    move-result v5

    if-eqz v5, :cond_8

    new-instance v5, Lcr/k;

    invoke-direct {v5, v11}, Lcr/k;-><init>(I)V

    invoke-virtual {v0, v5, v3, v6, v12}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_7

    :cond_8
    new-instance v5, Lcr/h;

    invoke-direct {v5, v9}, Lcr/h;-><init>(I)V

    invoke-virtual {v0, v5, v3, v6, v12}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_9
    :goto_7
    iget-boolean v5, v10, Lbr/m;->b:Z

    if-eqz v5, :cond_b

    iget-object v5, v10, Lbr/m;->t:Ljava/lang/Integer;

    if-eqz v5, :cond_a

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    new-instance v14, Lcr/i;

    invoke-direct {v14, v5}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    goto :goto_8

    :cond_a
    const/4 v14, 0x0

    :goto_8
    invoke-virtual {v0, v14, v3, v6, v12}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_b
    iget-object v5, v10, Lbr/m;->v:[I

    if-eqz v5, :cond_d

    array-length v14, v5

    if-lt v14, v8, :cond_d

    iget v14, v10, Lbr/m;->g:I

    iget v15, v10, Lbr/m;->w:F

    invoke-static {v15}, Ljava/lang/Float;->isNaN(F)Z

    move-result v15

    if-eqz v15, :cond_c

    move/from16 v19, v26

    goto :goto_9

    :cond_c
    iget v15, v10, Lbr/m;->w:F

    move/from16 v19, v15

    :goto_9
    iget v15, v10, Lbr/m;->x:F

    iget-object v13, v10, Lbr/m;->y:Ljava/lang/String;

    new-instance v16, Lcr/e;

    int-to-float v8, v3

    int-to-float v14, v14

    mul-float v17, v8, v14

    move-object/from16 v18, v5

    move-object/from16 v21, v13

    move/from16 v20, v15

    invoke-direct/range {v16 .. v21}, Lcr/e;-><init>(F[IFFLjava/lang/String;)V

    move-object/from16 v5, v16

    invoke-virtual {v0, v5, v3, v6, v12}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_d
    iget-boolean v5, v10, Lbr/m;->e:Z

    if-eqz v5, :cond_f

    iget-object v5, v10, Lbr/m;->u:Ljava/lang/Integer;

    if-eqz v5, :cond_e

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    new-instance v13, Lcr/g;

    invoke-direct {v13, v5}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    goto :goto_a

    :cond_e
    const/4 v13, 0x0

    :goto_a
    invoke-virtual {v0, v13, v3, v6, v12}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_f
    iget v5, v10, Lbr/m;->f:F

    invoke-static {v5}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-nez v5, :cond_10

    new-instance v5, Lcr/l;

    iget v8, v10, Lbr/m;->f:F

    invoke-direct {v5, v8}, Lcr/l;-><init>(F)V

    invoke-virtual {v0, v5, v3, v6, v12}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_10
    invoke-virtual {v10}, Lbr/m;->a()F

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-nez v5, :cond_11

    new-instance v5, Lcr/a;

    invoke-virtual {v10}, Lbr/m;->a()F

    move-result v8

    invoke-direct {v5, v8}, Lcr/a;-><init>(F)V

    invoke-virtual {v0, v5, v3, v6, v12}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_11
    new-instance v5, Lcr/f;

    iget v8, v10, Lbr/m;->g:I

    invoke-direct {v5, v8}, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V

    invoke-virtual {v0, v5, v3, v6, v12}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    iget v5, v10, Lbr/m;->p:I

    if-ne v5, v7, :cond_12

    iget v5, v10, Lbr/m;->q:I

    if-ne v5, v7, :cond_12

    iget-object v5, v10, Lbr/m;->r:Ljava/lang/String;

    if-eqz v5, :cond_13

    :cond_12
    new-instance v16, Lcr/c;

    iget v5, v10, Lbr/m;->p:I

    iget v8, v10, Lbr/m;->q:I

    iget-object v13, v10, Lbr/m;->s:Ljava/lang/String;

    iget-object v14, v10, Lbr/m;->r:Ljava/lang/String;

    move-object/from16 v21, p0

    move/from16 v17, v5

    move/from16 v18, v8

    move-object/from16 v19, v13

    move-object/from16 v20, v14

    invoke-direct/range {v16 .. v21}, Lcr/c;-><init>(IILjava/lang/String;Ljava/lang/String;Landroid/content/res/AssetManager;)V

    move-object/from16 v5, v16

    invoke-virtual {v0, v5, v3, v6, v12}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_13
    iget-boolean v5, v10, Lbr/m;->l:Z

    if-eqz v5, :cond_14

    new-instance v5, Lcr/q;

    invoke-direct {v5}, Landroid/text/style/UnderlineSpan;-><init>()V

    invoke-virtual {v0, v5, v3, v6, v12}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_14
    iget-boolean v5, v10, Lbr/m;->m:Z

    if-eqz v5, :cond_15

    new-instance v5, Lcr/n;

    invoke-direct {v5}, Landroid/text/style/StrikethroughSpan;-><init>()V

    invoke-virtual {v0, v5, v3, v6, v12}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_15
    iget v5, v10, Lbr/m;->z:F

    cmpg-float v5, v5, v26

    if-nez v5, :cond_16

    iget v5, v10, Lbr/m;->A:F

    cmpg-float v5, v5, v26

    if-nez v5, :cond_16

    iget v5, v10, Lbr/m;->B:F

    cmpg-float v5, v5, v26

    if-nez v5, :cond_16

    goto :goto_b

    :cond_16
    iget v5, v10, Lbr/m;->C:I

    invoke-static {v5}, Landroid/graphics/Color;->alpha(I)I

    move-result v5

    if-eqz v5, :cond_17

    new-instance v5, Lcr/s;

    iget v8, v10, Lbr/m;->z:F

    iget v13, v10, Lbr/m;->A:F

    iget v14, v10, Lbr/m;->B:F

    iget v15, v10, Lbr/m;->C:I

    invoke-direct {v5, v8, v13, v14, v15}, Lcr/s;-><init>(FFFI)V

    invoke-virtual {v0, v5, v3, v6, v12}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_17
    :goto_b
    iget v5, v10, Lbr/m;->D:F

    invoke-static {v5}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-nez v5, :cond_18

    iget v5, v10, Lbr/m;->D:F

    cmpl-float v5, v5, v26

    if-lez v5, :cond_18

    iget-boolean v5, v10, Lbr/m;->E:Z

    if-eqz v5, :cond_18

    new-instance v5, Lcr/t;

    iget v8, v10, Lbr/m;->D:F

    iget v13, v10, Lbr/m;->F:I

    invoke-direct {v5, v8, v13}, Lcr/t;-><init>(FI)V

    invoke-virtual {v0, v5, v3, v6, v12}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_18
    iget v5, v10, Lbr/m;->a:F

    invoke-static {v5}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-nez v5, :cond_19

    new-instance v5, Lcr/b;

    iget v8, v10, Lbr/m;->a:F

    invoke-direct {v5, v8}, Lcr/b;-><init>(F)V

    invoke-virtual {v0, v5, v3, v6, v12}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_19
    invoke-static {}, Lzo/a;->f()Z

    move-result v5

    if-eqz v5, :cond_1a

    new-instance v5, Lcr/j;

    invoke-direct {v5, v11}, Lcr/j;-><init>(I)V

    invoke-virtual {v0, v5, v3, v6, v12}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    if-eqz p3, :cond_1b

    aput v9, p3, v11

    goto :goto_c

    :cond_1a
    new-instance v5, Lcr/o;

    invoke-direct {v5, v9}, Lcr/o;-><init>(I)V

    invoke-virtual {v0, v5, v3, v6, v12}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_1b
    :goto_c
    move v11, v4

    move v3, v6

    const/4 v8, 0x2

    goto/16 :goto_4

    :cond_1c
    invoke-static {v0}, Lbr/r;->a(Landroid/text/Spannable;)V

    if-eqz v1, :cond_1d

    invoke-interface {v1, v0}, Lbr/k;->onPostProcessSpannable(Landroid/text/Spannable;)V

    :cond_1d
    invoke-static {v0}, Lmods/rn/HakeRNHooks;->postProcessSpannable(Landroid/text/Spannable;)V

    return-object v0

    :cond_1e
    const/16 v26, 0x0

    new-instance v2, Landroid/text/SpannableStringBuilder;

    invoke-direct {v2}, Landroid/text/SpannableStringBuilder;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Lto/d;->getCount()I

    move-result v4

    const/4 v6, 0x0

    :goto_d
    if-ge v6, v4, :cond_35

    invoke-interface {v0, v6}, Lto/d;->S(I)Lto/d;

    move-result-object v8

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v11

    invoke-interface {v8, v5}, Lto/d;->S(I)Lto/d;

    move-result-object v13

    invoke-static {v13}, Lay/t;->t(Lto/d;)Lbr/m;

    move-result-object v13

    sget-object v14, Lbr/s;->d:Lio/sentry/hints/j;

    const/4 v15, 0x0

    invoke-interface {v8, v15}, Lto/d;->getString(I)Ljava/lang/String;

    move-result-object v5

    iget-object v15, v13, Lbr/m;->k:Lbr/s;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v5, v15}, Lio/sentry/hints/j;->j(Ljava/lang/String;Lbr/s;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    invoke-interface {v8, v12}, Lto/d;->l(I)Z

    move-result v14

    if-eqz v14, :cond_1f

    invoke-interface {v8, v12}, Lto/d;->getInt(I)I

    move-result v14

    :goto_e
    const/4 v15, 0x2

    goto :goto_f

    :cond_1f
    move v14, v7

    goto :goto_e

    :goto_f
    invoke-interface {v8, v15}, Lto/d;->l(I)Z

    move-result v17

    if-eqz v17, :cond_21

    invoke-interface {v8, v15}, Lto/d;->getBoolean(I)Z

    move-result v17

    if-eqz v17, :cond_21

    invoke-interface {v8, v9}, Lto/d;->getDouble(I)D

    move-result-wide v13

    invoke-static {v13, v14}, Lho/a;->L(D)F

    move-result v5

    invoke-interface {v8, v10}, Lto/d;->getDouble(I)D

    move-result-wide v13

    invoke-static {v13, v14}, Lho/a;->L(D)F

    move-result v8

    new-instance v11, Lcr/r;

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v13

    sub-int/2addr v13, v12

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v14

    new-instance v15, Lcr/u;

    float-to-int v5, v5

    float-to-int v8, v8

    invoke-direct {v15, v5, v8}, Lcr/u;-><init>(II)V

    invoke-direct {v11, v13, v14, v15}, Lcr/r;-><init>(IILcr/m;)V

    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_20
    move/from16 v19, v12

    goto/16 :goto_15

    :cond_21
    if-lt v5, v11, :cond_20

    iget-object v8, v13, Lbr/m;->o:Lcom/facebook/react/uimanager/r;

    if-eqz v8, :cond_22

    sget-object v15, Lcom/facebook/react/uimanager/r;->e:Lcom/facebook/react/uimanager/r;

    if-ne v8, v15, :cond_24

    goto :goto_10

    :cond_22
    iget-object v8, v13, Lbr/m;->n:Lcom/facebook/react/uimanager/q;

    sget-object v15, Lcom/facebook/react/uimanager/q;->v:Lcom/facebook/react/uimanager/q;

    if-ne v8, v15, :cond_24

    :goto_10
    invoke-static {}, Lzo/a;->f()Z

    move-result v8

    if-eqz v8, :cond_23

    new-instance v8, Lcr/r;

    new-instance v15, Lcr/k;

    invoke-direct {v15, v6}, Lcr/k;-><init>(I)V

    invoke-direct {v8, v11, v5, v15}, Lcr/r;-><init>(IILcr/m;)V

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_23
    new-instance v8, Lcr/r;

    new-instance v15, Lcr/h;

    invoke-direct {v15, v14}, Lcr/h;-><init>(I)V

    invoke-direct {v8, v11, v5, v15}, Lcr/r;-><init>(IILcr/m;)V

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_24
    :goto_11
    iget-boolean v8, v13, Lbr/m;->b:Z

    if-eqz v8, :cond_25

    iget-object v8, v13, Lbr/m;->t:Ljava/lang/Integer;

    if-eqz v8, :cond_25

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    new-instance v15, Lcr/i;

    invoke-direct {v15, v8}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    new-instance v8, Lcr/r;

    invoke-direct {v8, v11, v5, v15}, Lcr/r;-><init>(IILcr/m;)V

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_25
    iget-object v8, v13, Lbr/m;->v:[I

    if-eqz v8, :cond_27

    array-length v15, v8

    const/4 v9, 0x2

    if-lt v15, v9, :cond_27

    iget v15, v13, Lbr/m;->g:I

    iget v9, v13, Lbr/m;->w:F

    invoke-static {v9}, Ljava/lang/Float;->isNaN(F)Z

    move-result v9

    if-eqz v9, :cond_26

    move/from16 v30, v26

    goto :goto_12

    :cond_26
    iget v9, v13, Lbr/m;->w:F

    move/from16 v30, v9

    :goto_12
    iget v9, v13, Lbr/m;->x:F

    iget-object v10, v13, Lbr/m;->y:Ljava/lang/String;

    move/from16 v19, v12

    new-instance v12, Lcr/r;

    new-instance v27, Lcr/e;

    int-to-float v7, v11

    int-to-float v15, v15

    mul-float v28, v7, v15

    move-object/from16 v29, v8

    move/from16 v31, v9

    move-object/from16 v32, v10

    invoke-direct/range {v27 .. v32}, Lcr/e;-><init>(F[IFFLjava/lang/String;)V

    move-object/from16 v7, v27

    invoke-direct {v12, v11, v5, v7}, Lcr/r;-><init>(IILcr/m;)V

    invoke-virtual {v3, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_27
    move/from16 v19, v12

    :goto_13
    iget-boolean v7, v13, Lbr/m;->e:Z

    if-eqz v7, :cond_28

    iget-object v7, v13, Lbr/m;->u:Ljava/lang/Integer;

    if-eqz v7, :cond_28

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    new-instance v8, Lcr/g;

    invoke-direct {v8, v7}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    new-instance v7, Lcr/r;

    invoke-direct {v7, v11, v5, v8}, Lcr/r;-><init>(IILcr/m;)V

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_28
    iget v7, v13, Lbr/m;->f:F

    invoke-static {v7}, Ljava/lang/Float;->isNaN(F)Z

    move-result v7

    if-nez v7, :cond_29

    new-instance v7, Lcr/r;

    new-instance v8, Lcr/l;

    iget v9, v13, Lbr/m;->f:F

    invoke-direct {v8, v9}, Lcr/l;-><init>(F)V

    invoke-direct {v7, v11, v5, v8}, Lcr/r;-><init>(IILcr/m;)V

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_29
    invoke-virtual {v13}, Lbr/m;->a()F

    move-result v7

    invoke-static {v7}, Ljava/lang/Float;->isNaN(F)Z

    move-result v7

    if-nez v7, :cond_2a

    new-instance v7, Lcr/r;

    new-instance v8, Lcr/a;

    invoke-virtual {v13}, Lbr/m;->a()F

    move-result v9

    invoke-direct {v8, v9}, Lcr/a;-><init>(F)V

    invoke-direct {v7, v11, v5, v8}, Lcr/r;-><init>(IILcr/m;)V

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2a
    new-instance v7, Lcr/r;

    new-instance v8, Lcr/f;

    iget v9, v13, Lbr/m;->g:I

    invoke-direct {v8, v9}, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V

    invoke-direct {v7, v11, v5, v8}, Lcr/r;-><init>(IILcr/m;)V

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget v7, v13, Lbr/m;->p:I

    const/4 v8, -0x1

    if-ne v7, v8, :cond_2b

    iget v7, v13, Lbr/m;->q:I

    if-ne v7, v8, :cond_2b

    iget-object v7, v13, Lbr/m;->r:Ljava/lang/String;

    if-eqz v7, :cond_2c

    :cond_2b
    new-instance v7, Lcr/r;

    new-instance v27, Lcr/c;

    iget v9, v13, Lbr/m;->p:I

    iget v10, v13, Lbr/m;->q:I

    iget-object v12, v13, Lbr/m;->s:Ljava/lang/String;

    iget-object v15, v13, Lbr/m;->r:Ljava/lang/String;

    move-object/from16 v32, p0

    move/from16 v28, v9

    move/from16 v29, v10

    move-object/from16 v30, v12

    move-object/from16 v31, v15

    invoke-direct/range {v27 .. v32}, Lcr/c;-><init>(IILjava/lang/String;Ljava/lang/String;Landroid/content/res/AssetManager;)V

    move-object/from16 v9, v27

    invoke-direct {v7, v11, v5, v9}, Lcr/r;-><init>(IILcr/m;)V

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2c
    iget-boolean v7, v13, Lbr/m;->l:Z

    if-eqz v7, :cond_2d

    new-instance v7, Lcr/r;

    new-instance v9, Lcr/q;

    invoke-direct {v9}, Landroid/text/style/UnderlineSpan;-><init>()V

    invoke-direct {v7, v11, v5, v9}, Lcr/r;-><init>(IILcr/m;)V

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2d
    iget-boolean v7, v13, Lbr/m;->m:Z

    if-eqz v7, :cond_2e

    new-instance v7, Lcr/r;

    new-instance v9, Lcr/n;

    invoke-direct {v9}, Landroid/text/style/StrikethroughSpan;-><init>()V

    invoke-direct {v7, v11, v5, v9}, Lcr/r;-><init>(IILcr/m;)V

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2e
    iget v7, v13, Lbr/m;->z:F

    cmpg-float v7, v7, v26

    if-nez v7, :cond_2f

    iget v7, v13, Lbr/m;->A:F

    cmpg-float v7, v7, v26

    if-nez v7, :cond_2f

    iget v7, v13, Lbr/m;->B:F

    cmpg-float v7, v7, v26

    if-nez v7, :cond_2f

    goto :goto_14

    :cond_2f
    iget v7, v13, Lbr/m;->C:I

    invoke-static {v7}, Landroid/graphics/Color;->alpha(I)I

    move-result v7

    if-eqz v7, :cond_30

    new-instance v7, Lcr/r;

    new-instance v9, Lcr/s;

    iget v10, v13, Lbr/m;->z:F

    iget v12, v13, Lbr/m;->A:F

    iget v15, v13, Lbr/m;->B:F

    iget v8, v13, Lbr/m;->C:I

    invoke-direct {v9, v10, v12, v15, v8}, Lcr/s;-><init>(FFFI)V

    invoke-direct {v7, v11, v5, v9}, Lcr/r;-><init>(IILcr/m;)V

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_30
    :goto_14
    iget v7, v13, Lbr/m;->D:F

    invoke-static {v7}, Ljava/lang/Float;->isNaN(F)Z

    move-result v7

    if-nez v7, :cond_31

    iget v7, v13, Lbr/m;->D:F

    cmpl-float v7, v7, v26

    if-lez v7, :cond_31

    iget-boolean v7, v13, Lbr/m;->E:Z

    if-eqz v7, :cond_31

    new-instance v7, Lcr/r;

    new-instance v8, Lcr/t;

    iget v9, v13, Lbr/m;->D:F

    iget v10, v13, Lbr/m;->F:I

    invoke-direct {v8, v9, v10}, Lcr/t;-><init>(FI)V

    invoke-direct {v7, v11, v5, v8}, Lcr/r;-><init>(IILcr/m;)V

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_31
    iget v7, v13, Lbr/m;->a:F

    invoke-static {v7}, Ljava/lang/Float;->isNaN(F)Z

    move-result v7

    if-nez v7, :cond_32

    new-instance v7, Lcr/r;

    new-instance v8, Lcr/b;

    iget v9, v13, Lbr/m;->a:F

    invoke-direct {v8, v9}, Lcr/b;-><init>(F)V

    invoke-direct {v7, v11, v5, v8}, Lcr/r;-><init>(IILcr/m;)V

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_32
    invoke-static {}, Lzo/a;->f()Z

    move-result v7

    if-eqz v7, :cond_33

    new-instance v7, Lcr/r;

    new-instance v8, Lcr/j;

    invoke-direct {v8, v6}, Lcr/j;-><init>(I)V

    invoke-direct {v7, v11, v5, v8}, Lcr/r;-><init>(IILcr/m;)V

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eqz p3, :cond_34

    aput v14, p3, v6

    goto :goto_15

    :cond_33
    new-instance v7, Lcr/r;

    new-instance v8, Lcr/o;

    invoke-direct {v8, v14}, Lcr/o;-><init>(I)V

    invoke-direct {v7, v11, v5, v8}, Lcr/r;-><init>(IILcr/m;)V

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_34
    :goto_15
    add-int/lit8 v6, v6, 0x1

    move/from16 v12, v19

    const/4 v5, 0x5

    const/4 v7, -0x1

    const/4 v9, 0x3

    const/4 v10, 0x4

    goto/16 :goto_d

    :cond_35
    move/from16 v19, v12

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v15, 0x0

    :goto_16
    if-ge v15, v0, :cond_39

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    sub-int/2addr v4, v15

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcr/r;

    iget v5, v4, Lcr/r;->a:I

    if-ltz v15, :cond_38

    if-nez v5, :cond_36

    const/16 v6, 0x12

    goto :goto_17

    :cond_36
    const/16 v6, 0x22

    :goto_17
    rsub-int v7, v15, 0xff

    if-gez v7, :cond_37

    const-string v8, "SetSpanOperation"

    const-string v9, "Text tree size exceeded the limit, styling may become unpredictable"

    invoke-static {v8, v9}, Lam/a;->r(Ljava/lang/String;Ljava/lang/String;)V

    :cond_37
    const/4 v8, 0x0

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    const v9, -0xff0001

    and-int/2addr v6, v9

    shl-int/lit8 v7, v7, 0x10

    const/high16 v9, 0xff0000

    and-int/2addr v7, v9

    or-int/2addr v6, v7

    iget-object v7, v4, Lcr/r;->c:Lcr/m;

    iget v4, v4, Lcr/r;->b:I

    invoke-virtual {v2, v7, v5, v4, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    add-int/lit8 v15, v15, 0x1

    goto :goto_16

    :cond_38
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Check failed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_39
    invoke-static {v2}, Lbr/r;->a(Landroid/text/Spannable;)V

    if-eqz v1, :cond_3a

    invoke-interface {v1, v2}, Lbr/k;->onPostProcessSpannable(Landroid/text/Spannable;)V

    :cond_3a
    invoke-static {v2}, Lmods/rn/HakeRNHooks;->postProcessSpannable(Landroid/text/Spannable;)V

    return-object v2
.end method

.method public static i(Landroid/content/res/AssetManager;Lto/d;Lbr/k;)Landroid/text/Spannable;
    .locals 2

    const-string v0, "attributedString"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x3

    invoke-interface {p1, v0}, Lto/d;->l(I)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1, v0}, Lto/d;->getInt(I)I

    move-result p0

    sget-object p1, Lbr/r;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    check-cast p0, Landroid/text/Spannable;

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Required value was null."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    const/4 v0, 0x2

    invoke-interface {p1, v0}, Lto/d;->S(I)Lto/d;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lbr/r;->h(Landroid/content/res/AssetManager;Lto/d;Lbr/k;[I)Landroid/text/Spannable;

    move-result-object p0

    return-object p0
.end method

.method public static j(Lto/d;Landroid/text/Spannable;Ljava/lang/String;)Landroid/text/Layout$Alignment;
    .locals 3

    invoke-static {p0}, Lbr/r;->m(Lto/d;)Z

    move-result p0

    sget-object v0, Landroid/text/TextDirectionHeuristics;->FIRSTSTRONG_LTR:Landroid/text/TextDirectionHeuristic;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v2, 0x0

    invoke-interface {v0, p1, v2, v1}, Landroid/text/TextDirectionHeuristic;->isRtl(Ljava/lang/CharSequence;II)Z

    move-result p1

    if-eq p0, p1, :cond_0

    const/4 v2, 0x1

    :cond_0
    if-eqz v2, :cond_1

    sget-object p0, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    goto :goto_0

    :cond_1
    sget-object p0, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    :goto_0
    if-nez p2, :cond_2

    goto :goto_1

    :cond_2
    const-string p1, "center"

    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    sget-object p0, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    return-object p0

    :cond_3
    const-string p1, "right"

    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    if-eqz v2, :cond_4

    sget-object p0, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    return-object p0

    :cond_4
    sget-object p0, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    :cond_5
    :goto_1
    return-object p0
.end method

.method public static k(Lto/d;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x2

    invoke-interface {p0, v0}, Lto/d;->l(I)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p0, v0}, Lto/d;->S(I)Lto/d;

    move-result-object p0

    invoke-interface {p0}, Lto/d;->getCount()I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lto/d;->S(I)Lto/d;

    move-result-object p0

    const/4 v0, 0x5

    invoke-interface {p0, v0}, Lto/d;->S(I)Lto/d;

    move-result-object p0

    const/16 v0, 0xc

    invoke-interface {p0, v0}, Lto/d;->l(I)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0, v0}, Lto/d;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static l(Landroid/text/Spannable;Landroid/text/TextPaint;)Landroid/text/BoringLayout$Metrics;
    .locals 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    invoke-static {p0, p1}, Landroid/text/BoringLayout;->isBoring(Ljava/lang/CharSequence;Landroid/text/TextPaint;)Landroid/text/BoringLayout$Metrics;

    move-result-object p0

    goto :goto_0

    :cond_0
    sget-object v0, Landroid/text/TextDirectionHeuristics;->FIRSTSTRONG_LTR:Landroid/text/TextDirectionHeuristic;

    const/4 v1, 0x1

    invoke-static {p0, p1, v0, v1, v2}, Landroid/text/BoringLayout;->isBoring(Ljava/lang/CharSequence;Landroid/text/TextPaint;Landroid/text/TextDirectionHeuristic;ZLandroid/text/BoringLayout$Metrics;)Landroid/text/BoringLayout$Metrics;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_2

    iget p1, p0, Landroid/text/BoringLayout$Metrics;->width:I

    if-gez p1, :cond_1

    goto :goto_1

    :cond_1
    return-object p0

    :cond_2
    :goto_1
    return-object v2
.end method

.method public static m(Lto/d;)Z
    .locals 3

    const-string v0, "attributedString"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x2

    invoke-interface {p0, v0}, Lto/d;->l(I)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p0, v0}, Lto/d;->S(I)Lto/d;

    move-result-object p0

    invoke-interface {p0}, Lto/d;->getCount()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-interface {p0, v2}, Lto/d;->S(I)Lto/d;

    move-result-object p0

    const/4 v0, 0x5

    invoke-interface {p0, v0}, Lto/d;->S(I)Lto/d;

    move-result-object p0

    const/16 v0, 0x17

    invoke-interface {p0, v0}, Lto/d;->l(I)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    invoke-interface {p0, v0}, Lto/d;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x3de09eb0

    if-eq v0, v1, :cond_6

    const v1, 0x1a3ea

    if-eq v0, v1, :cond_5

    const v1, 0x1ba6a

    if-eq v0, v1, :cond_3

    goto :goto_1

    :cond_3
    const-string v0, "rtl"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_1

    :cond_4
    const/4 p0, 0x1

    return p0

    :cond_5
    const-string v0, "ltr"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_1

    :cond_6
    const-string v0, "undefined"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    :cond_7
    :goto_0
    return v2

    :cond_8
    :goto_1
    const-string v0, "Invalid layoutDirection: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "ReactNative"

    invoke-static {v0, p0}, Lam/a;->r(Ljava/lang/String;Ljava/lang/String;)V

    return v2
.end method

.method public static n(Landroid/text/Layout;Landroid/text/Spanned;IIFLbr/o;)I
    .locals 8

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const-class v1, Lcr/u;

    invoke-interface {p1, p3, v0, v1}, Landroid/text/Spanned;->nextSpanTransition(IILjava/lang/Class;)I

    move-result v0

    invoke-interface {p1, p3, v0, v1}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [Lcr/u;

    array-length v1, p3

    const/4 v2, 0x0

    if-nez v1, :cond_0

    iput-boolean v2, p5, Lbr/o;->a:Z

    return v0

    :cond_0
    array-length v1, p3

    const/4 v3, 0x1

    if-ne v1, v3, :cond_1

    move v1, v3

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    invoke-static {v1}, Lir/a;->a(Z)V

    aget-object p3, p3, v2

    invoke-interface {p1, p3}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/text/Layout;->getEllipsisCount(I)I

    move-result v4

    if-lez v4, :cond_2

    move v4, v3

    goto :goto_1

    :cond_2
    move v4, v2

    :goto_1
    if-gt v1, p2, :cond_7

    if-eqz v4, :cond_3

    invoke-virtual {p0, v1}, Landroid/text/Layout;->getLineStart(I)I

    move-result p2

    invoke-virtual {p0, v1}, Landroid/text/Layout;->getEllipsisStart(I)I

    move-result v4

    add-int/2addr v4, p2

    if-lt p1, v4, :cond_3

    goto :goto_3

    :cond_3
    iget p2, p3, Lcr/u;->d:I

    int-to-float p2, p2

    iget v4, p3, Lcr/u;->e:I

    int-to-float v4, v4

    invoke-virtual {p0, p1}, Landroid/text/Layout;->isRtlCharAt(I)Z

    move-result v5

    invoke-virtual {p0, v1}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v6

    const/4 v7, -0x1

    if-ne v6, v7, :cond_4

    move v2, v3

    :cond_4
    if-ne v2, v5, :cond_5

    invoke-virtual {p0, p1}, Landroid/text/Layout;->getPrimaryHorizontal(I)F

    move-result p1

    goto :goto_2

    :cond_5
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getSecondaryHorizontal(I)F

    move-result p1

    :goto_2
    if-eqz v5, :cond_6

    sub-float/2addr p1, p2

    :cond_6
    invoke-virtual {p0, v1}, Landroid/text/Layout;->getLineBaseline(I)I

    move-result p0

    int-to-float p0, p0

    sub-float/2addr p0, v4

    iput p0, p5, Lbr/o;->b:F

    iput p1, p5, Lbr/o;->c:F

    goto :goto_4

    :cond_7
    :goto_3
    const/high16 p0, 0x7fc00000    # Float.NaN

    iput p0, p5, Lbr/o;->b:F

    iput p0, p5, Lbr/o;->c:F

    :goto_4
    iget p0, p5, Lbr/o;->b:F

    add-float/2addr p0, p4

    iput p0, p5, Lbr/o;->b:F

    iput-boolean v3, p5, Lbr/o;->a:Z

    iget p0, p3, Lcr/u;->d:I

    int-to-float p0, p0

    iput p0, p5, Lbr/o;->d:F

    iget p0, p3, Lcr/u;->e:I

    int-to-float p0, p0

    iput p0, p5, Lbr/o;->e:F

    return v0
.end method

.method public static o(Landroid/text/TextPaint;Lbr/m;Landroid/content/res/AssetManager;)V
    .locals 5

    iget v0, p1, Lbr/m;->g:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    :cond_0
    iget v0, p1, Lbr/m;->p:I

    if-ne v0, v1, :cond_1

    iget v2, p1, Lbr/m;->q:I

    if-ne v2, v1, :cond_1

    iget-object v2, p1, Lbr/m;->r:Ljava/lang/String;

    if-eqz v2, :cond_4

    :cond_1
    iget v2, p1, Lbr/m;->q:I

    iget-object v3, p1, Lbr/m;->r:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-static {v4, v0, v2, v3, p2}, Lay/p;->D(Landroid/graphics/Typeface;IILjava/lang/String;Landroid/content/res/AssetManager;)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget v0, p1, Lbr/m;->p:I

    if-eq v0, v1, :cond_4

    invoke-virtual {p2}, Landroid/graphics/Typeface;->getStyle()I

    move-result v1

    if-eq v0, v1, :cond_4

    iget p1, p1, Lbr/m;->p:I

    invoke-virtual {p2}, Landroid/graphics/Typeface;->getStyle()I

    move-result p2

    not-int p2, p2

    and-int/2addr p1, p2

    and-int/lit8 p2, p1, 0x1

    if-eqz p2, :cond_2

    const/4 p2, 0x1

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {p0, p2}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_3

    const/high16 p1, -0x41800000    # -0.25f

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    :goto_1
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setTextSkewX(F)V

    :cond_4
    invoke-static {p0}, Lmods/rn/HakeRNHooks;->applyCustomFontToPaint(Landroid/graphics/Paint;)V

    return-void
.end method
