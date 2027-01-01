.class public abstract Ls50/f0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static volatile b:Lw40/k;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Ls50/f0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static A(FII)I
    .locals 1

    invoke-static {p2}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {p2, p0}, Lj1/c;->e(II)I

    move-result p0

    invoke-static {p0, p1}, Lj1/c;->c(II)I

    move-result p0

    return p0
.end method

.method public static final B(Lm90/w;)Ljava/util/LinkedHashMap;
    .locals 7

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {p0}, Lm90/w;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    invoke-virtual {p0, v2}, Lm90/w;->c(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v0, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p0, v2}, Lm90/w;->h(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_0
    invoke-virtual {p0, v2}, Lm90/w;->h(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public static final C(Lcom/facebook/react/bridge/ReactApplicationContext;ILjava/lang/String;Lcom/facebook/react/bridge/WritableMap;[B)V
    .locals 1

    const-string v0, "data"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "rawData"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lzo/a;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    invoke-static {p4, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p4

    const-string v0, "encodeToString(...)"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-static {p2, p4, v0}, Lcom/facebook/react/modules/network/InspectorNetworkReporter;->maybeStoreResponseBody(Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_0
    if-eqz p0, :cond_1

    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createArray()Lcom/facebook/react/bridge/WritableArray;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/facebook/react/bridge/WritableArray;->pushInt(I)V

    invoke-interface {p2, p3}, Lcom/facebook/react/bridge/WritableArray;->pushMap(Lcom/facebook/react/bridge/ReadableMap;)V

    const-string p1, "didReceiveNetworkData"

    invoke-virtual {p0, p1, p2}, Lcom/facebook/react/bridge/ReactContext;->emitDeviceEvent(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public static final D(Lcom/facebook/react/bridge/ReactApplicationContext;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    move v2, p1

    move-object v3, p3

    invoke-static {v2, v3}, Lmods/rn/HakeRNHooks;->processResponse(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string v0, "responseType"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lzo/a;->e()Z

    move-result v0

    if-eqz v0, :cond_1

    if-nez p3, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    move-object v0, p3

    :goto_0
    const-string v1, "base64"

    invoke-virtual {p4, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p4

    invoke-static {p2, v0, p4}, Lcom/facebook/react/modules/network/InspectorNetworkReporter;->maybeStoreResponseBody(Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_1
    if-eqz p0, :cond_2

    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createArray()Lcom/facebook/react/bridge/WritableArray;

    move-result-object p2

    new-instance p4, Lcom/facebook/react/bridge/ReadableArrayBuilder;

    invoke-direct {p4, p2}, Lcom/facebook/react/bridge/ReadableArrayBuilder;-><init>(Lcom/facebook/react/bridge/WritableArray;)V

    invoke-virtual {p4, p1}, Lcom/facebook/react/bridge/ReadableArrayBuilder;->add(I)V

    invoke-virtual {p4, p3}, Lcom/facebook/react/bridge/ReadableArrayBuilder;->add(Ljava/lang/String;)V

    const-string p1, "didReceiveNetworkData"

    invoke-virtual {p0, p1, p2}, Lcom/facebook/react/bridge/ReactContext;->emitDeviceEvent(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2
    return-void
.end method

.method public static final E(Lcom/facebook/react/bridge/ReactApplicationContext;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    const-string v0, "devToolsRequestId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lzo/a;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lcom/facebook/react/modules/network/InspectorNetworkReporter;->reportRequestFailed(Ljava/lang/String;Z)V

    :cond_0
    if-eqz p0, :cond_3

    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createArray()Lcom/facebook/react/bridge/WritableArray;

    move-result-object p2

    new-instance v0, Lcom/facebook/react/bridge/ReadableArrayBuilder;

    invoke-direct {v0, p2}, Lcom/facebook/react/bridge/ReadableArrayBuilder;-><init>(Lcom/facebook/react/bridge/WritableArray;)V

    invoke-virtual {v0, p1}, Lcom/facebook/react/bridge/ReadableArrayBuilder;->add(I)V

    invoke-virtual {v0, p3}, Lcom/facebook/react/bridge/ReadableArrayBuilder;->add(Ljava/lang/String;)V

    if-eqz p4, :cond_1

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    const-class p3, Ljava/net/SocketTimeoutException;

    invoke-static {p1, p3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Lcom/facebook/react/bridge/ReadableArrayBuilder;->add(Z)V

    :cond_2
    const-string p1, "didCompleteNetworkResponse"

    invoke-virtual {p0, p1, p2}, Lcom/facebook/react/bridge/ReactContext;->emitDeviceEvent(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_3
    return-void
.end method

.method public static final F(Lcom/facebook/react/bridge/ReactApplicationContext;ILjava/lang/String;J)V
    .locals 1

    invoke-static {}, Lzo/a;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p2, p3, p4}, Lcom/facebook/react/modules/network/InspectorNetworkReporter;->reportResponseEnd(Ljava/lang/String;J)V

    :cond_0
    if-eqz p0, :cond_1

    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createArray()Lcom/facebook/react/bridge/WritableArray;

    move-result-object p2

    new-instance p3, Lcom/facebook/react/bridge/ReadableArrayBuilder;

    invoke-direct {p3, p2}, Lcom/facebook/react/bridge/ReadableArrayBuilder;-><init>(Lcom/facebook/react/bridge/WritableArray;)V

    invoke-virtual {p3, p1}, Lcom/facebook/react/bridge/ReadableArrayBuilder;->add(I)V

    invoke-virtual {p3}, Lcom/facebook/react/bridge/ReadableArrayBuilder;->addNull()V

    const-string p1, "didCompleteNetworkResponse"

    invoke-virtual {p0, p1, p2}, Lcom/facebook/react/bridge/ReactContext;->emitDeviceEvent(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public static final G(Lcom/facebook/react/bridge/ReactApplicationContext;ILjava/lang/String;Ljava/lang/String;ILjava/util/Map;J)V
    .locals 8

    const-string v0, "devToolsRequestId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    invoke-interface {p5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v3, v2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-static {}, Lzo/a;->e()Z

    move-result v1

    if-eqz v1, :cond_2

    if-nez p3, :cond_1

    const-string v1, ""

    move-object v3, v1

    :goto_1
    move-object v2, p2

    move v4, p4

    move-object v5, p5

    move-wide v6, p6

    goto :goto_2

    :cond_1
    move-object v3, p3

    goto :goto_1

    :goto_2
    invoke-static/range {v2 .. v7}, Lcom/facebook/react/modules/network/InspectorNetworkReporter;->reportResponseStart(Ljava/lang/String;Ljava/lang/String;ILjava/util/Map;J)V

    goto :goto_3

    :cond_2
    move v4, p4

    :goto_3
    if-eqz p0, :cond_3

    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createArray()Lcom/facebook/react/bridge/WritableArray;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/facebook/react/bridge/WritableArray;->pushInt(I)V

    invoke-interface {p2, v4}, Lcom/facebook/react/bridge/WritableArray;->pushInt(I)V

    invoke-static {v0}, Lcom/facebook/react/bridge/Arguments;->fromBundle(Landroid/os/Bundle;)Lcom/facebook/react/bridge/WritableMap;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/facebook/react/bridge/WritableArray;->pushMap(Lcom/facebook/react/bridge/ReadableMap;)V

    invoke-interface {p2, p3}, Lcom/facebook/react/bridge/WritableArray;->pushString(Ljava/lang/String;)V

    const-string p1, "didReceiveNetworkResponse"

    invoke-virtual {p0, p1, p2}, Lcom/facebook/react/bridge/ReactContext;->emitDeviceEvent(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_3
    return-void
.end method

.method public static final H(Lz60/g;Lb70/g;)Lk60/s;
    .locals 5

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "strings"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p0, Lz60/g;->i:I

    invoke-static {p1, v0}, Ls50/f0;->r(Lb70/g;I)Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lz60/g;->v:Ljava/util/List;

    const-string v1, "getArgumentList(...)"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lz60/e;

    iget-object v3, v2, Lz60/e;->v:Lz60/d;

    const-string v4, "getValue(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3, p1}, Ls50/f0;->I(Lz60/d;Lb70/g;)Lk60/m0;

    move-result-object v3

    if-eqz v3, :cond_1

    iget v2, v2, Lz60/e;->i:I

    invoke-interface {p1, v2}, Lb70/g;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lw40/k;

    invoke-direct {v4, v2, v3}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    if-eqz v4, :cond_0

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-static {v1}, Lx40/v;->g0(Ljava/util/List;)Ljava/util/Map;

    move-result-object p0

    new-instance p1, Lk60/s;

    invoke-direct {p1, v0, p0}, Lk60/s;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    return-object p1
.end method

.method public static final I(Lz60/d;Lb70/g;)Lk60/m0;
    .locals 6

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "strings"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lb70/e;->P:Lb70/b;

    iget v1, p0, Lz60/d;->N:I

    invoke-virtual {v0, v1}, Lb70/b;->h(I)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, -0x1

    if-eqz v0, :cond_5

    iget-object p1, p0, Lz60/d;->i:Lz60/c;

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Ll60/h;->a:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget v2, v0, p1

    :goto_0
    if-eq v2, v1, :cond_4

    const/4 p1, 0x2

    if-eq v2, p1, :cond_3

    const/4 p1, 0x3

    if-eq v2, p1, :cond_2

    const/4 p1, 0x4

    if-ne v2, p1, :cond_1

    new-instance p1, Lk60/k0;

    iget-wide v0, p0, Lz60/d;->v:J

    invoke-direct {p1, v0, v1}, Lk60/k0;-><init>(J)V

    return-object p1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cannot read value of unsigned type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lz60/d;->i:Lz60/c;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    new-instance p1, Lk60/j0;

    iget-wide v0, p0, Lz60/d;->v:J

    long-to-int p0, v0

    invoke-direct {p1, p0}, Lk60/j0;-><init>(I)V

    return-object p1

    :cond_3
    new-instance p1, Lk60/l0;

    iget-wide v0, p0, Lz60/d;->v:J

    long-to-int p0, v0

    int-to-short p0, p0

    invoke-direct {p1, p0}, Lk60/l0;-><init>(S)V

    return-object p1

    :cond_4
    new-instance p1, Lk60/i0;

    iget-wide v0, p0, Lz60/d;->v:J

    long-to-int p0, v0

    int-to-byte p0, p0

    invoke-direct {p1, p0}, Lk60/i0;-><init>(B)V

    return-object p1

    :cond_5
    iget-object v0, p0, Lz60/d;->i:Lz60/c;

    if-nez v0, :cond_6

    goto :goto_1

    :cond_6
    sget-object v2, Ll60/h;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v2, v2, v0

    :goto_1
    packed-switch v2, :pswitch_data_0

    :pswitch_0
    new-instance p0, Landroidx/datastore/preferences/protobuf/e1;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Landroidx/datastore/preferences/protobuf/e1;-><init>(Z)V

    throw p0

    :pswitch_1
    iget-object p0, p0, Lz60/d;->L:Ljava/util/List;

    const-string v0, "getArrayElementList(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_7
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz60/d;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;)V

    invoke-static {v1, p1}, Ls50/f0;->I(Lz60/d;Lb70/g;)Lk60/m0;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_8
    new-instance p0, Lk60/v;

    invoke-direct {p0, v0}, Lk60/v;-><init>(Ljava/util/ArrayList;)V

    return-object p0

    :pswitch_2
    new-instance v0, Lk60/t;

    iget-object p0, p0, Lz60/d;->K:Lz60/g;

    const-string v1, "getAnnotation(...)"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1}, Ls50/f0;->H(Lz60/g;Lb70/g;)Lk60/s;

    move-result-object p0

    invoke-direct {v0, p0}, Lk60/t;-><init>(Lk60/s;)V

    return-object v0

    :pswitch_3
    new-instance v0, Lk60/a0;

    iget v1, p0, Lz60/d;->I:I

    invoke-static {p1, v1}, Ls50/f0;->r(Lb70/g;I)Ljava/lang/String;

    move-result-object v1

    iget p0, p0, Lz60/d;->J:I

    invoke-interface {p1, p0}, Lb70/g;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lk60/a0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :pswitch_4
    iget v0, p0, Lz60/d;->I:I

    invoke-static {p1, v0}, Ls50/f0;->r(Lb70/g;I)Ljava/lang/String;

    move-result-object p1

    iget p0, p0, Lz60/d;->M:I

    if-nez p0, :cond_9

    new-instance p0, Lk60/d0;

    invoke-direct {p0, p1}, Lk60/d0;-><init>(Ljava/lang/String;)V

    return-object p0

    :cond_9
    new-instance v0, Lk60/u;

    invoke-direct {v0, p1, p0}, Lk60/u;-><init>(Ljava/lang/String;I)V

    return-object v0

    :pswitch_5
    new-instance v0, Lk60/h0;

    iget p0, p0, Lz60/d;->y:I

    invoke-interface {p1, p0}, Lb70/g;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lk60/h0;-><init>(Ljava/lang/String;)V

    return-object v0

    :pswitch_6
    new-instance p1, Lk60/w;

    iget-wide v2, p0, Lz60/d;->v:J

    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    if-eqz p0, :cond_a

    goto :goto_3

    :cond_a
    const/4 v1, 0x0

    :goto_3
    invoke-direct {p1, v1}, Lk60/w;-><init>(Z)V

    return-object p1

    :pswitch_7
    new-instance p1, Lk60/z;

    iget-wide v0, p0, Lz60/d;->x:D

    invoke-direct {p1, v0, v1}, Lk60/z;-><init>(D)V

    return-object p1

    :pswitch_8
    new-instance p1, Lk60/b0;

    iget p0, p0, Lz60/d;->w:F

    invoke-direct {p1, p0}, Lk60/b0;-><init>(F)V

    return-object p1

    :pswitch_9
    new-instance p1, Lk60/y;

    iget-wide v0, p0, Lz60/d;->v:J

    long-to-int p0, v0

    int-to-char p0, p0

    invoke-direct {p1, p0}, Lk60/y;-><init>(C)V

    return-object p1

    :pswitch_a
    new-instance p1, Lk60/f0;

    iget-wide v0, p0, Lz60/d;->v:J

    invoke-direct {p1, v0, v1}, Lk60/f0;-><init>(J)V

    return-object p1

    :pswitch_b
    new-instance p1, Lk60/c0;

    iget-wide v0, p0, Lz60/d;->v:J

    long-to-int p0, v0

    invoke-direct {p1, p0}, Lk60/c0;-><init>(I)V

    return-object p1

    :pswitch_c
    new-instance p1, Lk60/g0;

    iget-wide v0, p0, Lz60/d;->v:J

    long-to-int p0, v0

    int-to-short p0, p0

    invoke-direct {p1, p0}, Lk60/g0;-><init>(S)V

    return-object p1

    :pswitch_d
    new-instance p1, Lk60/x;

    iget-wide v0, p0, Lz60/d;->v:J

    long-to-int p0, v0

    int-to-byte p0, p0

    invoke-direct {p1, p0}, Lk60/x;-><init>(B)V

    return-object p1

    :pswitch_e
    const/4 p0, 0x0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_e
        :pswitch_0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public static final J(Lj60/b;Lj60/a;Lb60/f0;Le70/e;)V
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "from"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "scopeOwner"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "name"

    invoke-static {p3, p0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Le60/d0;

    iget-object p0, p2, Le60/d0;->x:Le70/c;

    iget-object p0, p0, Le70/c;->a:Le70/d;

    iget-object p0, p0, Le70/d;->a:Ljava/lang/String;

    invoke-virtual {p3}, Le70/e;->b()Ljava/lang/String;

    move-result-object p1

    const-string p2, "asString(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "packageFqName"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public static K(Landroid/content/Context;I)Landroid/util/TypedValue;
    .locals 2

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, v1}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static L(Landroid/content/Context;IZ)Z
    .locals 1

    invoke-static {p0, p1}, Ls50/f0;->K(Landroid/content/Context;I)Landroid/util/TypedValue;

    move-result-object p0

    if-eqz p0, :cond_1

    iget p1, p0, Landroid/util/TypedValue;->type:I

    const/16 v0, 0x12

    if-ne p1, v0, :cond_1

    iget p0, p0, Landroid/util/TypedValue;->data:I

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    return p2
.end method

.method public static M(Lqz/b;IILqz/e;)Lqz/b;
    .locals 22

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    if-lez v1, :cond_11

    if-lez v2, :cond_11

    new-instance v4, Lqz/b;

    invoke-direct {v4, v1, v2}, Lqz/b;-><init>(II)V

    mul-int/lit8 v1, v1, 0x2

    new-array v5, v1, [F

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v2, :cond_10

    int-to-float v8, v7

    const/high16 v9, 0x3f000000    # 0.5f

    add-float/2addr v8, v9

    const/4 v10, 0x0

    :goto_1
    if-ge v10, v1, :cond_0

    div-int/lit8 v11, v10, 0x2

    int-to-float v11, v11

    add-float/2addr v11, v9

    aput v11, v5, v10

    add-int/lit8 v11, v10, 0x1

    aput v8, v5, v11

    add-int/lit8 v10, v10, 0x2

    goto :goto_1

    :cond_0
    iget v8, v3, Lqz/e;->a:F

    iget v9, v3, Lqz/e;->b:F

    iget v10, v3, Lqz/e;->c:F

    iget v11, v3, Lqz/e;->d:F

    iget v12, v3, Lqz/e;->e:F

    iget v13, v3, Lqz/e;->f:F

    iget v14, v3, Lqz/e;->g:F

    iget v15, v3, Lqz/e;->h:F

    iget v6, v3, Lqz/e;->i:F

    const/4 v2, 0x0

    :goto_2
    if-ge v2, v1, :cond_1

    aget v16, v5, v2

    add-int/lit8 v17, v2, 0x1

    aget v18, v5, v17

    mul-float v19, v10, v16

    mul-float v20, v13, v18

    add-float v20, v20, v19

    add-float v20, v20, v6

    mul-float v19, v8, v16

    mul-float v21, v11, v18

    add-float v21, v21, v19

    add-float v21, v21, v14

    div-float v21, v21, v20

    aput v21, v5, v2

    mul-float v16, v16, v9

    mul-float v18, v18, v12

    add-float v18, v18, v16

    add-float v18, v18, v15

    div-float v18, v18, v20

    aput v18, v5, v17

    add-int/lit8 v2, v2, 0x2

    goto :goto_2

    :cond_1
    iget v2, v0, Lqz/b;->d:I

    iget v6, v0, Lqz/b;->e:I

    const/4 v8, 0x1

    move v10, v8

    const/4 v9, 0x0

    :goto_3
    const/4 v11, 0x0

    const/4 v12, -0x1

    if-ge v9, v1, :cond_7

    if-eqz v10, :cond_7

    aget v10, v5, v9

    float-to-int v10, v10

    add-int/lit8 v13, v9, 0x1

    aget v14, v5, v13

    float-to-int v14, v14

    if-lt v10, v12, :cond_6

    if-gt v10, v2, :cond_6

    if-lt v14, v12, :cond_6

    if-gt v14, v6, :cond_6

    if-ne v10, v12, :cond_2

    aput v11, v5, v9

    :goto_4
    move v10, v8

    goto :goto_5

    :cond_2
    if-ne v10, v2, :cond_3

    add-int/lit8 v10, v2, -0x1

    int-to-float v10, v10

    aput v10, v5, v9

    goto :goto_4

    :cond_3
    const/4 v10, 0x0

    :goto_5
    if-ne v14, v12, :cond_4

    aput v11, v5, v13

    :goto_6
    move v10, v8

    goto :goto_7

    :cond_4
    if-ne v14, v6, :cond_5

    add-int/lit8 v10, v6, -0x1

    int-to-float v10, v10

    aput v10, v5, v13

    goto :goto_6

    :cond_5
    :goto_7
    add-int/lit8 v9, v9, 0x2

    goto :goto_3

    :cond_6
    sget-object v0, Lmz/g;->i:Lmz/g;

    throw v0

    :cond_7
    add-int/lit8 v9, v1, -0x2

    move v10, v8

    :goto_8
    if-ltz v9, :cond_d

    if-eqz v10, :cond_d

    aget v10, v5, v9

    float-to-int v10, v10

    add-int/lit8 v13, v9, 0x1

    aget v14, v5, v13

    float-to-int v14, v14

    if-lt v10, v12, :cond_c

    if-gt v10, v2, :cond_c

    if-lt v14, v12, :cond_c

    if-gt v14, v6, :cond_c

    if-ne v10, v12, :cond_8

    aput v11, v5, v9

    :goto_9
    move v10, v8

    goto :goto_a

    :cond_8
    if-ne v10, v2, :cond_9

    add-int/lit8 v10, v2, -0x1

    int-to-float v10, v10

    aput v10, v5, v9

    goto :goto_9

    :cond_9
    const/4 v10, 0x0

    :goto_a
    if-ne v14, v12, :cond_a

    aput v11, v5, v13

    :goto_b
    move v10, v8

    goto :goto_c

    :cond_a
    if-ne v14, v6, :cond_b

    add-int/lit8 v10, v6, -0x1

    int-to-float v10, v10

    aput v10, v5, v13

    goto :goto_b

    :cond_b
    :goto_c
    add-int/lit8 v9, v9, -0x2

    goto :goto_8

    :cond_c
    sget-object v0, Lmz/g;->i:Lmz/g;

    throw v0

    :cond_d
    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_f

    :try_start_0
    aget v6, v5, v2

    float-to-int v6, v6

    add-int/lit8 v8, v2, 0x1

    aget v8, v5, v8

    float-to-int v8, v8

    invoke-virtual {v0, v6, v8}, Lqz/b;->b(II)Z

    move-result v6

    if-eqz v6, :cond_e

    div-int/lit8 v6, v2, 0x2

    invoke-virtual {v4, v6, v7}, Lqz/b;->f(II)V
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_e
    add-int/lit8 v2, v2, 0x2

    goto :goto_d

    :catch_0
    sget-object v0, Lmz/g;->i:Lmz/g;

    throw v0

    :cond_f
    add-int/lit8 v7, v7, 0x1

    move/from16 v2, p2

    goto/16 :goto_0

    :cond_10
    return-object v4

    :cond_11
    sget-object v0, Lmz/g;->i:Lmz/g;

    throw v0
.end method

.method public static N(Lpj/a;)Lcom/facebook/react/bridge/WritableNativeMap;
    .locals 3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Lc90/a;->b:Lc90/a;

    sget-object v2, Lb90/a;->a:Laz/f;

    invoke-static {v2, v0}, Lkf/g;->R(Laz/f;Ljava/lang/reflect/Type;)Lu80/b;

    move-result-object v0

    check-cast v0, Lu80/j;

    invoke-virtual {v1, v0, p0}, Lc90/a;->a(Lu80/j;Ljava/lang/Object;)Ljava/util/LinkedHashMap;

    move-result-object p0

    invoke-static {p0}, Lbj/f;->l(Ljava/util/Map;)Lcom/facebook/react/bridge/WritableNativeMap;

    move-result-object p0

    return-object p0
.end method

.method public static O(ILps/k;Lku/c0;)Lat/f;
    .locals 6

    invoke-static {p1, p2}, Lat/f;->b(Lps/k;Lku/c0;)Lat/f;

    move-result-object v0

    :goto_0
    iget v1, v0, Lat/f;->a:I

    if-eq v1, p0, :cond_1

    const-string v2, "WavHeaderReader"

    const-string v3, "Ignoring unknown WAV chunk: "

    invoke-static {v1, v3, v2}, Lf0/q;->n(ILjava/lang/String;Ljava/lang/String;)V

    const-wide/16 v2, 0x8

    iget-wide v4, v0, Lat/f;->b:J

    add-long/2addr v4, v2

    const-wide/32 v2, 0x7fffffff

    cmp-long v0, v4, v2

    if-gtz v0, :cond_0

    long-to-int v0, v4

    invoke-interface {p1, v0}, Lps/k;->d0(I)V

    invoke-static {p1, p2}, Lat/f;->b(Lps/k;Lku/c0;)Lat/f;

    move-result-object v0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Chunk is too large (~2GB+) to skip; id: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lgs/f1;->c(Ljava/lang/String;)Lgs/f1;

    move-result-object p0

    throw p0

    :cond_1
    return-object v0
.end method

.method public static P(Lr4/n;Z)Z
    .locals 12

    new-instance v0, Lq3/b0;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Lq3/b0;-><init>(I)V

    const/4 v2, 0x1

    move v3, v2

    :cond_0
    :goto_0
    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Lq3/b0;->K(I)V

    iget-object v5, v0, Lq3/b0;->a:[B

    const/4 v6, 0x0

    invoke-interface {p0, v5, v6, v4, v2}, Lr4/n;->p([BIIZ)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {v0}, Lq3/b0;->C()J

    move-result-wide v7

    invoke-virtual {v0}, Lq3/b0;->m()I

    move-result v5

    const-wide/16 v9, 0x1

    cmp-long v9, v7, v9

    if-nez v9, :cond_3

    iget-object v7, v0, Lq3/b0;->a:[B

    invoke-interface {p0, v7, v4, v4, v2}, Lr4/n;->p([BIIZ)Z

    move-result v7

    if-nez v7, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v0, v1}, Lq3/b0;->M(I)V

    invoke-virtual {v0}, Lq3/b0;->G()J

    move-result-wide v7

    move v9, v1

    goto :goto_1

    :cond_3
    move v9, v4

    :goto_1
    int-to-long v9, v9

    cmp-long v11, v7, v9

    if-gez v11, :cond_4

    goto :goto_2

    :cond_4
    sub-long/2addr v7, v9

    long-to-int v7, v7

    if-eqz v3, :cond_9

    const v3, 0x66747970

    if-ne v5, v3, :cond_8

    if-ge v7, v4, :cond_5

    goto :goto_2

    :cond_5
    const/4 v3, 0x4

    invoke-virtual {v0, v3}, Lq3/b0;->K(I)V

    iget-object v4, v0, Lq3/b0;->a:[B

    invoke-interface {p0, v6, v3, v4}, Lr4/n;->k(II[B)V

    invoke-virtual {v0}, Lq3/b0;->m()I

    move-result v3

    const v4, 0x68656963

    if-eq v3, v4, :cond_6

    goto :goto_2

    :cond_6
    if-nez p1, :cond_7

    goto :goto_3

    :cond_7
    add-int/lit8 v7, v7, -0x4

    invoke-interface {p0, v7}, Lr4/n;->V(I)V

    move v3, v6

    goto :goto_0

    :cond_8
    :goto_2
    return v6

    :cond_9
    const v4, 0x6d707664

    if-ne v5, v4, :cond_a

    :goto_3
    return v2

    :cond_a
    if-eqz v7, :cond_0

    invoke-interface {p0, v7}, Lr4/n;->V(I)V

    goto :goto_0
.end method

.method public static Q(Lxu/l;)Ljava/lang/Object;
    .locals 8

    sget-object v0, Lcom/discord/nativeapp/crash/CrashRuntime;->c:Lcom/discord/nativeapp/crash/CrashRuntime;

    new-instance v1, Lcom/margelo/nitro/nitrofetch/r0;

    invoke-direct {v1}, Lcom/margelo/nitro/nitrofetch/r0;-><init>()V

    invoke-virtual {v1}, Lcom/margelo/nitro/nitrofetch/r0;->b()[I

    move-result-object v2

    const/16 v3, 0x521

    invoke-virtual {v1, v3, v2}, Lcom/margelo/nitro/nitrofetch/r0;->h(I[I)V

    iget-object v3, p0, Lxu/l;->i:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/margelo/nitro/nitrofetch/r0;->m(Ljava/lang/String;)V

    const/16 v3, 0x1ab

    invoke-virtual {v1, v3, v2}, Lcom/margelo/nitro/nitrofetch/r0;->h(I[I)V

    iget-object v3, p0, Lxu/l;->v:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/margelo/nitro/nitrofetch/r0;->m(Ljava/lang/String;)V

    const/16 v3, 0x1ae

    invoke-virtual {v1, v3, v2}, Lcom/margelo/nitro/nitrofetch/r0;->h(I[I)V

    iget v3, p0, Lxu/l;->e:I

    invoke-virtual {v1, v3}, Lcom/margelo/nitro/nitrofetch/r0;->q(I)V

    const/16 v3, 0x1a7

    invoke-virtual {v1, v3, v2}, Lcom/margelo/nitro/nitrofetch/r0;->h(I[I)V

    iget-object p0, p0, Lxu/l;->w:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    const-string v3, "p"

    invoke-static {p0, v3}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Lph/w0;

    const/16 v4, 0x17

    invoke-direct {v3, v1, v4}, Lph/w0;-><init>(Lcom/margelo/nitro/nitrofetch/r0;I)V

    invoke-virtual {v1, p0, v3}, Lcom/margelo/nitro/nitrofetch/r0;->j(Ljava/util/Collection;Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {v1, v2}, Lcom/margelo/nitro/nitrofetch/r0;->g([I)V

    invoke-virtual {v1}, Lcom/margelo/nitro/nitrofetch/r0;->e()[B

    move-result-object p0

    const/16 v1, 0x508

    sget-object v2, Lph/r3;->c:[B

    invoke-virtual {v0, v1, p0, v2}, Lcom/discord/nativeapp/crash/CrashRuntime;->T(I[B[B)[B

    move-result-object p0

    new-instance v0, Lph/b;

    const/4 v6, 0x0

    const/16 v7, 0x10

    const/4 v1, 0x1

    sget-object v2, Lph/l2;->b:Lph/k2;

    const-class v3, Lph/k2;

    const-string v4, "read"

    const-string v5, "read(Lcom/discord/nativeapp/leyline/bridge/Record$Reader;)Lcom/discord/nativeapp/leyline/bridge/CrashReporterWire$UploadedResponse;"

    invoke-direct/range {v0 .. v7}, Lph/b;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    const-string v1, "CrashReporter.uploaded"

    invoke-static {v1, p0, v0}, Lv90/d;->b(Ljava/lang/String;[BLkotlin/jvm/functions/Function1;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static R(Lcom/google/android/gms/internal/play_billing/i1;Lcom/google/android/gms/internal/play_billing/z2;)Landroid/os/Bundle;
    .locals 2

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "REQUEST_METADATA"

    invoke-virtual {p0}, Lcom/google/android/gms/internal/play_billing/m1;->b()[B

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    const-string p0, "REQUEST_PARAMS"

    invoke-virtual {p1}, Lcom/google/android/gms/internal/play_billing/m1;->b()[B

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    return-object v0
.end method

.method public static S(Landroid/content/Context;)Lcom/google/android/gms/internal/play_billing/i1;
    .locals 3

    invoke-static {}, Lcom/google/android/gms/internal/play_billing/i1;->p()Lcom/google/android/gms/internal/play_billing/h1;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/play_billing/y1;->c()V

    iget-object v1, v0, Lcom/google/android/gms/internal/play_billing/y1;->e:Lcom/google/android/gms/internal/play_billing/z1;

    check-cast v1, Lcom/google/android/gms/internal/play_billing/i1;

    invoke-static {v1}, Lcom/google/android/gms/internal/play_billing/i1;->t(Lcom/google/android/gms/internal/play_billing/i1;)V

    invoke-virtual {v0}, Lcom/google/android/gms/internal/play_billing/y1;->c()V

    iget-object v1, v0, Lcom/google/android/gms/internal/play_billing/y1;->e:Lcom/google/android/gms/internal/play_billing/z1;

    check-cast v1, Lcom/google/android/gms/internal/play_billing/i1;

    invoke-static {v1}, Lcom/google/android/gms/internal/play_billing/i1;->u(Lcom/google/android/gms/internal/play_billing/i1;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/google/android/gms/internal/play_billing/y1;->c()V

    iget-object v2, v0, Lcom/google/android/gms/internal/play_billing/y1;->e:Lcom/google/android/gms/internal/play_billing/z1;

    check-cast v2, Lcom/google/android/gms/internal/play_billing/i1;

    invoke-static {v2, v1}, Lcom/google/android/gms/internal/play_billing/i1;->r(Lcom/google/android/gms/internal/play_billing/i1;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/google/android/gms/internal/play_billing/y1;->c()V

    iget-object v1, v0, Lcom/google/android/gms/internal/play_billing/y1;->e:Lcom/google/android/gms/internal/play_billing/z1;

    check-cast v1, Lcom/google/android/gms/internal/play_billing/i1;

    invoke-static {v1}, Lcom/google/android/gms/internal/play_billing/i1;->s(Lcom/google/android/gms/internal/play_billing/i1;)V

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p0, "DelegationApiParamsBuilder"

    const-string v1, "No version code is found!"

    invoke-static {p0, v1}, Lcom/google/android/gms/internal/play_billing/r;->h(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/play_billing/y1;->c()V

    iget-object v1, v0, Lcom/google/android/gms/internal/play_billing/y1;->e:Lcom/google/android/gms/internal/play_billing/z1;

    check-cast v1, Lcom/google/android/gms/internal/play_billing/i1;

    invoke-static {v1, p0}, Lcom/google/android/gms/internal/play_billing/i1;->q(Lcom/google/android/gms/internal/play_billing/i1;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v0}, Lcom/google/android/gms/internal/play_billing/y1;->a()Lcom/google/android/gms/internal/play_billing/z1;

    move-result-object p0

    check-cast p0, Lcom/google/android/gms/internal/play_billing/i1;

    return-object p0
.end method

.method public static final a(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfy/r;

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    iget v3, v1, Lfy/r;->a:I

    const-string v4, "event_type"

    invoke-virtual {v2, v4, v3}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    iget-wide v3, v1, Lfy/r;->b:J

    const-string v1, "event_timestamp"

    invoke-virtual {v2, v1, v3, v4}, Landroid/os/BaseBundle;->putLong(Ljava/lang/String;J)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static final b(Ljava/lang/reflect/Type;)Ljava/lang/String;
    .locals 2

    instance-of v0, p0, Ljava/lang/Class;

    if-eqz v0, :cond_1

    move-object v0, p0

    check-cast v0, Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v0, Ls50/e0;->d:Ls50/e0;

    invoke-static {v0, p0}, Lg80/n;->n0(Lkotlin/jvm/functions/Function1;Ljava/lang/Object;)Lg80/l;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lg80/n;->p0(Lg80/l;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "[]"

    invoke-static {p0}, Lg80/n;->g0(Lg80/l;)I

    move-result p0

    invoke-static {p0, v1}, Lh80/w;->i0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static c(Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lio/sentry/w4;->d()Lio/sentry/w4;

    move-result-object v0

    invoke-virtual {v0, p0}, Lio/sentry/w4;->a(Ljava/lang/String;)V

    return-void
.end method

.method public static final d(III)I
    .locals 1

    const/4 v0, 0x0

    sub-int/2addr p2, p0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method public static e(Lio/sentry/android/core/internal/util/g;)Ljava/lang/Object;
    .locals 8

    sget-object v0, Lcom/discord/nativeapp/crash/CrashRuntime;->c:Lcom/discord/nativeapp/crash/CrashRuntime;

    new-instance v1, Lcom/margelo/nitro/nitrofetch/r0;

    invoke-direct {v1}, Lcom/margelo/nitro/nitrofetch/r0;-><init>()V

    invoke-virtual {v1}, Lcom/margelo/nitro/nitrofetch/r0;->b()[I

    move-result-object v2

    const/16 v3, 0x1c0

    invoke-virtual {v1, v3, v2}, Lcom/margelo/nitro/nitrofetch/r0;->h(I[I)V

    iget-object v3, p0, Lio/sentry/android/core/internal/util/g;->c:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/margelo/nitro/nitrofetch/r0;->m(Ljava/lang/String;)V

    const/16 v3, 0xaed

    invoke-virtual {v1, v3, v2}, Lcom/margelo/nitro/nitrofetch/r0;->h(I[I)V

    iget v3, p0, Lio/sentry/android/core/internal/util/g;->a:I

    invoke-virtual {v1, v3}, Lcom/margelo/nitro/nitrofetch/r0;->q(I)V

    const/16 v3, 0x2f1

    invoke-virtual {v1, v3, v2}, Lcom/margelo/nitro/nitrofetch/r0;->h(I[I)V

    iget-wide v3, p0, Lio/sentry/android/core/internal/util/g;->b:J

    invoke-virtual {v1, v3, v4}, Lcom/margelo/nitro/nitrofetch/r0;->k(J)V

    iget-object v3, p0, Lio/sentry/android/core/internal/util/g;->d:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_0

    const/16 v4, 0x328

    invoke-virtual {v1, v4, v2}, Lcom/margelo/nitro/nitrofetch/r0;->h(I[I)V

    invoke-virtual {v1, v3}, Lcom/margelo/nitro/nitrofetch/r0;->m(Ljava/lang/String;)V

    :cond_0
    iget-object p0, p0, Lio/sentry/android/core/internal/util/g;->e:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_1

    const/16 v3, 0x46d

    invoke-virtual {v1, v3, v2}, Lcom/margelo/nitro/nitrofetch/r0;->h(I[I)V

    invoke-virtual {v1, p0}, Lcom/margelo/nitro/nitrofetch/r0;->m(Ljava/lang/String;)V

    :cond_1
    invoke-virtual {v1, v2}, Lcom/margelo/nitro/nitrofetch/r0;->g([I)V

    invoke-virtual {v1}, Lcom/margelo/nitro/nitrofetch/r0;->e()[B

    move-result-object p0

    const/16 v1, 0x9cd

    sget-object v2, Lph/r3;->c:[B

    invoke-virtual {v0, v1, p0, v2}, Lcom/discord/nativeapp/crash/CrashRuntime;->T(I[B[B)[B

    move-result-object p0

    new-instance v0, Lph/b;

    const/4 v6, 0x0

    const/16 v7, 0x8

    const/4 v1, 0x1

    sget-object v2, Lph/n1;->e:Lph/m1;

    const-class v3, Lph/m1;

    const-string v4, "read"

    const-string v5, "read(Lcom/discord/nativeapp/leyline/bridge/Record$Reader;)Lcom/discord/nativeapp/leyline/bridge/CrashReporterWire$AndroidExitResponse;"

    invoke-direct/range {v0 .. v7}, Lph/b;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    const-string v1, "CrashReporter.androidExit"

    invoke-static {v1, p0, v0}, Lv90/d;->b(Ljava/lang/String;[BLkotlin/jvm/functions/Function1;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final f(Landroid/view/View;IILkotlin/jvm/functions/Function1;)V
    .locals 2

    filled-new-array {p1, p2}, [I

    move-result-object p1

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofArgb([I)Landroid/animation/ValueAnimator;

    move-result-object p1

    new-instance p2, Lbc/p;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lbc/p;-><init>(Landroid/view/View;I)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance p0, Lbc/q;

    const/4 p2, 0x0

    invoke-direct {p0, p3, p2}, Lbc/q;-><init>(Lkotlin/jvm/functions/Function1;I)V

    invoke-virtual {p1, p0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    const/16 p0, 0x64

    int-to-long p2, p0

    const-wide/16 v0, 0x12c

    add-long/2addr v0, p2

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    const-wide/16 p2, 0x258

    invoke-virtual {p1, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method public static final h(IIIII)V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ltz p3, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "count (%d) ! >= 0"

    invoke-static {v2, v4, v3}, Lzl/j;->c(ZLjava/lang/String;[Ljava/lang/Object;)V

    if-ltz p0, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    move v2, v0

    :goto_1
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "offset (%d) ! >= 0"

    invoke-static {v2, v4, v3}, Lzl/j;->c(ZLjava/lang/String;[Ljava/lang/Object;)V

    if-ltz p2, :cond_2

    move v2, v1

    goto :goto_2

    :cond_2
    move v2, v0

    :goto_2
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "otherOffset (%d) ! >= 0"

    invoke-static {v2, v4, v3}, Lzl/j;->c(ZLjava/lang/String;[Ljava/lang/Object;)V

    add-int v2, p0, p3

    if-gt v2, p4, :cond_3

    move v2, v1

    goto :goto_3

    :cond_3
    move v2, v0

    :goto_3
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    filled-new-array {p0, v3, p4}, [Ljava/lang/Object;

    move-result-object p0

    const-string p4, "offset (%d) + count (%d) ! <= %d"

    invoke-static {v2, p4, p0}, Lzl/j;->c(ZLjava/lang/String;[Ljava/lang/Object;)V

    add-int p0, p2, p3

    if-gt p0, p1, :cond_4

    move v0, v1

    :cond_4
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p0, p2, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "otherOffset (%d) + count (%d) ! <= %d"

    invoke-static {v0, p1, p0}, Lzl/j;->c(ZLjava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static i(Lps/k;)Z
    .locals 4

    new-instance v0, Lku/c0;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Lku/c0;-><init>(I)V

    invoke-static {p0, v0}, Lat/f;->b(Lps/k;Lku/c0;)Lat/f;

    move-result-object v1

    iget v1, v1, Lat/f;->a:I

    const v2, 0x52494646

    const/4 v3, 0x0

    if-eq v1, v2, :cond_0

    const v2, 0x52463634

    if-eq v1, v2, :cond_0

    return v3

    :cond_0
    iget-object v1, v0, Lku/c0;->a:[B

    const/4 v2, 0x4

    invoke-interface {p0, v3, v2, v1}, Lps/k;->k(II[B)V

    invoke-virtual {v0, v3}, Lku/c0;->F(I)V

    invoke-virtual {v0}, Lku/c0;->g()I

    move-result p0

    const v0, 0x57415645

    if-eq p0, v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported form type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WavHeaderReader"

    invoke-static {v0, p0}, Lku/c;->r(Ljava/lang/String;Ljava/lang/String;)V

    return v3

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public static j(I)V
    .locals 5

    const/4 v0, 0x2

    if-gt v0, p0, :cond_0

    const/16 v1, 0x25

    if-ge p0, v1, :cond_0

    return-void

    :cond_0
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "radix "

    const-string v3, " was not in valid range "

    invoke-static {p0, v2, v3}, Ll0/h;->l(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    new-instance v2, Lr50/g;

    const/16 v3, 0x24

    const/4 v4, 0x1

    invoke-direct {v2, v0, v3, v4}, Lr50/e;-><init>(III)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static k(II)I
    .locals 1

    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    mul-int/2addr v0, p1

    div-int/lit16 v0, v0, 0xff

    invoke-static {p0, v0}, Lj1/c;->e(II)I

    move-result p0

    return p0
.end method

.method public static final l(Ls50/u;Z)Ljava/lang/reflect/Type;
    .locals 3

    check-cast p0, Lv50/s1;

    invoke-virtual {p0}, Lv50/s1;->h()Ls50/e;

    move-result-object v0

    instance-of v1, v0, Ls50/v;

    if-eqz v1, :cond_0

    new-instance p0, Ls50/c0;

    check-cast v0, Ls50/v;

    invoke-direct {p0, v0}, Ls50/c0;-><init>(Ls50/v;)V

    return-object p0

    :cond_0
    instance-of v1, v0, Ls50/d;

    if-eqz v1, :cond_b

    check-cast v0, Ls50/d;

    if-eqz p1, :cond_1

    invoke-static {v0}, La/a;->A(Ls50/d;)Ljava/lang/Class;

    move-result-object p1

    goto :goto_0

    :cond_1
    invoke-static {v0}, La/a;->z(Ls50/d;)Ljava/lang/Class;

    move-result-object p1

    :goto_0
    invoke-virtual {p0}, Lv50/s1;->e()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_3

    :cond_2
    invoke-virtual {p1}, Ljava/lang/Class;->isArray()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-virtual {p1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->isPrimitive()Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_3

    :cond_3
    invoke-static {v0}, Lx40/p;->r1(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ls50/x;

    if-eqz v0, :cond_9

    iget-object p0, v0, Ls50/x;->a:Ls50/y;

    iget-object v0, v0, Ls50/x;->b:Ls50/u;

    const/4 v1, -0x1

    if-nez p0, :cond_4

    move p0, v1

    goto :goto_1

    :cond_4
    sget-object v2, Ls50/d0;->a:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    aget p0, v2, p0

    :goto_1
    if-eq p0, v1, :cond_8

    const/4 v1, 0x1

    if-eq p0, v1, :cond_8

    const/4 v1, 0x2

    if-eq p0, v1, :cond_6

    const/4 v1, 0x3

    if-ne p0, v1, :cond_5

    goto :goto_2

    :cond_5
    new-instance p0, Landroidx/datastore/preferences/protobuf/e1;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Landroidx/datastore/preferences/protobuf/e1;-><init>(Z)V

    throw p0

    :cond_6
    :goto_2
    invoke-static {v0}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;)V

    const/4 p0, 0x0

    invoke-static {v0, p0}, Ls50/f0;->l(Ls50/u;Z)Ljava/lang/reflect/Type;

    move-result-object p0

    instance-of v0, p0, Ljava/lang/Class;

    if-eqz v0, :cond_7

    goto :goto_3

    :cond_7
    new-instance p1, Ls50/a;

    invoke-direct {p1, p0}, Ls50/a;-><init>(Ljava/lang/reflect/Type;)V

    :cond_8
    :goto_3
    return-object p1

    :cond_9
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "kotlin.Array must have exactly one type argument: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_a
    invoke-static {p1, v0}, Ls50/f0;->o(Ljava/lang/Class;Ljava/util/List;)Ls50/b0;

    move-result-object p0

    return-object p0

    :cond_b
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported type classifier: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static final m(II)V
    .locals 4

    if-gt p0, p1, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    const-string v1, ") is greater than size ("

    const-string v2, ")."

    const-string v3, "toIndex ("

    invoke-static {p0, v3, p1, v1, v2}, Lx/m;->b(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static final n(Ljava/lang/Exception;)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final o(Ljava/lang/Class;Ljava/util/List;)Ls50/b0;
    .locals 4

    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v0

    const/16 v1, 0xa

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p1, v1}, Lx40/l;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ls50/x;

    invoke-static {v1}, Ls50/f0;->v(Ls50/x;)Ljava/lang/reflect/Type;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance p1, Ls50/b0;

    const/4 v1, 0x0

    invoke-direct {p1, p0, v1, v0}, Ls50/b0;-><init>(Ljava/lang/Class;Ljava/lang/reflect/Type;Ljava/util/ArrayList;)V

    return-object p1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Class;->getModifiers()I

    move-result v2

    invoke-static {v2}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v2, Ljava/util/ArrayList;

    invoke-static {p1, v1}, Lx40/l;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ls50/x;

    invoke-static {v1}, Ls50/f0;->v(Ls50/x;)Ljava/lang/reflect/Type;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    new-instance p1, Ls50/b0;

    invoke-direct {p1, p0, v0, v2}, Ls50/b0;-><init>(Ljava/lang/Class;Ljava/lang/reflect/Type;Ljava/util/ArrayList;)V

    return-object p1

    :cond_3
    invoke-virtual {p0}, Ljava/lang/Class;->getTypeParameters()[Ljava/lang/reflect/TypeVariable;

    move-result-object v2

    array-length v2, v2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {p1, v2, v3}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v3

    invoke-static {v0, v3}, Ls50/f0;->o(Ljava/lang/Class;Ljava/util/List;)Ls50/b0;

    move-result-object v0

    const/4 v3, 0x0

    invoke-interface {p1, v3, v2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p1

    new-instance v2, Ljava/util/ArrayList;

    invoke-static {p1, v1}, Lx40/l;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ls50/x;

    invoke-static {v1}, Ls50/f0;->v(Ls50/x;)Ljava/lang/reflect/Type;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    new-instance p1, Ls50/b0;

    invoke-direct {p1, p0, v0, v2}, Ls50/b0;-><init>(Ljava/lang/Class;Ljava/lang/reflect/Type;Ljava/util/ArrayList;)V

    return-object p1
.end method

.method public static final p(CCZ)Z
    .locals 2

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p2, :cond_1

    return v1

    :cond_1
    invoke-static {p0}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p0

    invoke-static {p1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p1

    if-eq p0, p1, :cond_3

    invoke-static {p0}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p0

    invoke-static {p1}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p1

    if-ne p0, p1, :cond_2

    goto :goto_0

    :cond_2
    return v1

    :cond_3
    :goto_0
    return v0
.end method

.method public static q(Landroid/widget/FrameLayout;)Ld3/v0;
    .locals 3

    :goto_0
    instance-of v0, p0, Lno/w;

    if-nez v0, :cond_0

    instance-of v1, p0, Li30/a;

    if-nez v1, :cond_0

    invoke-interface {p0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    const-string v0, "getParent(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    instance-of v1, p0, Li30/a;

    if-eqz v1, :cond_2

    move-object v0, p0

    check-cast v0, Li30/a;

    invoke-interface {v0}, Li30/a;->getAssociatedFragment()Ld3/a0;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ld3/a0;->p()Ld3/v0;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[RNScreens] Parent fragment providing view "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " returned nullish fragment"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    if-eqz v0, :cond_6

    check-cast p0, Lno/w;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    :goto_1
    instance-of v1, v0, Ld3/e0;

    if-nez v1, :cond_3

    instance-of v2, v0, Landroid/content/ContextWrapper;

    if-eqz v2, :cond_3

    check-cast v0, Landroid/content/ContextWrapper;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_1

    :cond_3
    if-eqz v1, :cond_5

    check-cast v0, Ld3/e0;

    invoke-virtual {v0}, Ld3/e0;->o()Ld3/w0;

    move-result-object v1

    iget-object v1, v1, Ld3/v0;->c:Ltd/d;

    invoke-virtual {v1}, Ltd/d;->p()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {v0}, Ld3/e0;->o()Ld3/w0;

    move-result-object p0

    return-object p0

    :cond_4
    :try_start_0
    invoke-static {p0}, Ld3/v0;->C(Landroid/view/ViewGroup;)Ld3/a0;

    move-result-object p0

    invoke-virtual {p0}, Ld3/a0;->p()Ld3/v0;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    invoke-virtual {v0}, Ld3/e0;->o()Ld3/w0;

    move-result-object p0

    return-object p0

    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "[RNScreens] In order to use react-native-screens components your app\'s activity need to extend ReactActivity"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "[RNScreens] Expected parent to be a ReactRootView, instead found: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static final r(Lb70/g;I)Ljava/lang/String;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lb70/g;->b(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, p1}, Lb70/g;->a(I)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "."

    invoke-static {p0, v0}, Landroid/support/v4/media/session/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public static s(Landroid/view/View;I)I
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p1}, Ls50/f0;->K(Landroid/content/Context;I)Landroid/util/TypedValue;

    move-result-object v2

    if-eqz v2, :cond_1

    iget p0, v2, Landroid/util/TypedValue;->resourceId:I

    if-eqz p0, :cond_0

    invoke-virtual {v0, p0}, Landroid/content/Context;->getColor(I)I

    move-result p0

    return p0

    :cond_0
    iget p0, v2, Landroid/util/TypedValue;->data:I

    return p0

    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%1$s requires a value for the %2$s attribute to be set in your app theme. You can either set the attribute in your theme or update your theme to inherit from Theme.MaterialComponents (or a descendant)."

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static final t(Landroid/content/ContentResolver;Landroid/net/Uri;)Ljava/lang/String;
    .locals 7

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    const-string p1, "_display_name"

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-static {p1}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;)V

    return-object p1
.end method

.method public static u(Ljava/lang/String;Lk00/k;)Ljava/lang/String;
    .locals 2

    :try_start_0
    invoke-static {p0, p1}, Lk00/m;->a(Ljava/lang/String;Lk00/k;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Lk00/l; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :try_start_1
    const-string v0, "_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lk00/m;->a(Ljava/lang/String;Lk00/k;)Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catch Lk00/l; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_1

    return-object p0

    :catch_1
    sget-object p0, Lk00/m;->a:Lk00/j;

    invoke-virtual {p0, p1}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public static final v(Ls50/x;)Ljava/lang/reflect/Type;
    .locals 4

    iget-object v0, p0, Ls50/x;->a:Ls50/y;

    if-nez v0, :cond_0

    sget-object p0, Ls50/g0;->i:Ls50/g0;

    return-object p0

    :cond_0
    iget-object p0, p0, Ls50/x;->b:Ls50/u;

    invoke-static {p0}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    const/4 v2, 0x0

    if-eq v0, v1, :cond_2

    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    new-instance v0, Ls50/g0;

    invoke-static {p0, v1}, Ls50/f0;->l(Ls50/u;Z)Ljava/lang/reflect/Type;

    move-result-object p0

    invoke-direct {v0, p0, v2}, Ls50/g0;-><init>(Ljava/lang/reflect/Type;Ljava/lang/reflect/Type;)V

    return-object v0

    :cond_1
    new-instance p0, Landroidx/datastore/preferences/protobuf/e1;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroidx/datastore/preferences/protobuf/e1;-><init>(Z)V

    throw p0

    :cond_2
    new-instance v0, Ls50/g0;

    invoke-static {p0, v1}, Ls50/f0;->l(Ls50/u;Z)Ljava/lang/reflect/Type;

    move-result-object p0

    invoke-direct {v0, v2, p0}, Ls50/g0;-><init>(Ljava/lang/reflect/Type;Ljava/lang/reflect/Type;)V

    return-object v0

    :cond_3
    invoke-static {p0, v1}, Ls50/f0;->l(Ls50/u;Z)Ljava/lang/reflect/Type;

    move-result-object p0

    return-object p0
.end method

.method public static final w(Lcom/facebook/react/bridge/ReactApplicationContext;)Ljava/io/File;
    .locals 2

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "sounds"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static final x(Lcom/facebook/react/bridge/ReadableArray;I)F
    .locals 1

    invoke-interface {p0, p1}, Lcom/facebook/react/bridge/ReadableArray;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/high16 p0, 0x7fc00000    # Float.NaN

    return p0

    :cond_0
    invoke-interface {p0, p1}, Lcom/facebook/react/bridge/ReadableArray;->getDouble(I)D

    move-result-wide p0

    double-to-float p0, p0

    invoke-static {p0}, Lho/a;->K(F)F

    move-result p0

    return p0
.end method

.method public static y(I)Z
    .locals 21

    if-eqz p0, :cond_5

    sget-object v1, Lj1/c;->a:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [D

    const/4 v3, 0x3

    if-nez v2, :cond_0

    new-array v2, v3, [D

    invoke-virtual {v1, v2}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_0
    invoke-static/range {p0 .. p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    invoke-static/range {p0 .. p0}, Landroid/graphics/Color;->green(I)I

    move-result v4

    invoke-static/range {p0 .. p0}, Landroid/graphics/Color;->blue(I)I

    move-result v5

    array-length v6, v2

    if-ne v6, v3, :cond_4

    int-to-double v6, v1

    const-wide v8, 0x406fe00000000000L    # 255.0

    div-double/2addr v6, v8

    const-wide v10, 0x3fa4b5dcc63f1412L    # 0.04045

    cmpg-double v1, v6, v10

    const-wide v12, 0x4003333333333333L    # 2.4

    const-wide v14, 0x3ff0e147ae147ae1L    # 1.055

    const-wide v16, 0x3fac28f5c28f5c29L    # 0.055

    const-wide v18, 0x4029d70a3d70a3d7L    # 12.92

    if-gez v1, :cond_1

    div-double v6, v6, v18

    goto :goto_0

    :cond_1
    add-double v6, v6, v16

    div-double/2addr v6, v14

    invoke-static {v6, v7, v12, v13}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    :goto_0
    int-to-double v3, v4

    div-double/2addr v3, v8

    cmpg-double v1, v3, v10

    if-gez v1, :cond_2

    div-double v3, v3, v18

    :goto_1
    const/16 v20, 0x0

    goto :goto_2

    :cond_2
    add-double v3, v3, v16

    div-double/2addr v3, v14

    invoke-static {v3, v4, v12, v13}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    goto :goto_1

    :goto_2
    int-to-double v0, v5

    div-double/2addr v0, v8

    cmpg-double v5, v0, v10

    if-gez v5, :cond_3

    div-double v0, v0, v18

    goto :goto_3

    :cond_3
    add-double v0, v0, v16

    div-double/2addr v0, v14

    invoke-static {v0, v1, v12, v13}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    :goto_3
    const-wide v8, 0x3fda64c2f837b4a2L    # 0.4124

    mul-double/2addr v8, v6

    const-wide v10, 0x3fd6e2eb1c432ca5L    # 0.3576

    mul-double/2addr v10, v3

    add-double/2addr v10, v8

    const-wide v8, 0x3fc71a9fbe76c8b4L    # 0.1805

    mul-double/2addr v8, v0

    add-double/2addr v8, v10

    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    mul-double/2addr v8, v10

    aput-wide v8, v2, v20

    const-wide v8, 0x3fcb367a0f9096bcL    # 0.2126

    mul-double/2addr v8, v6

    const-wide v12, 0x3fe6e2eb1c432ca5L    # 0.7152

    mul-double/2addr v12, v3

    add-double/2addr v12, v8

    const-wide v8, 0x3fb27bb2fec56d5dL    # 0.0722

    mul-double/2addr v8, v0

    add-double/2addr v8, v12

    mul-double/2addr v8, v10

    const/4 v5, 0x1

    aput-wide v8, v2, v5

    const-wide v12, 0x3f93c36113404ea5L    # 0.0193

    mul-double/2addr v6, v12

    const-wide v12, 0x3fbe83e425aee632L    # 0.1192

    mul-double/2addr v3, v12

    add-double/2addr v3, v6

    const-wide v6, 0x3fee6a7ef9db22d1L    # 0.9505

    mul-double/2addr v0, v6

    add-double/2addr v0, v3

    mul-double/2addr v0, v10

    const/4 v3, 0x2

    aput-wide v0, v2, v3

    div-double/2addr v8, v10

    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    cmpl-double v0, v8, v0

    if-lez v0, :cond_6

    return v5

    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "outXyz must have a length of 3."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    const/16 v20, 0x0

    :cond_6
    return v20
.end method

.method public static z(C)Z
    .locals 1

    invoke-static {p0}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Ljava/lang/Character;->isSpaceChar(C)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public abstract g()Ljava/lang/String;
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    iget v0, p0, Ls50/f0;->a:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_0
    invoke-virtual {p0}, Ls50/f0;->g()Ljava/lang/String;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_0
    .end packed-switch
.end method
