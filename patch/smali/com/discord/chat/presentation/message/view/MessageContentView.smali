.class public Lcom/discord/chat/presentation/message/view/MessageContentView;
.super Lcom/facebook/drawee/span/SimpleDraweeSpanTextView;
.source "SourceFile"

# interfaces
.implements Ltj/a;


# static fields
.field public static final synthetic x:I


# instance fields
.field public final i:Lcom/discord/nativeapp/modules/jn;

.field public v:Ljava/lang/Integer;

.field public final w:Lw40/p;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 7

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x6

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lcom/discord/chat/presentation/message/view/MessageContentView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 7

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lcom/discord/chat/presentation/message/view/MessageContentView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Lcom/facebook/drawee/span/SimpleDraweeSpanTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p1, Lcom/discord/nativeapp/modules/jn;

    invoke-direct {p1}, Lcom/discord/nativeapp/modules/jn;-><init>()V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p1, Lcom/discord/nativeapp/modules/jn;->c:Ljava/util/ArrayList;

    iput-object p1, p0, Lcom/discord/chat/presentation/message/view/MessageContentView;->i:Lcom/discord/nativeapp/modules/jn;

    new-instance p1, Lmc/f1;

    const/4 p2, 0x0

    invoke-direct {p1, p2, p0}, Lmc/f1;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lv90/d;->D(Lkotlin/jvm/functions/Function0;)Lw40/p;

    move-result-object p1

    iput-object p1, p0, Lcom/discord/chat/presentation/message/view/MessageContentView;->w:Lw40/p;

    const/4 p1, 0x0

    const p2, 0x3f866666    # 1.05f

    invoke-virtual {p0, p1, p2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_0

    const/4 p2, 0x0

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    const/4 p3, 0x0

    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/discord/chat/presentation/message/view/MessageContentView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public static c(Lcom/discord/chat/presentation/message/view/MessageContentView;Lic/h0;Lhb/h;Lnc/h;Lnc/g;Ljava/lang/Float;Lki/e;I)V
    .locals 41

    move-object/from16 v0, p3

    move-object/from16 v1, p4

    and-int/lit8 v2, p7, 0x10

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    move-object/from16 v37, v2

    goto :goto_0

    :cond_0
    move-object/from16 v37, p5

    :goto_0
    and-int/lit8 v2, p7, 0x20

    if-eqz v2, :cond_1

    const/4 v2, 0x0

    :goto_1
    move/from16 v38, v2

    goto :goto_2

    :cond_1
    const/4 v2, 0x1

    goto :goto_1

    :goto_2
    and-int/lit8 v2, p7, 0x40

    if-eqz v2, :cond_2

    new-instance v2, Lki/e;

    const/16 v3, 0x1a

    invoke-direct {v2, v3}, Lki/e;-><init>(I)V

    move-object/from16 v28, v2

    goto :goto_3

    :cond_2
    move-object/from16 v28, p6

    :goto_3
    const-string v2, "margins"

    move-object/from16 v4, p1

    invoke-static {v4, v2}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "messageContent"

    move-object/from16 v5, p2

    invoke-static {v5, v2}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "options"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "eventHandlers"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v6, v0, Lnc/h;->a:Ljava/lang/String;

    const-string v2, "value"

    invoke-static {v6, v2}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v7, v0, Lnc/h;->b:Z

    iget-boolean v8, v0, Lnc/h;->c:Z

    iget-boolean v9, v0, Lnc/h;->d:Z

    iget-boolean v10, v0, Lnc/h;->e:Z

    iget-boolean v11, v0, Lnc/h;->f:Z

    iget-object v12, v1, Lnc/g;->a:Lkotlin/jvm/functions/Function1;

    iget-object v13, v1, Lnc/g;->b:Lkotlin/jvm/functions/Function1;

    iget-object v14, v1, Lnc/g;->c:Ll50/b;

    iget-object v15, v1, Lnc/g;->d:Ll50/b;

    iget-object v0, v1, Lnc/g;->e:Lkotlin/jvm/functions/Function1;

    iget-object v2, v1, Lnc/g;->f:Lkotlin/jvm/functions/Function2;

    iget-object v3, v1, Lnc/g;->g:Ll50/d;

    move-object/from16 v16, v0

    iget-object v0, v1, Lnc/g;->h:Lkotlin/jvm/functions/Function1;

    move-object/from16 v19, v0

    iget-object v0, v1, Lnc/g;->i:Lkotlin/jvm/functions/Function1;

    move-object/from16 v20, v0

    iget-object v0, v1, Lnc/g;->j:Lkotlin/jvm/functions/Function1;

    move-object/from16 v21, v0

    iget-object v0, v1, Lnc/g;->k:Lkotlin/jvm/functions/Function0;

    move-object/from16 v22, v0

    iget-object v0, v1, Lnc/g;->l:Lkotlin/jvm/functions/Function1;

    move-object/from16 v23, v0

    iget-object v0, v1, Lnc/g;->m:Lkotlin/jvm/functions/Function1;

    move-object/from16 v24, v0

    iget-object v0, v1, Lnc/g;->n:Lkotlin/jvm/functions/Function1;

    iget-object v1, v1, Lnc/g;->o:Lkotlin/jvm/functions/Function1;

    sget-object v26, Lmc/a0;->i:Lmc/a0;

    const/high16 v39, -0x10000000

    const/16 v40, 0x1

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    move-object/from16 v25, v0

    move-object/from16 v27, v1

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    move-object/from16 v3, p0

    invoke-static/range {v3 .. v40}, Lcom/discord/chat/presentation/message/view/MessageContentView;->d(Lcom/discord/chat/presentation/message/view/MessageContentView;Lic/h0;Lhb/h;Ljava/lang/String;ZZZZZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Ll50/b;Ll50/b;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Ll50/d;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;IIZLjava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Lkb/c;Lel/i;Ljava/lang/Float;ZII)V

    return-void
.end method

.method public static d(Lcom/discord/chat/presentation/message/view/MessageContentView;Lic/h0;Lhb/h;Ljava/lang/String;ZZZZZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Ll50/b;Ll50/b;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Ll50/d;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;IIZLjava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Lkb/c;Lel/i;Ljava/lang/Float;ZII)V
    .locals 36

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v4, p3

    move-object/from16 v2, p20

    and-int/lit8 v3, p36, 0x20

    if-eqz v3, :cond_0

    const/4 v10, 0x0

    goto :goto_0

    :cond_0
    move/from16 v10, p6

    :goto_0
    const/high16 v3, 0x20000

    and-int v3, p36, v3

    if-eqz v3, :cond_1

    new-instance v3, Lki/e;

    const/16 v6, 0x1b

    invoke-direct {v3, v6}, Lki/e;-><init>(I)V

    goto :goto_1

    :cond_1
    move-object/from16 v3, p18

    :goto_1
    const/high16 v6, 0x1000000

    and-int v6, p36, v6

    if-eqz v6, :cond_2

    new-instance v6, Lki/e;

    const/16 v7, 0x1c

    invoke-direct {v6, v7}, Lki/e;-><init>(I)V

    move-object/from16 v24, v6

    goto :goto_2

    :cond_2
    move-object/from16 v24, p25

    :goto_2
    const/high16 v6, 0x10000000

    and-int v6, p36, v6

    if-eqz v6, :cond_3

    const/4 v6, 0x0

    goto :goto_3

    :cond_3
    move-object/from16 v6, p29

    :goto_3
    const/high16 v8, 0x20000000

    and-int v8, p36, v8

    if-eqz v8, :cond_4

    const/4 v8, 0x0

    goto :goto_4

    :cond_4
    move-object/from16 v8, p30

    :goto_4
    const/high16 v9, 0x40000000    # 2.0f

    and-int v11, p36, v9

    if-eqz v11, :cond_5

    const/16 v33, 0x0

    goto :goto_5

    :cond_5
    move-object/from16 v33, p31

    :goto_5
    const/high16 v11, -0x80000000

    and-int v11, p36, v11

    if-eqz v11, :cond_6

    const/4 v11, 0x0

    goto :goto_6

    :cond_6
    move-object/from16 v11, p32

    :goto_6
    and-int/lit8 v12, p37, 0x1

    if-eqz v12, :cond_7

    invoke-static {}, Lel/m0;->a()Lel/i;

    move-result-object v12

    goto :goto_7

    :cond_7
    move-object/from16 v12, p33

    :goto_7
    and-int/lit8 v13, p37, 0x2

    if-eqz v13, :cond_8

    const/16 v29, 0x0

    goto :goto_8

    :cond_8
    move-object/from16 v29, p34

    :goto_8
    and-int/lit8 v13, p37, 0x4

    if-eqz v13, :cond_9

    const/16 v30, 0x0

    goto :goto_9

    :cond_9
    move/from16 v30, p35

    :goto_9
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v13, "margins"

    invoke-static {v1, v13}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "messageContent"

    move-object/from16 v14, p2

    invoke-static {v14, v13}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "$v$c$com-discord-primitives-MessageId$-messageId$0"

    invoke-static {v4, v13}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "onTapLink"

    move-object/from16 v15, p9

    invoke-static {v15, v13}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "onLongTapLink"

    move-object/from16 v5, p10

    invoke-static {v5, v13}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "onTapChannel"

    move-object/from16 v9, p11

    invoke-static {v9, v13}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "onLongPressChannel"

    move-object/from16 v7, p12

    invoke-static {v7, v13}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "onTapAttachmentLink"

    move-object/from16 v5, p13

    invoke-static {v5, v13}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "onLongPressAttachmentLink"

    move-object/from16 v5, p14

    invoke-static {v5, v13}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "onTapMention"

    move-object/from16 v5, p15

    invoke-static {v5, v13}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "onTapCommand"

    move-object/from16 v5, p16

    invoke-static {v5, v13}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "onLongPressCommand"

    move-object/from16 v5, p17

    invoke-static {v5, v13}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "onTapGameMention"

    invoke-static {v3, v13}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "onTapSpoiler"

    move-object/from16 v20, v3

    move-object/from16 v3, p19

    invoke-static {v3, v13}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "onTapTimestamp"

    invoke-static {v2, v13}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "onTapInlineCode"

    move-object/from16 v2, p21

    invoke-static {v2, v13}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "onTapEmoji"

    move-object/from16 v2, p22

    invoke-static {v2, v13}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "onTapSoundmoji"

    move-object/from16 v2, p24

    invoke-static {v2, v13}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "theme"

    invoke-static {v12, v13}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v13, v0, Lcom/discord/chat/presentation/message/view/MessageContentView;->i:Lcom/discord/nativeapp/modules/jn;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v13, Lcom/discord/nativeapp/modules/jn;->b:Ljava/lang/String;

    if-nez v2, :cond_a

    const/4 v2, 0x0

    goto :goto_a

    :cond_a
    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    :goto_a
    if-nez v2, :cond_c

    iget-object v2, v13, Lcom/discord/nativeapp/modules/jn;->c:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 p25, v2

    move-object/from16 v2, v17

    check-cast v2, Lhd/k;

    iget-object v2, v2, Lhd/k;->b:Lp/u;

    invoke-virtual {v2}, Lp/u;->h()V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lp/u;->j(Lwm/a;)V

    move-object/from16 v3, p19

    move-object/from16 v2, p25

    goto :goto_b

    :cond_b
    const/4 v3, 0x0

    iget-object v2, v13, Lcom/discord/nativeapp/modules/jn;->c:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iput-object v3, v13, Lcom/discord/nativeapp/modules/jn;->b:Ljava/lang/String;

    goto :goto_c

    :cond_c
    const/4 v3, 0x0

    :goto_c
    iput-object v4, v13, Lcom/discord/nativeapp/modules/jn;->b:Ljava/lang/String;

    new-instance v2, Lhd/j;

    iget-object v3, v13, Lcom/discord/nativeapp/modules/jn;->c:Ljava/util/ArrayList;

    invoke-direct {v2, v3}, Lhd/j;-><init>(Ljava/util/List;)V

    iget-object v3, v2, Lhd/j;->x:Ljava/util/ArrayList;

    iput-object v3, v13, Lcom/discord/nativeapp/modules/jn;->c:Ljava/util/ArrayList;

    move-object v13, v3

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    move-object/from16 v31, v2

    const-string v2, "getContext(...)"

    invoke-static {v3, v2}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v2

    move-object/from16 p25, v3

    const-string v3, "getFontMetrics(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    iget v3, v2, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v2, v2, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float v28, v3, v2

    invoke-virtual {v0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v9

    const-string v2, "getPaint(...)"

    invoke-static {v9, v2}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    const/high16 v32, 0x1000000

    move-object/from16 v16, p14

    move-object/from16 v17, p15

    move-object/from16 v18, p16

    move-object/from16 v25, p19

    move-object/from16 v21, p20

    move-object/from16 v22, p21

    move-object/from16 v23, p22

    move-object/from16 v26, p24

    move-object/from16 v3, p25

    move-object/from16 v19, v5

    move-object v0, v6

    move-object v1, v8

    move-object/from16 v34, v11

    move-object/from16 v27, v12

    move-object/from16 v35, v13

    move-object v2, v14

    move-object v11, v15

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v8, p8

    move-object/from16 v12, p10

    move-object/from16 v13, p11

    move-object/from16 v15, p13

    move-object v14, v7

    move/from16 v7, p7

    invoke-static/range {v2 .. v32}, Lay/p;->L0(Lhb/h;Landroid/content/Context;Ljava/lang/String;ZZZZLandroid/text/TextPaint;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Ll50/b;Ll50/b;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Ll50/d;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lel/i;FLjava/lang/Float;ZLhd/j;I)Lxm/b;

    move-result-object v2

    move-object/from16 v3, v21

    move-object/from16 v5, v31

    const/4 v6, 0x1

    if-eqz v0, :cond_e

    invoke-static {v0}, Lh80/p;->E0(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_d

    goto :goto_d

    :cond_d
    const/4 v7, 0x0

    goto :goto_e

    :cond_e
    :goto_d
    move v7, v6

    :goto_e
    const/16 v8, 0x21

    if-nez v7, :cond_13

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v9

    const-class v10, Luk/g;

    invoke-virtual {v2, v7, v9, v10}, Landroid/text/SpannableStringBuilder;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v7

    const-string v9, "getSpans(...)"

    invoke-static {v7, v9}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7}, Lx40/k;->r0([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Luk/g;

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, " ("

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    new-instance v0, Landroid/text/style/RelativeSizeSpan;

    const/high16 v10, 0x3f400000    # 0.75f

    invoke-direct {v0, v10}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v10

    invoke-virtual {v2, v0, v9, v10, v8}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    new-instance v0, Landroid/text/style/ForegroundColorSpan;

    if-eqz v33, :cond_f

    invoke-virtual/range {v33 .. v33}, Ljava/lang/Integer;->intValue()I

    move-result v10

    goto :goto_f

    :cond_f
    invoke-static {}, Lel/m0;->a()Lel/i;

    move-result-object v10

    invoke-virtual {v10}, Lel/i;->Z()I

    move-result v10

    :goto_f
    invoke-direct {v0, v10}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v10

    invoke-virtual {v2, v0, v9, v10, v8}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    if-eqz v1, :cond_12

    invoke-static {v1}, Lh80/p;->E0(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_11

    :cond_10
    new-instance v0, Luk/d;

    if-eqz v33, :cond_11

    invoke-virtual/range {v33 .. v33}, Ljava/lang/Integer;->intValue()I

    move-result v10

    goto :goto_10

    :cond_11
    invoke-static {}, Lel/m0;->a()Lel/i;

    move-result-object v10

    invoke-virtual {v10}, Lel/i;->Z()I

    move-result v10

    :goto_10
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v11, Lmc/g1;

    invoke-direct {v11, v6, v1, v3}, Lmc/g1;-><init>(ILjava/lang/String;Lkotlin/jvm/functions/Function1;)V

    const/16 v1, 0xfd

    const/4 v3, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 p7, v0

    move/from16 p14, v1

    move-object/from16 p9, v3

    move-object/from16 p8, v10

    move-object/from16 p13, v11

    move-object/from16 p10, v12

    move-object/from16 p11, v13

    move-object/from16 p12, v14

    invoke-direct/range {p7 .. p14}, Luk/d;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;I)V

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    invoke-virtual {v2, v0, v9, v1, v8}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_12
    :goto_11
    if-eqz v7, :cond_13

    invoke-virtual {v2, v7}, Landroid/text/SpannableStringBuilder;->getSpanStart(Ljava/lang/Object;)I

    move-result v0

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    invoke-virtual {v2, v7}, Landroid/text/SpannableStringBuilder;->getSpanFlags(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {v2, v7, v0, v1, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_13
    move-object/from16 v7, v34

    if-eqz v7, :cond_16

    iget v0, v7, Lkb/c;->a:I

    iget-boolean v1, v7, Lkb/c;->b:Z

    sget v3, Lic/h0;->d:I

    move-object/from16 v3, p1

    move/from16 v9, p27

    move/from16 v10, p28

    invoke-static {v3, v9, v10}, La/a;->I(Lic/h0;IZ)I

    move-result v3

    invoke-direct/range {p0 .. p0}, Lcom/discord/chat/presentation/message/view/MessageContentView;->getShadowView()Lcom/facebook/drawee/span/SimpleDraweeSpanTextView;

    move-result-object v9

    invoke-virtual/range {p0 .. p0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-direct/range {p0 .. p0}, Lcom/discord/chat/presentation/message/view/MessageContentView;->getShadowView()Lcom/facebook/drawee/span/SimpleDraweeSpanTextView;

    move-result-object v9

    invoke-virtual/range {p0 .. p0}, Landroid/widget/TextView;->getTextSize()F

    move-result v10

    const/4 v11, 0x0

    invoke-virtual {v9, v11, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-direct/range {p0 .. p0}, Lcom/discord/chat/presentation/message/view/MessageContentView;->getShadowView()Lcom/facebook/drawee/span/SimpleDraweeSpanTextView;

    move-result-object v9

    const/4 v10, 0x0

    const v12, 0x3f866666    # 1.05f

    invoke-virtual {v9, v10, v12}, Landroid/widget/TextView;->setLineSpacing(FF)V

    invoke-direct/range {p0 .. p0}, Lcom/discord/chat/presentation/message/view/MessageContentView;->getShadowView()Lcom/facebook/drawee/span/SimpleDraweeSpanTextView;

    move-result-object v9

    invoke-virtual {v9, v2}, Lcom/facebook/drawee/span/SimpleDraweeSpanTextView;->setDraweeSpanStringBuilder(Lxm/b;)V

    invoke-direct/range {p0 .. p0}, Lcom/discord/chat/presentation/message/view/MessageContentView;->getShadowView()Lcom/facebook/drawee/span/SimpleDraweeSpanTextView;

    move-result-object v9

    const/high16 v10, 0x40000000    # 2.0f

    invoke-static {v3, v10}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    invoke-static {v11, v11}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v10

    invoke-virtual {v9, v3, v10}, Landroid/view/View;->measure(II)V

    invoke-direct/range {p0 .. p0}, Lcom/discord/chat/presentation/message/view/MessageContentView;->getShadowView()Lcom/facebook/drawee/span/SimpleDraweeSpanTextView;

    move-result-object v3

    invoke-direct/range {p0 .. p0}, Lcom/discord/chat/presentation/message/view/MessageContentView;->getShadowView()Lcom/facebook/drawee/span/SimpleDraweeSpanTextView;

    move-result-object v9

    invoke-virtual {v9}, Landroid/view/View;->getMeasuredWidth()I

    move-result v9

    invoke-direct/range {p0 .. p0}, Lcom/discord/chat/presentation/message/view/MessageContentView;->getShadowView()Lcom/facebook/drawee/span/SimpleDraweeSpanTextView;

    move-result-object v10

    invoke-virtual {v10}, Landroid/view/View;->getMeasuredHeight()I

    move-result v10

    invoke-virtual {v3, v11, v11, v9, v10}, Landroid/view/View;->layout(IIII)V

    invoke-direct/range {p0 .. p0}, Lcom/discord/chat/presentation/message/view/MessageContentView;->getShadowView()Lcom/facebook/drawee/span/SimpleDraweeSpanTextView;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v3

    invoke-direct/range {p0 .. p0}, Lcom/discord/chat/presentation/message/view/MessageContentView;->getShadowView()Lcom/facebook/drawee/span/SimpleDraweeSpanTextView;

    move-result-object v9

    invoke-virtual {v9}, Landroid/widget/TextView;->getLineCount()I

    move-result v9

    if-le v9, v0, :cond_16

    sub-int/2addr v0, v6

    invoke-virtual {v3, v0}, Landroid/text/Layout;->getLineVisibleEnd(I)I

    move-result v0

    if-eqz v1, :cond_15

    iget-object v1, v7, Lkb/c;->c:Ljava/lang/String;

    iget-object v3, v7, Lkb/c;->d:Ljava/lang/Integer;

    const-string v7, "\n"

    invoke-static {v7, v1}, Landroid/support/v4/media/session/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    invoke-virtual {v2, v0, v7, v1}, Landroid/text/SpannableStringBuilder;->replace(IILjava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    new-instance v1, Luk/d;

    sget-object v7, Ljj/a;->d:Ljj/a;

    if-eqz v3, :cond_14

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_12

    :cond_14
    invoke-static {}, Lel/m0;->a()Lel/i;

    move-result-object v3

    invoke-virtual {v3}, Lel/i;->Y()I

    move-result v3

    :goto_12
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v7, Lmc/g1;

    move-object/from16 v9, p23

    const/4 v11, 0x0

    invoke-direct {v7, v11, v4, v9}, Lmc/g1;-><init>(ILjava/lang/String;Lkotlin/jvm/functions/Function1;)V

    const/16 v4, 0xfc

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object/from16 p7, v1

    move-object/from16 p8, v3

    move/from16 p14, v4

    move-object/from16 p13, v7

    move-object/from16 p9, v9

    move-object/from16 p10, v10

    move-object/from16 p11, v11

    move-object/from16 p12, v12

    invoke-direct/range {p7 .. p14}, Luk/d;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;I)V

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    invoke-virtual {v2, v1, v0, v3, v8}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    new-instance v1, Lcom/discord/span/utilities/spannable/BoldSpan;

    invoke-direct {v1}, Lcom/discord/span/utilities/spannable/BoldSpan;-><init>()V

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    invoke-virtual {v2, v1, v0, v3, v8}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_13

    :cond_15
    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    invoke-virtual {v2, v0, v1}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    :cond_16
    :goto_13
    iget-object v0, v5, Lhd/j;->w:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_14
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_17

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lhd/k;

    iget-object v3, v3, Lhd/k;->b:Lp/u;

    invoke-virtual {v3}, Lp/u;->h()V

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lp/u;->j(Lwm/a;)V

    goto :goto_14

    :cond_17
    const/4 v4, 0x0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    invoke-virtual/range {v35 .. v35}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_18
    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lhd/k;

    iget-object v3, v1, Lhd/k;->c:Lxm/a;

    invoke-virtual {v5, v3}, Landroid/text/SpannableStringBuilder;->getSpanStart(Ljava/lang/Object;)I

    move-result v3

    if-gez v3, :cond_18

    iget-object v1, v1, Lhd/k;->b:Lp/u;

    invoke-virtual {v1}, Lp/u;->h()V

    invoke-virtual {v1, v4}, Lp/u;->j(Lwm/a;)V

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_15

    :cond_19
    new-instance v0, Lsk/a;

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Lsk/a;-><init>(Landroid/widget/TextView;)V

    invoke-static {v2, v0}, Ll7/u;->g(Landroid/text/Editable;Ljava/lang/Object;)V

    move-object/from16 v0, p3

    invoke-static {v1, v2, v0}, Lmods/rn/HakeRNHooks;->onMessageContent(Landroid/widget/TextView;Landroid/text/Spannable;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/facebook/drawee/span/SimpleDraweeSpanTextView;->setDraweeSpanStringBuilder(Lxm/b;)V

    invoke-static/range {p26 .. p26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, v1, Lcom/discord/chat/presentation/message/view/MessageContentView;->v:Ljava/lang/Integer;

    invoke-static {v1, v6}, Lir/a;->o(Landroid/widget/TextView;Z)V

    new-instance v0, Lad/u;

    invoke-direct {v0, v1}, Lad/u;-><init>(Lcom/discord/chat/presentation/message/view/MessageContentView;)V

    invoke-static {v1, v0}, Landroidx/core/view/f1;->v(Landroid/view/View;Landroidx/core/view/b;)V

    return-void
.end method

.method private final getShadowView()Lcom/facebook/drawee/span/SimpleDraweeSpanTextView;
    .locals 1

    iget-object v0, p0, Lcom/discord/chat/presentation/message/view/MessageContentView;->w:Lw40/p;

    invoke-virtual {v0}, Lw40/p;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/facebook/drawee/span/SimpleDraweeSpanTextView;

    return-object v0
.end method


# virtual methods
.method public final f()Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lcom/discord/chat/presentation/message/view/MessageContentView;->v:Ljava/lang/Integer;

    return-object v0
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    invoke-static {p0}, Lmods/rn/HakeRNHooks;->onTextViewDraw(Landroid/widget/TextView;)V

    invoke-super {p0, p1}, Lcom/facebook/drawee/span/SimpleDraweeSpanTextView;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "MessageContentView uses custom touch handling. click listeners are not supported"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V
    .locals 2

    instance-of v0, p1, Lxm/b;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/widget/TextView;->getEllipsize()Landroid/text/TextUtils$TruncateAt;

    move-result-object v0

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/widget/TextView;->getMaxLines()I

    move-result v0

    const/4 v1, 0x1

    if-gt v1, v0, :cond_0

    const v1, 0x7fffffff

    if-ge v0, v1, :cond_0

    sget-object p2, Landroid/widget/TextView$BufferType;->NORMAL:Landroid/widget/TextView$BufferType;

    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    return-void
.end method
