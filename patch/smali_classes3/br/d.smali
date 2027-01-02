.class public final Lbr/d;
.super Landroidx/appcompat/widget/AppCompatTextView;
.source "SourceFile"

# interfaces
.implements Lcom/facebook/react/uimanager/w;


# static fields
.field public static final U:Landroid/view/ViewGroup$LayoutParams;


# instance fields
.field public I:I

.field public J:Landroid/text/TextUtils$TruncateAt;

.field public K:Z

.field public L:F

.field public M:F

.field public N:F

.field public O:I

.field public P:Z

.field public Q:Z

.field public R:Llq/j0;

.field public S:Landroid/text/Spannable;

.field public T:Lcom/facebook/react/views/text/PreparedLayout;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    sput-object v0, Lbr/d;->U:Landroid/view/ViewGroup$LayoutParams;

    return-void
.end method

.method public static synthetic q(Lbr/d;Landroid/graphics/Canvas;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method


# virtual methods
.method public final dispatchHoverEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    invoke-static {p0}, Landroidx/core/view/f1;->m(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p0}, Landroidx/core/view/f1;->e(Landroid/view/View;)Landroidx/core/view/b;

    move-result-object v0

    instance-of v1, v0, Landroidx/customview/widget/b;

    if-eqz v1, :cond_2

    check-cast v0, Landroidx/customview/widget/b;

    invoke-virtual {v0, p1}, Landroidx/customview/widget/b;->dispatchHoverEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-super {p0, p1}, Landroid/view/View;->dispatchHoverEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1

    :cond_2
    invoke-super {p0, p1}, Landroid/view/View;->dispatchHoverEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    invoke-static {p0}, Landroidx/core/view/f1;->e(Landroid/view/View;)Landroidx/core/view/b;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/widget/TextView;->getMovementMethod()Landroid/text/method/MovementMethod;

    move-result-object v1

    if-nez v1, :cond_0

    instance-of v1, v0, Lbr/h;

    if-eqz v1, :cond_0

    check-cast v0, Lbr/h;

    invoke-virtual {v0, p1}, Landroidx/customview/widget/b;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    invoke-super {p0, p1}, Landroid/view/View;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    const/4 p1, 0x1

    return p1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method public getGravityHorizontal()I
    .locals 2

    invoke-virtual {p0}, Landroid/widget/TextView;->getGravity()I

    move-result v0

    const v1, 0x800007

    and-int/2addr v0, v1

    return v0
.end method

.method public getPreparedLayout()Lcom/facebook/react/views/text/PreparedLayout;
    .locals 1

    iget-object v0, p0, Lbr/d;->T:Lcom/facebook/react/views/text/PreparedLayout;

    return-object v0
.end method

.method public getSpanned()Landroid/text/Spannable;
    .locals 1

    iget-object v0, p0, Lbr/d;->S:Landroid/text/Spannable;

    return-object v0
.end method

.method public final hasOverlappingRendering()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final onAttachedToWindow()V
    .locals 2

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    iget-boolean v0, p0, Lbr/d;->P:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v1}, Lbr/d;->setTextIsSelectable(Z)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lbr/d;->setTextIsSelectable(Z)V

    return-void

    :cond_0
    invoke-virtual {p0, v1}, Lbr/d;->setTextIsSelectable(Z)V

    return-void
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    invoke-static {p0}, Lmods/rn/HakeRNHooks;->onTextViewDraw(Landroid/widget/TextView;)V

    const-string v0, "ReactTextView.onDraw"

    invoke-static {v0}, La7/a;->b(Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {p0}, Lbr/d;->getSpanned()Landroid/text/Spannable;

    move-result-object v1

    iget-boolean v0, p0, Lbr/d;->K:Z

    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    iget-boolean v0, p0, Lbr/d;->Q:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lbr/d;->Q:Z

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v2, v0

    sget-object v4, Lmr/a;->e:Lmr/a;

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v3, v0

    iget v5, p0, Lbr/d;->M:F

    iget v6, p0, Lbr/d;->I:I

    invoke-virtual {p0}, Landroid/widget/TextView;->getIncludeFontPadding()Z

    move-result v7

    invoke-virtual {p0}, Landroid/widget/TextView;->getBreakStrategy()I

    move-result v8

    invoke-virtual {p0}, Landroid/widget/TextView;->getHyphenationFrequency()I

    move-result v9

    sget-object v10, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v11, 0x1a

    if-ge v0, v11, :cond_0

    const/4 v0, -0x1

    :goto_0
    move v11, v0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getJustificationMode()I

    move-result v0

    goto :goto_0

    :goto_1
    invoke-virtual {p0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v12

    invoke-static/range {v1 .. v12}, Lbr/r;->b(Landroid/text/Spannable;FFLmr/a;FIZIILandroid/text/Layout$Alignment;ILandroid/text/TextPaint;)V

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object p1, v0

    goto :goto_4

    :cond_1
    :goto_2
    iget-object v0, p0, Lbr/d;->R:Llq/j0;

    sget-object v1, Llq/j0;->e:Llq/j0;

    if-eq v0, v1, :cond_2

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-static {p1, p0}, Lcom/facebook/imagepipeline/nativecode/c;->h(Landroid/graphics/Canvas;Landroid/view/View;)V

    :cond_2
    invoke-virtual {p0}, Landroidx/appcompat/widget/AppCompatTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    instance-of v2, v0, Landroid/text/Spanned;

    if-eqz v2, :cond_3

    check-cast v0, Landroid/text/Spanned;

    sget v2, Lcr/t;->i:I

    invoke-static {v0}, Lay/p;->j0(Landroid/text/Spanned;)Lcr/t;

    move-result-object v0

    goto :goto_3

    :cond_3
    const/4 v0, 0x0

    :goto_3
    if-eqz v0, :cond_4

    invoke-virtual {p0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    new-instance v3, La30/f;

    const/16 v4, 0xc

    invoke-direct {v3, p0, v4, p1}, La30/f;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v0, v2, v3}, Lcr/t;->a(Landroid/text/TextPaint;Ljava/lang/Runnable;)Z

    move-result v0

    if-nez v0, :cond_5

    :cond_4
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    :cond_5
    iget-object v0, p0, Lbr/d;->R:Llq/j0;

    if-eq v0, v1, :cond_6

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_6
    invoke-static {}, La7/a;->d()V

    return-void

    :goto_4
    :try_start_1
    invoke-static {}, La7/a;->d()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw p1
.end method

.method public final onFocusChanged(ZILandroid/graphics/Rect;)V
    .locals 2

    invoke-super {p0, p1, p2, p3}, Landroid/view/View;->onFocusChanged(ZILandroid/graphics/Rect;)V

    invoke-static {p0}, Landroidx/core/view/f1;->e(Landroid/view/View;)Landroidx/core/view/b;

    move-result-object v0

    if-eqz v0, :cond_0

    instance-of v1, v0, Lbr/h;

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/widget/TextView;->getMovementMethod()Landroid/text/method/MovementMethod;

    move-result-object v1

    if-nez v1, :cond_0

    check-cast v0, Lbr/h;

    invoke-virtual {v0, p1, p2, p3}, Landroidx/customview/widget/b;->onFocusChanged(ZILandroid/graphics/Rect;)V

    :cond_0
    return-void
.end method

.method public final onLayout(ZIIII)V
    .locals 0

    return-void
.end method

.method public final onMeasure(II)V
    .locals 1

    const-string v0, "ReactTextView.onMeasure"

    invoke-static {v0}, La7/a;->b(Ljava/lang/String;)V

    :try_start_0
    invoke-super {p0, p1, p2}, Landroidx/appcompat/widget/AppCompatTextView;->onMeasure(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, La7/a;->d()V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    invoke-static {}, La7/a;->d()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
.end method

.method public final r()V
    .locals 2

    iget v0, p0, Lbr/d;->L:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    iget v1, p0, Lbr/d;->L:F

    invoke-virtual {p0, v0, v1}, Landroidx/appcompat/widget/AppCompatTextView;->setTextSize(IF)V

    :cond_0
    iget v0, p0, Lbr/d;->N:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_1

    iget v0, p0, Lbr/d;->N:F

    invoke-super {p0, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    :cond_1
    return-void
.end method

.method public final reactTagForTouch(FF)I
    .locals 6

    invoke-virtual {p0}, Landroidx/appcompat/widget/AppCompatTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    float-to-int p1, p1

    float-to-int p2, p2

    invoke-virtual {p0}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v2

    if-nez v2, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-virtual {v2, p2}, Landroid/text/Layout;->getLineForVertical(I)I

    move-result p2

    invoke-virtual {v2, p2}, Landroid/text/Layout;->getLineLeft(I)F

    move-result v3

    float-to-int v3, v3

    invoke-virtual {v2, p2}, Landroid/text/Layout;->getLineRight(I)F

    move-result v4

    float-to-int v4, v4

    instance-of v5, v0, Landroid/text/Spanned;

    if-eqz v5, :cond_6

    if-lt p1, v3, :cond_6

    if-gt p1, v4, :cond_6

    move-object v3, v0

    check-cast v3, Landroid/text/Spanned;

    int-to-float p1, p1

    :try_start_0
    invoke-virtual {v2, p2, p1}, Landroid/text/Layout;->getOffsetForHorizontal(IF)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object p2, p0, Lbr/d;->T:Lcom/facebook/react/views/text/PreparedLayout;

    const/4 v2, 0x0

    if-eqz p2, :cond_3

    const-class p2, Lcr/j;

    invoke-interface {v3, p1, p1, p2}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Lcr/j;

    if-eqz p2, :cond_6

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    :goto_0
    array-length v4, p2

    if-ge v2, v4, :cond_2

    aget-object v4, p2, v2

    invoke-interface {v3, v4}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v4

    aget-object v5, p2, v2

    invoke-interface {v3, v5}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v5

    if-lt v5, p1, :cond_1

    sub-int/2addr v5, v4

    if-gt v5, v0, :cond_1

    iget-object v0, p0, Lbr/d;->T:Lcom/facebook/react/views/text/PreparedLayout;

    iget-object v0, v0, Lcom/facebook/react/views/text/PreparedLayout;->d:[I

    aget-object v1, p2, v2

    iget v1, v1, Lcr/j;->d:I

    aget v0, v0, v1

    move v1, v0

    move v0, v5

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v1

    :cond_3
    const-class p2, Lcr/o;

    invoke-interface {v3, p1, p1, p2}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Lcr/o;

    if-eqz p2, :cond_6

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    :goto_1
    array-length v4, p2

    if-ge v2, v4, :cond_5

    aget-object v4, p2, v2

    invoke-interface {v3, v4}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v4

    aget-object v5, p2, v2

    invoke-interface {v3, v5}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v5

    if-lt v5, p1, :cond_4

    sub-int/2addr v5, v4

    if-gt v5, v0, :cond_4

    aget-object v0, p2, v2

    iget v0, v0, Lcr/o;->d:I

    move v1, v0

    move v0, v5

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_5
    return v1

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Crash in HorizontalMeasurementProvider: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ReactNative"

    invoke-static {p2, p1}, Lam/a;->g(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    :goto_2
    return v1
.end method

.method public final s()V
    .locals 1

    const v0, 0x7fffffff

    iput v0, p0, Lbr/d;->I:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lbr/d;->K:Z

    iput v0, p0, Lbr/d;->O:I

    iput-boolean v0, p0, Lbr/d;->P:Z

    iput-boolean v0, p0, Lbr/d;->Q:Z

    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    iput-object v0, p0, Lbr/d;->J:Landroid/text/TextUtils$TruncateAt;

    const/high16 v0, 0x7fc00000    # Float.NaN

    iput v0, p0, Lbr/d;->L:F

    iput v0, p0, Lbr/d;->M:F

    const/4 v0, 0x0

    iput v0, p0, Lbr/d;->N:F

    sget-object v0, Llq/j0;->e:Llq/j0;

    iput-object v0, p0, Lbr/d;->R:Llq/j0;

    const/4 v0, 0x0

    iput-object v0, p0, Lbr/d;->S:Landroid/text/Spannable;

    iput-object v0, p0, Lbr/d;->T:Lcom/facebook/react/views/text/PreparedLayout;

    return-void
.end method

.method public setAdjustFontSizeToFit(Z)V
    .locals 0

    iput-boolean p1, p0, Lbr/d;->K:Z

    return-void
.end method

.method public setBackgroundColor(I)V
    .locals 0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/facebook/imagepipeline/nativecode/c;->e0(Landroid/view/View;Ljava/lang/Integer;)V

    return-void
.end method

.method public setBorderRadius(F)V
    .locals 2

    sget-object v0, Llq/i;->d:Llq/i;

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
    invoke-static {}, Llq/i;->values()[Llq/i;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-static {p0, v0, p1}, Lcom/facebook/imagepipeline/nativecode/c;->g0(Landroid/view/View;Llq/i;Lcom/facebook/react/uimanager/l;)V

    return-void
.end method

.method public setBorderStyle(Ljava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    sget-object v0, Llq/k;->d:Lul/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lul/c;->g(Ljava/lang/String;)Llq/k;

    move-result-object p1

    :goto_0
    invoke-static {p0, p1}, Lcom/facebook/imagepipeline/nativecode/c;->h0(Landroid/view/View;Llq/k;)V

    return-void
.end method

.method public setBreakStrategy(I)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/TextView;->setBreakStrategy(I)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lbr/d;->Q:Z

    return-void
.end method

.method public setEllipsizeLocation(Landroid/text/TextUtils$TruncateAt;)V
    .locals 0

    iput-object p1, p0, Lbr/d;->J:Landroid/text/TextUtils$TruncateAt;

    return-void
.end method

.method public setFontSize(F)V
    .locals 2

    iget-boolean v0, p0, Lbr/d;->K:Z

    if-eqz v0, :cond_0

    const/high16 v0, 0x7fc00000    # Float.NaN

    invoke-static {p1, v0}, Lho/a;->M(FF)F

    move-result p1

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    :goto_0
    double-to-float p1, v0

    goto :goto_1

    :cond_0
    invoke-static {p1}, Lho/a;->K(F)F

    move-result p1

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    goto :goto_0

    :goto_1
    iput p1, p0, Lbr/d;->L:F

    invoke-virtual {p0}, Lbr/d;->r()V

    return-void
.end method

.method public setGravityHorizontal(I)V
    .locals 2

    if-nez p1, :cond_0

    const p1, 0x800003

    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getGravity()I

    move-result v0

    const v1, -0x800008

    and-int/2addr v0, v1

    or-int/2addr p1, v0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setGravity(I)V

    return-void
.end method

.method public setGravityVertical(I)V
    .locals 1

    if-nez p1, :cond_0

    const/16 p1, 0x30

    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getGravity()I

    move-result v0

    and-int/lit8 v0, v0, -0x71

    or-int/2addr p1, v0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setGravity(I)V

    return-void
.end method

.method public setHyphenationFrequency(I)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/TextView;->setHyphenationFrequency(I)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lbr/d;->Q:Z

    return-void
.end method

.method public setIncludeFontPadding(Z)V
    .locals 0

    invoke-super {p0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lbr/d;->Q:Z

    return-void
.end method

.method public setLetterSpacing(F)V
    .locals 1

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Lho/a;->K(F)F

    move-result p1

    iget v0, p0, Lbr/d;->L:F

    div-float/2addr p1, v0

    iput p1, p0, Lbr/d;->N:F

    invoke-virtual {p0}, Lbr/d;->r()V

    return-void
.end method

.method public setLinkifyMask(I)V
    .locals 0

    iput p1, p0, Lbr/d;->O:I

    return-void
.end method

.method public setMinimumFontSize(F)V
    .locals 0

    iput p1, p0, Lbr/d;->M:F

    const/4 p1, 0x1

    iput-boolean p1, p0, Lbr/d;->Q:Z

    return-void
.end method

.method public setNumberOfLines(I)V
    .locals 0

    if-nez p1, :cond_0

    const p1, 0x7fffffff

    :cond_0
    iput p1, p0, Lbr/d;->I:I

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setMaxLines(I)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lbr/d;->Q:Z

    return-void
.end method

.method public setOverflow(Ljava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    sget-object p1, Llq/j0;->e:Llq/j0;

    iput-object p1, p0, Lbr/d;->R:Llq/j0;

    goto :goto_0

    :cond_0
    sget-object v0, Llq/j0;->d:Lcm/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lcm/c;->y(Ljava/lang/String;)Llq/j0;

    move-result-object p1

    if-nez p1, :cond_1

    sget-object p1, Llq/j0;->e:Llq/j0;

    :cond_1
    iput-object p1, p0, Lbr/d;->R:Llq/j0;

    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setPreparedLayout(Lcom/facebook/react/views/text/PreparedLayout;)V
    .locals 0

    iput-object p1, p0, Lbr/d;->T:Lcom/facebook/react/views/text/PreparedLayout;

    return-void
.end method

.method public setSpanned(Landroid/text/Spannable;)V
    .locals 0

    invoke-static {p1}, Lmods/rn/HakeRNHooks;->postProcessSpannable(Landroid/text/Spannable;)V

    iput-object p1, p0, Lbr/d;->S:Landroid/text/Spannable;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lbr/d;->Q:Z

    return-void
.end method

.method public setText(Lbr/c;)V
    .locals 2

    const-string v0, "ReactTextView.setText(ReactTextUpdate)"

    invoke-static {v0}, La7/a;->b(Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object v0, Lbr/d;->U:Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    :goto_0
    iget-object v0, p1, Lbr/c;->a:Landroid/text/Spannable;

    iget v1, p0, Lbr/d;->O:I

    if-lez v1, :cond_1

    invoke-static {v0, v1}, Landroid/text/util/Linkify;->addLinks(Landroid/text/Spannable;I)Z

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    :cond_1
    invoke-static {v0}, Lmods/rn/HakeRNHooks;->postProcessSpannable(Landroid/text/Spannable;)V

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v0, p1, Lbr/c;->c:I

    invoke-virtual {p0}, Lbr/d;->getGravityHorizontal()I

    move-result v1

    if-eq v0, v1, :cond_2

    invoke-virtual {p0, v0}, Lbr/d;->setGravityHorizontal(I)V

    :cond_2
    invoke-virtual {p0}, Landroid/widget/TextView;->getBreakStrategy()I

    move-result v0

    iget v1, p1, Lbr/c;->d:I

    if-eq v0, v1, :cond_3

    invoke-virtual {p0, v1}, Lbr/d;->setBreakStrategy(I)V

    :cond_3
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_4

    invoke-virtual {p0}, Landroid/widget/TextView;->getJustificationMode()I

    move-result v0

    iget p1, p1, Lbr/c;->e:I

    if-eq v0, p1, :cond_4

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setJustificationMode(I)V

    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, La7/a;->d()V

    return-void

    :goto_1
    :try_start_1
    invoke-static {}, La7/a;->d()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1
.end method

.method public setTextIsSelectable(Z)V
    .locals 0

    iput-boolean p1, p0, Lbr/d;->P:Z

    invoke-super {p0, p1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    return-void
.end method

.method public final t()V
    .locals 6

    invoke-virtual {p0}, Lbr/d;->s()V

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    invoke-static {p0}, Lcom/facebook/imagepipeline/nativecode/c;->X(Landroid/view/View;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lbr/d;->setBreakStrategy(I)V

    invoke-virtual {p0}, Landroid/widget/TextView;->getDefaultMovementMethod()Landroid/text/method/MovementMethod;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_1

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setJustificationMode(I)V

    :cond_1
    sget-object v3, Lbr/d;->U:Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p0, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Lbr/d;->r()V

    const v4, 0x800033

    invoke-virtual {p0, v4}, Landroid/widget/TextView;->setGravity(I)V

    iget v4, p0, Lbr/d;->I:I

    invoke-virtual {p0, v4}, Lbr/d;->setNumberOfLines(I)V

    iget-boolean v4, p0, Lbr/d;->K:Z

    invoke-virtual {p0, v4}, Lbr/d;->setAdjustFontSizeToFit(Z)V

    iget v4, p0, Lbr/d;->O:I

    invoke-virtual {p0, v4}, Lbr/d;->setLinkifyMask(I)V

    iget-boolean v4, p0, Lbr/d;->P:Z

    invoke-virtual {p0, v4}, Lbr/d;->setTextIsSelectable(Z)V

    const/4 v4, 0x1

    invoke-virtual {p0, v4}, Lbr/d;->setIncludeFontPadding(Z)V

    invoke-virtual {p0, v4}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {p0, v0}, Lbr/d;->setLinkifyMask(I)V

    iget-object v5, p0, Lbr/d;->J:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, v5}, Lbr/d;->setEllipsizeLocation(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {p0, v4}, Landroid/view/View;->setEnabled(Z)V

    if-lt v1, v2, :cond_2

    const/16 v1, 0x10

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setFocusable(I)V

    :cond_2
    invoke-virtual {p0, v0}, Lbr/d;->setHyphenationFrequency(I)V

    iget v0, p0, Lbr/d;->I:I

    const v1, 0x7fffffff

    if-eq v0, v1, :cond_4

    iget-boolean v0, p0, Lbr/d;->K:Z

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    iget-object v3, p0, Lbr/d;->J:Landroid/text/TextUtils$TruncateAt;

    :cond_4
    :goto_0
    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    return-void
.end method
