.class public abstract Lay/p;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final synthetic d:I


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lz/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    return-void
.end method

.method public static final A(Landroid/text/SpannableStringBuilder;)V
    .locals 4

    new-instance v0, Lsh/q3;

    const/4 v1, 0x2

    int-to-float v1, v1

    invoke-static {v1}, Lmv/e;->p(F)I

    move-result v1

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lsh/q3;-><init>(II)V

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    const/16 v2, 0x200b

    invoke-virtual {p0, v2}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    const/4 v2, 0x0

    aget-object v0, v0, v2

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    const/16 v3, 0x21

    invoke-virtual {p0, v0, v1, v2, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_0
    return-void
.end method

.method public static final A0(Le70/e;)Ljava/lang/String;
    .locals 6

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Le70/e;->b()Ljava/lang/String;

    move-result-object v0

    const-string v1, "asString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lg70/m;->a:Ljava/util/HashSet;

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_1

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v5

    if-nez v5, :cond_0

    const/16 v5, 0x5f

    if-eq v4, v5, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v0, v2}, Ljava/lang/String;->codePointAt(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isJavaIdentifierStart(I)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Le70/e;->b()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v1}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    :cond_4
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Le70/e;->b()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v1}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "`"

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x60

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static B(Lxm/b;Landroid/content/Context;Lhd/n;Ljava/lang/String;IILjava/lang/Integer;FFI)V
    .locals 15

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move/from16 v3, p9

    and-int/lit8 v4, v3, 0x20

    if-eqz v4, :cond_0

    const/4 v4, 0x0

    goto :goto_0

    :cond_0
    move-object/from16 v4, p6

    :goto_0
    and-int/lit8 v5, v3, 0x40

    const/4 v6, 0x0

    if-eqz v5, :cond_1

    move v5, v6

    goto :goto_1

    :cond_1
    move/from16 v5, p7

    :goto_1
    and-int/lit16 v3, v3, 0x80

    if-eqz v3, :cond_2

    move v3, v6

    goto :goto_2

    :cond_2
    move/from16 v3, p8

    :goto_2
    const-string v7, "<this>"

    invoke-static {p0, v7}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "rc"

    invoke-static {v1, v7}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "imageUrl"

    invoke-static {v2, v7}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    const/16 v8, 0x200b

    invoke-virtual {p0, v8}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    move-object/from16 v8, p1

    invoke-static {v8, v2}, Lwx/c;->g(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v9

    const/4 v13, 0x0

    const/16 v14, 0x1e

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v9 .. v14}, Lff/h;->a(Landroid/net/Uri;Ljava/lang/Integer;ZZLjava/lang/String;I)Lrm/c;

    move-result-object v2

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    new-instance v9, Lvm/b;

    invoke-direct {v9, v8}, Lvm/b;-><init>(Landroid/content/res/Resources;)V

    sget-object v8, Lum/p;->f:Lum/p;

    iput-object v8, v9, Lvm/b;->l:Lum/o;

    invoke-static {v5}, Lvm/d;->a(F)Lvm/d;

    move-result-object v5

    cmpl-float v6, v3, v6

    if-ltz v6, :cond_3

    const/4 v6, 0x1

    goto :goto_3

    :cond_3
    const/4 v6, 0x0

    :goto_3
    const-string v8, "the padding cannot be < 0"

    invoke-static {v6, v8}, Lzl/j;->b(ZLjava/lang/String;)V

    iput v3, v5, Lvm/d;->g:F

    const/4 v3, 0x2

    iput v3, v5, Lvm/d;->a:I

    iput-object v5, v9, Lvm/b;->q:Lvm/d;

    invoke-virtual {v1}, Lhd/n;->m()Z

    move-result v3

    if-eqz v3, :cond_4

    new-instance v3, Landroid/graphics/PorterDuffColorFilter;

    iget-object v1, v1, Lhd/n;->G:Lel/i;

    invoke-virtual {v1}, Lel/i;->J()I

    move-result v1

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v3, v1, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    iput-object v3, v9, Lvm/b;->m:Landroid/graphics/PorterDuffColorFilter;

    goto :goto_4

    :cond_4
    if-eqz v4, :cond_5

    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v3

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v3, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    iput-object v1, v9, Lvm/b;->m:Landroid/graphics/PorterDuffColorFilter;

    :cond_5
    :goto_4
    invoke-virtual {v9}, Lvm/b;->a()Lvm/a;

    move-result-object v1

    const/4 v6, 0x2

    move-object v0, p0

    move/from16 v4, p4

    move/from16 v5, p5

    move v3, v7

    invoke-virtual/range {v0 .. v6}, Lxm/b;->c(Lvm/a;Lrm/c;IIII)V

    return-void
.end method

.method public static final B0(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)Ljava/lang/String;
    .locals 3

    const-string v0, "lowerRendered"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "upperRendered"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "escape"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p2}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    const-string v0, "Mutable"

    invoke-static {p2, v0}, Lq1/e;->g(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "(Mutable)"

    invoke-static {p2, v1}, Lq1/e;->g(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, p1, p2, v1}, Lay/p;->D0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-string v0, "MutableMap.MutableEntry"

    invoke-virtual {p2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Map.Entry"

    invoke-virtual {p2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "(Mutable)Map.(Mutable)Entry"

    invoke-virtual {p2, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, v0, p1, v1, p2}, Lay/p;->D0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_1

    return-object p2

    :cond_1
    invoke-interface {p3}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Lw0/d;->b(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "Array<"

    invoke-interface {p4, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2}, Lw0/d;->b(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "Array<out "

    invoke-interface {p4, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Lw0/d;->b(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "Array<(out) "

    invoke-interface {p4, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p3, p1, v0, p2}, Lay/p;->D0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public static final C(Ljava/util/List;Lhd/n;Lxm/b;)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lay/p;->K0(Ljava/util/List;Lhd/n;Lxm/b;Z)V

    return-void
.end method

.method public static final C0(Ljava/util/List;)Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Le70/e;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_0

    const-string v2, "."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    invoke-static {v1}, Lay/p;->A0(Le70/e;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final D(Landroid/graphics/Typeface;IILjava/lang/String;Landroid/content/res/AssetManager;)Landroid/graphics/Typeface;
    .locals 1

    const-string v0, "assetManager"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lso/b;

    invoke-direct {v0, p1, p2}, Lso/b;-><init>(II)V

    if-nez p3, :cond_1

    if-nez p0, :cond_0

    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :cond_0
    invoke-virtual {v0, p0}, Lso/b;->a(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-static {p0}, Lmods/rn/HakeRNHooks;->applyCustomFontToTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0

    :cond_1
    sget-object p0, Lso/c;->c:[Ljava/lang/String;

    sget-object p0, Lso/c;->e:Lso/c;

    invoke-virtual {p0, p3, v0, p4}, Lso/c;->a(Ljava/lang/String;Lso/b;Landroid/content/res/AssetManager;)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-static {p0}, Lmods/rn/HakeRNHooks;->applyCustomFontToTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0
.end method

.method public static final D0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "lowerRendered"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "lowerPrefix"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "upperRendered"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "upperPrefix"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "foldedPrefix"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lh80/w;->n0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p2, p3, v0}, Lh80/w;->n0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, "substring(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p1}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p4, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    return-object p1

    :cond_0
    invoke-static {p0, p2}, Lay/p;->O0(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x21

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static final E0(Lv70/x;)Z
    .locals 2

    invoke-virtual {p0}, Lv70/x;->m()Lv70/m0;

    move-result-object v0

    invoke-interface {v0}, Lv70/m0;->b()Lb60/h;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {v0}, Lh70/g;->b(Lb60/k;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Lh70/g;->e(Lb60/k;)Z

    move-result v1

    if-eqz v1, :cond_0

    check-cast v0, Lb60/e;

    invoke-static {v0}, Ll70/d;->g(Lb60/k;)Le70/c;

    move-result-object v0

    sget-object v1, Ly50/n;->h:Le70/c;

    invoke-virtual {v0, v1}, Le70/c;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p0}, Lh70/g;->g(Lv70/x;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lv70/x;->m()Lv70/m0;

    move-result-object p0

    invoke-interface {p0}, Lv70/m0;->b()Lb60/h;

    move-result-object p0

    instance-of v0, p0, Lb60/s0;

    if-eqz v0, :cond_2

    check-cast p0, Lb60/s0;

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_3

    goto :goto_2

    :cond_3
    invoke-static {p0}, La/a;->G(Lb60/s0;)Lv70/x;

    move-result-object p0

    invoke-static {p0}, Lay/p;->E0(Lv70/x;)Z

    move-result p0

    if-eqz p0, :cond_4

    :goto_1
    const/4 p0, 0x1

    return p0

    :cond_4
    :goto_2
    const/4 p0, 0x0

    return p0
.end method

.method public static F0(FIII)F
    .locals 2

    const v0, -0x800001

    cmpl-float v1, p0, v0

    if-nez v1, :cond_0

    return v0

    :cond_0
    if-eqz p1, :cond_3

    const/4 p3, 0x1

    if-eq p1, p3, :cond_2

    const/4 p2, 0x2

    if-eq p1, p2, :cond_1

    return v0

    :cond_1
    return p0

    :cond_2
    int-to-float p1, p2

    :goto_0
    mul-float/2addr p0, p1

    return p0

    :cond_3
    int-to-float p1, p3

    goto :goto_0
.end method

.method public static final H(Lxm/b;ILhd/n;Lkotlin/jvm/functions/Function2;)V
    .locals 10

    sget-object v0, Lzi/a;->a:Lzi/a;

    iget-object v1, p2, Lhd/n;->a:Landroid/content/Context;

    invoke-virtual {v0, v1, p1}, Lzi/a;->d(Landroid/content/Context;I)I

    move-result p1

    iget-object v0, p2, Lhd/n;->z:Landroid/graphics/Paint;

    invoke-static {p1, v0}, Lay/p;->S(ILandroid/graphics/Paint;)F

    move-result v7

    const/4 v8, -0x1

    const/16 v9, 0x9

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p2

    invoke-static/range {v1 .. v9}, Lhd/n;->a(Lhd/n;Lhd/m;ILjava/lang/Long;Ljava/lang/Long;Lhd/l;FII)Lhd/n;

    move-result-object p2

    new-instance v0, Landroid/text/style/AbsoluteSizeSpan;

    invoke-direct {v0, p1}, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    invoke-interface {p3, p0, p2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p2, 0x0

    aget-object p1, p1, p2

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p2

    const/16 p3, 0x21

    invoke-virtual {p0, p1, v0, p2, p3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_0
    return-void
.end method

.method public static final H0(Lcom/facebook/react/bridge/ReactApplicationContext;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ld50/c;)Ljava/lang/Comparable;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    instance-of v4, v3, Lik/a;

    if-eqz v4, :cond_0

    move-object v4, v3

    check-cast v4, Lik/a;

    iget v5, v4, Lik/a;->x:I

    const/high16 v6, -0x80000000

    and-int v7, v5, v6

    if-eqz v7, :cond_0

    sub-int/2addr v5, v6

    iput v5, v4, Lik/a;->x:I

    goto :goto_0

    :cond_0
    new-instance v4, Lik/a;

    invoke-direct {v4, v3}, Ld50/c;-><init>(Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v3, v4, Lik/a;->w:Ljava/lang/Object;

    sget-object v5, Lc50/a;->d:Lc50/a;

    iget v6, v4, Lik/a;->x:I

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-eqz v6, :cond_3

    if-eq v6, v8, :cond_2

    if-ne v6, v7, :cond_1

    iget-object v1, v4, Lik/a;->v:Ljava/io/File;

    iget-object v0, v4, Lik/a;->i:Ljava/lang/String;

    iget-object v2, v4, Lik/a;->e:Ljava/lang/String;

    iget-object v4, v4, Lik/a;->d:Lcom/facebook/react/bridge/ReactApplicationContext;

    :try_start_0
    invoke-static {v3}, Lv90/l;->X(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v6, v1

    move-object v1, v2

    move-object v2, v0

    move-object v0, v4

    goto/16 :goto_4

    :catchall_0
    move-exception v0

    goto/16 :goto_6

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v1, v4, Lik/a;->v:Ljava/io/File;

    iget-object v0, v4, Lik/a;->i:Ljava/lang/String;

    iget-object v2, v4, Lik/a;->e:Ljava/lang/String;

    iget-object v4, v4, Lik/a;->d:Lcom/facebook/react/bridge/ReactApplicationContext;

    :try_start_1
    invoke-static {v3}, Lv90/l;->X(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v6, v1

    move-object v1, v2

    move-object v2, v0

    move-object v0, v4

    goto :goto_2

    :cond_3
    invoke-static {v3}, Lv90/l;->X(Ljava/lang/Object;)V

    new-instance v3, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v6

    const-string v9, "share-media"

    invoke-direct {v3, v6, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    const-wide/32 v11, 0x927c0

    sub-long/2addr v9, v11

    invoke-virtual {v3}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v6

    if-eqz v6, :cond_5

    array-length v11, v6

    const/4 v12, 0x0

    :goto_1
    if-ge v12, v11, :cond_5

    aget-object v13, v6, v12

    invoke-virtual {v13}, Ljava/io/File;->lastModified()J

    move-result-wide v14

    cmp-long v14, v14, v9

    if-gez v14, :cond_4

    invoke-virtual {v13}, Ljava/io/File;->delete()Z

    :cond_4
    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    :cond_5
    new-instance v6, Ljava/io/File;

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, "."

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v9, p2

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v6, v3, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_2
    const-string v3, "video"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    sget-object v3, Log/b;->e:Log/h0;

    iput-object v0, v4, Lik/a;->d:Lcom/facebook/react/bridge/ReactApplicationContext;

    iput-object v1, v4, Lik/a;->e:Ljava/lang/String;

    iput-object v2, v4, Lik/a;->i:Ljava/lang/String;

    iput-object v6, v4, Lik/a;->v:Ljava/io/File;

    iput v8, v4, Lik/a;->x:I

    invoke-virtual {v3, v1, v6, v4}, Log/h0;->a(Ljava/lang/String;Ljava/io/File;Ld50/c;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v5, :cond_6

    goto :goto_3

    :cond_6
    :goto_2
    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object v1, v6

    goto :goto_6

    :cond_7
    iput-object v0, v4, Lik/a;->d:Lcom/facebook/react/bridge/ReactApplicationContext;

    iput-object v1, v4, Lik/a;->e:Ljava/lang/String;

    iput-object v2, v4, Lik/a;->i:Ljava/lang/String;

    iput-object v6, v4, Lik/a;->v:Ljava/io/File;

    iput v7, v4, Lik/a;->x:I

    invoke-static {v0, v1, v6, v4}, Lho/a;->l(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;Lik/a;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v5, :cond_8

    :goto_3
    return-object v5

    :cond_8
    :goto_4
    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    :goto_5
    if-eqz v3, :cond_9

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".file-provider"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v6}, Landroidx/core/content/FileProvider;->d(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;)V

    return-object v0

    :cond_9
    new-instance v0, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Could not stage "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " for "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :goto_6
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    throw v0
.end method

.method public static I(Lnn/d;Lb60/g;Lh60/o;I)Lnn/d;
    .locals 3

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    const-string p3, "<this>"

    invoke-static {p0, p3}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p3, Lw40/i;->i:Lw40/i;

    new-instance v0, La60/f;

    const/16 v1, 0xf

    invoke-direct {v0, p0, v1, p1}, La60/f;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {p3, v0}, Lv90/d;->C(Lw40/i;Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p3

    iget-object v0, p0, Lnn/d;->d:Ljava/lang/Object;

    check-cast v0, Lr60/a;

    if-eqz p2, :cond_1

    new-instance v1, Lcom/discord/nativeapp/modules/ue;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, p2, v2}, Lcom/discord/nativeapp/modules/ue;-><init>(Lnn/d;Lb60/l;Lv60/e;I)V

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lnn/d;->e:Ljava/lang/Object;

    move-object v1, p0

    check-cast v1, Lr60/e;

    :goto_0
    new-instance p0, Lnn/d;

    invoke-direct {p0, v0, v1, p3}, Lnn/d;-><init>(Lr60/a;Lr60/e;Lkotlin/Lazy;)V

    return-object p0
.end method

.method public static final I0(Lb60/k;)Ljava/lang/Class;
    .locals 4

    instance-of v0, p0, Lb60/e;

    if-eqz v0, :cond_1

    invoke-static {p0}, Lh70/g;->b(Lb60/k;)Z

    move-result v0

    if-eqz v0, :cond_1

    move-object v0, p0

    check-cast v0, Lb60/e;

    invoke-static {v0}, Lv50/c2;->j(Lb60/e;)Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    new-instance v1, Lk50/a;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Class object for the class "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Lb60/k;->getName()Le70/e;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " cannot be found (classId="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    check-cast p0, Lb60/h;

    invoke-static {p0}, Ll70/d;->f(Lb60/h;)Le70/b;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x29

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lk50/a;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static final J(Lgo/d;Ltn/b;Ltn/b;Lzl/e;)Ltn/b;
    .locals 0

    const-string p3, "imageRequest"

    invoke-static {p0, p3}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lgo/d;->a:Lgo/b;

    sget-object p3, Lgo/b;->d:Lgo/b;

    if-ne p0, p3, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lgo/b;->e:Lgo/b;

    if-ne p0, p1, :cond_1

    return-object p2

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static final J0(Lv70/x;)Ljava/lang/Class;
    .locals 2

    invoke-virtual {p0}, Lv70/x;->m()Lv70/m0;

    move-result-object v0

    invoke-interface {v0}, Lv70/m0;->b()Lb60/h;

    move-result-object v0

    invoke-static {v0}, Lay/p;->I0(Lb60/k;)Ljava/lang/Class;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p0}, Lv70/w0;->e(Lv70/x;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {p0}, Lh70/g;->h(Lv70/x;)Lv70/b0;

    move-result-object p0

    if-nez p0, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {p0}, Lv70/w0;->e(Lv70/x;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-static {p0}, Ly50/h;->G(Lv70/x;)Z

    move-result p0

    if-nez p0, :cond_3

    :goto_0
    return-object v0

    :cond_3
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static final K(Ljava/lang/Object;Lb60/c;)Ljava/lang/Object;
    .locals 1

    instance-of v0, p1, Lb60/m0;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lb60/v0;

    invoke-static {v0}, Lh70/g;->d(Lb60/v0;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lay/p;->V(Lb60/c;)Lv70/x;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {v0}, Lay/p;->J0(Lv70/x;)Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {v0, p1}, Lay/p;->b0(Ljava/lang/Class;Lb60/c;)Ljava/lang/reflect/Method;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :cond_1
    :goto_0
    return-object p0
.end method

.method public static final K0(Ljava/util/List;Lhd/n;Lxm/b;Z)V
    .locals 49

    move-object/from16 v2, p1

    move-object/from16 v9, p2

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface/range {p0 .. p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    const/4 v12, 0x0

    move v0, v12

    :goto_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_98

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v13, v0, 0x1

    if-ltz v0, :cond_97

    move-object v15, v1

    check-cast v15, Lfa/y;

    invoke-static/range {p0 .. p0}, Lu1/e;->F(Ljava/util/List;)I

    move-result v1

    if-ne v0, v1, :cond_0

    const/16 v16, 0x1

    goto :goto_1

    :cond_0
    move/from16 v16, v12

    :goto_1
    invoke-virtual {v2}, Lhd/n;->d()Landroid/content/Context;

    move-result-object v1

    iget-object v6, v2, Lhd/n;->A:Lhd/m;

    iget-boolean v0, v2, Lhd/n;->J:Z

    iget-boolean v4, v2, Lhd/n;->E:Z

    new-instance v5, Luk/a;

    new-instance v7, Ltk/c;

    invoke-virtual {v2}, Lhd/n;->m()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-virtual {v2}, Lhd/n;->l()Lel/i;

    move-result-object v8

    invoke-virtual {v8}, Lel/i;->J()I

    move-result v8

    :goto_2
    const/16 v17, 0x1

    goto :goto_3

    :cond_1
    invoke-virtual {v2}, Lhd/n;->l()Lel/i;

    move-result-object v8

    invoke-virtual {v8}, Lel/i;->d()I

    move-result v8

    goto :goto_2

    :goto_3
    const/4 v3, 0x4

    invoke-direct {v7, v8, v3, v3, v12}, Ltk/c;-><init>(IIII)V

    invoke-virtual {v2}, Lhd/n;->m()Z

    move-result v8

    if-eqz v8, :cond_2

    move/from16 v18, v12

    const/4 v8, 0x0

    goto :goto_4

    :cond_2
    new-instance v8, Ltk/d;

    invoke-virtual {v2}, Lhd/n;->l()Lel/i;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Lel/i;->m()I

    move-result v14

    move/from16 v18, v12

    invoke-static/range {v17 .. v17}, Lmv/e;->q(I)I

    move-result v12

    invoke-direct {v8, v14, v12}, Ltk/d;-><init>(II)V

    :goto_4
    invoke-direct {v5, v7, v8, v3}, Luk/a;-><init>(Ltk/c;Ltk/d;I)V

    new-instance v12, Landroid/text/style/RelativeSizeSpan;

    const v7, 0x3f59999a    # 0.85f

    invoke-direct {v12, v7}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    new-instance v14, Lhd/e;

    sget-object v7, Lre/a;->y:Lre/a;

    invoke-direct {v14, v1, v7}, Lhd/e;-><init>(Landroid/content/Context;Lre/a;)V

    const v7, 0x7f06013b

    invoke-virtual {v2}, Lhd/n;->l()Lel/i;

    move-result-object v8

    move/from16 v20, v3

    const v3, 0x7f06013c

    invoke-static {v1, v3, v7, v8}, Lfl/c;->g(Landroid/content/Context;IILel/i;)I

    move-result v3

    const v7, 0x7f06013d

    invoke-virtual {v2}, Lhd/n;->l()Lel/i;

    move-result-object v8

    move/from16 v21, v0

    const v0, 0x7f06013e

    invoke-static {v1, v0, v7, v8}, Lfl/c;->g(Landroid/content/Context;IILel/i;)I

    move-result v0

    invoke-virtual {v2}, Lhd/n;->l()Lel/i;

    move-result-object v7

    const v8, 0x7f06023c

    invoke-static {v1, v8, v8, v7}, Lfl/c;->g(Landroid/content/Context;IILel/i;)I

    move-result v7

    move/from16 v22, v3

    const/16 v3, 0x19

    invoke-static {v7, v3}, Lj1/c;->e(II)I

    move-result v23

    invoke-virtual {v2}, Lhd/n;->l()Lel/i;

    move-result-object v7

    invoke-static {v1, v8, v8, v7}, Lfl/c;->g(Landroid/content/Context;IILel/i;)I

    move-result v24

    instance-of v7, v15, Lfa/f;

    const/16 v8, 0x8

    move-object/from16 v25, v1

    const/4 v1, 0x2

    if-eqz v7, :cond_7

    invoke-virtual {v2}, Lhd/n;->j()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "> "

    invoke-virtual {v9, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    check-cast v15, Lfa/f;

    iget-object v0, v15, Lfa/f;->a:Ljava/util/List;

    invoke-static {v0, v2, v9}, Lay/p;->C(Ljava/util/List;Lhd/n;Lxm/b;)V

    goto/16 :goto_6

    :cond_3
    invoke-static/range {v20 .. v20}, Lmv/e;->q(I)I

    move-result v0

    invoke-static {v8}, Lmv/e;->q(I)I

    move-result v3

    new-instance v4, Luk/g;

    invoke-virtual {v2}, Lhd/n;->m()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-virtual {v2}, Lhd/n;->l()Lel/i;

    move-result-object v5

    invoke-virtual {v5}, Lel/i;->J()I

    move-result v5

    goto :goto_5

    :cond_4
    invoke-virtual {v2}, Lhd/n;->l()Lel/i;

    move-result-object v5

    invoke-virtual {v5}, Lel/i;->I()I

    move-result v5

    :goto_5
    invoke-direct {v4, v5, v0, v3}, Luk/g;-><init>(III)V

    invoke-static {v1}, Lmv/e;->q(I)I

    move-result v0

    invoke-static {v0, v9}, Lay/p;->O(ILxm/b;)V

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v14

    check-cast v15, Lfa/f;

    iget-object v15, v15, Lfa/f;->a:Ljava/util/List;

    iget-object v0, v2, Lhd/n;->F:Lhd/l;

    iget v3, v0, Lhd/l;->c:I

    iget v4, v4, Luk/g;->w:I

    add-int/2addr v3, v4

    iget v4, v0, Lhd/l;->a:I

    iget v5, v0, Lhd/l;->b:I

    iget v0, v0, Lhd/l;->d:I

    new-instance v6, Lhd/l;

    invoke-direct {v6, v4, v5, v3, v0}, Lhd/l;-><init>(IIII)V

    const v7, 0x7fffffff

    const/16 v8, 0xf

    move v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v5, v6

    const/4 v6, 0x0

    move/from16 v26, v0

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lhd/n;->a(Lhd/n;Lhd/m;ILjava/lang/Long;Ljava/lang/Long;Lhd/l;FII)Lhd/n;

    move-result-object v1

    move-object v2, v0

    invoke-static {v15, v1, v9}, Lay/p;->C(Ljava/util/List;Lhd/n;Lxm/b;)V

    aget-object v0, v12, v18

    if-eqz v0, :cond_5

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    const v3, 0xc80021

    invoke-virtual {v9, v0, v14, v1, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_5
    invoke-static/range {v26 .. v26}, Lmv/e;->q(I)I

    move-result v0

    invoke-static {v0, v9}, Lay/p;->O(ILxm/b;)V

    :cond_6
    :goto_6
    move-object v0, v9

    move-object/from16 v17, v10

    move-object/from16 v28, v11

    move/from16 v22, v13

    move/from16 v2, v18

    goto/16 :goto_59

    :cond_7
    move/from16 v26, v1

    instance-of v1, v15, Lfa/t;

    const/16 v8, 0x20

    const/4 v7, 0x3

    const/16 v3, 0x21

    if-eqz v1, :cond_b

    invoke-virtual {v2}, Lhd/n;->j()Z

    move-result v0

    if-eqz v0, :cond_a

    filled-new-array {v5, v12, v14}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    check-cast v15, Lfa/t;

    iget-object v4, v15, Lfa/t;->b:Ljava/lang/String;

    const/16 v5, 0xa

    invoke-static {v4, v5, v8}, Lh80/w;->k0(Ljava/lang/String;CC)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_8

    goto :goto_7

    :cond_8
    invoke-static {v9}, Lay/p;->A(Landroid/text/SpannableStringBuilder;)V

    const/16 v5, 0x2060

    invoke-virtual {v9, v5}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    invoke-virtual {v9, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    invoke-virtual {v9, v5}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    invoke-static {v9}, Lay/p;->A(Landroid/text/SpannableStringBuilder;)V

    :goto_7
    move/from16 v4, v18

    :goto_8
    if-ge v4, v7, :cond_6

    aget-object v5, v0, v4

    if-eqz v5, :cond_9

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v6

    invoke-virtual {v9, v5, v1, v6, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_9
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :cond_a
    check-cast v15, Lfa/t;

    invoke-static {v9, v15, v2}, Lhd/d;->a(Lxm/b;Lfa/t;Lhd/n;)V

    goto :goto_6

    :cond_b
    const/16 v28, 0x2060

    instance-of v1, v15, Lfa/f0;

    if-eqz v1, :cond_c

    check-cast v15, Lfa/f0;

    invoke-static {v9, v15, v2}, Landroid/support/v4/media/session/c;->F(Lxm/b;Lfa/f0;Lhd/n;)V

    goto :goto_6

    :cond_c
    instance-of v1, v15, Lfa/j0;

    if-eqz v1, :cond_d

    invoke-virtual {v2}, Lhd/n;->d()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/discord/span/utilities/GGSansItalicSpan;

    invoke-direct {v1, v0}, Lcom/discord/span/utilities/GGSansItalicSpan;-><init>(Landroid/content/Context;)V

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    check-cast v15, Lfa/j0;

    iget-object v4, v15, Lfa/j0;->a:Ljava/util/List;

    invoke-static {v4, v2, v9}, Lay/p;->C(Ljava/util/List;Lhd/n;Lxm/b;)V

    aget-object v0, v0, v18

    if-eqz v0, :cond_6

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    invoke-virtual {v9, v0, v1, v4, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto/16 :goto_6

    :cond_d
    instance-of v1, v15, Lfa/w0;

    const/4 v3, 0x5

    if-eqz v1, :cond_13

    if-nez v4, :cond_e

    new-instance v1, Luk/d;

    new-instance v7, Lgc/a0;

    move-object v0, v15

    check-cast v0, Lfa/w0;

    invoke-direct {v7, v2, v3, v0}, Lgc/a0;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    const/16 v8, 0xfd

    move v0, v3

    const/4 v3, 0x0

    move v6, v4

    const/4 v4, 0x0

    move-object/from16 v16, v5

    const/4 v5, 0x0

    move/from16 v17, v6

    const/4 v6, 0x0

    move-object v0, v10

    move-object v10, v2

    move-object v2, v0

    move/from16 v0, v28

    move-object/from16 v28, v11

    move v11, v0

    move-object/from16 v0, v16

    invoke-direct/range {v1 .. v8}, Luk/d;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;I)V

    move-object/from16 v30, v2

    goto :goto_9

    :cond_e
    move/from16 v0, v28

    move-object/from16 v28, v11

    move v11, v0

    move/from16 v17, v4

    move-object v0, v5

    move-object/from16 v30, v10

    move-object v10, v2

    const/4 v1, 0x0

    :goto_9
    if-nez v17, :cond_f

    new-instance v2, Landroid/text/style/ForegroundColorSpan;

    invoke-virtual {v10}, Lhd/n;->l()Lel/i;

    move-result-object v3

    invoke-virtual {v3}, Lel/i;->U()I

    move-result v3

    invoke-direct {v2, v3}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    goto :goto_a

    :cond_f
    const/4 v2, 0x0

    :goto_a
    filled-new-array {v1, v0, v12, v14, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    check-cast v15, Lfa/w0;

    iget-object v2, v15, Lfa/w0;->a:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_10

    goto :goto_b

    :cond_10
    invoke-static {v9}, Lay/p;->A(Landroid/text/SpannableStringBuilder;)V

    invoke-virtual {v9, v11}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    invoke-virtual {v9, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    invoke-virtual {v9, v11}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    invoke-static {v9}, Lay/p;->A(Landroid/text/SpannableStringBuilder;)V

    :goto_b
    move/from16 v2, v18

    const/4 v11, 0x5

    :goto_c
    if-ge v2, v11, :cond_12

    aget-object v3, v0, v2

    if-eqz v3, :cond_11

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    const/16 v12, 0x21

    invoke-virtual {v9, v3, v1, v4, v12}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_d

    :cond_11
    const/16 v12, 0x21

    :goto_d
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_12
    move-object v0, v9

    move/from16 v22, v13

    move/from16 v2, v18

    move-object/from16 v17, v30

    goto/16 :goto_59

    :cond_13
    move-object/from16 v30, v10

    move-object/from16 v28, v11

    const/16 v12, 0x21

    move-object v10, v2

    move v11, v3

    instance-of v1, v15, Lfa/c1;

    const-string v14, "\n"

    if-nez v1, :cond_14

    instance-of v1, v15, Lfa/g4;

    if-eqz v1, :cond_15

    :cond_14
    move-object v0, v9

    move/from16 v22, v13

    move/from16 v2, v18

    move-object/from16 v17, v30

    goto/16 :goto_58

    :cond_15
    instance-of v1, v15, Lfa/f1;

    const/4 v2, 0x6

    if-eqz v1, :cond_26

    iget-object v0, v10, Lhd/n;->f:Lkotlin/jvm/functions/Function1;

    invoke-interface {v0, v15}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lhd/i;

    check-cast v15, Lfa/f1;

    iget-object v0, v15, Lfa/f1;->c:Ljava/lang/Integer;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_e

    :cond_16
    iget v0, v11, Lhd/i;->b:I

    :goto_e
    iget-object v1, v15, Lfa/f1;->f:Ljava/lang/Boolean;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    iget-object v4, v15, Lfa/f1;->d:Lab/c;

    invoke-static {v4}, Lk40/h;->Y(Lab/c;)Lab/c;

    move-result-object v6

    if-eqz v1, :cond_17

    const/4 v4, 0x0

    goto :goto_f

    :cond_17
    move-object v4, v6

    :goto_f
    new-instance v31, Luk/d;

    if-eqz v4, :cond_18

    iget v5, v4, Lab/c;->a:I

    goto :goto_10

    :cond_18
    move v5, v0

    :goto_10
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v32

    if-eqz v4, :cond_19

    iget-object v5, v4, Lab/c;->b:Ljava/lang/Integer;

    move-object/from16 v33, v5

    goto :goto_11

    :cond_19
    const/16 v33, 0x0

    :goto_11
    if-eqz v4, :cond_1a

    iget-object v4, v4, Lab/c;->c:Ljava/lang/Integer;

    move-object/from16 v34, v4

    goto :goto_12

    :cond_1a
    const/16 v34, 0x0

    :goto_12
    iget-boolean v4, v10, Lhd/n;->u:Z

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v35

    new-instance v4, Lhd/r;

    invoke-direct {v4, v15, v10}, Lhd/r;-><init>(Lfa/f1;Lhd/n;)V

    new-instance v5, Lhd/r;

    invoke-direct {v5, v10, v15}, Lhd/r;-><init>(Lhd/n;Lfa/f1;)V

    const/16 v38, 0x81

    move-object/from16 v36, v4

    move-object/from16 v37, v5

    invoke-direct/range {v31 .. v38}, Luk/d;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;I)V

    move-object/from16 v4, v31

    iget-object v5, v11, Lhd/i;->c:Lhd/h;

    if-eqz v5, :cond_1e

    invoke-virtual {v5}, Lhd/h;->b()Ljava/lang/Integer;

    move-result-object v12

    if-eqz v12, :cond_1b

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    goto :goto_13

    :cond_1b
    move/from16 v12, v18

    :goto_13
    invoke-virtual {v5}, Lhd/h;->a()Ljava/lang/Integer;

    move-result-object v14

    if-eqz v14, :cond_1c

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    goto :goto_14

    :cond_1c
    move/from16 v14, v18

    :goto_14
    new-instance v7, Luk/a;

    new-instance v8, Ltk/c;

    move/from16 v17, v0

    move/from16 v16, v1

    move/from16 v0, v18

    move/from16 v1, v20

    invoke-direct {v8, v12, v14, v1, v0}, Ltk/c;-><init>(IIII)V

    const/4 v0, 0x0

    invoke-direct {v7, v8, v0, v2}, Luk/a;-><init>(Ltk/c;Ltk/d;I)V

    invoke-virtual {v5}, Lhd/h;->c()Ljava/lang/Boolean;

    move-result-object v0

    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_15

    :cond_1d
    const/4 v0, 0x0

    :goto_15
    move v12, v0

    goto :goto_16

    :cond_1e
    move/from16 v17, v0

    move/from16 v16, v1

    const/4 v7, 0x0

    const/4 v12, 0x0

    :goto_16
    invoke-virtual {v15}, Lfa/f1;->f()Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    sget-object v0, Lre/a;->L:Lre/a;

    goto :goto_17

    :cond_1f
    invoke-virtual {v11}, Lhd/i;->a()Lre/a;

    move-result-object v0

    :goto_17
    new-instance v1, Lhd/e;

    invoke-virtual {v10}, Lhd/n;->d()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lhd/e;-><init>(Landroid/content/Context;Lre/a;)V

    filled-new-array {v4, v1, v7}, [Ljava/lang/Object;

    move-result-object v14

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    invoke-virtual {v15}, Lfa/f1;->d()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_20

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move v5, v0

    goto :goto_18

    :cond_20
    move/from16 v5, v17

    :goto_18
    invoke-virtual {v10}, Lhd/n;->j()Z

    move-result v2

    move-object v0, v9

    move/from16 v1, v16

    move/from16 v4, v22

    move-object/from16 v3, v25

    invoke-static/range {v0 .. v6}, Lay/p;->q0(Lxm/b;ZZLandroid/content/Context;IILab/c;)V

    move-object v1, v3

    const/16 v2, 0x20

    if-eqz v12, :cond_21

    invoke-virtual {v0, v2}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    :cond_21
    invoke-virtual {v10}, Lhd/n;->b()F

    move-result v3

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lay/p;->a0(FLjava/lang/String;)I

    move-result v4

    invoke-virtual {v11}, Lhd/i;->b()Ldj/a;

    move-result-object v3

    if-eqz v3, :cond_22

    invoke-static {v3, v1}, Lv90/l;->z(Ldj/a;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    iget v5, v11, Lhd/i;->b:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v8, 0x0

    const/16 v9, 0xc0

    move v5, v7

    const/4 v7, 0x0

    move v11, v5

    move v5, v4

    move-object/from16 v16, v10

    move v10, v2

    move-object/from16 v2, v16

    move/from16 v16, v12

    const/4 v12, 0x3

    invoke-static/range {v0 .. v9}, Lay/p;->B(Lxm/b;Landroid/content/Context;Lhd/n;Ljava/lang/String;IILjava/lang/Integer;FFI)V

    move-object v9, v0

    invoke-virtual {v9, v10}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    goto :goto_19

    :cond_22
    move-object v9, v0

    move v10, v2

    move v11, v7

    move/from16 v16, v12

    const/4 v12, 0x3

    :goto_19
    const v7, -0x40000001    # -1.9999999f

    const/16 v8, 0xf

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lhd/n;->a(Lhd/n;Lhd/m;ILjava/lang/Long;Ljava/lang/Long;Lhd/l;FII)Lhd/n;

    move-result-object v1

    move-object v3, v0

    invoke-virtual {v15}, Lfa/f1;->e()Ljava/util/List;

    move-result-object v0

    invoke-static {v0, v1, v9}, Lay/p;->C(Ljava/util/List;Lhd/n;Lxm/b;)V

    if-eqz v16, :cond_23

    invoke-virtual {v9, v10}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    :cond_23
    const/4 v0, 0x0

    :goto_1a
    if-ge v0, v12, :cond_25

    aget-object v1, v14, v0

    if-eqz v1, :cond_24

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    const v4, 0x960021

    invoke-virtual {v9, v1, v11, v2, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_24
    add-int/lit8 v0, v0, 0x1

    goto :goto_1a

    :cond_25
    move-object v0, v9

    move/from16 v22, v13

    move-object/from16 v17, v30

    :goto_1b
    const/4 v2, 0x0

    goto/16 :goto_59

    :cond_26
    move-object v3, v10

    move/from16 v32, v12

    move/from16 v1, v20

    move/from16 v4, v22

    move v12, v7

    move v10, v8

    instance-of v5, v15, Lfa/d4;

    const/16 v7, 0x1c

    const/16 v8, 0x2069

    const/16 v1, 0x2068

    if-eqz v5, :cond_4f

    invoke-virtual {v9, v1}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    new-instance v14, Lhd/e;

    invoke-virtual {v3}, Lhd/n;->d()Landroid/content/Context;

    move-result-object v1

    sget-object v5, Lre/a;->M:Lre/a;

    invoke-direct {v14, v1, v5}, Lhd/e;-><init>(Landroid/content/Context;Lre/a;)V

    move-object v1, v15

    check-cast v1, Lfa/d4;

    instance-of v5, v1, Lfa/s5;

    if-eqz v5, :cond_35

    new-instance v5, Luk/d;

    new-instance v7, Lhd/q;

    invoke-direct {v7, v3, v1, v12}, Lhd/q;-><init>(Lhd/n;Lfa/d4;I)V

    move v1, v8

    const/16 v8, 0xfd

    const/4 v3, 0x0

    move/from16 v22, v4

    const/4 v4, 0x0

    move v6, v1

    move-object v1, v5

    const/4 v5, 0x0

    move v10, v6

    const/4 v6, 0x0

    move v11, v2

    move-object/from16 v2, v30

    const/4 v9, 0x4

    const/16 v12, 0x19

    invoke-direct/range {v1 .. v8}, Luk/d;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;I)V

    check-cast v15, Lfa/s5;

    invoke-virtual {v15}, Lfa/s5;->e()I

    move-result v5

    invoke-virtual {v15}, Lfa/s5;->f()Lab/c;

    move-result-object v2

    invoke-static {v2}, Lk40/h;->Y(Lab/c;)Lab/c;

    move-result-object v6

    invoke-virtual/range {p1 .. p1}, Lhd/n;->h()Z

    move-result v2

    if-eqz v2, :cond_27

    if-lez v5, :cond_27

    move/from16 v3, v17

    goto :goto_1c

    :cond_27
    const/4 v3, 0x0

    :goto_1c
    invoke-virtual/range {p1 .. p1}, Lhd/n;->i()Z

    move-result v2

    if-eqz v2, :cond_28

    if-lez v5, :cond_28

    goto :goto_1d

    :cond_28
    const/16 v17, 0x0

    :goto_1d
    invoke-virtual {v15}, Lfa/s5;->g()Lcom/discord/primitives/UserId;

    move-result-object v2

    if-nez v2, :cond_29

    const/4 v2, 0x0

    goto :goto_1e

    :cond_29
    invoke-virtual {v2}, Lcom/discord/primitives/UserId;->d()J

    move-result-wide v7

    const-wide v9, 0xf00804592c440beL

    invoke-static {v7, v8, v9, v10}, Lcom/discord/primitives/UserId;->b(JJ)Z

    move-result v2

    :goto_1e
    if-eqz v2, :cond_2a

    move-object/from16 v10, p1

    move/from16 v4, v23

    goto :goto_20

    :cond_2a
    if-eqz v17, :cond_2c

    if-eqz v6, :cond_2b

    iget v4, v6, Lab/c;->a:I

    goto :goto_1f

    :cond_2b
    move v4, v5

    :goto_1f
    invoke-static {v4, v12}, Lj1/c;->e(II)I

    move-result v4

    move-object/from16 v10, p1

    goto :goto_20

    :cond_2c
    move-object/from16 v10, p1

    move/from16 v4, v22

    :goto_20
    invoke-static {v10, v4}, Lay/p;->p0(Lhd/n;I)Luk/a;

    move-result-object v7

    if-eqz v17, :cond_2f

    if-nez v2, :cond_2f

    if-eqz v6, :cond_2d

    iget-object v8, v6, Lab/c;->b:Ljava/lang/Integer;

    goto :goto_21

    :cond_2d
    const/4 v8, 0x0

    :goto_21
    if-eqz v8, :cond_2f

    iget v0, v6, Lab/c;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v2, v6, Lab/c;->b:Ljava/lang/Integer;

    filled-new-array {v0, v2}, [Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lu1/e;->T([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v2, v6, Lab/c;->c:Ljava/lang/Integer;

    if-eqz v2, :cond_2e

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2e
    new-instance v2, Lgc/d;

    invoke-static {v0}, Lx40/p;->A1(Ljava/util/Collection;)[I

    move-result-object v0

    invoke-direct {v2, v0}, Lgc/d;-><init>([I)V

    goto :goto_23

    :cond_2f
    if-eqz v2, :cond_30

    move/from16 v0, v24

    goto :goto_22

    :cond_30
    if-eqz v17, :cond_31

    const/16 v0, 0xff

    invoke-static {v5, v0}, Lj1/c;->e(II)I

    move-result v0

    :cond_31
    :goto_22
    new-instance v2, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v2, v0}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    :goto_23
    filled-new-array {v14, v1, v7, v2}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual/range {p2 .. p2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v8

    invoke-virtual {v10}, Lhd/n;->j()Z

    move-result v2

    move-object/from16 v0, p2

    move v1, v3

    move-object/from16 v3, v25

    invoke-static/range {v0 .. v6}, Lay/p;->q0(Lxm/b;ZZLandroid/content/Context;IILab/c;)V

    move-object v9, v0

    invoke-virtual {v15}, Lfa/s5;->d()Ljava/util/List;

    move-result-object v0

    const/4 v4, 0x0

    invoke-static {v0, v10, v4, v11}, Lay/p;->M0(Ljava/util/List;Lhd/n;Lxm/b;I)Lxm/b;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    const/4 v0, 0x0

    :goto_24
    const/4 v1, 0x4

    if-ge v0, v1, :cond_33

    aget-object v1, v7, v0

    if-eqz v1, :cond_32

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    const/16 v3, 0x21

    invoke-virtual {v9, v1, v8, v2, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_25

    :cond_32
    const/16 v3, 0x21

    :goto_25
    add-int/lit8 v0, v0, 0x1

    goto :goto_24

    :cond_33
    move-object v3, v9

    move-object v9, v10

    move/from16 v22, v13

    :goto_26
    move-object/from16 v17, v30

    :cond_34
    :goto_27
    const/16 v10, 0x2069

    goto/16 :goto_33

    :cond_35
    move/from16 v22, v4

    move v4, v2

    move-object v2, v3

    move/from16 v3, v32

    instance-of v5, v1, Lfa/l;

    if-eqz v5, :cond_3a

    new-instance v4, Luk/d;

    new-instance v6, Lhd/q;

    const/4 v10, 0x4

    invoke-direct {v6, v2, v1, v10}, Lhd/q;-><init>(Lhd/n;Lfa/d4;I)V

    new-instance v7, Lhd/q;

    invoke-direct {v7, v2, v1, v11}, Lhd/q;-><init>(Lhd/n;Lfa/d4;I)V

    const/16 v8, 0xbd

    move/from16 v32, v3

    const/4 v3, 0x0

    move-object v1, v4

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v11, v2

    move/from16 v10, v22

    move-object/from16 v12, v25

    move-object/from16 v2, v30

    move/from16 v22, v13

    move/from16 v13, v32

    invoke-direct/range {v1 .. v8}, Luk/d;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;I)V

    invoke-static {v11, v10}, Lay/p;->p0(Lhd/n;I)Luk/a;

    move-result-object v2

    new-instance v3, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v3, v0}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    filled-new-array {v14, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v14

    check-cast v15, Lfa/l;

    invoke-virtual {v15}, Lfa/l;->e()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_36

    invoke-static {v0, v11, v9}, Lay/p;->C(Ljava/util/List;Lhd/n;Lxm/b;)V

    const-string v0, "_caret"

    invoke-virtual {v11}, Lhd/n;->b()F

    move-result v1

    invoke-static {v1, v0}, Lay/p;->a0(FLjava/lang/String;)I

    move-result v4

    sget-object v0, Ldj/a;->P:Ldj/a;

    invoke-static {v0, v12}, Lv90/l;->z(Ldj/a;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3}, Landroid/text/style/ForegroundColorSpan;->getForegroundColor()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v8, 0x0

    const/16 v9, 0xc0

    const/4 v7, 0x0

    move v5, v4

    move-object v3, v0

    move-object v2, v11

    move-object v1, v12

    const/4 v11, 0x4

    move-object/from16 v0, p2

    invoke-static/range {v0 .. v9}, Lay/p;->B(Lxm/b;Landroid/content/Context;Lhd/n;Ljava/lang/String;IILjava/lang/Integer;FFI)V

    move-object v9, v2

    move-object v2, v0

    goto :goto_28

    :cond_36
    move-object v2, v9

    move-object v9, v11

    const/4 v11, 0x4

    :goto_28
    invoke-virtual {v15}, Lfa/l;->d()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_37

    invoke-static {v0, v9, v2}, Lay/p;->C(Ljava/util/List;Lhd/n;Lxm/b;)V

    :cond_37
    const/4 v0, 0x0

    :goto_29
    if-ge v0, v11, :cond_39

    aget-object v1, v10, v0

    if-eqz v1, :cond_38

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    invoke-virtual {v2, v1, v14, v3, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_38
    add-int/lit8 v0, v0, 0x1

    goto :goto_29

    :cond_39
    move-object v3, v2

    goto/16 :goto_26

    :cond_3a
    move-object v11, v9

    move-object v9, v2

    move-object v2, v11

    move/from16 v32, v10

    move/from16 v10, v22

    const/4 v11, 0x4

    move/from16 v22, v13

    move v13, v3

    move-object/from16 v3, v25

    instance-of v5, v1, Lfa/c;

    if-eqz v5, :cond_3f

    new-instance v5, Luk/d;

    new-instance v6, Lhd/q;

    invoke-direct {v6, v9, v1, v4}, Lhd/q;-><init>(Lhd/n;Lfa/d4;I)V

    new-instance v7, Lhd/q;

    const/4 v4, 0x7

    invoke-direct {v7, v9, v1, v4}, Lhd/q;-><init>(Lhd/n;Lfa/d4;I)V

    const/16 v8, 0xbd

    move-object v1, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v25, v1

    move-object v1, v5

    const/4 v5, 0x0

    move-object/from16 v12, v25

    move-object/from16 v2, v30

    move/from16 v13, v32

    invoke-direct/range {v1 .. v8}, Luk/d;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;I)V

    move-object/from16 v16, v2

    invoke-static {v9, v10}, Lay/p;->p0(Lhd/n;I)Luk/a;

    move-result-object v2

    new-instance v3, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v3, v0}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    filled-new-array {v14, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v10

    invoke-virtual/range {p2 .. p2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v14

    invoke-virtual {v9}, Lhd/n;->b()F

    move-result v0

    const/4 v4, 0x0

    invoke-static {v0, v4}, Lay/p;->a0(FLjava/lang/String;)I

    move-result v4

    sget-object v0, Ldj/a;->y:Ldj/a;

    invoke-static {v0, v12}, Lv90/l;->z(Ldj/a;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3}, Landroid/text/style/ForegroundColorSpan;->getForegroundColor()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v8, 0x0

    const/16 v9, 0xc0

    const/4 v7, 0x0

    move v5, v4

    move-object/from16 v2, p1

    move-object v3, v0

    move-object v1, v12

    move-object/from16 v0, p2

    invoke-static/range {v0 .. v9}, Lay/p;->B(Lxm/b;Landroid/content/Context;Lhd/n;Ljava/lang/String;IILjava/lang/Integer;FFI)V

    move-object v9, v2

    move-object v2, v0

    invoke-virtual {v2, v13}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    check-cast v15, Lfa/c;

    invoke-virtual {v15}, Lfa/c;->d()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_3b

    invoke-static {v0, v9, v2}, Lay/p;->C(Ljava/util/List;Lhd/n;Lxm/b;)V

    :cond_3b
    const/4 v0, 0x0

    :goto_2a
    if-ge v0, v11, :cond_3d

    aget-object v1, v10, v0

    if-eqz v1, :cond_3c

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    const/16 v12, 0x21

    invoke-virtual {v2, v1, v14, v3, v12}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_3c
    add-int/lit8 v0, v0, 0x1

    goto :goto_2a

    :cond_3d
    move-object v3, v2

    :cond_3e
    :goto_2b
    move-object/from16 v17, v16

    goto/16 :goto_27

    :cond_3f
    move-object/from16 v16, v30

    move/from16 v13, v32

    instance-of v5, v1, Lfa/s4;

    if-eqz v5, :cond_45

    new-instance v5, Luk/d;

    new-instance v7, Lhd/q;

    const/16 v6, 0x8

    invoke-direct {v7, v9, v1, v6}, Lhd/q;-><init>(Lhd/n;Lfa/d4;I)V

    const/16 v8, 0xfd

    move-object v1, v3

    const/4 v3, 0x0

    move v6, v4

    const/4 v4, 0x0

    move-object/from16 v25, v1

    move-object v1, v5

    const/4 v5, 0x0

    move v13, v6

    const/4 v6, 0x0

    move-object v13, v2

    move-object/from16 v2, v16

    move/from16 v11, v17

    move-object/from16 v41, v25

    invoke-direct/range {v1 .. v8}, Luk/d;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;I)V

    invoke-static {v9, v10}, Lay/p;->p0(Lhd/n;I)Luk/a;

    move-result-object v2

    new-instance v3, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v3, v0}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v9}, Lhd/n;->b()F

    move-result v0

    const/4 v4, 0x0

    invoke-static {v0, v4}, Lay/p;->a0(FLjava/lang/String;)I

    move-result v0

    filled-new-array {v14, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v13}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v14

    check-cast v15, Lfa/s4;

    invoke-virtual {v15}, Lfa/s4;->e()Lfa/u4;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-eqz v1, :cond_43

    if-eq v1, v11, :cond_43

    move/from16 v2, v26

    if-eq v1, v2, :cond_42

    if-eq v1, v12, :cond_41

    const/4 v11, 0x4

    if-eq v1, v11, :cond_40

    const-string v0, "#"

    invoke-virtual {v13, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-object v3, v13

    goto/16 :goto_2d

    :cond_40
    sget-object v1, Ldj/a;->k0:Ldj/a;

    move-object/from16 v12, v41

    invoke-static {v1, v12}, Lv90/l;->z(Ldj/a;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3}, Landroid/text/style/ForegroundColorSpan;->getForegroundColor()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v8, 0x0

    const/16 v9, 0xc0

    const/4 v7, 0x0

    move v5, v0

    move-object/from16 v2, p1

    move v4, v0

    move-object v3, v1

    move-object v1, v12

    move-object v0, v13

    invoke-static/range {v0 .. v9}, Lay/p;->B(Lxm/b;Landroid/content/Context;Lhd/n;Ljava/lang/String;IILjava/lang/Integer;FFI)V

    :goto_2c
    move-object/from16 v9, p1

    move-object/from16 v3, p2

    goto/16 :goto_2d

    :cond_41
    move v4, v0

    move-object/from16 v1, v41

    sget-object v0, Ldj/a;->K:Ldj/a;

    invoke-static {v0, v1}, Lv90/l;->z(Ldj/a;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3}, Landroid/text/style/ForegroundColorSpan;->getForegroundColor()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v8, 0x0

    const/16 v9, 0xc0

    const/4 v7, 0x0

    move v5, v4

    move-object/from16 v2, p1

    move-object v3, v0

    move-object/from16 v0, p2

    invoke-static/range {v0 .. v9}, Lay/p;->B(Lxm/b;Landroid/content/Context;Lhd/n;Ljava/lang/String;IILjava/lang/Integer;FFI)V

    goto :goto_2c

    :cond_42
    move v4, v0

    move-object/from16 v1, v41

    sget-object v0, Ldj/a;->K:Ldj/a;

    invoke-static {v0, v1}, Lv90/l;->z(Ldj/a;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3}, Landroid/text/style/ForegroundColorSpan;->getForegroundColor()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v8, 0x0

    const/16 v9, 0xc0

    const/4 v7, 0x0

    move v5, v4

    move-object/from16 v2, p1

    move-object v3, v0

    move-object/from16 v0, p2

    invoke-static/range {v0 .. v9}, Lay/p;->B(Lxm/b;Landroid/content/Context;Lhd/n;Ljava/lang/String;IILjava/lang/Integer;FFI)V

    goto :goto_2c

    :cond_43
    move v4, v0

    move-object/from16 v1, v41

    sget-object v0, Ldj/a;->I0:Ldj/a;

    invoke-static {v0, v1}, Lv90/l;->z(Ldj/a;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3}, Landroid/text/style/ForegroundColorSpan;->getForegroundColor()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v8, 0x0

    const/16 v9, 0xc0

    const/4 v7, 0x0

    move v5, v4

    move-object/from16 v2, p1

    move-object v3, v0

    move-object/from16 v0, p2

    invoke-static/range {v0 .. v9}, Lay/p;->B(Lxm/b;Landroid/content/Context;Lhd/n;Ljava/lang/String;IILjava/lang/Integer;FFI)V

    move-object v3, v0

    move-object v9, v2

    :goto_2d
    invoke-virtual {v15}, Lfa/s4;->d()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v4, 0x6

    invoke-static {v0, v9, v1, v4}, Lay/p;->M0(Ljava/util/List;Lhd/n;Lxm/b;I)Lxm/b;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    const/4 v0, 0x0

    :goto_2e
    const/4 v1, 0x4

    if-ge v0, v1, :cond_3e

    aget-object v1, v10, v0

    if-eqz v1, :cond_44

    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    const/16 v12, 0x21

    invoke-virtual {v3, v1, v14, v2, v12}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_44
    add-int/lit8 v0, v0, 0x1

    goto :goto_2e

    :cond_45
    move-object/from16 v25, v3

    move/from16 v11, v17

    move-object v3, v2

    move/from16 v2, v26

    instance-of v5, v1, Lfa/w;

    if-eqz v5, :cond_49

    invoke-static {v9, v10}, Lay/p;->p0(Lhd/n;I)Luk/a;

    move-result-object v10

    new-instance v13, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v13, v0}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    new-instance v0, Luk/d;

    new-instance v6, Lhd/q;

    const/4 v2, 0x0

    invoke-direct {v6, v9, v1, v2}, Lhd/q;-><init>(Lhd/n;Lfa/d4;I)V

    new-instance v7, Lhd/q;

    invoke-direct {v7, v9, v1, v11}, Lhd/q;-><init>(Lhd/n;Lfa/d4;I)V

    const/16 v8, 0xbd

    const/4 v3, 0x0

    move/from16 v42, v4

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v11, p2

    move-object v1, v0

    move-object/from16 v2, v16

    move/from16 v0, v42

    invoke-direct/range {v1 .. v8}, Luk/d;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;I)V

    invoke-virtual {v9}, Lhd/n;->d()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Lcom/discord/span/utilities/GGSansBoldSpan;

    invoke-direct {v3, v2}, Lcom/discord/span/utilities/GGSansBoldSpan;-><init>(Landroid/content/Context;)V

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v11}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    filled-new-array {v1, v10, v13}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v11}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    const-string v5, "/"

    invoke-virtual {v11, v5}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    check-cast v15, Lfa/w;

    invoke-virtual {v15}, Lfa/w;->d()Ljava/util/List;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v5, v9, v6, v0}, Lay/p;->M0(Ljava/util/List;Lhd/n;Lxm/b;I)Lxm/b;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    const/4 v0, 0x0

    :goto_2f
    if-ge v0, v12, :cond_47

    aget-object v5, v1, v0

    if-eqz v5, :cond_46

    invoke-virtual {v11}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v6

    const/16 v13, 0x21

    invoke-virtual {v11, v5, v4, v6, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_30

    :cond_46
    const/16 v13, 0x21

    :goto_30
    add-int/lit8 v0, v0, 0x1

    goto :goto_2f

    :cond_47
    const/16 v13, 0x21

    const/16 v18, 0x0

    aget-object v0, v2, v18

    if-eqz v0, :cond_48

    invoke-virtual {v11}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    invoke-virtual {v11, v0, v3, v1, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_48
    move-object v3, v11

    goto/16 :goto_2b

    :cond_49
    move-object v11, v3

    instance-of v3, v1, Lfa/n0;

    if-eqz v3, :cond_4e

    invoke-static {v9, v10}, Lay/p;->p0(Lhd/n;I)Luk/a;

    move-result-object v10

    new-instance v12, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v12, v0}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    new-instance v0, Luk/d;

    new-instance v7, Lhd/q;

    invoke-direct {v7, v9, v1, v2}, Lhd/q;-><init>(Lhd/n;Lfa/d4;I)V

    const/16 v8, 0xfd

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, v0

    move-object/from16 v2, v16

    invoke-direct/range {v1 .. v8}, Luk/d;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;I)V

    move-object/from16 v17, v2

    filled-new-array {v14, v1, v10, v12}, [Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v11}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v12

    invoke-virtual {v9}, Lhd/n;->b()F

    move-result v0

    const/4 v4, 0x0

    invoke-static {v0, v4}, Lay/p;->a0(FLjava/lang/String;)I

    move-result v4

    check-cast v15, Lfa/n0;

    iget-object v0, v15, Lfa/n0;->c:Ljava/lang/String;

    if-eqz v0, :cond_4a

    invoke-virtual {v11, v13}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    iget-object v3, v15, Lfa/n0;->c:Ljava/lang/String;

    invoke-static {v4}, Lay/p;->X(I)F

    move-result v7

    const/4 v8, 0x0

    const/16 v9, 0xa0

    const/4 v6, 0x0

    move v5, v4

    move-object/from16 v2, p1

    move-object v0, v11

    move-object/from16 v1, v25

    invoke-static/range {v0 .. v9}, Lay/p;->B(Lxm/b;Landroid/content/Context;Lhd/n;Ljava/lang/String;IILjava/lang/Integer;FFI)V

    move-object v3, v0

    move-object v9, v2

    invoke-virtual {v3, v13}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    goto :goto_31

    :cond_4a
    move-object v3, v11

    :goto_31
    invoke-virtual {v15}, Lfa/n0;->e()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_4b

    const-string v0, ""

    :cond_4b
    invoke-virtual {v3, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    const/4 v0, 0x0

    const/4 v1, 0x4

    :goto_32
    if-ge v0, v1, :cond_34

    aget-object v2, v10, v0

    if-eqz v2, :cond_4c

    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    const/16 v13, 0x21

    invoke-virtual {v3, v2, v12, v4, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_4c
    add-int/lit8 v0, v0, 0x1

    goto :goto_32

    :goto_33
    invoke-virtual {v3, v10}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    :cond_4d
    :goto_34
    move-object v0, v3

    goto/16 :goto_1b

    :cond_4e
    new-instance v0, Landroidx/datastore/preferences/protobuf/e1;

    const/4 v2, 0x0

    invoke-direct {v0, v7, v2}, Landroidx/datastore/preferences/protobuf/e1;-><init>(IZ)V

    throw v0

    :cond_4f
    move-object v4, v9

    move-object v9, v3

    move-object v3, v4

    move v10, v8

    move v8, v11

    move/from16 v22, v13

    move/from16 v11, v17

    move-object/from16 v4, v25

    move-object/from16 v17, v30

    const/4 v5, 0x4

    move v13, v2

    move/from16 v2, v26

    instance-of v7, v15, Lfa/j4;

    if-eqz v7, :cond_50

    check-cast v15, Lfa/j4;

    invoke-virtual {v15}, Lfa/j4;->d()Ljava/util/List;

    move-result-object v0

    invoke-static {v0, v9, v3}, Lay/p;->C(Ljava/util/List;Lhd/n;Lxm/b;)V

    if-nez v16, :cond_4d

    const-string v0, "\n\n"

    invoke-virtual {v3, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    goto :goto_34

    :cond_50
    instance-of v7, v15, Lfa/p4;

    const/16 v8, 0xd

    if-eqz v7, :cond_59

    check-cast v15, Lfa/p4;

    invoke-virtual {v9}, Lhd/n;->c()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9}, Lhd/n;->k()J

    move-result-wide v1

    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    invoke-static {v15, v0, v1, v2, v4}, Ld10/a;->m(Lfa/p4;Ljava/lang/String;JI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9}, Lhd/n;->g()Z

    move-result v1

    if-nez v1, :cond_52

    sget-object v1, Lfb/e;->a:Ljava/util/LinkedHashSet;

    new-instance v2, Lfb/d;

    invoke-direct {v2, v0}, Lfb/d;-><init>(Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_51

    goto :goto_35

    :cond_51
    const/4 v11, 0x0

    :cond_52
    :goto_35
    if-eqz v11, :cond_53

    sget-object v1, Lhd/m;->i:Lhd/m;

    goto :goto_36

    :cond_53
    sget-object v1, Lhd/m;->e:Lhd/m;

    :goto_36
    if-nez v11, :cond_54

    new-instance v2, Lcom/discord/nativeapp/voice/d8;

    const/16 v4, 0x15

    const/4 v5, 0x0

    invoke-direct {v2, v0, v9, v5, v4}, Lcom/discord/nativeapp/voice/d8;-><init>(Ljava/lang/Object;Ljava/lang/Object;ZI)V

    goto :goto_37

    :cond_54
    const/4 v2, 0x0

    :goto_37
    if-eqz v2, :cond_55

    new-instance v31, Luk/d;

    sget-object v0, Ljj/a;->d:Ljj/a;

    new-instance v0, Lcom/reactnativecommunity/webview/q;

    invoke-direct {v0, v8, v2}, Lcom/reactnativecommunity/webview/q;-><init>(ILjava/lang/Object;)V

    const/16 v38, 0x7e

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    move-object/from16 v37, v0

    invoke-direct/range {v31 .. v38}, Luk/d;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;I)V

    move-object/from16 v0, v31

    goto :goto_38

    :cond_55
    const/4 v0, 0x0

    :goto_38
    new-instance v4, Luk/a;

    new-instance v5, Ltk/c;

    if-eqz v11, :cond_56

    invoke-virtual {v9}, Lhd/n;->l()Lel/i;

    move-result-object v6

    invoke-virtual {v6}, Lel/i;->K()I

    move-result v6

    :goto_39
    const/4 v7, 0x0

    goto :goto_3a

    :cond_56
    invoke-virtual {v9}, Lhd/n;->l()Lel/i;

    move-result-object v6

    invoke-virtual {v6}, Lel/i;->J()I

    move-result v6

    goto :goto_39

    :goto_3a
    invoke-direct {v5, v6, v7, v13, v7}, Ltk/c;-><init>(IIII)V

    const/4 v6, 0x0

    invoke-direct {v4, v5, v6, v13}, Luk/a;-><init>(Ltk/c;Ltk/d;I)V

    new-instance v5, Luk/h;

    invoke-direct {v5, v11, v2}, Luk/h;-><init>(ZLcom/discord/nativeapp/voice/d8;)V

    filled-new-array {v0, v4, v5}, [Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v11

    invoke-virtual {v15}, Lfa/p4;->d()Ljava/util/List;

    move-result-object v13

    const v7, -0x4000001

    const/16 v8, 0xf

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, v9

    move-object/from16 v9, p2

    invoke-static/range {v0 .. v8}, Lhd/n;->a(Lhd/n;Lhd/m;ILjava/lang/Long;Ljava/lang/Long;Lhd/l;FII)Lhd/n;

    move-result-object v1

    move-object v3, v0

    invoke-static {v13, v1, v9}, Lay/p;->C(Ljava/util/List;Lhd/n;Lxm/b;)V

    const/4 v0, 0x0

    :goto_3b
    if-ge v0, v12, :cond_58

    aget-object v1, v10, v0

    if-eqz v1, :cond_57

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    const/16 v13, 0x21

    invoke-virtual {v9, v1, v11, v2, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_57
    add-int/lit8 v0, v0, 0x1

    goto :goto_3b

    :cond_58
    :goto_3c
    move-object v0, v9

    goto/16 :goto_1b

    :cond_59
    move-object/from16 v48, v9

    move-object v9, v3

    move-object/from16 v3, v48

    instance-of v7, v15, Lfa/x4;

    if-eqz v7, :cond_5a

    new-instance v0, Landroid/text/style/StrikethroughSpan;

    invoke-direct {v0}, Landroid/text/style/StrikethroughSpan;-><init>()V

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    check-cast v15, Lfa/x4;

    invoke-virtual {v15}, Lfa/x4;->d()Ljava/util/List;

    move-result-object v2

    invoke-static {v2, v3, v9}, Lay/p;->C(Ljava/util/List;Lhd/n;Lxm/b;)V

    const/16 v18, 0x0

    aget-object v0, v0, v18

    if-eqz v0, :cond_58

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    const/16 v13, 0x21

    invoke-virtual {v9, v0, v1, v2, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_3c

    :cond_5a
    instance-of v7, v15, Lfa/d5;

    const-string v10, "    "

    sget-object v8, Lzi/a;->a:Lzi/a;

    if-eqz v7, :cond_5e

    invoke-virtual {v3}, Lhd/n;->j()Z

    move-result v0

    if-eqz v0, :cond_5b

    check-cast v15, Lfa/d5;

    invoke-virtual {v15}, Lfa/d5;->d()Ljava/util/List;

    move-result-object v0

    invoke-static {v0, v3, v9}, Lay/p;->C(Ljava/util/List;Lhd/n;Lxm/b;)V

    if-nez v16, :cond_58

    invoke-virtual {v9, v10}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    goto :goto_3c

    :cond_5b
    invoke-virtual {v8, v4}, Lzi/a;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_5c

    const/16 v8, 0xd

    goto :goto_3d

    :cond_5c
    const/16 v8, 0xe

    :goto_3d
    new-instance v0, Landroid/text/style/ForegroundColorSpan;

    invoke-virtual {v3}, Lhd/n;->l()Lel/i;

    move-result-object v1

    invoke-virtual {v1}, Lel/i;->Z()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    new-instance v1, Lcg/b;

    check-cast v15, Lfa/d5;

    invoke-direct {v1, v12, v9, v0, v15}, Lcg/b;-><init>(ILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v9, v8, v3, v1}, Lay/p;->H(Lxm/b;ILhd/n;Lkotlin/jvm/functions/Function2;)V

    if-nez v16, :cond_5d

    invoke-static {v9}, Lmv/e;->l(Lxm/b;)V

    goto :goto_3c

    :cond_5d
    const/4 v2, 0x0

    invoke-static {v2, v9}, Lay/p;->O(ILxm/b;)V

    goto :goto_3c

    :cond_5e
    instance-of v7, v15, Lfa/t0;

    const/16 v1, 0x10

    if-eqz v7, :cond_66

    invoke-virtual {v3}, Lhd/n;->j()Z

    move-result v0

    if-eqz v0, :cond_5f

    invoke-virtual {v3}, Lhd/n;->d()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/discord/span/utilities/GGSansBoldSpan;

    invoke-direct {v1, v0}, Lcom/discord/span/utilities/GGSansBoldSpan;-><init>(Landroid/content/Context;)V

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    check-cast v15, Lfa/t0;

    invoke-virtual {v15}, Lfa/t0;->d()Ljava/util/List;

    move-result-object v2

    invoke-static {v2, v3, v9}, Lay/p;->C(Ljava/util/List;Lhd/n;Lxm/b;)V

    invoke-virtual {v9, v10}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    const/16 v18, 0x0

    aget-object v0, v0, v18

    if-eqz v0, :cond_58

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    const/16 v13, 0x21

    invoke-virtual {v9, v0, v1, v2, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto/16 :goto_3c

    :cond_5f
    check-cast v15, Lfa/t0;

    invoke-virtual {v15}, Lfa/t0;->e()I

    move-result v0

    if-eq v0, v11, :cond_61

    if-eq v0, v2, :cond_60

    goto :goto_3e

    :cond_60
    const/16 v1, 0x14

    goto :goto_3e

    :cond_61
    const/16 v1, 0x18

    :goto_3e
    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_62

    const/16 v27, 0x8

    invoke-static/range {v27 .. v27}, Lmv/e;->q(I)I

    move-result v0

    invoke-static {v0, v9}, Lay/p;->O(ILxm/b;)V

    goto :goto_3f

    :cond_62
    if-nez v21, :cond_63

    invoke-static {v5}, Lmv/e;->q(I)I

    move-result v0

    invoke-static {v0, v9}, Lay/p;->O(ILxm/b;)V

    :cond_63
    :goto_3f
    invoke-virtual {v3}, Lhd/n;->d()Landroid/content/Context;

    move-result-object v0

    new-instance v2, Lcom/discord/span/utilities/GGSansBoldSpan;

    invoke-direct {v2, v0}, Lcom/discord/span/utilities/GGSansBoldSpan;-><init>(Landroid/content/Context;)V

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    new-instance v4, Lbd/q0;

    invoke-direct {v4, v15, v5, v9}, Lbd/q0;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {v9, v1, v3, v4}, Lay/p;->H(Lxm/b;ILhd/n;Lkotlin/jvm/functions/Function2;)V

    const/16 v18, 0x0

    aget-object v0, v0, v18

    if-eqz v0, :cond_64

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    const/16 v13, 0x21

    invoke-virtual {v9, v0, v2, v1, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_64
    if-eqz v16, :cond_65

    if-nez v21, :cond_58

    :cond_65
    invoke-static {v5}, Lmv/e;->q(I)I

    move-result v0

    invoke-static {v0, v9}, Lay/p;->O(ILxm/b;)V

    goto/16 :goto_3c

    :cond_66
    instance-of v7, v15, Lfa/z0;

    if-eqz v7, :cond_72

    new-instance v0, Lhd/e;

    invoke-virtual {v3}, Lhd/n;->d()Landroid/content/Context;

    move-result-object v2

    sget-object v4, Lre/a;->P:Lre/a;

    invoke-direct {v0, v2, v4}, Lhd/e;-><init>(Landroid/content/Context;Lre/a;)V

    invoke-virtual {v3}, Lhd/n;->j()Z

    move-result v2

    if-eqz v2, :cond_67

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    check-cast v15, Lfa/z0;

    iget-object v2, v15, Lfa/z0;->c:Ljava/util/List;

    invoke-static {v2, v3, v9}, Lay/p;->C(Ljava/util/List;Lhd/n;Lxm/b;)V

    invoke-virtual {v9, v10}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    const/16 v18, 0x0

    aget-object v0, v0, v18

    if-eqz v0, :cond_58

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    const/16 v13, 0x21

    invoke-virtual {v9, v0, v1, v2, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto/16 :goto_3c

    :cond_67
    invoke-virtual {v3}, Lhd/n;->d()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v8, v2, v1}, Lzi/a;->d(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v3}, Lhd/n;->f()Landroid/graphics/Paint;

    move-result-object v2

    invoke-static {v1, v2}, Lay/p;->S(ILandroid/graphics/Paint;)F

    move-result v6

    new-instance v2, Landroid/text/style/AbsoluteSizeSpan;

    invoke-direct {v2, v1}, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V

    check-cast v15, Lfa/z0;

    iget-object v1, v15, Lfa/z0;->b:Ljava/lang/String;

    const-string v4, "added"

    invoke-static {v1, v4}, Lh80/w;->o0(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_68

    invoke-virtual {v3}, Lhd/n;->l()Lel/i;

    move-result-object v1

    invoke-virtual {v1}, Lel/i;->W()I

    move-result v1

    goto :goto_40

    :cond_68
    const-string v4, "fixed"

    invoke-static {v1, v4}, Lh80/w;->o0(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_69

    invoke-virtual {v3}, Lhd/n;->l()Lel/i;

    move-result-object v1

    invoke-virtual {v1}, Lel/i;->V()I

    move-result v1

    goto :goto_40

    :cond_69
    const-string v4, "progress"

    invoke-static {v1, v4}, Lh80/w;->o0(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6a

    invoke-virtual {v3}, Lhd/n;->l()Lel/i;

    move-result-object v1

    invoke-virtual {v1}, Lel/i;->X()I

    move-result v1

    goto :goto_40

    :cond_6a
    const-string v4, "improved"

    invoke-static {v1, v4}, Lh80/w;->o0(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6b

    invoke-virtual {v3}, Lhd/n;->l()Lel/i;

    move-result-object v1

    invoke-virtual {v1}, Lel/i;->N()I

    move-result v1

    goto :goto_40

    :cond_6b
    invoke-virtual {v3}, Lhd/n;->l()Lel/i;

    move-result-object v1

    invoke-virtual {v1}, Lel/i;->H()I

    move-result v1

    :goto_40
    new-instance v4, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v4, v1}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_6c

    const/16 v27, 0x8

    invoke-static/range {v27 .. v27}, Lmv/e;->q(I)I

    move-result v1

    goto :goto_41

    :cond_6c
    invoke-static {v5}, Lmv/e;->q(I)I

    move-result v1

    :goto_41
    new-instance v7, Landroid/text/style/UnderlineSpan;

    invoke-direct {v7}, Landroid/text/style/UnderlineSpan;-><init>()V

    filled-new-array {v0, v4, v7}, [Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v11

    new-instance v0, Landroid/text/style/AbsoluteSizeSpan;

    invoke-direct {v0, v1}, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    invoke-virtual {v9, v14}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    const/16 v18, 0x0

    aget-object v0, v0, v18

    if-eqz v0, :cond_6d

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    const/16 v13, 0x21

    invoke-virtual {v9, v0, v1, v4, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_6d
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    iget-object v15, v15, Lfa/z0;->c:Ljava/util/List;

    const/4 v7, -0x1

    const/16 v8, 0x9

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move/from16 v20, v5

    const/4 v5, 0x0

    move v12, v0

    move/from16 v24, v20

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lhd/n;->a(Lhd/n;Lhd/m;ILjava/lang/Long;Ljava/lang/Long;Lhd/l;FII)Lhd/n;

    move-result-object v1

    invoke-static {v15, v1, v9}, Lay/p;->C(Ljava/util/List;Lhd/n;Lxm/b;)V

    const/16 v18, 0x0

    aget-object v0, v13, v18

    if-eqz v0, :cond_6e

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    const/16 v13, 0x21

    invoke-virtual {v9, v0, v12, v1, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_6e
    if-nez v16, :cond_70

    new-instance v0, Landroid/text/style/AbsoluteSizeSpan;

    invoke-static/range {v24 .. v24}, Lmv/e;->q(I)I

    move-result v1

    invoke-direct {v0, v1}, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    invoke-virtual {v9, v14}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    const/4 v2, 0x0

    aget-object v0, v0, v2

    if-eqz v0, :cond_6f

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    const/16 v13, 0x21

    invoke-virtual {v9, v0, v1, v3, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_6f
    const/16 v13, 0x21

    goto :goto_42

    :cond_70
    const/4 v2, 0x0

    new-instance v0, Landroid/text/style/AbsoluteSizeSpan;

    invoke-direct {v0, v2}, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    const-string v3, "\n\u200b"

    invoke-virtual {v9, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    aget-object v0, v0, v2

    if-eqz v0, :cond_6f

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    const/16 v13, 0x21

    invoke-virtual {v9, v0, v1, v2, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :goto_42
    const/4 v0, 0x0

    :goto_43
    const/4 v12, 0x3

    if-ge v0, v12, :cond_58

    aget-object v1, v10, v0

    if-eqz v1, :cond_71

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    invoke-virtual {v9, v1, v11, v2, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_71
    add-int/lit8 v0, v0, 0x1

    const/16 v13, 0x21

    goto :goto_43

    :cond_72
    move/from16 v24, v5

    instance-of v1, v15, Lfa/i;

    if-eqz v1, :cond_84

    const/4 v7, -0x1

    const/16 v8, 0xf

    const/4 v1, 0x0

    move v0, v2

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move v12, v0

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lhd/n;->a(Lhd/n;Lhd/m;ILjava/lang/Long;Ljava/lang/Long;Lhd/l;FII)Lhd/n;

    move-result-object v29

    move-object v2, v0

    check-cast v15, Lfa/i;

    iget-object v0, v15, Lfa/i;->c:Ljava/util/List;

    invoke-virtual {v15}, Lfa/i;->d()Z

    move-result v1

    if-eqz v1, :cond_74

    invoke-virtual {v15}, Lfa/i;->e()Ljava/lang/Long;

    move-result-object v7

    if-eqz v7, :cond_73

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    goto :goto_44

    :cond_73
    const-wide/16 v7, 0x1

    :goto_44
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v13

    sub-int/2addr v13, v11

    int-to-long v13, v13

    add-long/2addr v13, v7

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v33

    const v36, -0x20000001

    const/16 v37, 0xf

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    invoke-static/range {v29 .. v37}, Lhd/n;->a(Lhd/n;Lhd/m;ILjava/lang/Long;Ljava/lang/Long;Lhd/l;FII)Lhd/n;

    move-result-object v29

    goto :goto_45

    :cond_74
    const-wide/16 v7, 0x0

    :goto_45
    invoke-virtual {v2}, Lhd/n;->j()Z

    move-result v13

    if-nez v13, :cond_75

    invoke-static {v12}, Lmv/e;->q(I)I

    move-result v13

    invoke-static {v13, v9}, Lay/p;->O(ILxm/b;)V

    :cond_75
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    const/4 v14, 0x0

    :goto_46
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_58

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    add-int/lit8 v16, v14, 0x1

    if-ltz v14, :cond_83

    check-cast v15, Ljava/util/List;

    const-wide/16 v20, 0x1

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v4

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v23

    add-int/lit8 v5, v23, -0x1

    if-ne v14, v5, :cond_76

    move v5, v11

    goto :goto_47

    :cond_76
    const/4 v5, 0x0

    :goto_47
    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v14, 0x0

    :goto_48
    move-object/from16 v15, v29

    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v23

    if-eqz v23, :cond_81

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v23

    add-int/lit8 v26, v14, 0x1

    if-ltz v14, :cond_80

    move/from16 v27, v11

    move-object/from16 v11, v23

    check-cast v11, Lfa/y;

    move/from16 v38, v12

    instance-of v12, v11, Lfa/i;

    move-object/from16 v23, v0

    add-int/lit8 v0, v4, -0x1

    if-ne v14, v0, :cond_77

    move/from16 v0, v27

    goto :goto_49

    :cond_77
    const/4 v0, 0x0

    :goto_49
    if-nez v12, :cond_78

    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_78
    if-nez v12, :cond_7a

    if-eqz v0, :cond_79

    goto :goto_4b

    :cond_79
    :goto_4a
    move-object/from16 v29, v15

    goto :goto_4f

    :cond_7a
    :goto_4b
    if-eqz v1, :cond_7d

    iget-object v0, v15, Lhd/n;->C:Ljava/lang/Long;

    if-eqz v0, :cond_7c

    if-eqz v0, :cond_7b

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v29

    goto :goto_4c

    :cond_7b
    const-wide/16 v29, 0x0

    :goto_4c
    add-long v29, v29, v20

    goto :goto_4d

    :cond_7c
    move-wide/from16 v29, v7

    :goto_4d
    invoke-static/range {v29 .. v30}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v32

    const v36, -0x10000001

    const/16 v37, 0xf

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    move-object/from16 v29, v15

    invoke-static/range {v29 .. v37}, Lhd/n;->a(Lhd/n;Lhd/m;ILjava/lang/Long;Ljava/lang/Long;Lhd/l;FII)Lhd/n;

    move-result-object v15

    goto :goto_4e

    :cond_7d
    move-object/from16 v29, v15

    :goto_4e
    invoke-static {v9, v3, v15, v1}, Lay/p;->y(Lxm/b;Ljava/util/ArrayList;Lhd/n;Z)V

    invoke-virtual {v2}, Lhd/n;->j()Z

    move-result v0

    if-eqz v0, :cond_7e

    invoke-virtual {v9, v10}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    :cond_7e
    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    goto :goto_4a

    :goto_4f
    if-eqz v12, :cond_7f

    invoke-virtual/range {v29 .. v29}, Lhd/n;->e()I

    move-result v0

    add-int/lit8 v31, v0, 0x1

    const v36, -0x38000001

    const/16 v37, 0xf

    const/16 v30, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    invoke-static/range {v29 .. v37}, Lhd/n;->a(Lhd/n;Lhd/m;ILjava/lang/Long;Ljava/lang/Long;Lhd/l;FII)Lhd/n;

    move-result-object v0

    invoke-static {v11}, Lu1/e;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    invoke-static {v11, v0, v9}, Lay/p;->C(Ljava/util/List;Lhd/n;Lxm/b;)V

    :cond_7f
    move-object/from16 v0, v23

    move/from16 v14, v26

    move/from16 v11, v27

    move/from16 v12, v38

    goto/16 :goto_48

    :cond_80
    invoke-static {}, Lu1/e;->c0()V

    const/16 v19, 0x0

    throw v19

    :cond_81
    move-object/from16 v23, v0

    move/from16 v27, v11

    move/from16 v38, v12

    move-object/from16 v29, v15

    invoke-virtual {v2}, Lhd/n;->j()Z

    move-result v0

    if-nez v0, :cond_82

    if-eqz p3, :cond_82

    if-eqz v5, :cond_82

    invoke-static/range {v38 .. v38}, Lmv/e;->q(I)I

    move-result v0

    invoke-static {v0, v9}, Lay/p;->O(ILxm/b;)V

    :cond_82
    move/from16 v14, v16

    move-object/from16 v0, v23

    move/from16 v11, v27

    move/from16 v12, v38

    goto/16 :goto_46

    :cond_83
    invoke-static {}, Lu1/e;->c0()V

    const/16 v19, 0x0

    throw v19

    :cond_84
    move/from16 v38, v2

    move/from16 v27, v11

    move-object/from16 v2, p1

    instance-of v1, v15, Lfa/a5;

    if-eqz v1, :cond_85

    invoke-virtual {v2}, Lhd/n;->d()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/discord/span/utilities/GGSansBoldSpan;

    invoke-direct {v1, v0}, Lcom/discord/span/utilities/GGSansBoldSpan;-><init>(Landroid/content/Context;)V

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    check-cast v15, Lfa/a5;

    invoke-virtual {v15}, Lfa/a5;->d()Ljava/util/List;

    move-result-object v3

    invoke-static {v3, v2, v9}, Lay/p;->C(Ljava/util/List;Lhd/n;Lxm/b;)V

    const/16 v18, 0x0

    aget-object v0, v0, v18

    if-eqz v0, :cond_58

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    const/16 v13, 0x21

    invoke-virtual {v9, v0, v1, v3, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto/16 :goto_3c

    :cond_85
    instance-of v1, v15, Lfa/g5;

    if-eqz v1, :cond_86

    check-cast v15, Lfa/g5;

    invoke-virtual {v15}, Lfa/g5;->d()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_58

    invoke-virtual {v9, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    goto/16 :goto_3c

    :cond_86
    instance-of v1, v15, Lfa/j5;

    if-eqz v1, :cond_8b

    new-instance v40, Luk/d;

    const v0, 0x7f06076e

    invoke-virtual {v2}, Lhd/n;->l()Lel/i;

    move-result-object v1

    const v3, 0x7f06077b

    invoke-static {v4, v3, v0, v1}, Lfl/c;->g(Landroid/content/Context;IILel/i;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v41

    new-instance v0, Lgc/a0;

    check-cast v15, Lfa/j5;

    const/4 v12, 0x3

    invoke-direct {v0, v2, v12, v15}, Lgc/a0;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    const/16 v47, 0xfd

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    move-object/from16 v46, v0

    invoke-direct/range {v40 .. v47}, Luk/d;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;I)V

    invoke-virtual {v2}, Lhd/n;->m()Z

    move-result v0

    if-eqz v0, :cond_87

    invoke-virtual {v2}, Lhd/n;->l()Lel/i;

    move-result-object v0

    invoke-virtual {v0}, Lel/i;->J()I

    move-result v0

    goto :goto_50

    :cond_87
    sget-object v0, Lhd/m;->i:Lhd/m;

    if-ne v6, v0, :cond_88

    invoke-virtual {v2}, Lhd/n;->l()Lel/i;

    move-result-object v0

    invoke-virtual {v0}, Lel/i;->K()I

    move-result v0

    goto :goto_50

    :cond_88
    const v0, 0x7f0600e3

    invoke-virtual {v2}, Lhd/n;->l()Lel/i;

    move-result-object v1

    const v3, 0x7f0600e4

    invoke-static {v4, v3, v0, v1}, Lfl/c;->g(Landroid/content/Context;IILel/i;)I

    move-result v0

    :goto_50
    new-instance v1, Luk/a;

    new-instance v3, Ltk/c;

    const/4 v5, 0x0

    invoke-direct {v3, v0, v5, v13, v5}, Ltk/c;-><init>(IIII)V

    const/4 v4, 0x0

    invoke-direct {v1, v3, v4, v13}, Luk/a;-><init>(Ltk/c;Ltk/d;I)V

    invoke-virtual {v15}, Lfa/j5;->e()Z

    move-result v0

    if-eqz v0, :cond_89

    move-object/from16 v14, v40

    goto :goto_51

    :cond_89
    const/4 v14, 0x0

    :goto_51
    filled-new-array {v14, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    invoke-virtual {v15}, Lfa/j5;->d()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move/from16 v12, v38

    const/4 v3, 0x0

    :goto_52
    if-ge v3, v12, :cond_58

    aget-object v4, v0, v3

    if-eqz v4, :cond_8a

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    const/16 v13, 0x21

    invoke-virtual {v9, v4, v1, v5, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_8a
    add-int/lit8 v3, v3, 0x1

    const/4 v12, 0x2

    goto :goto_52

    :cond_8b
    instance-of v1, v15, Lfa/m5;

    if-eqz v1, :cond_8c

    new-instance v0, Landroid/text/style/UnderlineSpan;

    invoke-direct {v0}, Landroid/text/style/UnderlineSpan;-><init>()V

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    check-cast v15, Lfa/m5;

    invoke-virtual {v15}, Lfa/m5;->d()Ljava/util/List;

    move-result-object v3

    invoke-static {v3, v2, v9}, Lay/p;->C(Ljava/util/List;Lhd/n;Lxm/b;)V

    const/16 v18, 0x0

    aget-object v0, v0, v18

    if-eqz v0, :cond_58

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    const/16 v13, 0x21

    invoke-virtual {v9, v0, v1, v3, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto/16 :goto_3c

    :cond_8c
    instance-of v1, v15, Lfa/o;

    if-eqz v1, :cond_8e

    const/16 v1, 0x2068

    invoke-virtual {v9, v1}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    check-cast v15, Lfa/o;

    iget-object v1, v15, Lfa/o;->b:Ljava/lang/String;

    iget-object v3, v15, Lfa/o;->c:Ljava/lang/String;

    if-eqz v3, :cond_8d

    invoke-virtual {v2}, Lhd/n;->b()F

    move-result v3

    invoke-static {v3, v1}, Lay/p;->a0(FLjava/lang/String;)I

    move-result v3

    int-to-float v5, v3

    invoke-static {v1}, Lay/p;->Z(Ljava/lang/String;)F

    move-result v1

    mul-float v8, v1, v5

    move-object v1, v4

    move v4, v3

    iget-object v3, v15, Lfa/o;->c:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x0

    const/16 v9, 0x40

    move v5, v4

    move-object/from16 v0, p2

    invoke-static/range {v0 .. v9}, Lay/p;->B(Lxm/b;Landroid/content/Context;Lhd/n;Ljava/lang/String;IILjava/lang/Integer;FFI)V

    goto :goto_53

    :cond_8d
    move-object v0, v9

    :goto_53
    invoke-virtual {v15}, Lfa/o;->d()Ljava/util/List;

    move-result-object v1

    invoke-static {v1, v2, v0}, Lay/p;->C(Ljava/util/List;Lhd/n;Lxm/b;)V

    const/16 v10, 0x2069

    invoke-virtual {v0, v10}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    goto/16 :goto_1b

    :cond_8e
    move-object v1, v4

    move-object v0, v9

    instance-of v3, v15, Lfa/q0;

    if-eqz v3, :cond_90

    const/16 v3, 0x2068

    invoke-virtual {v0, v3}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    const-string v3, "_guild"

    invoke-virtual {v2}, Lhd/n;->b()F

    move-result v4

    invoke-static {v4, v3}, Lay/p;->a0(FLjava/lang/String;)I

    move-result v4

    check-cast v15, Lfa/q0;

    iget-object v3, v15, Lfa/q0;->c:Ljava/lang/String;

    if-eqz v3, :cond_8f

    int-to-float v5, v4

    const v6, 0x3e4ccccd    # 0.2f

    mul-float v7, v5, v6

    const v6, 0x3dcccccd    # 0.1f

    mul-float v8, v5, v6

    const/16 v9, 0x20

    const/4 v6, 0x0

    move v5, v4

    invoke-static/range {v0 .. v9}, Lay/p;->B(Lxm/b;Landroid/content/Context;Lhd/n;Ljava/lang/String;IILjava/lang/Integer;FFI)V

    :cond_8f
    invoke-virtual {v15}, Lfa/q0;->d()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    const/16 v10, 0x2069

    invoke-virtual {v0, v10}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    goto/16 :goto_1b

    :cond_90
    instance-of v3, v15, Lfa/m4;

    if-eqz v3, :cond_95

    new-instance v7, Luk/i;

    invoke-static/range {v24 .. v24}, Lmv/e;->q(I)I

    move-result v3

    invoke-direct {v7, v3}, Luk/i;-><init>(I)V

    new-instance v8, Lhd/e;

    invoke-virtual {v2}, Lhd/n;->d()Landroid/content/Context;

    move-result-object v3

    sget-object v4, Lre/a;->M:Lre/a;

    invoke-direct {v8, v3, v4}, Lhd/e;-><init>(Landroid/content/Context;Lre/a;)V

    new-instance v39, Luk/d;

    new-instance v3, Lgc/a0;

    check-cast v15, Lfa/m4;

    move/from16 v11, v24

    invoke-direct {v3, v2, v11, v15}, Lgc/a0;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    const/16 v46, 0xff

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    move-object/from16 v45, v3

    invoke-direct/range {v39 .. v46}, Luk/d;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;I)V

    move-object/from16 v9, v39

    new-instance v10, Landroid/text/style/ForegroundColorSpan;

    invoke-virtual {v2}, Lhd/n;->l()Lel/i;

    move-result-object v3

    invoke-virtual {v3}, Lel/i;->U()I

    move-result v3

    invoke-direct {v10, v3}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    new-instance v12, Luk/a;

    new-instance v3, Ltk/c;

    invoke-virtual {v2}, Lhd/n;->l()Lel/i;

    move-result-object v4

    invoke-virtual {v4}, Lel/i;->p()I

    move-result v4

    const/4 v5, 0x2

    invoke-direct {v3, v4, v11, v5}, Ltk/c;-><init>(III)V

    new-instance v4, Ltk/d;

    invoke-virtual {v2}, Lhd/n;->l()Lel/i;

    move-result-object v5

    invoke-virtual {v5}, Lel/i;->n()I

    move-result v5

    invoke-static/range {v27 .. v27}, Lmv/e;->q(I)I

    move-result v13

    invoke-direct {v4, v5, v13}, Ltk/d;-><init>(II)V

    const/16 v5, 0x3f

    const/4 v13, 0x0

    invoke-static {v5, v13, v13, v13}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    new-instance v13, Landroid/util/SizeF;

    const/4 v14, 0x0

    move/from16 v20, v11

    const/high16 v11, 0x40800000    # 4.0f

    invoke-direct {v13, v14, v11}, Landroid/util/SizeF;-><init>(FF)V

    invoke-static/range {v20 .. v20}, Lmv/e;->q(I)I

    move-result v11

    int-to-float v11, v11

    new-instance v14, Ltk/e;

    invoke-direct {v14, v5, v11, v13}, Ltk/e;-><init>(IFLandroid/util/SizeF;)V

    invoke-direct {v12, v3, v4, v14}, Luk/a;-><init>(Ltk/c;Ltk/d;Ltk/e;)V

    const-string v11, "\u00a0"

    invoke-virtual {v0, v11}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    new-instance v0, Lbi/h;

    const/4 v5, 0x4

    move-object v3, v1

    move-object v4, v2

    move-object v2, v15

    move-object/from16 v1, p2

    invoke-direct/range {v0 .. v5}, Lbi/h;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    move-object/from16 v48, v1

    move-object v1, v0

    move-object/from16 v0, v48

    sget-object v2, Lhd/m;->d:Lhd/m;

    if-eq v6, v2, :cond_92

    sget-object v2, Lhd/m;->i:Lhd/m;

    if-ne v6, v2, :cond_91

    goto :goto_54

    :cond_91
    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    invoke-virtual {v1, v0}, Lbi/h;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v18, 0x0

    aget-object v1, v2, v18

    if-eqz v1, :cond_94

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    const/16 v13, 0x21

    invoke-virtual {v0, v1, v3, v2, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_57

    :cond_92
    :goto_54
    filled-new-array {v7, v8, v9, v10, v12}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    invoke-virtual {v1, v0}, Lbi/h;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x0

    const/4 v8, 0x5

    :goto_55
    if-ge v1, v8, :cond_94

    aget-object v4, v2, v1

    if-eqz v4, :cond_93

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    const/16 v13, 0x21

    invoke-virtual {v0, v4, v3, v5, v13}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_56

    :cond_93
    const/16 v13, 0x21

    :goto_56
    add-int/lit8 v1, v1, 0x1

    goto :goto_55

    :cond_94
    :goto_57
    invoke-virtual {v0, v11}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    goto/16 :goto_1b

    :cond_95
    instance-of v1, v15, Lfa/k0;

    if-eqz v1, :cond_96

    sget-object v1, Lcom/discord/crash_reporting/CrashReporting;->INSTANCE:Lcom/discord/crash_reporting/CrashReporting;

    check-cast v15, Lfa/k0;

    invoke-virtual {v15}, Lfa/k0;->d()Ljava/lang/Throwable;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/discord/crash_reporting/CrashReporting;->d(Lcom/discord/crash_reporting/CrashReporting;Ljava/lang/Throwable;)V

    const-string v1, "\ufffd\ufffd\ufffd"

    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    goto/16 :goto_1b

    :cond_96
    new-instance v0, Landroidx/datastore/preferences/protobuf/e1;

    const/16 v1, 0x1c

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroidx/datastore/preferences/protobuf/e1;-><init>(IZ)V

    throw v0

    :goto_58
    invoke-virtual {v0, v14}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    :goto_59
    move-object v9, v0

    move v12, v2

    move-object/from16 v10, v17

    move/from16 v0, v22

    move-object/from16 v11, v28

    move-object/from16 v2, p1

    goto/16 :goto_0

    :cond_97
    invoke-static {}, Lu1/e;->c0()V

    const/16 v19, 0x0

    throw v19

    :cond_98
    move-object v0, v9

    if-eqz p3, :cond_99

    invoke-static {v0}, Lay/p;->Q(Lxm/b;)V

    :cond_99
    return-void
.end method

.method public static final L(Lnn/d;Lc60/j;)Lnn/d;
    .locals 6

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "additionalAnnotations"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Lc60/j;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    new-instance v0, Lnn/d;

    iget-object v1, p0, Lnn/d;->d:Ljava/lang/Object;

    check-cast v1, Lr60/a;

    iget-object v2, p0, Lnn/d;->e:Ljava/lang/Object;

    check-cast v2, Lr60/e;

    sget-object v3, Lw40/i;->i:Lw40/i;

    new-instance v4, La60/f;

    const/16 v5, 0x10

    invoke-direct {v4, p0, v5, p1}, La60/f;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {v3, v4}, Lv90/d;->C(Lw40/i;Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lnn/d;-><init>(Lr60/a;Lr60/e;Lkotlin/Lazy;)V

    return-object v0
.end method

.method public static L0(Lhb/h;Landroid/content/Context;Ljava/lang/String;ZZZZLandroid/text/TextPaint;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Ll50/b;Ll50/b;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Ll50/d;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lel/i;FLjava/lang/Float;ZLhd/j;I)Lxm/b;
    .locals 43

    move-object/from16 v0, p0

    move/from16 v1, p30

    and-int/lit16 v2, v1, 0x80

    if-eqz v2, :cond_0

    const/16 v27, 0x0

    goto :goto_0

    :cond_0
    move/from16 v27, p8

    :goto_0
    and-int/lit16 v2, v1, 0x100

    if-eqz v2, :cond_1

    new-instance v2, Lhd/b;

    const/16 v4, 0x8

    invoke-direct {v2, v4}, Lhd/b;-><init>(I)V

    move-object v9, v2

    goto :goto_1

    :cond_1
    move-object/from16 v9, p9

    :goto_1
    and-int/lit16 v2, v1, 0x200

    if-eqz v2, :cond_2

    new-instance v2, Lhd/b;

    const/16 v4, 0x11

    invoke-direct {v2, v4}, Lhd/b;-><init>(I)V

    move-object v10, v2

    goto :goto_2

    :cond_2
    move-object/from16 v10, p10

    :goto_2
    and-int/lit16 v2, v1, 0x400

    if-eqz v2, :cond_3

    new-instance v2, Lhd/s;

    const/4 v4, 0x0

    invoke-direct {v2, v4}, Lhd/s;-><init>(I)V

    move-object v12, v2

    goto :goto_3

    :cond_3
    move-object/from16 v12, p11

    :goto_3
    and-int/lit16 v2, v1, 0x800

    if-eqz v2, :cond_4

    new-instance v2, Lhd/s;

    const/4 v4, 0x1

    invoke-direct {v2, v4}, Lhd/s;-><init>(I)V

    move-object v13, v2

    goto :goto_4

    :cond_4
    move-object/from16 v13, p12

    :goto_4
    and-int/lit16 v2, v1, 0x1000

    if-eqz v2, :cond_5

    new-instance v2, Lhd/b;

    const/16 v4, 0x12

    invoke-direct {v2, v4}, Lhd/b;-><init>(I)V

    move-object v14, v2

    goto :goto_5

    :cond_5
    move-object/from16 v14, p13

    :goto_5
    and-int/lit16 v2, v1, 0x2000

    if-eqz v2, :cond_6

    new-instance v2, Lcom/discord/nativeapp/push/e;

    const/16 v4, 0x13

    invoke-direct {v2, v4}, Lcom/discord/nativeapp/push/e;-><init>(I)V

    move-object v15, v2

    goto :goto_6

    :cond_6
    move-object/from16 v15, p14

    :goto_6
    and-int/lit16 v2, v1, 0x4000

    if-eqz v2, :cond_7

    new-instance v2, Lhd/p;

    const/4 v4, 0x0

    invoke-direct {v2, v4}, Lhd/p;-><init>(I)V

    goto :goto_7

    :cond_7
    move-object/from16 v2, p15

    :goto_7
    const v4, 0x8000

    and-int/2addr v4, v1

    if-eqz v4, :cond_8

    new-instance v4, Lhd/b;

    const/16 v5, 0x9

    invoke-direct {v4, v5}, Lhd/b;-><init>(I)V

    goto :goto_8

    :cond_8
    move-object/from16 v4, p16

    :goto_8
    const/high16 v5, 0x10000

    and-int/2addr v5, v1

    if-eqz v5, :cond_9

    new-instance v5, Lhd/b;

    const/16 v6, 0xa

    invoke-direct {v5, v6}, Lhd/b;-><init>(I)V

    goto :goto_9

    :cond_9
    move-object/from16 v5, p17

    :goto_9
    const/high16 v6, 0x20000

    and-int/2addr v6, v1

    if-eqz v6, :cond_a

    new-instance v6, Lhd/b;

    const/16 v7, 0xb

    invoke-direct {v6, v7}, Lhd/b;-><init>(I)V

    move-object/from16 v19, v6

    goto :goto_a

    :cond_a
    move-object/from16 v19, p18

    :goto_a
    const/high16 v6, 0x40000

    and-int/2addr v6, v1

    if-eqz v6, :cond_b

    new-instance v6, Lhd/b;

    const/16 v7, 0xc

    invoke-direct {v6, v7}, Lhd/b;-><init>(I)V

    goto :goto_b

    :cond_b
    move-object/from16 v6, p19

    :goto_b
    const/high16 v7, 0x80000

    and-int/2addr v7, v1

    if-eqz v7, :cond_c

    new-instance v7, Lhd/b;

    const/16 v8, 0xd

    invoke-direct {v7, v8}, Lhd/b;-><init>(I)V

    goto :goto_c

    :cond_c
    move-object/from16 v7, p20

    :goto_c
    const/high16 v8, 0x100000

    and-int/2addr v8, v1

    if-eqz v8, :cond_d

    new-instance v8, Lhd/b;

    const/16 v11, 0xe

    invoke-direct {v8, v11}, Lhd/b;-><init>(I)V

    goto :goto_d

    :cond_d
    move-object/from16 v8, p21

    :goto_d
    const/high16 v11, 0x200000

    and-int/2addr v11, v1

    if-eqz v11, :cond_e

    new-instance v11, Lhd/b;

    const/16 v3, 0xf

    invoke-direct {v11, v3}, Lhd/b;-><init>(I)V

    goto :goto_e

    :cond_e
    move-object/from16 v11, p22

    :goto_e
    const/high16 v3, 0x400000

    and-int/2addr v3, v1

    if-eqz v3, :cond_f

    new-instance v3, Lib/a;

    const/16 v1, 0xb

    invoke-direct {v3, v1}, Lib/a;-><init>(I)V

    goto :goto_f

    :cond_f
    move-object/from16 v3, p23

    :goto_f
    const/high16 v1, 0x800000

    and-int v1, p30, v1

    if-eqz v1, :cond_10

    new-instance v1, Lhd/b;

    move-object/from16 p8, v11

    const/16 v11, 0x10

    invoke-direct {v1, v11}, Lhd/b;-><init>(I)V

    goto :goto_10

    :cond_10
    move-object/from16 p8, v11

    move-object/from16 v1, p24

    :goto_10
    const/high16 v11, 0x1000000

    and-int v11, p30, v11

    if-eqz v11, :cond_11

    const/16 v30, 0x0

    goto :goto_11

    :cond_11
    const/4 v11, 0x1

    move/from16 v30, v11

    :goto_11
    const/high16 v11, 0x2000000

    and-int v11, p30, v11

    if-eqz v11, :cond_12

    invoke-static {}, Lel/m0;->a()Lel/i;

    move-result-object v11

    move-object/from16 v38, v11

    goto :goto_12

    :cond_12
    move-object/from16 v38, p25

    :goto_12
    const/high16 v11, 0x4000000

    and-int v11, p30, v11

    if-eqz v11, :cond_13

    const/high16 v11, -0x40800000    # -1.0f

    move/from16 v39, v11

    goto :goto_13

    :cond_13
    move/from16 v39, p26

    :goto_13
    const/high16 v11, 0x8000000

    and-int v11, p30, v11

    const/16 v42, 0x0

    if-eqz v11, :cond_14

    move-object/from16 v40, v42

    goto :goto_14

    :cond_14
    move-object/from16 v40, p27

    :goto_14
    const/high16 v11, 0x10000000

    and-int v11, p30, v11

    if-eqz v11, :cond_15

    const/16 v41, 0x0

    goto :goto_15

    :cond_15
    move/from16 v41, p28

    :goto_15
    const/high16 v11, 0x20000000

    and-int v11, p30, v11

    if-eqz v11, :cond_16

    new-instance v11, Lxm/b;

    invoke-direct {v11}, Lxm/b;-><init>()V

    move-object/from16 p9, v11

    goto :goto_16

    :cond_16
    move-object/from16 p9, p29

    :goto_16
    const-string v11, "<this>"

    invoke-static {v0, v11}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 p10, v11

    const-string v11, "containerId"

    move-object/from16 v0, p2

    invoke-static {v0, v11}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "onLinkClicked"

    invoke-static {v9, v11}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "onLongTapLink"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "onTapChannel"

    invoke-static {v12, v11}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "onLongPressChannel"

    invoke-static {v13, v11}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "onTapAttachmentLink"

    invoke-static {v14, v11}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "onLongPressAttachmentLink"

    invoke-static {v15, v11}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "onTapMention"

    invoke-static {v2, v11}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "onTapCommand"

    invoke-static {v4, v11}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "onLongPressCommand"

    invoke-static {v5, v11}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "onTapTimestamp"

    invoke-static {v6, v11}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "onTapInlineCode"

    invoke-static {v7, v11}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "onTapEmoji"

    invoke-static {v8, v11}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "onTapSpoiler"

    invoke-static {v3, v11}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "onTapSoundmoji"

    invoke-static {v1, v11}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v11, p0

    instance-of v0, v11, Lhb/b;

    move/from16 v16, v0

    if-eqz v16, :cond_17

    check-cast v11, Lhb/b;

    iget-object v11, v11, Lhb/b;->a:Ljava/util/List;

    invoke-static {v11}, Lfa/z;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Ld10/a;->d(Ljava/lang/CharSequence;)J

    move-result-wide v16

    move-object/from16 v22, v7

    move-object/from16 v23, v8

    move-wide/from16 v7, v16

    move-object/from16 v17, v4

    new-instance v4, Lhd/n;

    sget-object v32, Lhd/m;->d:Lhd/m;

    new-instance v0, Lhd/l;

    move-object/from16 v24, v1

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1, v1}, Lhd/l;-><init>(IIII)V

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    move/from16 v25, p3

    move/from16 v26, p4

    move/from16 v28, p5

    move/from16 v29, p6

    move-object/from16 v31, p7

    move-object/from16 v37, v0

    move-object/from16 v16, v2

    move-object/from16 v20, v3

    move-object/from16 v18, v5

    move-object/from16 v21, v6

    move-object v1, v11

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    move-object/from16 v11, p8

    move-object/from16 v0, p9

    move-object/from16 v2, p10

    invoke-direct/range {v4 .. v41}, Lhd/n;-><init>(Landroid/content/Context;Ljava/lang/String;JLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Ll50/b;Ll50/b;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Ll50/d;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;ZZZZZZLandroid/graphics/Paint;Lhd/m;ILjava/lang/Long;Ljava/lang/Long;ZLhd/l;Lel/i;FLjava/lang/Float;Z)V

    const/4 v3, 0x4

    invoke-static {v1, v4, v0, v3}, Lay/p;->M0(Ljava/util/List;Lhd/n;Lxm/b;I)Lxm/b;

    move-result-object v11

    goto :goto_17

    :cond_17
    move-object/from16 v0, p9

    move-object/from16 v2, p10

    instance-of v1, v11, Lhb/e;

    if-eqz v1, :cond_1e

    move-object v1, v11

    check-cast v1, Lhb/e;

    iget-object v1, v1, Lhb/e;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-object v11, v0

    :goto_17
    invoke-static {v11, v2}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v11}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const-class v1, Landroid/text/style/LeadingMarginSpan;

    const/4 v2, 0x0

    invoke-interface {v11, v2, v0, v1}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getSpans(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v1, v0

    move v3, v2

    :goto_18
    if-ge v3, v1, :cond_1d

    aget-object v2, v0, v3

    check-cast v2, Landroid/text/style/LeadingMarginSpan;

    invoke-interface {v11, v2}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v4

    if-eqz v4, :cond_18

    add-int/lit8 v5, v4, -0x1

    invoke-interface {v11, v5}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    const/16 v6, 0xa

    if-ne v5, v6, :cond_19

    :cond_18
    const/4 v5, 0x4

    goto :goto_1b

    :cond_19
    const/4 v5, 0x4

    invoke-static {v11, v6, v4, v5}, Lh80/p;->B0(Ljava/lang/CharSequence;CII)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    if-ltz v6, :cond_1a

    goto :goto_19

    :cond_1a
    move-object/from16 v7, v42

    :goto_19
    if-eqz v7, :cond_1b

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v6

    goto :goto_1a

    :cond_1b
    invoke-interface {v11}, Ljava/lang/CharSequence;->length()I

    move-result v6

    :goto_1a
    if-eq v6, v4, :cond_1c

    invoke-interface {v11, v2}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v4

    invoke-interface {v11, v2}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result v7

    invoke-interface {v11, v2, v4, v6, v7}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    :cond_1c
    :goto_1b
    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    :cond_1d
    return-object v11

    :cond_1e
    new-instance v0, Landroidx/datastore/preferences/protobuf/e1;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroidx/datastore/preferences/protobuf/e1;-><init>(Z)V

    throw v0
.end method

.method public static M(Ljava/lang/String;Landroid/os/Bundle;)La2/g;
    .locals 4

    const-string v0, "androidx.credentials.TYPE_RESTORE_CREDENTIAL"

    const-string v1, "data"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "androidx.credentials.TYPE_PUBLIC_KEY_CREDENTIAL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Le2/a; {:try_start_0 .. :try_end_0} :catch_4

    if-eqz v0, :cond_3

    :try_start_1
    const-string v0, "androidx.credentials.BUNDLE_KEY_AUTHENTICATION_RESPONSE_JSON"

    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, La2/c0;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;)V

    invoke-direct {v1, v0, p1}, La2/c0;-><init>(Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object v1

    :catch_0
    :try_start_2
    new-instance v0, Le2/a;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    throw v0

    :sswitch_1
    const-string v0, "android.credentials.TYPE_PASSWORD_CREDENTIAL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_2
    .catch Le2/a; {:try_start_2 .. :try_end_2} :catch_4

    if-eqz v0, :cond_3

    :try_start_3
    const-string v0, "androidx.credentials.BUNDLE_KEY_ID"

    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "androidx.credentials.BUNDLE_KEY_PASSWORD"

    invoke-virtual {p1, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, La2/v;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;)V

    invoke-static {v1}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;)V

    const/4 v0, 0x1

    invoke-direct {v2, v0, v1, p1}, La2/v;-><init>(ILjava/lang/String;Landroid/os/Bundle;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    return-object v2

    :catch_1
    :try_start_4
    new-instance v0, Le2/a;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    throw v0

    :sswitch_2
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "androidx.credentials.BUNDLE_KEY_GET_RESTORE_CREDENTIAL_RESPONSE"

    invoke-virtual {p1, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    new-instance v2, La2/v;

    invoke-direct {v2, v0, p1}, La2/g;-><init>(Ljava/lang/String;Landroid/os/Bundle;)V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0
    :try_end_4
    .catch Le2/a; {:try_start_4 .. :try_end_4} :catch_4

    if-eqz v0, :cond_0

    :try_start_5
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    return-object v2

    :catch_2
    :cond_0
    :try_start_6
    const-string v0, "authenticationResponseJson must not be empty, and must be a valid JSON"

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    new-instance v0, Lb2/r;

    const-string v1, "The device does not contain a restore credential."

    invoke-direct {v0, v1}, Lb2/r;-><init>(Ljava/lang/CharSequence;)V

    throw v0

    :sswitch_3
    const-string v0, "androidx.credentials.TYPE_DIGITAL_CREDENTIAL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_6
    .catch Le2/a; {:try_start_6 .. :try_end_6} :catch_4

    if-eqz v0, :cond_3

    :try_start_7
    const-string v0, "androidx.credentials.BUNDLE_KEY_REQUEST_JSON"

    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;)V

    instance-of v1, v0, [B

    if-eqz v1, :cond_2

    new-instance v1, La2/w;

    new-instance v2, Ljava/lang/String;

    check-cast v0, [B

    sget-object v3, Lh80/a;->a:Ljava/nio/charset/Charset;

    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v1, v2, p1}, La2/w;-><init>(Ljava/lang/String;Landroid/os/Bundle;)V

    return-object v1

    :cond_2
    new-instance v1, La2/w;

    check-cast v0, Ljava/lang/String;

    invoke-direct {v1, v0, p1}, La2/w;-><init>(Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    return-object v1

    :catch_3
    :try_start_8
    new-instance v0, Le2/a;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    throw v0

    :cond_3
    :goto_0
    new-instance v0, Le2/a;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    throw v0
    :try_end_8
    .catch Le2/a; {:try_start_8 .. :try_end_8} :catch_4

    :catch_4
    new-instance v0, La2/v;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0, p1}, La2/v;-><init>(ILjava/lang/String;Landroid/os/Bundle;)V

    return-object v0

    :sswitch_data_0
    .sparse-switch
        -0x640a7654 -> :sswitch_3
        -0x3ff0a08a -> :sswitch_2
        -0x20663139 -> :sswitch_1
        -0x5aa2881 -> :sswitch_0
    .end sparse-switch
.end method

.method public static synthetic M0(Ljava/util/List;Lhd/n;Lxm/b;I)Lxm/b;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    new-instance p2, Lxm/b;

    invoke-direct {p2}, Lxm/b;-><init>()V

    :cond_0
    const/4 p3, 0x1

    invoke-static {p0, p1, p2, p3}, Lay/p;->K0(Ljava/util/List;Lhd/n;Lxm/b;Z)V

    return-object p2
.end method

.method public static final N(Lb60/c;Lw50/g;Z)Lw50/g;
    .locals 3

    const-string v0, "descriptor"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lh70/g;->a(Lb60/c;)Z

    move-result v0

    if-nez v0, :cond_9

    invoke-interface {p0}, Lb60/b;->r1()Ljava/util/List;

    move-result-object v0

    const-string v1, "getContextReceiverParameters(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Le60/w;

    invoke-virtual {v1}, Le60/w;->getType()Lv70/x;

    move-result-object v1

    invoke-static {v1}, Lh70/g;->f(Lv70/x;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_3

    :cond_2
    :goto_0
    invoke-interface {p0}, Lb60/b;->D0()Ljava/util/List;

    move-result-object v0

    const-string v1, "getValueParameters(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_1

    :cond_3
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Le60/r0;

    check-cast v1, Le60/s0;

    invoke-virtual {v1}, Le60/s0;->getType()Lv70/x;

    move-result-object v1

    const-string v2, "getType(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lh70/g;->f(Lv70/x;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_3

    :cond_5
    :goto_1
    invoke-interface {p0}, Lb60/b;->getReturnType()Lv70/x;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lv70/x;->m()Lv70/m0;

    move-result-object v0

    invoke-interface {v0}, Lv70/m0;->b()Lb60/h;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-static {v0}, Lh70/g;->b(Lb60/k;)Z

    move-result v0

    goto :goto_2

    :cond_6
    const/4 v0, 0x0

    :goto_2
    if-ne v0, v1, :cond_7

    goto :goto_3

    :cond_7
    invoke-static {p0}, Lay/p;->V(Lb60/c;)Lv70/x;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-static {v0}, Lh70/g;->f(Lv70/x;)Z

    move-result v0

    if-ne v0, v1, :cond_8

    goto :goto_3

    :cond_8
    return-object p1

    :cond_9
    :goto_3
    new-instance v0, Lw50/c0;

    invoke-direct {v0, p0, p1, p2}, Lw50/c0;-><init>(Lb60/c;Lw50/g;Z)V

    return-object v0
.end method

.method public static N0(Lhb/h;Landroid/content/Context;Ljava/lang/String;Landroid/text/TextPaint;Lkotlin/jvm/functions/Function1;)Lxm/b;
    .locals 32

    const/16 v30, 0x0

    const v31, 0x3ffbff80

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v8, p3

    move-object/from16 v20, p4

    invoke-static/range {v1 .. v31}, Lay/p;->L0(Lhb/h;Landroid/content/Context;Ljava/lang/String;ZZZZLandroid/text/TextPaint;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Ll50/b;Ll50/b;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Ll50/d;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lel/i;FLjava/lang/Float;ZLhd/j;I)Lxm/b;

    move-result-object v0

    return-object v0
.end method

.method public static final O(ILxm/b;)V
    .locals 4

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_2

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lmv/e;->k(Landroid/text/SpannableStringBuilder;Landroid/text/style/AbsoluteSizeSpan;)V

    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    const-class v2, Lcom/discord/span/utilities/spannable/VerticalSpacerSpan;

    invoke-interface {p1, v0, v1, v2}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lx40/k;->r0([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/discord/span/utilities/spannable/VerticalSpacerSpan;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/text/style/AbsoluteSizeSpan;->getSize()I

    move-result v1

    if-ge v1, p0, :cond_3

    new-instance v1, Lcom/discord/span/utilities/spannable/VerticalSpacerSpan;

    invoke-direct {v1, p0}, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/text/SpannableStringBuilder;->getSpanStart(Ljava/lang/Object;)I

    move-result p0

    const/4 v2, -0x1

    if-ne p0, v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v0}, Landroid/text/SpannableStringBuilder;->getSpanEnd(Ljava/lang/Object;)I

    move-result v3

    if-ne v3, v2, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p1, v0}, Landroid/text/SpannableStringBuilder;->getSpanFlags(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {p1, v0}, Landroid/text/SpannableStringBuilder;->removeSpan(Ljava/lang/Object;)V

    invoke-virtual {p1, v1, p0, v3, v2}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    return-void

    :cond_2
    new-instance v0, Lcom/discord/span/utilities/spannable/VerticalSpacerSpan;

    invoke-direct {v0, p0}, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    const-string v1, "\n"

    invoke-virtual {p1, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    const/4 v1, 0x0

    aget-object p0, p0, v1

    if-eqz p0, :cond_3

    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    const/16 v2, 0x21

    invoke-virtual {p1, p0, v0, v1, v2}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_3
    :goto_0
    return-void
.end method

.method public static final O0(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    const-string v0, "lower"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "upper"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, ""

    const-string v1, "?"

    const/4 v2, 0x0

    invoke-static {p1, v1, v0, v2}, Lh80/w;->j0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p1, v1, v2}, Lh80/w;->e0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")?"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    return v2

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static final P(Lh8/c;Le70/b;Lb70/f;)Lg60/b;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "classId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "metadataVersion"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Lh8/c;->w(Le70/b;Lb70/f;)Lm90/a0;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object p0, p0, Lm90/a0;->e:Ljava/lang/Object;

    check-cast p0, Lg60/b;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static final Q(Lxm/b;)V
    .locals 4

    const-string v0, "\n"

    invoke-static {p0, v0}, Lh80/p;->v0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    const-class v2, Landroid/text/style/AbsoluteSizeSpan;

    invoke-interface {p0, v0, v1, v2}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lx40/k;->r0([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/text/style/AbsoluteSizeSpan;

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance v1, Landroid/text/style/AbsoluteSizeSpan;

    invoke-virtual {v0}, Landroid/text/style/AbsoluteSizeSpan;->getSize()I

    move-result v0

    invoke-direct {v1, v0}, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    const-string v2, "\u200b"

    invoke-virtual {p0, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    const/4 v2, 0x0

    aget-object v0, v0, v2

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    const/16 v3, 0x21

    invoke-virtual {p0, v0, v1, v2, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static final R(Ls7/c;Ljava/lang/String;)Ljava/util/List;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-virtual {p0, p1}, Ls7/c;->a(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lx40/p;->D1(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p1

    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {p1}, Lx40/p;->m1(Ljava/util/AbstractList;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0, v1}, Ls7/c;->a(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lx40/p;->B1(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final R0(Lcom/facebook/react/bridge/ReactContext;Ljava/lang/String;)V
    .locals 2

    const-string v0, "message"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/facebook/react/bridge/ReactContext;->hasActiveReactInstance()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const-class v0, Lcom/facebook/react/util/RCTLog;

    invoke-virtual {p0, v0}, Lcom/facebook/react/bridge/ReactContext;->getJSModule(Ljava/lang/Class;)Lcom/facebook/react/bridge/JavaScriptModule;

    move-result-object p0

    check-cast p0, Lcom/facebook/react/util/RCTLog;

    const-string v0, "warn"

    invoke-interface {p0, v0, p1}, Lcom/facebook/react/util/RCTLog;->logIfNoNativeHook(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const-string p0, "ReactNative"

    invoke-static {p0, p1}, Lam/a;->r(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static final S(ILandroid/graphics/Paint;)F
    .locals 2

    const-string v0, "paint"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/graphics/Paint;->getTextSize()F

    move-result v0

    int-to-float p0, p0

    invoke-virtual {p1, p0}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {p1}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p0

    const-string v1, "getFontMetrics(...)"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    iget v1, p0, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget p0, p0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v1, p0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    return v1
.end method

.method public static final V(Lb60/c;)Lv70/x;
    .locals 3

    invoke-interface {p0}, Lb60/b;->K0()Le60/w;

    move-result-object v0

    invoke-interface {p0}, Lb60/b;->H0()Le60/w;

    move-result-object v1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Le60/w;->getType()Lv70/x;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 v0, 0x0

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    instance-of v2, p0, Lb60/j;

    if-eqz v2, :cond_2

    invoke-virtual {v1}, Le60/w;->getType()Lv70/x;

    move-result-object p0

    return-object p0

    :cond_2
    invoke-interface {p0}, Lb60/k;->o()Lb60/k;

    move-result-object p0

    instance-of v1, p0, Lb60/e;

    if-eqz v1, :cond_3

    check-cast p0, Lb60/e;

    goto :goto_0

    :cond_3
    move-object p0, v0

    :goto_0
    if-eqz p0, :cond_4

    invoke-interface {p0}, Lb60/e;->v()Lv70/b0;

    move-result-object p0

    return-object p0

    :cond_4
    :goto_1
    return-object v0
.end method

.method public static final X(I)F
    .locals 1

    int-to-float p0, p0

    const/high16 v0, 0x3e800000    # 0.25f

    mul-float/2addr p0, v0

    return p0
.end method

.method public static final Z(Ljava/lang/String;)F
    .locals 1

    const-string v0, "post"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "forum"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const p0, 0x3e4ccccd    # 0.2f

    return p0
.end method

.method public static final a0(FLjava/lang/String;)I
    .locals 2

    const/16 v0, 0x14

    int-to-float v0, v0

    invoke-static {v0}, Lmv/e;->p(F)I

    move-result v0

    const/4 v1, 0x0

    cmpl-float v1, p0, v1

    if-ltz v1, :cond_5

    float-to-double v0, p0

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p0

    sparse-switch p0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string p0, "forum"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :sswitch_1
    const-string p0, "post"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const-wide p0, 0x3fe4cccccccccccdL    # 0.65

    goto :goto_1

    :sswitch_2
    const-string p0, "_guild"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const-wide p0, 0x3feb333333333333L    # 0.85

    goto :goto_1

    :sswitch_3
    const-string p0, "_emoji"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const-wide p0, 0x3feed0e560418937L    # 0.963

    goto :goto_1

    :sswitch_4
    const-string p0, "_caret"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    const-wide p0, 0x3fe199999999999aL    # 0.55

    goto :goto_1

    :cond_4
    :goto_0
    const-wide/high16 p0, 0x3fe8000000000000L    # 0.75

    :goto_1
    mul-double/2addr v0, p0

    double-to-int p0, v0

    return p0

    :cond_5
    return v0

    :sswitch_data_0
    .sparse-switch
        -0x5842b57c -> :sswitch_4
        -0x58211cb9 -> :sswitch_3
        -0x5801610c -> :sswitch_2
        0x3498a0 -> :sswitch_1
        0x5d18d21 -> :sswitch_0
    .end sparse-switch
.end method

.method public static final b(FFFFLf0/c;)J
    .locals 21

    move-object/from16 v0, p4

    invoke-virtual {v0}, Lf0/c;->c()Z

    move-result v1

    const/16 v2, 0x10

    const/16 v3, 0x20

    const/high16 v4, 0x3f000000    # 0.5f

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    if-eqz v1, :cond_8

    cmpg-float v0, p3, v6

    if-gez v0, :cond_0

    move v0, v6

    goto :goto_0

    :cond_0
    move/from16 v0, p3

    :goto_0
    cmpl-float v1, v0, v5

    if-lez v1, :cond_1

    move v0, v5

    :cond_1
    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr v0, v1

    add-float/2addr v0, v4

    float-to-int v0, v0

    shl-int/lit8 v0, v0, 0x18

    cmpg-float v7, p0, v6

    if-gez v7, :cond_2

    move v7, v6

    goto :goto_1

    :cond_2
    move/from16 v7, p0

    :goto_1
    cmpl-float v8, v7, v5

    if-lez v8, :cond_3

    move v7, v5

    :cond_3
    mul-float/2addr v7, v1

    add-float/2addr v7, v4

    float-to-int v7, v7

    shl-int/lit8 v2, v7, 0x10

    or-int/2addr v0, v2

    cmpg-float v2, p1, v6

    if-gez v2, :cond_4

    move v2, v6

    goto :goto_2

    :cond_4
    move/from16 v2, p1

    :goto_2
    cmpl-float v7, v2, v5

    if-lez v7, :cond_5

    move v2, v5

    :cond_5
    mul-float/2addr v2, v1

    add-float/2addr v2, v4

    float-to-int v2, v2

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v0, v2

    cmpg-float v2, p2, v6

    if-gez v2, :cond_6

    goto :goto_3

    :cond_6
    move/from16 v6, p2

    :goto_3
    cmpl-float v2, v6, v5

    if-lez v2, :cond_7

    goto :goto_4

    :cond_7
    move v5, v6

    :goto_4
    mul-float/2addr v5, v1

    add-float/2addr v5, v4

    float-to-int v1, v5

    or-int/2addr v0, v1

    int-to-long v0, v0

    shl-long/2addr v0, v3

    sget v2, Le0/a;->c:I

    return-wide v0

    :cond_8
    iget-wide v7, v0, Lf0/c;->b:J

    sget v1, Lf0/b;->e:I

    shr-long/2addr v7, v3

    long-to-int v1, v7

    const/4 v7, 0x3

    if-ne v1, v7, :cond_9

    goto :goto_5

    :cond_9
    const-string v1, "Color only works with ColorSpaces with 3 components"

    invoke-static {v1}, Le0/c;->a(Ljava/lang/String;)V

    :goto_5
    iget v1, v0, Lf0/c;->c:I

    const/4 v7, -0x1

    if-eq v1, v7, :cond_a

    goto :goto_6

    :cond_a
    const-string v7, "Unknown color space, please use a color space in ColorSpaces"

    invoke-static {v7}, Le0/c;->a(Ljava/lang/String;)V

    :goto_6
    const/4 v7, 0x0

    invoke-virtual {v0, v7}, Lf0/c;->b(I)F

    move-result v8

    invoke-virtual {v0, v7}, Lf0/c;->a(I)F

    move-result v9

    cmpg-float v10, p0, v8

    if-gez v10, :cond_b

    goto :goto_7

    :cond_b
    move/from16 v8, p0

    :goto_7
    cmpl-float v10, v8, v9

    if-lez v10, :cond_c

    goto :goto_8

    :cond_c
    move v9, v8

    :goto_8
    invoke-static {v9}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    ushr-int/lit8 v9, v8, 0x1f

    ushr-int/lit8 v10, v8, 0x17

    const/16 v11, 0xff

    and-int/2addr v10, v11

    const v12, 0x7fffff

    and-int v13, v8, v12

    const/high16 v14, 0x800000

    const/16 v15, -0xa

    const/16 v16, 0x31

    const/16 v17, 0x200

    move/from16 v18, v2

    const/16 v2, 0x1f

    move/from16 v19, v3

    const/4 v3, 0x1

    if-ne v10, v11, :cond_e

    if-eqz v13, :cond_d

    move/from16 v8, v17

    goto :goto_9

    :cond_d
    move v8, v7

    :goto_9
    move v10, v2

    goto :goto_b

    :cond_e
    add-int/lit8 v10, v10, -0x70

    if-lt v10, v2, :cond_f

    move v8, v7

    move/from16 v10, v16

    goto :goto_b

    :cond_f
    if-gtz v10, :cond_12

    if-lt v10, v15, :cond_11

    or-int v8, v13, v14

    rsub-int/lit8 v10, v10, 0x1

    shr-int/2addr v8, v10

    and-int/lit16 v10, v8, 0x1000

    if-eqz v10, :cond_10

    add-int/lit16 v8, v8, 0x2000

    :cond_10
    shr-int/lit8 v8, v8, 0xd

    move v10, v7

    goto :goto_b

    :cond_11
    move v8, v7

    move v10, v8

    goto :goto_b

    :cond_12
    shr-int/lit8 v13, v13, 0xd

    and-int/lit16 v8, v8, 0x1000

    if-eqz v8, :cond_13

    shl-int/lit8 v8, v10, 0xa

    or-int/2addr v8, v13

    add-int/2addr v8, v3

    shl-int/lit8 v9, v9, 0xf

    or-int/2addr v8, v9

    :goto_a
    int-to-short v8, v8

    goto :goto_c

    :cond_13
    move v8, v13

    :goto_b
    shl-int/lit8 v9, v9, 0xf

    shl-int/lit8 v10, v10, 0xa

    or-int/2addr v9, v10

    or-int/2addr v8, v9

    goto :goto_a

    :goto_c
    invoke-virtual {v0, v3}, Lf0/c;->b(I)F

    move-result v9

    invoke-virtual {v0, v3}, Lf0/c;->a(I)F

    move-result v10

    cmpg-float v13, p1, v9

    if-gez v13, :cond_14

    goto :goto_d

    :cond_14
    move/from16 v9, p1

    :goto_d
    cmpl-float v13, v9, v10

    if-lez v13, :cond_15

    goto :goto_e

    :cond_15
    move v10, v9

    :goto_e
    invoke-static {v10}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    ushr-int/lit8 v10, v9, 0x1f

    ushr-int/lit8 v13, v9, 0x17

    and-int/2addr v13, v11

    and-int v20, v9, v12

    if-ne v13, v11, :cond_17

    if-eqz v20, :cond_16

    move/from16 v9, v17

    goto :goto_f

    :cond_16
    move v9, v7

    :goto_f
    move v13, v2

    goto :goto_11

    :cond_17
    add-int/lit8 v13, v13, -0x70

    if-lt v13, v2, :cond_18

    move v9, v7

    move/from16 v13, v16

    goto :goto_11

    :cond_18
    if-gtz v13, :cond_1b

    if-lt v13, v15, :cond_1a

    or-int v9, v20, v14

    rsub-int/lit8 v13, v13, 0x1

    shr-int/2addr v9, v13

    and-int/lit16 v13, v9, 0x1000

    if-eqz v13, :cond_19

    add-int/lit16 v9, v9, 0x2000

    :cond_19
    shr-int/lit8 v9, v9, 0xd

    move v13, v7

    goto :goto_11

    :cond_1a
    move v9, v7

    move v13, v9

    goto :goto_11

    :cond_1b
    shr-int/lit8 v20, v20, 0xd

    and-int/lit16 v9, v9, 0x1000

    if-eqz v9, :cond_1c

    shl-int/lit8 v9, v13, 0xa

    or-int v9, v9, v20

    add-int/2addr v9, v3

    shl-int/lit8 v10, v10, 0xf

    or-int/2addr v9, v10

    :goto_10
    int-to-short v9, v9

    goto :goto_12

    :cond_1c
    move/from16 v9, v20

    :goto_11
    shl-int/lit8 v10, v10, 0xf

    shl-int/lit8 v13, v13, 0xa

    or-int/2addr v10, v13

    or-int/2addr v9, v10

    goto :goto_10

    :goto_12
    const/4 v10, 0x2

    invoke-virtual {v0, v10}, Lf0/c;->b(I)F

    move-result v13

    invoke-virtual {v0, v10}, Lf0/c;->a(I)F

    move-result v0

    cmpg-float v10, p2, v13

    if-gez v10, :cond_1d

    goto :goto_13

    :cond_1d
    move/from16 v13, p2

    :goto_13
    cmpl-float v10, v13, v0

    if-lez v10, :cond_1e

    goto :goto_14

    :cond_1e
    move v0, v13

    :goto_14
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    ushr-int/lit8 v10, v0, 0x1f

    ushr-int/lit8 v13, v0, 0x17

    and-int/2addr v13, v11

    and-int/2addr v12, v0

    if-ne v13, v11, :cond_20

    if-eqz v12, :cond_1f

    move/from16 v7, v17

    :cond_1f
    move v0, v7

    move v7, v2

    goto :goto_16

    :cond_20
    add-int/lit8 v13, v13, -0x70

    if-lt v13, v2, :cond_21

    move v0, v7

    move/from16 v7, v16

    goto :goto_16

    :cond_21
    if-gtz v13, :cond_24

    if-lt v13, v15, :cond_23

    or-int v0, v12, v14

    rsub-int/lit8 v2, v13, 0x1

    shr-int/2addr v0, v2

    and-int/lit16 v2, v0, 0x1000

    if-eqz v2, :cond_22

    add-int/lit16 v0, v0, 0x2000

    :cond_22
    shr-int/lit8 v0, v0, 0xd

    goto :goto_16

    :cond_23
    move v0, v7

    goto :goto_16

    :cond_24
    shr-int/lit8 v7, v12, 0xd

    and-int/lit16 v0, v0, 0x1000

    if-eqz v0, :cond_25

    shl-int/lit8 v0, v13, 0xa

    or-int/2addr v0, v7

    add-int/2addr v0, v3

    shl-int/lit8 v2, v10, 0xf

    or-int/2addr v0, v2

    :goto_15
    int-to-short v0, v0

    goto :goto_17

    :cond_25
    move v0, v7

    move v7, v13

    :goto_16
    shl-int/lit8 v2, v10, 0xf

    shl-int/lit8 v3, v7, 0xa

    or-int/2addr v2, v3

    or-int/2addr v0, v2

    goto :goto_15

    :goto_17
    cmpg-float v2, p3, v6

    if-gez v2, :cond_26

    goto :goto_18

    :cond_26
    move/from16 v6, p3

    :goto_18
    cmpl-float v2, v6, v5

    if-lez v2, :cond_27

    goto :goto_19

    :cond_27
    move v5, v6

    :goto_19
    const v2, 0x447fc000    # 1023.0f

    mul-float/2addr v5, v2

    add-float/2addr v5, v4

    float-to-int v2, v5

    int-to-long v3, v8

    const-wide/32 v5, 0xffff

    and-long/2addr v3, v5

    const/16 v7, 0x30

    shl-long/2addr v3, v7

    int-to-long v7, v9

    and-long/2addr v7, v5

    shl-long v7, v7, v19

    or-long/2addr v3, v7

    int-to-long v7, v0

    and-long/2addr v5, v7

    shl-long v5, v5, v18

    or-long/2addr v3, v5

    int-to-long v5, v2

    const-wide/16 v7, 0x3ff

    and-long/2addr v5, v7

    const/4 v0, 0x6

    shl-long/2addr v5, v0

    or-long v2, v3, v5

    int-to-long v0, v1

    const-wide/16 v4, 0x3f

    and-long/2addr v0, v4

    or-long/2addr v0, v2

    sget v2, Le0/a;->c:I

    return-wide v0
.end method

.method public static final b0(Ljava/lang/Class;Lb60/c;)Ljava/lang/reflect/Method;
    .locals 3

    const-string v0, "descriptor"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    const-string v0, "unbox-impl"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    new-instance v0, Lk50/a;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No unbox method found in inline class: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " (calling "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x29

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lk50/a;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static final d(J)J
    .locals 1

    const/16 v0, 0x20

    shl-long/2addr p0, v0

    sget v0, Le0/a;->c:I

    return-wide p0
.end method

.method public static final d0(Lv70/b0;)Ljava/util/ArrayList;
    .locals 7

    invoke-static {p0}, Lv70/c;->b(Lv70/x;)Lv70/b0;

    move-result-object v0

    invoke-static {v0}, Lay/p;->e0(Lv70/b0;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lx40/l;->u0(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "unbox-impl-"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lv70/x;->m()Lv70/m0;

    move-result-object p0

    invoke-interface {p0}, Lv70/m0;->b()Lb60/h;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type org.jetbrains.kotlin.descriptors.ClassDescriptor"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lb60/e;

    invoke-static {p0}, Lv50/c2;->j(Lb60/e;)Ljava/lang/Class;

    move-result-object p0

    invoke-static {p0}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-static {v2, v3}, Lx40/l;->u0(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p0, v3, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    return-object v0

    :cond_2
    return-object v1
.end method

.method public static final e0(Lv70/b0;)Ljava/util/ArrayList;
    .locals 7

    invoke-static {p0}, Lh70/g;->g(Lv70/x;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lv70/x;->m()Lv70/m0;

    move-result-object p0

    invoke-interface {p0}, Lv70/m0;->b()Lb60/h;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type org.jetbrains.kotlin.descriptors.ClassDescriptor"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lb60/e;

    sget v0, Ll70/d;->a:I

    invoke-interface {p0}, Lb60/e;->Q0()Lb60/t0;

    move-result-object p0

    instance-of v0, p0, Lb60/b0;

    if-eqz v0, :cond_0

    move-object v1, p0

    check-cast v1, Lb60/b0;

    :cond_0
    invoke-static {v1}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;)V

    iget-object p0, v1, Lb60/b0;->a:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lw40/k;

    iget-object v2, v1, Lw40/k;->d:Ljava/lang/Object;

    check-cast v2, Le70/e;

    iget-object v1, v1, Lw40/k;->e:Ljava/lang/Object;

    check-cast v1, Lv70/b0;

    invoke-static {v1}, Lay/p;->e0(Lv70/b0;)Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_1

    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v1, v4}, Lx40/l;->u0(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Le70/e;->c()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v6, 0x2d

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Le70/e;->c()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lu1/e;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    :cond_2
    invoke-static {v3, v0}, Lx40/p;->z0(Ljava/lang/Iterable;Ljava/util/Collection;)V

    goto :goto_0

    :cond_3
    return-object v0

    :cond_4
    return-object v1
.end method

.method public static j(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;II)V
    .locals 6

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-interface {p0, p2, p3, v0}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x21

    if-ge v2, v1, :cond_1

    aget-object v4, v0, v2

    invoke-interface {p0, v4}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v5

    if-ne v5, p2, :cond_0

    invoke-interface {p0, v4}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v5

    if-ne v5, p3, :cond_0

    invoke-interface {p0, v4}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result v5

    if-ne v5, v3, :cond_0

    invoke-interface {p0, v4}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    invoke-interface {p0, p1, p2, p3, v3}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    return-void
.end method

.method public static j0(Landroid/text/Spanned;)Lcr/t;
    .locals 3

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const-class v1, Lcr/t;

    const/4 v2, 0x0

    invoke-interface {p0, v2, v0, v1}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcr/t;

    invoke-static {p0}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;)V

    invoke-static {p0}, Lx40/k;->r0([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcr/t;

    return-object p0
.end method

.method public static final k0(Ltn/k;Ljava/lang/String;Lcom/facebook/react/bridge/ReadableMap;)Lie/g;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "circle"

    invoke-static {p2, p1, p0}, Lbj/f;->d(Lcom/facebook/react/bridge/ReadableMap;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lie/g;->e:Lie/g;

    return-object p0

    :cond_0
    const-string p0, "rect"

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    sget-object p0, Lie/g;->i:Lie/g;

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p2, "Unknown placeholder shape type "

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final l0(Lcom/facebook/react/bridge/ReadableMap;)Lie/i;
    .locals 23

    move-object/from16 v0, p0

    const-string v1, "placeholderType"

    invoke-interface {v0, v1}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_c

    const/4 v2, 0x1

    const-string v3, "borderRadius"

    if-eq v1, v2, :cond_3

    const/4 v2, 0x2

    if-ne v1, v2, :cond_2

    const-string v1, "placeholderFeedBackgroundColor"

    invoke-static {v0, v1}, Lbj/f;->e(Lcom/facebook/react/bridge/ReadableMap;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move v5, v1

    goto :goto_0

    :cond_0
    move v5, v2

    :goto_0
    invoke-interface {v0, v3}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v1}, Lmv/e;->p(F)I

    move-result v1

    int-to-float v6, v1

    const-string v1, "borderTopLeftRadius"

    invoke-interface {v0, v1}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v1}, Lmv/e;->p(F)I

    move-result v1

    int-to-float v7, v1

    const-string v1, "borderTopRightRadius"

    invoke-interface {v0, v1}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v1}, Lmv/e;->p(F)I

    move-result v1

    int-to-float v8, v1

    const-string v1, "borderBottomLeftRadius"

    invoke-interface {v0, v1}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v1}, Lmv/e;->p(F)I

    move-result v1

    int-to-float v9, v1

    const-string v1, "borderBottomRightRadius"

    invoke-interface {v0, v1}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v1}, Lmv/e;->p(F)I

    move-result v1

    int-to-float v10, v1

    const-string v1, "placeholderFeedColor"

    invoke-interface {v0, v1}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    move-result v11

    const-string v1, "divider"

    invoke-interface {v0, v1}, Lcom/facebook/react/bridge/ReadableMap;->getBoolean(Ljava/lang/String;)Z

    move-result v12

    const-string v1, "dividerColor"

    invoke-static {v0, v1}, Lbj/f;->e(Lcom/facebook/react/bridge/ReadableMap;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    :cond_1
    move v13, v2

    const-string v1, "dividerPaddingLeft"

    invoke-interface {v0, v1}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v1}, Lmv/e;->p(F)I

    move-result v1

    int-to-float v14, v1

    const-string v1, "dividerPaddingRight"

    invoke-interface {v0, v1}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v1}, Lmv/e;->p(F)I

    move-result v1

    int-to-float v15, v1

    const-string v1, "placeholderFeedLabelPadding"

    invoke-interface {v0, v1}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v1}, Lmv/e;->p(F)I

    move-result v1

    int-to-float v1, v1

    const-string v2, "placeholderFeedLabelPaddingInnerRatio"

    invoke-interface {v0, v2}, Lcom/facebook/react/bridge/ReadableMap;->getDouble(Ljava/lang/String;)D

    move-result-wide v2

    double-to-float v2, v2

    const-string v3, "placeholderFeedLabelSize"

    invoke-interface {v0, v3}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    move-result v3

    int-to-float v3, v3

    invoke-static {v3}, Lmv/e;->p(F)I

    move-result v3

    int-to-float v3, v3

    const-string v4, "placeholderFeedLabelSecondarySize"

    invoke-interface {v0, v4}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    move-result v4

    int-to-float v4, v4

    invoke-static {v4}, Lmv/e;->p(F)I

    move-result v4

    int-to-float v4, v4

    move/from16 v19, v1

    const-string v1, "placeholderFeedPadding"

    invoke-interface {v0, v1}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v1}, Lmv/e;->p(F)I

    move-result v1

    int-to-float v1, v1

    move/from16 v16, v1

    const-string v1, "placeholderFeedShapeSize"

    invoke-interface {v0, v1}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v1}, Lmv/e;->p(F)I

    move-result v1

    int-to-float v1, v1

    move/from16 v18, v1

    sget-object v1, Lie/g;->d:Ltn/k;

    move/from16 v20, v2

    const-string v2, "placeholderFeedShape"

    invoke-static {v1, v2, v0}, Lay/p;->k0(Ltn/k;Ljava/lang/String;Lcom/facebook/react/bridge/ReadableMap;)Lie/g;

    move-result-object v17

    move/from16 v22, v4

    new-instance v4, Lie/e;

    move/from16 v21, v3

    invoke-direct/range {v4 .. v22}, Lie/e;-><init>(IFFFFFIZIFFFLie/g;FFFFF)V

    return-object v4

    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Unknown placeholder type "

    invoke-static {v1, v2}, Ll0/h;->i(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    invoke-interface {v0, v3}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v1}, Lmv/e;->p(F)I

    move-result v1

    int-to-float v3, v1

    const-string v1, "placeholderShapeColor"

    invoke-interface {v0, v1}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    move-result v4

    const-string v1, "placeholderShapeCount"

    invoke-interface {v0, v1}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    move-result v5

    const-string v1, "placeholderShapeGap"

    invoke-interface {v0, v1}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v1}, Lmv/e;->p(F)I

    move-result v1

    int-to-float v6, v1

    sget-object v1, Lie/g;->d:Ltn/k;

    const-string v2, "placeholderShape"

    invoke-static {v1, v2, v0}, Lay/p;->k0(Ltn/k;Ljava/lang/String;Lcom/facebook/react/bridge/ReadableMap;)Lie/g;

    move-result-object v11

    const-string v1, "placeholderShapePaddingHorizontal"

    invoke-interface {v0, v1}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v1}, Lmv/e;->p(F)I

    move-result v1

    int-to-float v7, v1

    const-string v1, "placeholderShapePaddingVertical"

    invoke-interface {v0, v1}, Lcom/facebook/react/bridge/ReadableMap;->getInt(Ljava/lang/String;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v1}, Lmv/e;->p(F)I

    move-result v1

    int-to-float v8, v1

    const-string v1, "width"

    invoke-static {v0, v1}, Lbj/f;->e(Lcom/facebook/react/bridge/ReadableMap;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-float v1, v1

    invoke-static {v1}, Lmv/e;->p(F)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    move-object v9, v1

    goto :goto_1

    :cond_4
    move-object v9, v2

    :goto_1
    const-string v1, "height"

    invoke-static {v0, v1}, Lbj/f;->e(Lcom/facebook/react/bridge/ReadableMap;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-float v1, v1

    invoke-static {v1}, Lmv/e;->p(F)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    :cond_5
    move-object v10, v2

    sget-object v1, Lie/b;->d:Lhx/f;

    const-string v2, "horizontalAlignment"

    invoke-interface {v0, v2}, Lcom/facebook/react/bridge/ReadableMap;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    const-string v12, "Unknown alignment: "

    const-string v13, "center"

    const v14, -0x514d33ab

    if-eq v1, v14, :cond_7

    const v15, 0x32a007

    if-eq v1, v15, :cond_6

    const v15, 0x677c21c

    if-ne v1, v15, :cond_b

    const-string v1, "right"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    sget-object v1, Lie/b;->i:Lie/b;

    goto :goto_2

    :cond_6
    const-string v1, "left"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    sget-object v1, Lie/b;->e:Lie/b;

    goto :goto_2

    :cond_7
    invoke-virtual {v2, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    sget-object v1, Lie/b;->v:Lie/b;

    :goto_2
    sget-object v2, Lie/c;->d:Lio/sentry/hints/j;

    const-string v15, "verticalAlignment"

    invoke-interface {v0, v15}, Lcom/facebook/react/bridge/ReadableMap;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v2

    const v15, -0x527265d5

    if-eq v2, v15, :cond_9

    if-eq v2, v14, :cond_8

    const v13, 0x1c155

    if-ne v2, v13, :cond_a

    const-string v2, "top"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    sget-object v0, Lie/c;->e:Lie/c;

    :goto_3
    move-object v12, v0

    goto :goto_4

    :cond_8
    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    sget-object v0, Lie/c;->v:Lie/c;

    goto :goto_3

    :cond_9
    const-string v2, "bottom"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    sget-object v0, Lie/c;->i:Lie/c;

    goto :goto_3

    :goto_4
    new-instance v2, Lie/h;

    move-object v13, v1

    invoke-direct/range {v2 .. v13}, Lie/h;-><init>(FIIFFFLjava/lang/Float;Ljava/lang/Float;Lie/g;Lie/c;Lie/b;)V

    return-object v2

    :cond_a
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {v12, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {v12, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c
    sget-object v0, Lie/f;->a:Lie/f;

    return-object v0
.end method

.method public static final p0(Lhd/n;I)Luk/a;
    .locals 4

    invoke-virtual {p0}, Lhd/n;->m()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lhd/n;->G:Lel/i;

    invoke-virtual {p1}, Lel/i;->J()I

    move-result p1

    :cond_0
    invoke-virtual {p0}, Lhd/n;->m()Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    move p0, v0

    goto :goto_0

    :cond_1
    const/4 p0, 0x3

    :goto_0
    new-instance v1, Luk/a;

    new-instance v2, Ltk/c;

    const/4 v3, 0x4

    invoke-direct {v2, p1, p0, v3, v0}, Ltk/c;-><init>(IIII)V

    const/4 p0, 0x0

    const/4 p1, 0x6

    invoke-direct {v1, v2, p0, p1}, Luk/a;-><init>(Ltk/c;Ltk/d;I)V

    return-object v1
.end method

.method public static final q0(Lxm/b;ZZLandroid/content/Context;IILab/c;)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    :cond_0
    if-eqz p2, :cond_1

    const/16 p1, 0x10

    goto :goto_0

    :cond_1
    const/16 p1, 0x14

    :goto_0
    new-instance p2, Lgc/c0;

    invoke-direct {p2, p3, p4, p1}, Lgc/c0;-><init>(Landroid/content/Context;II)V

    if-nez p6, :cond_2

    new-instance p6, Lab/c;

    const/4 p1, 0x0

    invoke-direct {p6, p5, p1, p1}, Lab/c;-><init>(ILjava/lang/Integer;Ljava/lang/Integer;)V

    :cond_2
    iget-object p1, p2, Lgc/c0;->e:Lbd/e1;

    invoke-virtual {p1, p6}, Lbd/e1;->a(Lab/c;)V

    const-string p1, "#"

    invoke-virtual {p0, p1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p3

    const/16 p4, 0x21

    invoke-virtual {p0, p2, p1, p3, p4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    const-string p1, " "

    invoke-virtual {p0, p1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    return-void
.end method

.method public static final r0(Ljava/lang/String;)I
    .locals 1

    const-string v0, "italic"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x2

    return p0

    :cond_0
    const-string v0, "normal"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public static final s0(Lcom/facebook/react/bridge/ReadableArray;)Ljava/lang/String;
    .locals 7

    if-eqz p0, :cond_24

    invoke-interface {p0}, Lcom/facebook/react/bridge/ReadableArray;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Lcom/facebook/react/bridge/ReadableArray;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_23

    invoke-interface {p0, v2}, Lcom/facebook/react/bridge/ReadableArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_22

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    const-string v4, "stylistic-seventeen"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    goto/16 :goto_1

    :cond_1
    const-string v3, "\'ss17\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_1
    const-string v4, "stylistic-fourteen"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    goto/16 :goto_1

    :cond_2
    const-string v3, "\'ss14\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_2
    const-string v4, "stylistic-nineteen"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    goto/16 :goto_1

    :cond_3
    const-string v3, "\'ss19\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_3
    const-string v4, "common-ligatures"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    goto/16 :goto_1

    :cond_4
    const-string v3, "\'liga\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v3, "\'clig\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_4
    const-string v4, "small-caps"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    goto/16 :goto_1

    :cond_5
    const-string v3, "\'smcp\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_5
    const-string v4, "no-discretionary-ligatures"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    goto/16 :goto_1

    :cond_6
    const-string v3, "\'dlig\' off"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_6
    const-string v4, "stylistic-twenty"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    goto/16 :goto_1

    :cond_7
    const-string v3, "\'ss20\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_7
    const-string v4, "stylistic-twelve"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    goto/16 :goto_1

    :cond_8
    const-string v3, "\'ss12\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_8
    const-string v4, "stylistic-sixteen"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    goto/16 :goto_1

    :cond_9
    const-string v3, "\'ss16\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_9
    const-string v4, "stylistic-two"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    goto/16 :goto_1

    :cond_a
    const-string v3, "\'ss02\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_a
    const-string v4, "stylistic-ten"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b

    goto/16 :goto_1

    :cond_b
    const-string v3, "\'ss10\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_b
    const-string v4, "stylistic-six"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    goto/16 :goto_1

    :cond_c
    const-string v3, "\'ss06\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_c
    const-string v4, "stylistic-one"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_d

    goto/16 :goto_1

    :cond_d
    const-string v3, "\'ss01\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_d
    const-string v4, "stylistic-nine"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e

    goto/16 :goto_1

    :cond_e
    const-string v3, "\'ss09\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_e
    const-string v4, "stylistic-four"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f

    goto/16 :goto_1

    :cond_f
    const-string v3, "\'ss04\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_f
    const-string v4, "stylistic-five"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_10

    goto/16 :goto_1

    :cond_10
    const-string v3, "\'ss05\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_10
    const-string v4, "no-historical-ligatures"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    goto/16 :goto_1

    :cond_11
    const-string v3, "\'hlig\' off"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_11
    const-string v4, "stylistic-eleven"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_12

    goto/16 :goto_1

    :cond_12
    const-string v3, "\'ss11\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_12
    const-string v4, "stylistic-three"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_13

    goto/16 :goto_1

    :cond_13
    const-string v3, "\'ss03\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_13
    const-string v4, "stylistic-seven"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_14

    goto/16 :goto_1

    :cond_14
    const-string v3, "\'ss07\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_14
    const-string v4, "stylistic-eight"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_15

    goto/16 :goto_1

    :cond_15
    const-string v3, "\'ss08\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_15
    const-string v4, "no-common-ligatures"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_16

    goto/16 :goto_1

    :cond_16
    const-string v3, "\'liga\' off"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v3, "\'clig\' off"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_16
    const-string v4, "contextual"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_17

    goto/16 :goto_1

    :cond_17
    const-string v3, "\'calt\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_17
    const-string v4, "no-contextual"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_18

    goto/16 :goto_1

    :cond_18
    const-string v3, "\'calt\' off"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_18
    const-string v4, "oldstyle-nums"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_19

    goto/16 :goto_1

    :cond_19
    const-string v3, "\'onum\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_19
    const-string v4, "discretionary-ligatures"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_1

    :cond_1a
    const-string v3, "\'dlig\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :sswitch_1a
    const-string v4, "tabular-nums"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1b

    goto/16 :goto_1

    :cond_1b
    const-string v3, "\'tnum\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :sswitch_1b
    const-string v4, "historical-ligatures"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1c

    goto :goto_1

    :cond_1c
    const-string v3, "\'hlig\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :sswitch_1c
    const-string v4, "lining-nums"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1d

    goto :goto_1

    :cond_1d
    const-string v3, "\'lnum\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :sswitch_1d
    const-string v4, "proportional-nums"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1e

    goto :goto_1

    :cond_1e
    const-string v3, "\'pnum\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :sswitch_1e
    const-string v4, "stylistic-eighteen"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1f

    goto :goto_1

    :cond_1f
    const-string v3, "\'ss18\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :sswitch_1f
    const-string v4, "stylistic-fifteen"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_20

    goto :goto_1

    :cond_20
    const-string v3, "\'ss15\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :sswitch_20
    const-string v4, "stylistic-thirteen"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_21

    goto :goto_1

    :cond_21
    const-string v3, "\'ss13\'"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_22
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_23
    const/4 v5, 0x0

    const/16 v6, 0x3e

    const-string v2, ", "

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lx40/p;->V0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_24
    :goto_2
    const/4 p0, 0x0

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x7634064c -> :sswitch_20
        -0x733f3500 -> :sswitch_1f
        -0x5b760864 -> :sswitch_1e
        -0x473fc7cb -> :sswitch_1d
        -0x3f4391b7 -> :sswitch_1c
        -0x35963f7b -> :sswitch_1b
        -0x2e038ca3 -> :sswitch_1a
        -0x28122b79 -> :sswitch_19
        -0x2751e650 -> :sswitch_18
        0xed8e6dd -> :sswitch_17
        0x1051fb51 -> :sswitch_16
        0x1147aaf2 -> :sswitch_15
        0x11ac52f2 -> :sswitch_14
        0x12700270 -> :sswitch_13
        0x127f6801 -> :sswitch_12
        0x24079c3e -> :sswitch_11
        0x3698ad11 -> :sswitch_10
        0x3a60dbef -> :sswitch_f
        0x3a60f263 -> :sswitch_e
        0x3a647def -> :sswitch_d
        0x3bb0ad89 -> :sswitch_c
        0x3bb0bc05 -> :sswitch_b
        0x3bb0bf40 -> :sswitch_a
        0x3bb0c16f -> :sswitch_9
        0x3d6f745f -> :sswitch_8
        0x3e3b2c96 -> :sswitch_7
        0x3e3b33ee -> :sswitch_6
        0x40870c7b -> :sswitch_5
        0x468813e7 -> :sswitch_4
        0x48f49866 -> :sswitch_3
        0x573c3149 -> :sswitch_2
        0x62414bbd -> :sswitch_1
        0x7cff8d4a -> :sswitch_0
    .end sparse-switch
.end method

.method public static final t0(Ljava/lang/String;)I
    .locals 1

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "bold"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto/16 :goto_0

    :sswitch_1
    const-string v0, "900"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto/16 :goto_0

    :cond_0
    const/16 p0, 0x384

    return p0

    :sswitch_2
    const-string v0, "800"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/16 p0, 0x320

    return p0

    :sswitch_3
    const-string v0, "700"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/16 p0, 0x2bc

    return p0

    :sswitch_4
    const-string v0, "600"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    const/16 p0, 0x258

    return p0

    :sswitch_5
    const-string v0, "500"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    const/16 p0, 0x1f4

    return p0

    :sswitch_6
    const-string v0, "400"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8

    goto :goto_0

    :sswitch_7
    const-string v0, "300"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto :goto_0

    :cond_5
    const/16 p0, 0x12c

    return p0

    :sswitch_8
    const-string v0, "200"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto :goto_0

    :cond_6
    const/16 p0, 0xc8

    return p0

    :sswitch_9
    const-string v0, "100"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    goto :goto_0

    :cond_7
    const/16 p0, 0x64

    return p0

    :sswitch_a
    const-string v0, "normal"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8

    goto :goto_0

    :cond_8
    const/16 p0, 0x190

    return p0

    :cond_9
    :goto_0
    const/4 p0, -0x1

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x3df94319 -> :sswitch_a
        0xbdf1 -> :sswitch_9
        0xc1b2 -> :sswitch_8
        0xc573 -> :sswitch_7
        0xc934 -> :sswitch_6
        0xccf5 -> :sswitch_5
        0xd0b6 -> :sswitch_4
        0xd477 -> :sswitch_3
        0xd838 -> :sswitch_2
        0xdbf9 -> :sswitch_1
        0x2e3a85 -> :sswitch_0
    .end sparse-switch
.end method

.method public static final v0(Lag/c1;Ljava/lang/String;Ljava/lang/Number;)V
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Lz80/j;->b(Ljava/lang/Number;)Lkotlinx/serialization/json/d;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lag/c1;->c(Ljava/lang/String;Lkotlinx/serialization/json/b;)Lkotlinx/serialization/json/b;

    return-void
.end method

.method public static final w0(Lag/c1;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Lz80/j;->c(Ljava/lang/String;)Lkotlinx/serialization/json/d;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lag/c1;->c(Ljava/lang/String;Lkotlinx/serialization/json/b;)Lkotlinx/serialization/json/b;

    return-void
.end method

.method public static x0(Lph/zg;)Lph/sa;
    .locals 14

    const-string v0, "r"

    invoke-static {p0, v0}, Ll0/h;->o(Lph/zg;Ljava/lang/String;)Lkotlin/jvm/internal/v;

    move-result-object v2

    new-instance v4, Lkotlin/jvm/internal/v;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    new-instance v5, Lkotlin/jvm/internal/v;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    new-instance v6, Lkotlin/jvm/internal/v;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    new-instance v7, Lkotlin/jvm/internal/v;

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    new-instance v1, Lph/i0;

    const/4 v8, 0x6

    move-object v3, p0

    invoke-direct/range {v1 .. v8}, Lph/i0;-><init>(Lkotlin/jvm/internal/v;Lph/zg;Lkotlin/jvm/internal/v;Lkotlin/jvm/internal/v;Lkotlin/jvm/internal/v;Lkotlin/jvm/internal/v;I)V

    invoke-virtual {v3, v1}, Lph/zg;->j(Lkotlin/jvm/functions/Function1;)V

    new-instance v8, Lph/sa;

    iget-object p0, v2, Lkotlin/jvm/internal/v;->d:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Boolean;

    const-string v0, "missing field "

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    iget-object p0, v4, Lkotlin/jvm/internal/v;->d:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Boolean;

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    iget-object p0, v5, Lkotlin/jvm/internal/v;->d:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Boolean;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v11

    iget-object p0, v6, Lkotlin/jvm/internal/v;->d:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Boolean;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v12

    iget-object p0, v7, Lkotlin/jvm/internal/v;->d:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Boolean;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v13

    invoke-direct/range {v8 .. v13}, Lph/sa;-><init>(ZZZZZ)V

    return-object v8

    :cond_0
    new-instance p0, Lph/yg;

    const-string v1, "sentLoopback"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lph/yg;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Lph/yg;

    const-string v1, "running"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lph/yg;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Lph/yg;

    const-string v1, "foreground"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lph/yg;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    new-instance p0, Lph/yg;

    const-string v1, "loopback"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lph/yg;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    new-instance p0, Lph/yg;

    const-string v1, "wanted"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lph/yg;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final y(Lxm/b;Ljava/util/ArrayList;Lhd/n;Z)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const/16 v3, 0x8

    int-to-float v3, v3

    invoke-static {v3}, Lmv/e;->p(F)I

    move-result v7

    iget v3, v2, Lhd/n;->B:I

    iget-boolean v4, v2, Lhd/n;->y:Z

    iget-object v5, v2, Lhd/n;->G:Lel/i;

    new-instance v12, Landroid/text/style/LeadingMarginSpan$Standard;

    mul-int/lit8 v6, v3, 0x10

    int-to-float v6, v6

    invoke-static {v6}, Lmv/e;->p(F)I

    move-result v6

    invoke-direct {v12, v6}, Landroid/text/style/LeadingMarginSpan$Standard;-><init>(I)V

    const/4 v6, 0x2

    int-to-float v6, v6

    invoke-static {v6}, Lmv/e;->p(F)I

    move-result v8

    new-instance v13, Luk/i;

    invoke-direct {v13, v8}, Luk/i;-><init>(I)V

    const/4 v15, 0x3

    const/4 v9, 0x0

    if-eqz p3, :cond_5

    iget-object v3, v2, Lhd/n;->C:Ljava/lang/Long;

    const-wide/16 v10, 0x1

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    move-object v3, v5

    move-wide/from16 v5, v16

    goto :goto_0

    :cond_0
    move-object v3, v5

    move-wide v5, v10

    :goto_0
    iget-object v8, v2, Lhd/n;->D:Ljava/lang/Long;

    if-eqz v8, :cond_1

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    :cond_1
    if-eqz v4, :cond_2

    new-instance v3, Lfa/g5;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ".  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lfa/g5;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lu1/e;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-static {v3, v2, v0, v9}, Lay/p;->K0(Ljava/util/List;Lhd/n;Lxm/b;Z)V

    invoke-static {v1, v2, v0, v9}, Lay/p;->K0(Ljava/util/List;Lhd/n;Lxm/b;Z)V

    return-void

    :cond_2
    new-instance v4, Luk/f;

    move-wide/from16 v18, v10

    move v11, v9

    move-wide/from16 v8, v18

    iget-object v10, v2, Lhd/n;->z:Landroid/graphics/Paint;

    invoke-virtual {v2}, Lhd/n;->m()Z

    move-result v17

    if-eqz v17, :cond_3

    invoke-virtual {v3}, Lel/i;->J()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move v14, v11

    move-object v11, v3

    move v3, v14

    :goto_1
    const/4 v14, 0x0

    goto :goto_2

    :cond_3
    move v3, v11

    const/4 v11, 0x0

    goto :goto_1

    :goto_2
    invoke-direct/range {v4 .. v11}, Luk/f;-><init>(JIJLandroid/graphics/Paint;Ljava/lang/Integer;)V

    invoke-static {v0, v14}, Lmv/e;->k(Landroid/text/SpannableStringBuilder;Landroid/text/style/AbsoluteSizeSpan;)V

    filled-new-array {v12, v4, v13}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    invoke-static {v1, v2, v0, v3}, Lay/p;->K0(Ljava/util/List;Lhd/n;Lxm/b;Z)V

    move v9, v3

    :goto_3
    if-ge v9, v15, :cond_b

    aget-object v1, v4, v9

    if-eqz v1, :cond_4

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    const/16 v3, 0x21

    invoke-virtual {v0, v1, v5, v2, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_4
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    :cond_5
    move v11, v9

    const/4 v14, 0x0

    if-eqz v4, :cond_7

    new-instance v4, Lfa/g5;

    if-nez v3, :cond_6

    const-string v3, "\u2022  "

    goto :goto_4

    :cond_6
    const-string v3, "\u25e6  "

    :goto_4
    invoke-direct {v4, v3}, Lfa/g5;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Lu1/e;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-static {v3, v2, v0, v11}, Lay/p;->K0(Ljava/util/List;Lhd/n;Lxm/b;Z)V

    invoke-static {v1, v2, v0, v11}, Lay/p;->K0(Ljava/util/List;Lhd/n;Lxm/b;Z)V

    return-void

    :cond_7
    invoke-static {v6}, Lmv/e;->p(F)I

    move-result v4

    invoke-virtual {v2}, Lhd/n;->m()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-virtual {v5}, Lel/i;->J()I

    move-result v5

    goto :goto_5

    :cond_8
    iget-object v6, v2, Lhd/n;->a:Landroid/content/Context;

    const v8, 0x7f060774

    const v9, 0x7f060775

    invoke-static {v6, v8, v9, v5}, Lfl/c;->g(Landroid/content/Context;IILel/i;)I

    move-result v5

    :goto_5
    if-lez v3, :cond_9

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    goto :goto_6

    :cond_9
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    :goto_6
    new-instance v6, Luk/c;

    invoke-direct {v6, v5, v7, v4, v3}, Luk/c;-><init>(IIILandroid/graphics/Paint$Style;)V

    invoke-static {v0, v14}, Lmv/e;->k(Landroid/text/SpannableStringBuilder;Landroid/text/style/AbsoluteSizeSpan;)V

    filled-new-array {v12, v6, v13}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    invoke-static {v1, v2, v0, v11}, Lay/p;->K0(Ljava/util/List;Lhd/n;Lxm/b;Z)V

    move v9, v11

    :goto_7
    if-ge v9, v15, :cond_b

    aget-object v1, v3, v9

    if-eqz v1, :cond_a

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    const/16 v5, 0x21

    invoke-virtual {v0, v1, v4, v2, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_8

    :cond_a
    const/16 v5, 0x21

    :goto_8
    add-int/lit8 v9, v9, 0x1

    goto :goto_7

    :cond_b
    return-void
.end method

.method public static y0(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lwf/a;->a:Lwf/a;

    const-string v0, "Breadcrumb, ["

    const-string v1, "]: "

    invoke-static {v0, p1, v1, p0}, Landroid/support/v4/media/session/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "p"

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Lwf/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static z0(Lp3/a;)V
    .locals 5

    const v0, -0x800001

    iput v0, p0, Lp3/a;->k:F

    const/high16 v0, -0x80000000

    iput v0, p0, Lp3/a;->j:I

    iget-object v0, p0, Lp3/a;->a:Ljava/lang/CharSequence;

    instance-of v1, v0, Landroid/text/Spanned;

    if-eqz v1, :cond_3

    instance-of v1, v0, Landroid/text/Spannable;

    if-nez v1, :cond_0

    invoke-static {v0}, Landroid/text/SpannableString;->valueOf(Ljava/lang/CharSequence;)Landroid/text/SpannableString;

    move-result-object v0

    iput-object v0, p0, Lp3/a;->a:Ljava/lang/CharSequence;

    const/4 v0, 0x0

    iput-object v0, p0, Lp3/a;->b:Landroid/graphics/Bitmap;

    :cond_0
    iget-object p0, p0, Lp3/a;->a:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p0, Landroid/text/Spannable;

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const-class v1, Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-interface {p0, v2, v0, v1}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    array-length v1, v0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, v0, v2

    instance-of v4, v3, Landroid/text/style/AbsoluteSizeSpan;

    if-nez v4, :cond_1

    instance-of v4, v3, Landroid/text/style/RelativeSizeSpan;

    if-eqz v4, :cond_2

    :cond_1
    invoke-interface {p0, v3}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method


# virtual methods
.method public abstract E()Ljava/lang/String;
.end method

.method public abstract F(Landroid/view/ViewGroup$MarginLayoutParams;)I
.end method

.method public abstract G(I)F
.end method

.method public abstract G0(Landroid/view/View;F)Z
.end method

.method public abstract P0(Landroid/view/ViewGroup$MarginLayoutParams;I)V
.end method

.method public abstract Q0(Landroid/view/ViewGroup$MarginLayoutParams;II)V
.end method

.method public abstract T(Landroid/view/ViewGroup$MarginLayoutParams;)I
.end method

.method public abstract U()I
.end method

.method public abstract W()Lb0/f;
.end method

.method public abstract Y()I
.end method

.method public abstract c0()I
.end method

.method public abstract f0()I
.end method

.method public abstract g0(Landroid/view/View;)I
.end method

.method public abstract h0(Landroidx/coordinatorlayout/widget/CoordinatorLayout;)I
.end method

.method public abstract i0()I
.end method

.method public abstract m0(F)Z
.end method

.method public abstract n0(Landroid/view/View;)Z
.end method

.method public abstract o0(FF)Z
.end method

.method public abstract u0(Lb0/f;)V
.end method
