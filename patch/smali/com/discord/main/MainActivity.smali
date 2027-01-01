.class public final Lcom/discord/main/MainActivity;
.super Lcj/i;
.source "SourceFile"


# static fields
.field public static final synthetic h0:I


# instance fields
.field public e0:Z

.field public f0:Lae/a;

.field public g0:Landroid/os/Bundle;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lno/g;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCreate(Landroid/os/Bundle;)V
    .locals 3

    new-instance v0, Lae/a;

    sget-object v1, Lcj/g;->a:Lcom/discord/phoenix_launch/PhoenixLaunch;

    invoke-direct {v0, p0, v1}, Lae/a;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/discord/main/MainActivity;->f0:Lae/a;

    if-nez v1, :cond_0

    sget-object v0, Lcj/f;->i:Lcj/f;

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lae/a;->i:Ljava/lang/Object;

    sget-object v0, Lcj/f;->e:Lcj/f;

    goto :goto_0

    :cond_1
    invoke-virtual {v1, p0}, Lcom/discord/phoenix_launch/PhoenixLaunch;->f(Lcom/discord/main/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lcj/f;->d:Lcj/f;

    goto :goto_0

    :cond_2
    sget-object v0, Lcj/f;->i:Lcj/f;

    :goto_0
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_5

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    invoke-virtual {p0, p1}, Lcom/discord/main/MainActivity;->x(Landroid/os/Bundle;)V

    goto :goto_1

    :cond_3
    new-instance p1, Landroidx/datastore/preferences/protobuf/e1;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Landroidx/datastore/preferences/protobuf/e1;-><init>(Z)V

    throw p1

    :cond_4
    iput-object p1, p0, Lcom/discord/main/MainActivity;->g0:Landroid/os/Bundle;

    iget-object v0, p0, Lno/g;->a0:Lcj/c;

    const-string v2, "null cannot be cast to non-null type com.discord.react_activities.ActivityDelegate"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iput-boolean v1, v0, Lcj/c;->k:Z

    :cond_5
    :goto_1
    invoke-super {p0, p1}, Lcj/i;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lmods/HakecordInit;->attach(Landroid/app/Activity;)V

    return-void
.end method

.method public final onNewIntent(Landroid/content/Intent;)V
    .locals 1

    const-string v0, "intent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/discord/main/MainActivity;->f0:Lae/a;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lae/a;->i:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    if-nez v0, :cond_0

    invoke-super {p0, p1}, Lno/g;->onNewIntent(Landroid/content/Intent;)V

    return-void

    :cond_0
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_1
    const-string p1, "handOff"

    invoke-static {p1}, Lkotlin/jvm/internal/k;->s(Ljava/lang/String;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public final onPictureInPictureModeChanged(Z)V
    .locals 2

    invoke-super {p0, p1}, Le/n;->onPictureInPictureModeChanged(Z)V

    sget-object v0, Lcom/discord/external_pip/ExternalPipModule;->Companion:Lee/c;

    invoke-virtual {p0}, Lcom/discord/main/MainActivity;->w()Lcom/facebook/react/bridge/ReactContext;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v1, :cond_0

    invoke-static {v1}, Lee/c;->a(Lcom/facebook/react/bridge/ReactContext;)Lcom/discord/external_pip/ExternalPipModule;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {v0, p1}, Lcom/discord/external_pip/ExternalPipModule;->access$onPipModeChanged(Lcom/discord/external_pip/ExternalPipModule;Z)V

    :cond_0
    return-void
.end method

.method public final onPictureInPictureModeChanged(ZLandroid/content/res/Configuration;)V
    .locals 1

    const-string v0, "newConfig"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1, p2}, Le/n;->onPictureInPictureModeChanged(ZLandroid/content/res/Configuration;)V

    sget-object p2, Lcom/discord/external_pip/ExternalPipModule;->Companion:Lee/c;

    invoke-virtual {p0}, Lcom/discord/main/MainActivity;->w()Lcom/facebook/react/bridge/ReactContext;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lee/c;->a(Lcom/facebook/react/bridge/ReactContext;)Lcom/discord/external_pip/ExternalPipModule;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-static {p2, p1}, Lcom/discord/external_pip/ExternalPipModule;->access$onPipModeChanged(Lcom/discord/external_pip/ExternalPipModule;Z)V

    :cond_0
    return-void
.end method

.method public final onResume()V
    .locals 6

    iget-object v0, p0, Lcom/discord/main/MainActivity;->f0:Lae/a;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    iget-object v2, v0, Lae/a;->i:Ljava/lang/Object;

    check-cast v2, Ljava/util/ArrayList;

    if-eqz v2, :cond_6

    iget-object v3, v0, Lae/a;->d:Ljava/lang/Object;

    check-cast v3, Lcom/discord/main/MainActivity;

    iput-object v1, v0, Lae/a;->i:Ljava/lang/Object;

    invoke-virtual {v3}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    invoke-static {v2}, Lx40/p;->Z0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/Intent;

    if-eqz v5, :cond_0

    invoke-virtual {v3, v5}, Landroid/app/Activity;->setIntent(Landroid/content/Intent;)V

    :cond_0
    iget-object v0, v0, Lae/a;->e:Ljava/lang/Object;

    check-cast v0, Lcj/h;

    if-eqz v0, :cond_1

    check-cast v0, Lcom/discord/phoenix_launch/PhoenixLaunch;

    invoke-virtual {v0, v3}, Lcom/discord/phoenix_launch/PhoenixLaunch;->f(Lcom/discord/main/MainActivity;)Z

    move-result v0

    const/4 v5, 0x1

    if-ne v0, v5, :cond_1

    move-object v2, v1

    goto :goto_0

    :cond_1
    invoke-virtual {v3, v4}, Landroid/app/Activity;->setIntent(Landroid/content/Intent;)V

    :goto_0
    if-nez v2, :cond_2

    goto :goto_3

    :cond_2
    iget-object v0, p0, Lcom/discord/main/MainActivity;->g0:Landroid/os/Bundle;

    invoke-virtual {p0, v0}, Lcom/discord/main/MainActivity;->x(Landroid/os/Bundle;)V

    iput-object v1, p0, Lcom/discord/main/MainActivity;->g0:Landroid/os/Bundle;

    const-string v0, "null cannot be cast to non-null type com.discord.react_activities.ActivityDelegate"

    iget-object v3, p0, Lno/g;->a0:Lcj/c;

    invoke-static {v3, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, v3, Lcj/c;->k:Z

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    iput-boolean v0, v3, Lcj/c;->k:Z

    iget-boolean v4, v3, Lcj/c;->l:Z

    if-eqz v4, :cond_5

    iget-boolean v4, v3, Lcj/c;->i:Z

    if-nez v4, :cond_5

    iget-object v4, v3, Lcj/c;->f:Lcj/i;

    invoke-virtual {v4}, Landroid/app/Activity;->isFinishing()Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_1

    :cond_4
    iput-boolean v0, v3, Lcj/c;->l:Z

    iget-object v0, v3, Lcj/c;->m:Landroid/os/Bundle;

    iput-object v1, v3, Lcj/c;->m:Landroid/os/Bundle;

    invoke-virtual {v3, v0}, Lcj/c;->k(Landroid/os/Bundle;)V

    :cond_5
    :goto_1
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Intent;

    invoke-super {p0, v1}, Lno/g;->onNewIntent(Landroid/content/Intent;)V

    goto :goto_2

    :cond_6
    :goto_3
    invoke-super {p0}, Lcj/i;->onResume()V

    sget-object v0, Lcom/discord/external_pip/ExternalPipModule;->Companion:Lee/c;

    invoke-virtual {p0}, Lcom/discord/main/MainActivity;->w()Lcom/facebook/react/bridge/ReactContext;

    move-result-object v1

    if-eqz v1, :cond_8

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Lee/c;->a(Lcom/facebook/react/bridge/ReactContext;)Lcom/discord/external_pip/ExternalPipModule;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-static {v0}, Lcom/discord/external_pip/ExternalPipModule;->access$onActivityResume(Lcom/discord/external_pip/ExternalPipModule;)V

    :cond_7
    return-void

    :cond_8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    :cond_9
    const-string v0, "handOff"

    invoke-static {v0}, Lkotlin/jvm/internal/k;->s(Ljava/lang/String;)V

    throw v1
.end method

.method public final onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "outState"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Le/n;->onSaveInstanceState(Landroid/os/Bundle;)V

    const-string v0, "launch_intent_consumed"

    iget-boolean v1, p0, Lcom/discord/main/MainActivity;->e0:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public final onStop()V
    .locals 2

    invoke-super {p0}, Lj/i;->onStop()V

    sget-object v0, Lcom/discord/external_pip/ExternalPipModule;->Companion:Lee/c;

    invoke-virtual {p0}, Lcom/discord/main/MainActivity;->w()Lcom/facebook/react/bridge/ReactContext;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Lee/c;->a(Lcom/facebook/react/bridge/ReactContext;)Lcom/discord/external_pip/ExternalPipModule;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/discord/external_pip/ExternalPipModule;->access$onActivityStop(Lcom/discord/external_pip/ExternalPipModule;)V

    :cond_0
    return-void

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final onUserLeaveHint()V
    .locals 2

    invoke-super {p0}, Lno/g;->onUserLeaveHint()V

    sget-object v0, Lcom/discord/external_pip/ExternalPipModule;->Companion:Lee/c;

    invoke-virtual {p0}, Lcom/discord/main/MainActivity;->w()Lcom/facebook/react/bridge/ReactContext;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Lee/c;->a(Lcom/facebook/react/bridge/ReactContext;)Lcom/discord/external_pip/ExternalPipModule;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/discord/external_pip/ExternalPipModule;->access$onUserLeaveHint(Lcom/discord/external_pip/ExternalPipModule;)V

    :cond_0
    return-void

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final u()Lcj/c;
    .locals 1

    new-instance v0, Lxf/a;

    invoke-direct {v0, p0}, Lxf/a;-><init>(Lcom/discord/main/MainActivity;)V

    return-object v0
.end method

.method public final v()Ljava/lang/String;
    .locals 1

    const-string v0, "Discord"

    return-object v0
.end method

.method public final w()Lcom/facebook/react/bridge/ReactContext;
    .locals 3

    iget-object v0, p0, Lno/g;->a0:Lcj/c;

    iget-boolean v1, v0, Lcj/c;->g:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    iget-object v0, v0, Lcj/c;->e:Lcom/discord/nativeapp/modules/po;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lzo/a;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/discord/nativeapp/modules/po;->g:Ljava/lang/Object;

    check-cast v0, Lno/l;

    if-eqz v0, :cond_2

    check-cast v0, Lcom/facebook/react/runtime/ReactHostImpl;

    invoke-virtual {v0}, Lcom/facebook/react/runtime/ReactHostImpl;->c()Lcom/facebook/react/bridge/ReactContext;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, v0, Lcom/discord/nativeapp/modules/po;->f:Ljava/lang/Object;

    check-cast v0, Lno/o;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lno/o;->c()Lno/m;

    throw v2

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot get ReactInstanceManager without a ReactNativeHost."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    return-object v2
.end method

.method public final x(Landroid/os/Bundle;)V
    .locals 7

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getFlags()I

    move-result v0

    const/high16 v1, 0x100000

    and-int/2addr v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    const/4 v3, 0x0

    if-eqz p1, :cond_1

    const-string v4, "launch_intent_consumed"

    invoke-virtual {p1, v4}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    goto :goto_1

    :cond_1
    move-object p1, v3

    :goto_1
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1, v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    if-eqz v0, :cond_3

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1, v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    :cond_2
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    if-eqz v4, :cond_3

    invoke-virtual {v4, v3}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    :cond_3
    if-eqz v0, :cond_5

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_2

    :cond_4
    return-void

    :cond_5
    :goto_2
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "getIntent(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    const-string v4, "null cannot be cast to non-null type com.discord.native_experiments.NativeExperimentsProvider"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lmh/m;

    const-string v4, "NitroNotificationPrefetch"

    new-instance v5, Lxc/a;

    const/4 v6, 0x2

    invoke-direct {v5, v0, v6, p1}, Lxc/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    const/16 p1, 0x17

    invoke-static {v4, v1, v5, p1}, Lcom/facebook/react/uimanager/b0;->L(Ljava/lang/String;ILkotlin/jvm/functions/Function0;I)La10/b;

    sget-object p1, Lud/c;->a:Lud/c;

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    monitor-enter p1

    if-eqz v0, :cond_6

    :try_start_0
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    goto :goto_3

    :catchall_0
    move-exception v0

    goto/16 :goto_5

    :cond_6
    move-object v4, v3

    :goto_3
    const-string v5, "android.intent.action.VIEW"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v4, :cond_7

    monitor-exit p1

    return-void

    :cond_7
    :try_start_1
    invoke-virtual {v0}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v0, :cond_8

    monitor-exit p1

    return-void

    :cond_8
    :try_start_2
    sget-object v4, Lud/c;->b:Lcom/discord/nativeapp/leyline/m4;

    iget-boolean v5, v4, Lcom/discord/nativeapp/leyline/m4;->e:Z

    if-nez v5, :cond_9

    iget-object v5, v4, Lcom/discord/nativeapp/leyline/m4;->w:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    invoke-static {v5, v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v5, :cond_9

    monitor-exit p1

    return-void

    :cond_9
    :try_start_3
    invoke-static {v0}, Lud/c;->e(Ljava/lang/String;)V

    iput-boolean v2, v4, Lcom/discord/nativeapp/leyline/m4;->i:Z

    iget-boolean v5, v4, Lcom/discord/nativeapp/leyline/m4;->e:Z

    if-nez v5, :cond_b

    iget-object v5, v4, Lcom/discord/nativeapp/leyline/m4;->w:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    if-nez v5, :cond_b

    iput-object v0, v4, Lcom/discord/nativeapp/leyline/m4;->w:Ljava/lang/Object;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    const-string v1, "discordapp.onelink.me"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, v4, Lcom/discord/nativeapp/leyline/m4;->v:Ljava/lang/Object;

    check-cast v0, Lud/d;

    if-eqz v0, :cond_c

    iget-boolean v0, v0, Lud/d;->b:Z

    if-ne v0, v2, :cond_c

    :cond_a
    iput-object v3, v4, Lcom/discord/nativeapp/leyline/m4;->v:Ljava/lang/Object;

    goto :goto_4

    :cond_b
    invoke-static {v0}, Lud/c;->f(Ljava/lang/String;)V

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v2

    const-string v3, "discordapp.onelink.me"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c

    new-instance v2, Lud/a;

    const-string v3, "os"

    const/16 v4, 0xc

    invoke-direct {v2, v0, v3, v4, v1}, Lud/a;-><init>(Ljava/lang/String;Ljava/lang/String;IZ)V

    sget-object v0, Lud/c;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {}, Lud/c;->b()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :cond_c
    :goto_4
    monitor-exit p1

    return-void

    :goto_5
    :try_start_4
    monitor-exit p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0
.end method
