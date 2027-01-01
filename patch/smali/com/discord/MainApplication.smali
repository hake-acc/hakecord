.class public final Lcom/discord/MainApplication;
.super Landroid/app/Application;
.source "SourceFile"

# interfaces
.implements Lno/k;
.implements Lmh/m;


# static fields
.field public static final synthetic J:I


# instance fields
.field public final I:Lw40/p;

.field public final d:Ljava/util/concurrent/CountDownLatch;

.field public final e:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public volatile i:Landroid/content/res/Resources;

.field public final v:Ljava/util/concurrent/FutureTask;

.field public final w:Ljava/util/concurrent/FutureTask;

.field public final x:Lmc/f2;

.field public final y:Lo9/z1;


# direct methods
.method public constructor <init>()V
    .locals 4

    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lcom/discord/MainApplication;->d:Ljava/util/concurrent/CountDownLatch;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/discord/MainApplication;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    sget-object v0, Lcom/discord/tti_manager/TTIModule;->Companion:Lkl/n;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/discord/tti_manager/TTIModule;->access$getApplicationStartedTimestamp$cp()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/discord/tti_manager/TTIModule;->access$setApplicationStartedTimestamp$cp(J)V

    :cond_0
    new-instance v0, Ljava/util/concurrent/FutureTask;

    new-instance v1, Lv8/b;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lv8/b;-><init>(Lcom/discord/MainApplication;I)V

    invoke-direct {v0, v1}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    iput-object v0, p0, Lcom/discord/MainApplication;->v:Ljava/util/concurrent/FutureTask;

    new-instance v0, Ljava/util/concurrent/FutureTask;

    new-instance v1, Lv8/b;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Lv8/b;-><init>(Lcom/discord/MainApplication;I)V

    invoke-direct {v0, v1}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    iput-object v0, p0, Lcom/discord/MainApplication;->w:Ljava/util/concurrent/FutureTask;

    new-instance v0, Lmc/f2;

    const/16 v1, 0xe

    invoke-direct {v0, v1, p0}, Lmc/f2;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lcom/discord/MainApplication;->x:Lmc/f2;

    new-instance v1, Lo9/z1;

    invoke-direct {v1, p0, v0, p0}, Lo9/z1;-><init>(Lcom/discord/MainApplication;Lmc/f2;Lcom/discord/MainApplication;)V

    iput-object v1, p0, Lcom/discord/MainApplication;->y:Lo9/z1;

    new-instance v0, Lc9/a;

    const/4 v1, 0x6

    invoke-direct {v0, p0, v1}, Lc9/a;-><init>(Lcom/discord/MainApplication;I)V

    invoke-static {v0}, Lv90/d;->D(Lkotlin/jvm/functions/Function0;)Lw40/p;

    move-result-object v0

    iput-object v0, p0, Lcom/discord/MainApplication;->I:Lw40/p;

    return-void
.end method


# virtual methods
.method public final a()Lv8/d;
    .locals 2

    iget-object v0, p0, Lcom/discord/MainApplication;->v:Ljava/util/concurrent/FutureTask;

    invoke-virtual {v0}, Ljava/util/concurrent/FutureTask;->run()V

    invoke-virtual {v0}, Ljava/util/concurrent/FutureTask;->get()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "get(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lv8/d;

    return-object v0
.end method

.method public final attachBaseContext(Landroid/content/Context;)V
    .locals 1

    const-string v0, "base"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroid/content/ContextWrapper;->attachBaseContext(Landroid/content/Context;)V

    sget-object p1, Lcj/g;->a:Lcom/discord/phoenix_launch/PhoenixLaunch;

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/discord/MainApplication;->d()V

    :cond_0
    return-void
.end method

.method public final b()V
    .locals 14

    sget-boolean v0, Luf/d;->h:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    const-string v0, "power"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v3, v0, Landroid/os/PowerManager;

    if-eqz v3, :cond_1

    check-cast v0, Landroid/os/PowerManager;

    goto :goto_0

    :cond_1
    move-object v0, v2

    :goto_0
    sput-object v0, Luf/d;->e:Landroid/os/PowerManager;

    const-string v0, "keyguard"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v3, v0, Landroid/app/KeyguardManager;

    if-eqz v3, :cond_2

    check-cast v0, Landroid/app/KeyguardManager;

    goto :goto_1

    :cond_2
    move-object v0, v2

    :goto_1
    sput-object v0, Luf/d;->f:Landroid/app/KeyguardManager;

    sput-boolean v1, Luf/d;->h:Z

    :goto_2
    new-instance v0, Lc9/a;

    const/16 v3, 0x9

    invoke-direct {v0, p0, v3}, Lc9/a;-><init>(Lcom/discord/MainApplication;I)V

    const-string v3, "ReactNativeLoader"

    const/16 v4, 0xa

    const/4 v5, 0x7

    invoke-static {v3, v4, v0, v5}, Lcom/facebook/react/uimanager/b0;->L(Ljava/lang/String;ILkotlin/jvm/functions/Function0;I)La10/b;

    const-string v0, "Start MainApplication.initialize()"

    invoke-static {v0}, Lkl/l;->b(Ljava/lang/String;)V

    :try_start_0
    sget-object v0, Lll/a;->a:Lll/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean v3, Lll/a;->f:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_3

    invoke-static {v0}, Lcom/facebook/react/bridge/ReactMarker;->addListener(Lcom/facebook/react/bridge/ReactMarker$MarkerListener;)V

    sput-boolean v4, Lll/a;->f:Z

    :cond_3
    new-instance v0, Lu9/b;

    invoke-direct {v0, p0}, Lu9/b;-><init>(Lcom/discord/MainApplication;)V

    sput-object v0, Lu9/b;->f:Lu9/b;

    sget-object v0, Lu9/b;->g:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    const-string v0, "quickInitCache()"

    invoke-static {v0}, Lkl/l;->b(Ljava/lang/String;)V

    const-string v0, "NitroSelectedChannelPrefetch"

    new-instance v3, Lc9/a;

    const/4 v6, 0x4

    invoke-direct {v3, p0, v6}, Lc9/a;-><init>(Lcom/discord/MainApplication;I)V

    const/16 v6, 0x17

    invoke-static {v0, v4, v3, v6}, Lcom/facebook/react/uimanager/b0;->L(Ljava/lang/String;ILkotlin/jvm/functions/Function0;I)La10/b;

    sget-object v0, Lv8/e;->a:Lv8/e;

    invoke-virtual {v0, p0}, Lv8/e;->a(Landroid/content/Context;)V

    invoke-static {p0, v2}, Lcom/discord/crash_reporting/s;->e(Landroid/content/ContextWrapper;Lcom/discord/crash_reporting/y;)V

    sget-object v0, Lpf/i;->a:Lw40/p;

    sget-boolean v0, Lpf/i;->c:Z

    if-eqz v0, :cond_4

    goto :goto_3

    :cond_4
    sput-boolean v1, Lpf/i;->c:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {}, Lpf/i;->f()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v7, Lcom/discord/nativeapp/modules/ta;

    const/4 v13, 0x1

    invoke-direct/range {v7 .. v13}, Lcom/discord/nativeapp/modules/ta;-><init>(Ljava/lang/Object;JJI)V

    invoke-interface {v0, v7}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :goto_3
    const-string v0, "JankSessionRecorder.init()"

    invoke-static {v0}, Lkl/l;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v3, "null cannot be cast to non-null type android.app.Application"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/app/Application;

    sput-object v0, Log/b;->v:Landroid/app/Application;

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v3

    const-string v7, "app_media_player"

    invoke-direct {v0, v3, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Lju/q;

    invoke-direct {v3}, Lju/q;-><init>()V

    new-instance v7, Lks/a;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    const-string v9, "exoplayer_internal.db"

    invoke-direct {v7, v8, v9, v2, v1}, Lks/a;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    new-instance v8, Lju/t;

    invoke-direct {v8, v0, v3, v7}, Lju/t;-><init>(Ljava/io/File;Lju/q;Lks/a;)V

    sput-object v8, Log/b;->i:Lju/t;

    new-instance v0, Log/b;

    sget-object v3, Log/f;->e:Log/f;

    invoke-direct {v0, v3}, Log/b;-><init>(Log/f;)V

    sput-object v0, Log/b;->w:Log/b;

    sput-object v0, Lcom/facebook/react/uimanager/b0;->h:Liu/m;

    const-string v0, "CacheDataSourceFactory.init()"

    invoke-static {v0}, Lkl/l;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ll7/u;->a:Ljava/lang/String;

    const-string v0, "AppDatabaseLoader"

    new-instance v3, Lc9/a;

    invoke-direct {v3, p0, v4}, Lc9/a;-><init>(Lcom/discord/MainApplication;I)V

    invoke-static {v0, v4, v3, v6}, Lcom/facebook/react/uimanager/b0;->L(Ljava/lang/String;ILkotlin/jvm/functions/Function0;I)La10/b;

    const-string v0, "initializeAppDatabase()"

    invoke-static {v0}, Lkl/l;->b(Ljava/lang/String;)V

    const-string v0, "RCTI18nUtil_allowRTL"

    const-string v3, "com.facebook.react.modules.i18nmanager.I18nUtil"

    invoke-virtual {p0, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v0, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v0, "I18nUtil.allowRtl()"

    invoke-static {v0}, Lkl/l;->b(Ljava/lang/String;)V

    new-instance v0, Ljava/util/concurrent/FutureTask;

    new-instance v3, Lv8/b;

    invoke-direct {v3, p0, v4}, Lv8/b;-><init>(Lcom/discord/MainApplication;I)V

    invoke-direct {v0, v3}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    const-string v3, "CrashReportingInitThread"

    new-instance v7, Ltd/c;

    invoke-direct {v7, v5, v0}, Ltd/c;-><init>(ILjava/lang/Object;)V

    invoke-static {v3, v4, v7, v6}, Lcom/facebook/react/uimanager/b0;->L(Ljava/lang/String;ILkotlin/jvm/functions/Function0;I)La10/b;

    const-string v3, "PreInitReactHost"

    new-instance v5, Lc9/a;

    const/4 v7, 0x5

    invoke-direct {v5, p0, v7}, Lc9/a;-><init>(Lcom/discord/MainApplication;I)V

    invoke-static {v3, v4, v5, v6}, Lcom/facebook/react/uimanager/b0;->L(Ljava/lang/String;ILkotlin/jvm/functions/Function0;I)La10/b;

    sget-object v3, Lcom/discord/crash_reporting/o;->k:Lcom/discord/crash_reporting/o;

    if-nez v3, :cond_5

    new-instance v3, Lcom/discord/crash_reporting/o;

    invoke-direct {v3}, Lcom/discord/crash_reporting/o;-><init>()V

    sput-object v3, Lcom/discord/crash_reporting/o;->k:Lcom/discord/crash_reporting/o;

    :cond_5
    sget-object v3, Lcom/discord/crash_reporting/o;->k:Lcom/discord/crash_reporting/o;

    invoke-static {v3}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lcom/discord/crash_reporting/o;->d()V

    sget-object v3, Lcom/facebook/react/modules/network/NetworkingModule;->Companion:Lup/e;

    new-instance v5, Lx1/b;

    const/16 v7, 0x1c

    invoke-direct {v5, v7}, Lx1/b;-><init>(I)V

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v5}, Lcom/facebook/react/modules/network/NetworkingModule;->access$setCustomClientBuilder$cp(Lup/b;)V

    sget-object v3, Lcom/facebook/react/modules/websocket/WebSocketModule;->Companion:Ldq/a;

    new-instance v5, Lx1/b;

    const/16 v7, 0x1d

    invoke-direct {v5, v7}, Lx1/b;-><init>(I)V

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v5}, Lcom/facebook/react/modules/websocket/WebSocketModule;->access$setCustomClientBuilder$cp(Lup/b;)V

    const-string v3, "RLottieLoader"

    new-instance v5, Lte/c;

    const/16 v7, 0x12

    invoke-direct {v5, v7}, Lte/c;-><init>(I)V

    invoke-static {v3, v4, v5, v6}, Lcom/facebook/react/uimanager/b0;->L(Ljava/lang/String;ILkotlin/jvm/functions/Function0;I)La10/b;

    invoke-static {p0}, Lel/m0;->b(Lcom/discord/MainApplication;)V

    invoke-static {}, Lom/b;->E()V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    new-instance v5, Lcg/a;

    const/4 v6, 0x2

    invoke-direct {v5, v6, v3}, Lcg/a;-><init>(ILjava/lang/Object;)V

    sput-object v5, Lcom/facebook/react/uimanager/b0;->i:Lcg/a;

    const-string v3, "HttpEngineFactoryResolver.init()"

    invoke-static {v3}, Lkl/l;->b(Ljava/lang/String;)V

    sget-object v3, Lad/j;->a:Lad/j;

    invoke-static {p0}, Lad/j;->g(Lcom/discord/MainApplication;)V

    const-string v3, "AudioPlayerManager.init()"

    invoke-static {v3}, Lkl/l;->b(Ljava/lang/String;)V

    sget-object v3, Loi/d;->a:Ljava/lang/ref/WeakReference;

    invoke-static {p0}, Lpx/c;->e(Landroid/app/Application;)Lpx/b;

    move-result-object v3

    const-string v5, "getInstance(...)"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v5, Loi/d;->g:Lcom/discord/nativeapp/modules/b1;

    move-object v7, v3

    check-cast v7, Lpx/v1;

    invoke-virtual {v7, v5}, Lpx/v1;->e(Lcom/discord/nativeapp/modules/b1;)V

    new-instance v5, Ljava/lang/ref/WeakReference;

    invoke-direct {v5, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v5, Loi/d;->a:Ljava/lang/ref/WeakReference;

    sget-boolean v3, Luf/g;->a:Z

    sget-object v3, Loi/d;->f:Loi/c;

    const-string v5, "listener"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v5, Luf/g;->b:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v5, v3}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    sput-object p0, Loi/b;->b:Lcom/discord/MainApplication;

    sput-boolean v1, Loi/b;->c:Z

    invoke-static {v2, v6}, Lii/a;->a(Lbf/a;I)V

    iget-object v2, p0, Lcom/discord/MainApplication;->w:Ljava/util/concurrent/FutureTask;

    invoke-virtual {v2}, Ljava/util/concurrent/FutureTask;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lv8/d;

    iget-object v2, v2, Lv8/d;->b:Lmh/l;

    invoke-virtual {v0}, Ljava/util/concurrent/FutureTask;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/discord/crash_reporting/h;

    sget-object v3, Lcom/discord/crash_reporting/CrashReporting;->INSTANCE:Lcom/discord/crash_reporting/CrashReporting;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;)V

    const-string v5, "experiment_mounting_mode"

    invoke-virtual {v2}, Lmh/l;->a()I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, v5, v6}, Lcom/discord/crash_reporting/CrashReporting;->h(Lcom/discord/crash_reporting/h;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "experiment_fresco_cache_treatment"

    iget-object v5, v2, Lmh/l;->e:Lw40/p;

    invoke-virtual {v5}, Lw40/p;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lmh/c;

    iget v5, v5, Lmh/c;->a:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v3, v5}, Lcom/discord/crash_reporting/CrashReporting;->h(Lcom/discord/crash_reporting/h;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "experiment_fresco_cache_reduction_percent"

    iget-object v5, v2, Lmh/l;->e:Lw40/p;

    invoke-virtual {v5}, Lw40/p;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lmh/c;

    iget v5, v5, Lmh/c;->b:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v3, v5}, Lcom/discord/crash_reporting/CrashReporting;->h(Lcom/discord/crash_reporting/h;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "experiment_fresco_disable_low_priority_memory_cache"

    iget-object v5, v2, Lmh/l;->e:Lw40/p;

    invoke-virtual {v5}, Lw40/p;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lmh/c;

    iget-boolean v5, v5, Lmh/c;->c:Z

    invoke-static {v5}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v3, v5}, Lcom/discord/crash_reporting/CrashReporting;->h(Lcom/discord/crash_reporting/h;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, v2, Lmh/l;->g:Lw40/p;

    invoke-virtual {v2}, Lw40/p;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmh/h;

    iget-object v3, v2, Lmh/h;->a:Lmh/i;

    sget-object v5, Lmh/i;->v:Lmh/i;

    if-ne v3, v5, :cond_6

    move v4, v1

    :cond_6
    sput-boolean v4, Lpf/i;->d:Z

    if-eqz v4, :cond_7

    sget-object v3, Lpf/f;->a:Lpf/f;

    sput-object v3, Lcom/facebook/imagepipeline/nativecode/c;->b:Lpf/f;

    :cond_7
    const-string v3, "experiment_jank_per_screen"

    iget-object v2, v2, Lmh/h;->a:Lmh/i;

    iget-object v2, v2, Lmh/i;->d:Ljava/lang/String;

    invoke-static {v0, v3, v2}, Lcom/discord/crash_reporting/CrashReporting;->h(Lcom/discord/crash_reporting/h;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object v0, Lcj/j;->a:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    sget-object v0, Lcom/discord/tti_manager/TTIModule;->Companion:Lkl/n;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Lcom/discord/tti_manager/TTIModule;->access$setInitializeComplete$cp(Z)V

    const-string v0, "Finish MainApplication.initialize()"

    invoke-static {v0}, Lkl/l;->b(Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception v0

    sget-object v2, Lcj/j;->a:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v2}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    sget-object v2, Lcom/discord/tti_manager/TTIModule;->Companion:Lkl/n;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Lcom/discord/tti_manager/TTIModule;->access$setInitializeComplete$cp(Z)V

    throw v0
.end method

.method public final c()V
    .locals 4

    invoke-virtual {p0}, Lcom/discord/MainApplication;->d()V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-ge v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/discord/MainApplication;->b()V

    goto :goto_0

    :cond_0
    new-instance v0, Lc9/a;

    const/4 v1, 0x7

    invoke-direct {v0, p0, v1}, Lc9/a;-><init>(Lcom/discord/MainApplication;I)V

    const-string v2, "ReactNativeInitThread"

    const/16 v3, 0xa

    invoke-static {v2, v3, v0, v1}, Lcom/facebook/react/uimanager/b0;->L(Ljava/lang/String;ILkotlin/jvm/functions/Function0;I)La10/b;

    :goto_0
    new-instance v0, Lc9/a;

    const/16 v1, 0x8

    invoke-direct {v0, p0, v1}, Lc9/a;-><init>(Lcom/discord/MainApplication;I)V

    const/16 v1, 0x1f

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v2, v3, v0, v1}, Lcom/facebook/react/uimanager/b0;->L(Ljava/lang/String;ILkotlin/jvm/functions/Function0;I)La10/b;

    return-void
.end method

.method public final d()V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/discord/MainApplication;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2, v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lc9/a;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Lc9/a;-><init>(Lcom/discord/MainApplication;I)V

    const/4 v1, 0x7

    const-string v2, "helperReactNativeLoader"

    const/16 v3, 0xa

    invoke-static {v2, v3, v0, v1}, Lcom/facebook/react/uimanager/b0;->L(Ljava/lang/String;ILkotlin/jvm/functions/Function0;I)La10/b;

    return-void
.end method

.method public final getResources()Landroid/content/res/Resources;
    .locals 6

    invoke-super {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-super {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "getResources(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    :cond_0
    sget-object v1, Lzi/a;->a:Lzi/a;

    invoke-virtual {v1, p0}, Lzi/a;->c(Landroid/content/Context;)F

    move-result v1

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget-object v3, p0, Lcom/discord/MainApplication;->i:Landroid/content/res/Resources;

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    invoke-virtual {v0}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    if-eq v4, v5, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->fontScale:F

    cmpg-float v4, v4, v1

    if-nez v4, :cond_2

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/content/res/Configuration;->diff(Landroid/content/res/Configuration;)I

    move-result v4

    const v5, -0x40000001    # -1.9999999f

    and-int/2addr v4, v5

    if-nez v4, :cond_2

    return-object v3

    :cond_2
    :goto_0
    new-instance v3, Landroid/content/res/Configuration;

    invoke-direct {v3, v2}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    iput v1, v3, Landroid/content/res/Configuration;->fontScale:F

    new-instance v1, Landroid/content/res/Resources;

    invoke-virtual {v0}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    invoke-direct {v1, v2, v0, v3}, Landroid/content/res/Resources;-><init>(Landroid/content/res/AssetManager;Landroid/util/DisplayMetrics;Landroid/content/res/Configuration;)V

    iput-object v1, p0, Lcom/discord/MainApplication;->i:Landroid/content/res/Resources;

    return-object v1
.end method

.method public final onCreate()V
    .locals 14

    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    invoke-static {p0}, Lmods/HakecordInit;->init(Landroid/content/Context;)V

    invoke-static {}, Lmods/activity/CrashHandler;->setup()V

    sget-object v0, Lcom/discord/tti_manager/TTIModule;->Companion:Lkl/n;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/discord/tti_manager/TTIModule;->access$setAppContext$cp(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "getApplicationContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object v0, Lkl/o;->a:Landroid/content/Context;

    invoke-static {}, Lcom/discord/tti_manager/TTIModule;->access$getBackgroundTimeRecorder$cp()Lkl/d;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/firebase/messaging/k;

    const/4 v2, 0x1

    invoke-direct {v1, v2, v0}, Lcom/google/firebase/messaging/k;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, v1}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    sget-boolean v0, Luf/c;->d:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Luf/b;

    invoke-direct {v0, v1}, Luf/b;-><init>(I)V

    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    sput-boolean v2, Luf/c;->d:Z

    :goto_0
    sget-boolean v0, Luf/d;->d:Z

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    sput-boolean v2, Luf/d;->d:Z

    new-instance v0, Luf/b;

    invoke-direct {v0, v2}, Luf/b;-><init>(I)V

    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    :goto_1
    sget-object v0, Lcj/g;->a:Lcom/discord/phoenix_launch/PhoenixLaunch;

    if-eqz v0, :cond_12

    new-instance v3, Lv8/c;

    invoke-direct {v3, p0, v1}, Lv8/c;-><init>(Lcom/discord/MainApplication;I)V

    new-instance v4, Lv8/c;

    invoke-direct {v4, p0, v2}, Lv8/c;-><init>(Lcom/discord/MainApplication;I)V

    sget-object v0, Lli/c;->a:Lli/c;

    sput-boolean v2, Lli/c;->o:Z

    sget-object v0, Lcj/g;->a:Lcom/discord/phoenix_launch/PhoenixLaunch;

    sget-object v5, Lcom/discord/phoenix_launch/PhoenixLaunch;->a:Lcom/discord/phoenix_launch/PhoenixLaunch;

    if-ne v0, v5, :cond_2

    move v5, v2

    goto :goto_2

    :cond_2
    move v5, v1

    :goto_2
    const/4 v6, 0x2

    if-eqz v5, :cond_4

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/2addr v0, v6

    if-eqz v0, :cond_3

    move v0, v2

    goto :goto_3

    :cond_3
    move v0, v1

    :goto_3
    sput-boolean v0, Lli/c;->k:Z

    :cond_4
    if-eqz v5, :cond_6

    sget-object v0, Lcom/discord/phoenix_launch/HoldCrashMarker;->a:Lcom/discord/phoenix_launch/HoldCrashMarker;

    new-instance v7, Ljava/io/File;

    invoke-static {p0}, Lcom/discord/phoenix_launch/HoldCrashMarker;->d(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    const-string v8, "hold"

    invoke-direct {v7, v0, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_4

    :cond_5
    :try_start_0
    invoke-static {p0, v7}, Lcom/discord/phoenix_launch/HoldCrashMarker;->i(Lcom/discord/MainApplication;Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v0

    sget-object v8, Lwf/a;->a:Lwf/a;

    const-string v8, "HoldCrashMarker"

    const-string v9, "Dropped a hold marker that couldn\'t be resolved"

    invoke-static {v8, v9, v0}, Lwf/a;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :try_start_1
    invoke-virtual {v7}, Ljava/io/File;->delete()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    invoke-static {v0}, Lv90/l;->o(Ljava/lang/Throwable;)Lw40/m;

    :cond_6
    :goto_4
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1c

    if-ge v0, v7, :cond_8

    sget-boolean v0, Lcom/facebook/imagepipeline/nativecode/c;->k:Z

    if-eqz v0, :cond_7

    goto :goto_5

    :cond_7
    move v0, v1

    goto :goto_6

    :cond_8
    :goto_5
    move v0, v2

    :goto_6
    if-eqz v5, :cond_9

    sput-object p0, Lli/c;->d:Lcom/discord/MainApplication;

    sput-boolean v0, Lli/c;->e:Z

    :cond_9
    if-eqz v5, :cond_10

    if-eqz v0, :cond_10

    sget-object v0, Lcom/discord/phoenix_launch/PhoenixLaunch;->a:Lcom/discord/phoenix_launch/PhoenixLaunch;

    :try_start_2
    invoke-static {p0}, Lcom/discord/phoenix_launch/PhoenixLaunch;->k(Lcom/discord/MainApplication;)V

    sget-object v0, Lw40/b0;->a:Lw40/b0;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_7

    :catchall_2
    move-exception v0

    invoke-static {v0}, Lv90/l;->o(Ljava/lang/Throwable;)Lw40/m;

    move-result-object v0

    :goto_7
    invoke-static {v0}, Lw40/n;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_a

    sget-object v7, Lwf/a;->a:Lwf/a;

    const-string v7, "PhoenixLaunch"

    const-string v8, "Couldn\'t move the switch back to Phoenix"

    invoke-static {v7, v8, v0}, Lwf/a;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_a
    invoke-static {p0}, Lcom/discord/phoenix_launch/PhoenixLaunch;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v7, "phoenix"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    invoke-static {p0}, Lcom/discord/phoenix_launch/PhoenixLaunch;->c(Landroid/content/Context;)I

    move-result v0

    if-eqz v0, :cond_b

    invoke-static {p0, v1}, Lcom/discord/phoenix_launch/PhoenixLaunch;->p(Landroid/content/Context;I)V

    :cond_b
    invoke-static {p0}, Lcom/discord/phoenix_launch/PhoenixLaunch;->q(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-static {p0}, Lcom/discord/phoenix_launch/PhoenixLaunch;->m(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_c

    move v0, v2

    goto :goto_8

    :cond_c
    move v0, v1

    :goto_8
    sput-boolean v0, Lcom/discord/phoenix_launch/PhoenixLaunch;->n:Z

    sget-wide v7, Lli/c;->c:J

    const-wide/16 v9, 0x0

    cmp-long v0, v7, v9

    if-lez v0, :cond_d

    invoke-static {}, Landroid/os/Process;->getStartElapsedRealtime()J

    move-result-wide v9

    sub-long/2addr v7, v9

    const-string v0, "app:construct"

    new-instance v9, Lli/p;

    invoke-direct {v9, v7, v8, v1}, Lli/p;-><init>(JI)V

    invoke-static {v0, v9}, Lcom/discord/phoenix_launch/PhoenixLaunch;->j(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    :cond_d
    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    move-result-object v0

    new-instance v7, Lcom/discord/nativeapp/leyline/zc;

    invoke-direct {v7, v6, p0}, Lcom/discord/nativeapp/leyline/zc;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v7}, Landroid/os/MessageQueue;->addIdleHandler(Landroid/os/MessageQueue$IdleHandler;)V

    sget-boolean v0, Lcom/discord/phoenix_launch/PhoenixLaunch;->n:Z

    if-eqz v0, :cond_10

    sget-object v0, Lcom/discord/phoenix_launch/HoldCrashMarker;->a:Lcom/discord/phoenix_launch/HoldCrashMarker;

    new-instance v7, Lli/i;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v9

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    sget-object v0, Lcom/discord/phoenix_launch/PhoenixLaunch;->a:Lcom/discord/phoenix_launch/PhoenixLaunch;

    invoke-static {p0}, Lcom/discord/phoenix_launch/PhoenixLaunch;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-static {}, Lcom/discord/phoenix_launch/HoldCrashMarker;->b()Ljava/lang/String;

    move-result-object v10

    const-string v11, ""

    invoke-direct/range {v7 .. v13}, Lli/i;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;J)V

    invoke-static {p0}, Lcom/discord/phoenix_launch/HoldCrashMarker;->d(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    new-instance v5, Ljava/io/File;

    const-string v8, "hold"

    invoke-direct {v5, v0, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_3
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    invoke-static {v7}, Lli/j;->a(Lli/i;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Li50/k;->h0(Ljava/io/File;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    sput-object v8, Lcom/discord/phoenix_launch/HoldCrashMarker;->c:Landroid/content/Context;

    sget-object v8, Lcom/discord/phoenix_launch/HoldCrashMarker;->h:Ljava/lang/Object;

    monitor-enter v8

    :try_start_4
    sput-boolean v1, Lcom/discord/phoenix_launch/HoldCrashMarker;->d:Z

    new-instance v9, Lw40/k;

    invoke-direct {v9, v5, v7}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sput-object v9, Lcom/discord/phoenix_launch/HoldCrashMarker;->b:Lw40/k;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    monitor-exit v8

    sget-object v5, Lcom/discord/phoenix_launch/HoldCrashMarker;->i:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v5, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v2

    if-nez v2, :cond_e

    goto :goto_9

    :cond_e
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v2

    new-instance v5, Lli/e;

    invoke-direct {v5, v1, v2}, Lli/e;-><init>(ILjava/lang/Object;)V

    invoke-static {v5}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    :goto_9
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget v2, v2, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/2addr v2, v6

    if-eqz v2, :cond_f

    new-instance v2, Ljava/io/File;

    const-string v5, "force-hold-crash"

    invoke-direct {v2, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_f

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lli/d;

    invoke-direct {v2, v1}, Lli/d;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->postAtFrontOfQueue(Ljava/lang/Runnable;)Z

    goto :goto_a

    :catchall_3
    move-exception v0

    monitor-exit v8

    throw v0

    :catchall_4
    move-exception v0

    sget-object v1, Lwf/a;->a:Lwf/a;

    const-string v1, "HoldCrashMarker"

    const-string v2, "Couldn\'t write the hold marker"

    invoke-static {v1, v2, v0}, Lwf/a;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_f
    :goto_a
    new-instance v0, Lio/sentry/android/core/internal/modules/a;

    const/16 v1, 0x11

    invoke-direct {v0, v1, v3}, Lio/sentry/android/core/internal/modules/a;-><init>(ILjava/lang/Object;)V

    new-instance v1, Ljava/util/concurrent/FutureTask;

    sget-object v2, Lw40/b0;->a:Lw40/b0;

    invoke-direct {v1, v0, v2}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/lang/Runnable;Ljava/lang/Object;)V

    sput-object v1, Lli/c;->i:Ljava/util/concurrent/FutureTask;

    new-instance v0, Ljava/lang/Thread;

    new-instance v3, Lio/sentry/android/core/internal/modules/a;

    const/16 v5, 0x12

    invoke-direct {v3, v5, v1}, Lio/sentry/android/core/internal/modules/a;-><init>(ILjava/lang/Object;)V

    const-string v1, "FatClientClientInfo"

    invoke-direct {v0, v3, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    new-instance v0, Lcom/google/firebase/messaging/k;

    invoke-direct {v0, v6, p0}, Lcom/google/firebase/messaging/k;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    new-instance v0, Lio/sentry/android/core/internal/modules/a;

    const/16 v1, 0x13

    invoke-direct {v0, v1, v4}, Lio/sentry/android/core/internal/modules/a;-><init>(ILjava/lang/Object;)V

    sget-object v1, Lli/c;->b:Ljava/util/concurrent/atomic/AtomicReference;

    new-instance v3, Ljava/util/concurrent/FutureTask;

    invoke-direct {v3, v0, v2}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/lang/Runnable;Ljava/lang/Object;)V

    invoke-virtual {v1, v3}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    goto :goto_b

    :cond_10
    if-eqz v5, :cond_11

    sget-object v0, Lli/c;->a:Lli/c;

    const-string v0, "Application.onCreate (nothing held it)"

    sget-object v1, Lli/c;->f:Ljava/lang/String;

    if-nez v1, :cond_11

    sput-object v0, Lli/c;->f:Ljava/lang/String;

    :cond_11
    invoke-virtual {v4}, Lv8/c;->run()V

    if-eqz v5, :cond_13

    sget-object v0, Lcom/discord/phoenix_launch/HoldCrashMarker;->a:Lcom/discord/phoenix_launch/HoldCrashMarker;

    invoke-virtual {v0, p0}, Lcom/discord/phoenix_launch/HoldCrashMarker;->a(Landroid/content/Context;)V

    goto :goto_b

    :cond_12
    invoke-virtual {p0}, Lcom/discord/MainApplication;->c()V

    :cond_13
    :goto_b
    sget-boolean v0, Luf/g;->a:Z

    sget-object v0, Landroidx/lifecycle/ProcessLifecycleOwner;->J:Landroidx/lifecycle/ProcessLifecycleOwner;

    iget-object v0, v0, Landroidx/lifecycle/ProcessLifecycleOwner;->x:Landroidx/lifecycle/w;

    sget-object v1, Luf/g;->c:Luf/f;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/w;->a(Landroidx/lifecycle/t;)V

    return-void
.end method
