.class public final Lcom/facebook/react/views/text/PreparedLayoutTextView;
.super Landroid/view/ViewGroup;
.source "SourceFile"

# interfaces
.implements Lcom/facebook/react/uimanager/w;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/facebook/react/views/text/PreparedLayoutTextView$a;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0008\n\u0002\u0008\u0007\n\u0002\u0010\r\n\u0002\u0008\u0006\u0008\u0001\u0018\u00002\u00020\u00012\u00020\u0002:\u0002 !R.\u0010\u000b\u001a\u0004\u0018\u00010\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0006@FX\u0086\u000e\u00a2\u0006\u0012\n\u0004\u0008\u0005\u0010\u0006\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\nR*\u0010\u0013\u001a\u00020\u000c2\u0006\u0010\u0004\u001a\u00020\u000c8\u0006@FX\u0086\u000e\u00a2\u0006\u0012\n\u0004\u0008\r\u0010\u000e\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012R$\u0010\u001b\u001a\u0004\u0018\u00010\u00148\u0006@\u0006X\u0087\u000e\u00a2\u0006\u0012\n\u0004\u0008\u0015\u0010\u0016\u001a\u0004\u0008\u0017\u0010\u0018\"\u0004\u0008\u0019\u0010\u001aR\u0013\u0010\u001f\u001a\u0004\u0018\u00010\u001c8G\u00a2\u0006\u0006\u001a\u0004\u0008\u001d\u0010\u001e\u00a8\u0006\""
    }
    d2 = {
        "Lcom/facebook/react/views/text/PreparedLayoutTextView;",
        "Landroid/view/ViewGroup;",
        "Lcom/facebook/react/uimanager/w;",
        "Lcom/facebook/react/views/text/PreparedLayout;",
        "value",
        "i",
        "Lcom/facebook/react/views/text/PreparedLayout;",
        "getPreparedLayout",
        "()Lcom/facebook/react/views/text/PreparedLayout;",
        "setPreparedLayout",
        "(Lcom/facebook/react/views/text/PreparedLayout;)V",
        "preparedLayout",
        "Llq/j0;",
        "v",
        "Llq/j0;",
        "getOverflow",
        "()Llq/j0;",
        "setOverflow",
        "(Llq/j0;)V",
        "overflow",
        "",
        "w",
        "Ljava/lang/Integer;",
        "getSelectionColor",
        "()Ljava/lang/Integer;",
        "setSelectionColor",
        "(Ljava/lang/Integer;)V",
        "selectionColor",
        "",
        "getText",
        "()Ljava/lang/CharSequence;",
        "text",
        "a",
        "br/a",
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

.annotation build Lmo/a;
.end annotation


# static fields
.field public static final x:Landroid/graphics/Paint;


# instance fields
.field public d:Ljava/lang/Object;

.field public e:Lbr/a;

.field public i:Lcom/facebook/react/views/text/PreparedLayout;

.field public v:Llq/j0;

.field public w:Ljava/lang/Integer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    sput-object v0, Lcom/facebook/react/views/text/PreparedLayoutTextView;->x:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/facebook/react/views/text/PreparedLayoutTextView;->e:Lbr/a;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final b(IILjava/lang/Class;)Ljava/lang/Object;
    .locals 7

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    iget-object v1, p0, Lcom/facebook/react/views/text/PreparedLayoutTextView;->i:Lcom/facebook/react/views/text/PreparedLayout;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget v1, v1, Lcom/facebook/react/views/text/PreparedLayout;->c:F

    invoke-static {v1}, Ln8/e0;->I(F)I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    add-int/2addr v0, v1

    sub-int/2addr p2, v0

    iget-object v0, p0, Lcom/facebook/react/views/text/PreparedLayoutTextView;->i:Lcom/facebook/react/views/text/PreparedLayout;

    const/4 v1, 0x1

    const/4 v3, -0x1

    if-eqz v0, :cond_6

    iget-object v0, v0, Lcom/facebook/react/views/text/PreparedLayout;->a:Landroid/text/Layout;

    invoke-virtual {v0, p2}, Landroid/text/Layout;->getLineForVertical(I)I

    move-result p2

    invoke-virtual {v0}, Landroid/text/Layout;->getAlignment()Landroid/text/Layout$Alignment;

    move-result-object v4

    sget-object v5, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    if-ne v4, v5, :cond_1

    invoke-virtual {v0, p2}, Landroid/text/Layout;->getLineLeft(I)F

    move-result v2

    invoke-virtual {v0, p2}, Landroid/text/Layout;->getLineRight(I)F

    move-result v4

    goto :goto_3

    :cond_1
    invoke-virtual {v0, p2}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v4

    if-ne v4, v3, :cond_2

    move v2, v1

    :cond_2
    if-eqz v2, :cond_3

    invoke-virtual {v0}, Landroid/text/Layout;->getWidth()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0, p2}, Landroid/text/Layout;->getLineMax(I)F

    move-result v5

    sub-float/2addr v4, v5

    goto :goto_1

    :cond_3
    invoke-virtual {v0, p2}, Landroid/text/Layout;->getParagraphLeft(I)I

    move-result v4

    int-to-float v4, v4

    :goto_1
    if-eqz v2, :cond_4

    invoke-virtual {v0, p2}, Landroid/text/Layout;->getParagraphRight(I)I

    move-result v2

    int-to-float v2, v2

    goto :goto_2

    :cond_4
    invoke-virtual {v0, p2}, Landroid/text/Layout;->getLineMax(I)F

    move-result v2

    :goto_2
    move v6, v4

    move v4, v2

    move v2, v6

    :goto_3
    int-to-float p1, p1

    cmpg-float v2, p1, v2

    if-ltz v2, :cond_6

    cmpl-float v2, p1, v4

    if-lez v2, :cond_5

    goto :goto_4

    :cond_5
    :try_start_0
    invoke-virtual {v0, p2, p1}, Landroid/text/Layout;->getOffsetForHorizontal(IF)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_6
    :goto_4
    const/4 p1, 0x0

    if-gez v3, :cond_7

    goto :goto_a

    :cond_7
    invoke-virtual {p0}, Lcom/facebook/react/views/text/PreparedLayoutTextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    instance-of v0, p2, Landroid/text/Spanned;

    if-eqz v0, :cond_8

    check-cast p2, Landroid/text/Spanned;

    goto :goto_5

    :cond_8
    move-object p2, p1

    :goto_5
    if-nez p2, :cond_9

    goto :goto_a

    :cond_9
    invoke-interface {p2, v3, v3, p3}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p3

    invoke-static {p3}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;)V

    array-length v0, p3

    if-nez v0, :cond_a

    goto :goto_a

    :cond_a
    array-length v0, p3

    const/4 v2, 0x2

    if-gt v0, v2, :cond_11

    invoke-static {p3}, Lkotlin/jvm/internal/k;->n([Ljava/lang/Object;)Landroidx/core/view/m1;

    move-result-object p3

    :cond_b
    invoke-virtual {p3}, Landroidx/core/view/m1;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-virtual {p3}, Landroidx/core/view/m1;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p2, v0}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result v2

    and-int/lit8 v4, v2, 0x12

    if-nez v4, :cond_d

    and-int/lit8 v5, v2, 0x11

    if-eqz v5, :cond_c

    goto :goto_6

    :cond_c
    invoke-interface {p2, v0}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v5

    add-int/2addr v5, v1

    goto :goto_7

    :cond_d
    :goto_6
    invoke-interface {p2, v0}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v5

    :goto_7
    if-nez v4, :cond_f

    and-int/lit8 v2, v2, 0x22

    if-eqz v2, :cond_e

    goto :goto_8

    :cond_e
    invoke-interface {p2, v0}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v2

    sub-int/2addr v2, v1

    goto :goto_9

    :cond_f
    :goto_8
    invoke-interface {p2, v0}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v2

    :goto_9
    if-lt v3, v5, :cond_b

    if-gt v3, v2, :cond_b

    return-object v0

    :cond_10
    :goto_a
    return-object p1

    :cond_11
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Check failed."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final dispatchHoverEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    const-string v0, "event"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchHoverEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    const-string v0, "event"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Landroidx/core/view/f1;->e(Landroid/view/View;)Landroidx/core/view/b;

    move-result-object v0

    instance-of v1, v0, Lbr/h;

    if-eqz v1, :cond_0

    check-cast v0, Lbr/h;

    invoke-virtual {v0, p1}, Landroidx/customview/widget/b;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_1

    :goto_0
    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public final getOverflow()Llq/j0;
    .locals 1

    iget-object v0, p0, Lcom/facebook/react/views/text/PreparedLayoutTextView;->v:Llq/j0;

    return-object v0
.end method

.method public final getPreparedLayout()Lcom/facebook/react/views/text/PreparedLayout;
    .locals 1

    iget-object v0, p0, Lcom/facebook/react/views/text/PreparedLayoutTextView;->i:Lcom/facebook/react/views/text/PreparedLayout;

    return-object v0
.end method

.method public final getSelectionColor()Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lcom/facebook/react/views/text/PreparedLayoutTextView;->w:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getText()Ljava/lang/CharSequence;
    .locals 1
    .annotation build Lmo/a;
    .end annotation

    iget-object v0, p0, Lcom/facebook/react/views/text/PreparedLayoutTextView;->i:Lcom/facebook/react/views/text/PreparedLayout;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/facebook/react/views/text/PreparedLayout;->a:Landroid/text/Layout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/text/Layout;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final hasOverlappingRendering()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/facebook/react/views/text/PreparedLayoutTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {p0, v0}, Lmods/rn/HakeRNHooks;->onPreparedTextDraw(Landroid/view/View;Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/facebook/react/views/text/PreparedLayoutTextView;->v:Llq/j0;

    sget-object v1, Llq/j0;->e:Llq/j0;

    if-eq v0, v1, :cond_0

    invoke-static {p1, p0}, Lcom/facebook/imagepipeline/nativecode/c;->h(Landroid/graphics/Canvas;Landroid/view/View;)V

    :cond_0
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/facebook/react/views/text/PreparedLayoutTextView;->i:Lcom/facebook/react/views/text/PreparedLayout;

    if-eqz v2, :cond_1

    iget v2, v2, Lcom/facebook/react/views/text/PreparedLayout;->c:F

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    add-float/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v0, p0, Lcom/facebook/react/views/text/PreparedLayoutTextView;->i:Lcom/facebook/react/views/text/PreparedLayout;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, v0, Lcom/facebook/react/views/text/PreparedLayout;->a:Landroid/text/Layout;

    goto :goto_1

    :cond_2
    move-object v0, v1

    :goto_1
    if-eqz v0, :cond_e

    iget-object v2, p0, Lcom/facebook/react/views/text/PreparedLayoutTextView;->e:Lbr/a;

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/facebook/react/views/text/PreparedLayoutTextView;->w:Ljava/lang/Integer;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_2

    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2}, La/a;->x(Landroid/content/Context;)I

    move-result v2

    :goto_2
    sget-object v3, Lcom/facebook/react/views/text/PreparedLayoutTextView;->x:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    :cond_4
    invoke-virtual {p0}, Lcom/facebook/react/views/text/PreparedLayoutTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    instance-of v3, v2, Landroid/text/Spanned;

    if-eqz v3, :cond_5

    check-cast v2, Landroid/text/Spanned;

    goto :goto_3

    :cond_5
    move-object v2, v1

    :goto_3
    const/4 v3, 0x0

    if-eqz v2, :cond_6

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v4

    const-class v5, Lcr/d;

    invoke-interface {v2, v3, v4, v5}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Lcr/d;

    if-nez v4, :cond_7

    :cond_6
    new-array v4, v3, [Lcr/d;

    :cond_7
    if-eqz v2, :cond_9

    array-length v5, v4

    if-gtz v5, :cond_8

    goto :goto_4

    :cond_8
    aget-object p1, v4, v3

    invoke-interface {v2, v1}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    invoke-interface {v2, v1}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    throw v1

    :cond_9
    :goto_4
    new-instance v5, Lcom/facebook/react/views/text/a;

    invoke-direct {v5, v0, p1, p0}, Lcom/facebook/react/views/text/a;-><init>(Landroid/text/Layout;Landroid/graphics/Canvas;Lcom/facebook/react/views/text/PreparedLayoutTextView;)V

    sget p1, Lcr/t;->i:I

    invoke-virtual {v0}, Landroid/text/Layout;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    instance-of v6, p1, Landroid/text/Spanned;

    if-eqz v6, :cond_a

    check-cast p1, Landroid/text/Spanned;

    goto :goto_5

    :cond_a
    move-object p1, v1

    :goto_5
    invoke-static {p1}, Lay/p;->j0(Landroid/text/Spanned;)Lcr/t;

    move-result-object p1

    if-eqz p1, :cond_b

    invoke-virtual {v0}, Landroid/text/Layout;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    const-string v6, "getPaint(...)"

    invoke-static {v0, v6}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0, v5}, Lcr/t;->a(Landroid/text/TextPaint;Ljava/lang/Runnable;)Z

    move-result p1

    if-nez p1, :cond_c

    :cond_b
    invoke-virtual {v5}, Lcom/facebook/react/views/text/a;->run()V

    :cond_c
    if-eqz v2, :cond_e

    array-length p1, v4

    if-gtz p1, :cond_d

    goto :goto_6

    :cond_d
    aget-object p1, v4, v3

    invoke-interface {v2, v1}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    invoke-interface {v2, v1}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    throw v1

    :cond_e
    :goto_6
    return-void
.end method

.method public final onFocusChanged(ZILandroid/graphics/Rect;)V
    .locals 2

    iget-object v0, p0, Lcom/facebook/react/views/text/PreparedLayoutTextView;->d:Ljava/lang/Object;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/facebook/react/views/text/PreparedLayoutTextView;->a()V

    :cond_0
    invoke-super {p0, p1, p2, p3}, Landroid/view/View;->onFocusChanged(ZILandroid/graphics/Rect;)V

    invoke-static {p0}, Landroidx/core/view/f1;->e(Landroid/view/View;)Landroidx/core/view/b;

    move-result-object v0

    if-eqz v0, :cond_1

    instance-of v1, v0, Lbr/h;

    if-eqz v1, :cond_1

    check-cast v0, Lbr/h;

    invoke-virtual {v0, p1, p2, p3}, Landroidx/customview/widget/b;->onFocusChanged(ZILandroid/graphics/Rect;)V

    :cond_1
    return-void
.end method

.method public final onLayout(ZIIII)V
    .locals 0

    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    const-string v0, "event"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/facebook/react/views/text/PreparedLayoutTextView;->d:Ljava/lang/Object;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/facebook/react/views/text/PreparedLayoutTextView;->a()V

    const/4 p1, 0x0

    return p1

    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    const-class v3, Landroid/text/style/ClickableSpan;

    invoke-virtual {p0, v1, v2, v3}, Lcom/facebook/react/views/text/PreparedLayoutTextView;->b(IILjava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/text/style/ClickableSpan;

    if-nez v1, :cond_2

    invoke-virtual {p0}, Lcom/facebook/react/views/text/PreparedLayoutTextView;->a()V

    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_2
    const/4 p1, 0x1

    if-ne v0, p1, :cond_3

    invoke-virtual {p0}, Lcom/facebook/react/views/text/PreparedLayoutTextView;->a()V

    instance-of v0, v1, Lcr/k;

    if-nez v0, :cond_3

    invoke-virtual {v1, p0}, Landroid/text/style/ClickableSpan;->onClick(Landroid/view/View;)V

    :cond_3
    return p1

    :cond_4
    :goto_0
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public final reactTagForTouch(FF)I
    .locals 1

    invoke-static {p1}, Ln8/e0;->I(F)I

    move-result p1

    invoke-static {p2}, Ln8/e0;->I(F)I

    move-result p2

    const-class v0, Lcr/j;

    invoke-virtual {p0, p1, p2, v0}, Lcom/facebook/react/views/text/PreparedLayoutTextView;->b(IILjava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcr/j;

    if-eqz p1, :cond_1

    iget p1, p1, Lcr/j;->d:I

    iget-object p2, p0, Lcom/facebook/react/views/text/PreparedLayoutTextView;->i:Lcom/facebook/react/views/text/PreparedLayout;

    if-eqz p2, :cond_0

    iget-object p2, p2, Lcom/facebook/react/views/text/PreparedLayout;->d:[I

    aget p1, p2, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result p1

    return p1
.end method

.method public final setOverflow(Llq/j0;)V
    .locals 1

    const-string v0, "value"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/facebook/react/views/text/PreparedLayoutTextView;->v:Llq/j0;

    if-eq v0, p1, :cond_0

    iput-object p1, p0, Lcom/facebook/react/views/text/PreparedLayoutTextView;->v:Llq/j0;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setPreparedLayout(Lcom/facebook/react/views/text/PreparedLayout;)V
    .locals 6

    iget-object v0, p0, Lcom/facebook/react/views/text/PreparedLayoutTextView;->i:Lcom/facebook/react/views/text/PreparedLayout;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/facebook/react/views/text/PreparedLayoutTextView;->e:Lbr/a;

    if-eqz v0, :cond_2

    if-eqz p1, :cond_1

    iget-object v1, p1, Lcom/facebook/react/views/text/PreparedLayout;->a:Landroid/text/Layout;

    iget-object v2, p0, Lcom/facebook/react/views/text/PreparedLayoutTextView;->i:Lcom/facebook/react/views/text/PreparedLayout;

    if-eqz v2, :cond_0

    iget-object v2, v2, Lcom/facebook/react/views/text/PreparedLayout;->a:Landroid/text/Layout;

    invoke-virtual {v2}, Landroid/text/Layout;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Landroid/text/Layout;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget v2, v0, Lbr/a;->e:I

    iget v3, v0, Lbr/a;->i:I

    iget-object v0, v0, Lbr/a;->v:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Path;

    invoke-virtual {v1, v2, v3, v0}, Landroid/text/Layout;->getSelectionPath(IILandroid/graphics/Path;)V

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/facebook/react/views/text/PreparedLayoutTextView;->a()V

    :cond_2
    :goto_1
    sget-object v0, Lx40/r;->d:Lx40/r;

    if-eqz p1, :cond_4

    iget-object v1, p1, Lcom/facebook/react/views/text/PreparedLayout;->a:Landroid/text/Layout;

    invoke-virtual {v1}, Landroid/text/Layout;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_4

    instance-of v2, v1, Landroid/text/Spanned;

    if-nez v2, :cond_3

    goto :goto_3

    :cond_3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    :goto_2
    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-ge v2, v3, :cond_4

    move-object v3, v1

    check-cast v3, Landroid/text/Spanned;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v4

    const-class v5, Landroid/text/style/ClickableSpan;

    invoke-interface {v3, v2, v4, v5}, Landroid/text/Spanned;->nextSpanTransition(IILjava/lang/Class;)I

    move-result v4

    invoke-interface {v3, v2, v4, v5}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v2

    const-string v3, "getSpans(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v2}, Lx40/p;->B0(Ljava/util/Collection;[Ljava/lang/Object;)Z

    move v2, v4

    goto :goto_2

    :cond_4
    :goto_3
    iput-object v0, p0, Lcom/facebook/react/views/text/PreparedLayoutTextView;->d:Ljava/lang/Object;

    iput-object p1, p0, Lcom/facebook/react/views/text/PreparedLayoutTextView;->i:Lcom/facebook/react/views/text/PreparedLayout;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_5
    return-void
.end method

.method public final setSelectionColor(Ljava/lang/Integer;)V
    .locals 0

    iput-object p1, p0, Lcom/facebook/react/views/text/PreparedLayoutTextView;->w:Ljava/lang/Integer;

    return-void
.end method
