.class public final Lcom/ridhoae303/touchfx/TouchEvent;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;,
        Lcom/ridhoae303/touchfx/TouchEvent$1;,
        Lcom/ridhoae303/touchfx/TouchEvent$2;,
        Lcom/ridhoae303/touchfx/TouchEvent$3;,
        Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;,
        Lcom/ridhoae303/touchfx/TouchEvent$EffectState;,
        Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;,
        Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;,
        Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;,
        Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;,
        Lcom/ridhoae303/touchfx/TouchEvent$MultiTouchCompat;,
        Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;,
        Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;,
        Lcom/ridhoae303/touchfx/TouchEvent$AdaptiveEGLConfigChooser;,
        Lcom/ridhoae303/touchfx/TouchEvent$AdaptiveContextFactory;
    }
.end annotation


# static fields
.field private static final ACTIVITY_GUARDS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;",
            ">;"
        }
    .end annotation
.end field

.field private static final ANDROID_API:I

.field private static final INSTALLED:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final LIFECYCLE_PAUSED:I = 0x1

.field private static final LIFECYCLE_RESUMED:I = 0x2

.field private static final LIFECYCLE_UNKNOWN:I


# direct methods
.method static final constructor <clinit>()V
    .registers 1

    invoke-static {}, Lcom/ridhoae303/touchfx/TouchEvent;->readAndroidApiLevel()I

    move-result v0

    sput v0, Lcom/ridhoae303/touchfx/TouchEvent;->ANDROID_API:I

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/ridhoae303/touchfx/TouchEvent;->INSTALLED:Ljava/util/WeakHashMap;

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/ridhoae303/touchfx/TouchEvent;->ACTIVITY_GUARDS:Ljava/util/WeakHashMap;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$1000011(Landroid/app/Activity;Z)Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;
    .registers 2

    invoke-static {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent;->getActivityGuard(Landroid/app/Activity;Z)Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1000013(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;Z)V
    .registers 2

    invoke-static {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent;->finishInstall(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;Z)V

    return-void
.end method

.method static synthetic access$1000015(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V
    .registers 1

    invoke-static {p0}, Lcom/ridhoae303/touchfx/TouchEvent;->finishDestroy(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V

    return-void
.end method

.method static synthetic access$1000017(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)Z
    .registers 1

    invoke-static {p0}, Lcom/ridhoae303/touchfx/TouchEvent;->isGuardAlive(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1000019(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V
    .registers 1

    invoke-static {p0}, Lcom/ridhoae303/touchfx/TouchEvent;->finishLifecycleDispatch(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V

    return-void
.end method

.method static synthetic access$1000020(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;I)V
    .registers 2

    invoke-static {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent;->markLifecycleApplied(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;I)V

    return-void
.end method

.method static synthetic access$1000022(Landroid/app/Activity;Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent;->scheduleLifecycleApply(Landroid/app/Activity;Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V

    return-void
.end method

.method static synthetic access$1000023(Landroid/app/Activity;Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent;->applyLifecycleToInstalledLayer(Landroid/app/Activity;Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V

    return-void
.end method

.method static synthetic access$1000024(Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;I)V
    .registers 2

    invoke-static {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent;->applyLifecycleToLayer(Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;I)V

    return-void
.end method

.method static synthetic access$1000025(Landroid/content/Context;)Landroid/app/Activity;
    .registers 1

    invoke-static {p0}, Lcom/ridhoae303/touchfx/TouchEvent;->findActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1000026(Landroid/app/Activity;)Landroid/view/View;
    .registers 1

    invoke-static {p0}, Lcom/ridhoae303/touchfx/TouchEvent;->getInstalled(Landroid/app/Activity;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1000027(Landroid/app/Activity;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent;->putInstalled(Landroid/app/Activity;Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$1000028(Landroid/app/Activity;Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)Z
    .registers 2

    invoke-static {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent;->installTouchEffectsInternal(Landroid/app/Activity;Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1000029(Landroid/app/Activity;)V
    .registers 1

    invoke-static {p0}, Lcom/ridhoae303/touchfx/TouchEvent;->removeTouchEffectsInternal(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$L1000000()I
    .registers 1

    sget v0, Lcom/ridhoae303/touchfx/TouchEvent;->ANDROID_API:I

    return v0
.end method

.method static synthetic access$L1000003()I
    .registers 1

    sget v0, Lcom/ridhoae303/touchfx/TouchEvent;->LIFECYCLE_UNKNOWN:I

    return v0
.end method

.method static synthetic access$L1000004()I
    .registers 1

    sget v0, Lcom/ridhoae303/touchfx/TouchEvent;->LIFECYCLE_PAUSED:I

    return v0
.end method

.method static synthetic access$L1000005()I
    .registers 1

    sget v0, Lcom/ridhoae303/touchfx/TouchEvent;->LIFECYCLE_RESUMED:I

    return v0
.end method

.method static synthetic access$S1000000(I)V
    .registers 1

    sput p0, Lcom/ridhoae303/touchfx/TouchEvent;->ANDROID_API:I

    return-void
.end method

.method static synthetic access$S1000003(I)V
    .registers 1

    sput p0, Lcom/ridhoae303/touchfx/TouchEvent;->LIFECYCLE_UNKNOWN:I

    return-void
.end method

.method static synthetic access$S1000004(I)V
    .registers 1

    sput p0, Lcom/ridhoae303/touchfx/TouchEvent;->LIFECYCLE_PAUSED:I

    return-void
.end method

.method static synthetic access$S1000005(I)V
    .registers 1

    sput p0, Lcom/ridhoae303/touchfx/TouchEvent;->LIFECYCLE_RESUMED:I

    return-void
.end method

.method private static applyLifecycleToInstalledLayer(Landroid/app/Activity;Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;",
            ")V"
        }
    .end annotation

    invoke-static {p0}, Lcom/ridhoae303/touchfx/TouchEvent;->getInstalled(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;

    if-nez v1, :cond_9

    return-void

    :cond_9
    nop

    monitor-enter p1

    :try_start_b
    iget-boolean v1, p1, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->destroyed:Z

    if-eqz v1, :cond_11

    monitor-exit p1

    return-void

    :cond_11
    iget v1, p1, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->desiredLifecycle:I

    const/4 v2, 0x0

    iput v2, p1, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->appliedLifecycle:I
    :try_end_16
    .catchall {:try_start_b .. :try_end_16} :catchall_2b

    monitor-exit p1

    if-nez v1, :cond_1f

    check-cast v0, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;

    invoke-interface {v0}, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;->wake()V

    goto :goto_2a

    :cond_1f
    check-cast v0, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;

    invoke-static {v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent;->applyLifecycleToLayer(Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;I)V

    invoke-static {p1, v1}, Lcom/ridhoae303/touchfx/TouchEvent;->markLifecycleApplied(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;I)V

    invoke-static {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent;->scheduleLifecycleApply(Landroid/app/Activity;Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V

    :goto_2a
    return-void

    :catchall_2b
    move-exception p0

    monitor-exit p1

    throw p0
.end method

.method private static applyLifecycleToLayer(Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;",
            "I)V"
        }
    .end annotation

    if-nez p0, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x1

    if-ne p1, v0, :cond_a

    invoke-interface {p0}, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;->pauseLayer()V

    goto :goto_10

    :cond_a
    const/4 v0, 0x2

    if-ne p1, v0, :cond_10

    invoke-interface {p0}, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;->resumeLayer()V

    :cond_10
    :goto_10
    return-void
.end method

.method private static createGlView(Landroid/content/Context;Lcom/ridhoae303/touchfx/TouchEvent$EffectState;I)Landroid/view/View;
    .registers 11

    const/4 v0, 0x0

    :try_start_1
    const-string v1, "com.ridhoae303.touchfx.TouchEvent$GLFxView"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/Class;
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_5a

    :try_start_a
    const-string v4, "android.content.Context"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4
    :try_end_10
    .catch Ljava/lang/ClassNotFoundException; {:try_start_a .. :try_end_10} :catch_4f
    .catchall {:try_start_a .. :try_end_10} :catchall_5a

    const/4 v5, 0x0

    :try_start_11
    aput-object v4, v3, v5
    :try_end_13
    .catchall {:try_start_11 .. :try_end_13} :catchall_5a

    :try_start_13
    const-string v4, "com.ridhoae303.touchfx.TouchEvent$EffectState"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4
    :try_end_19
    .catch Ljava/lang/ClassNotFoundException; {:try_start_13 .. :try_end_19} :catch_44
    .catchall {:try_start_13 .. :try_end_19} :catchall_5a

    const/4 v6, 0x1

    :try_start_1a
    aput-object v4, v3, v6

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x2

    aput-object v4, v3, v7

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p0, v2, v5

    aput-object p1, v2, v6

    aput-object p2, v2, v7

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Landroid/view/View;

    if-eqz p1, :cond_40

    check-cast p0, Landroid/view/View;

    move-object v0, p0

    goto :goto_43

    :cond_40
    move-object p0, v0

    check-cast p0, Landroid/view/View;

    :goto_43
    return-object v0

    :catch_44
    move-exception p0

    new-instance p1, Ljava/lang/NoClassDefFoundError;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NoClassDefFoundError;-><init>(Ljava/lang/String;)V

    goto :goto_59

    :catch_4f
    move-exception p0

    new-instance p1, Ljava/lang/NoClassDefFoundError;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NoClassDefFoundError;-><init>(Ljava/lang/String;)V

    :goto_59
    throw p1
    :try_end_5a
    .catchall {:try_start_1a .. :try_end_5a} :catchall_5a

    :catchall_5a
    move-exception p0

    move-object p0, v0

    check-cast p0, Landroid/view/View;

    return-object v0
.end method

.method private static detectPreferredGlVersion()I
    .registers 2

    sget v0, Lcom/ridhoae303/touchfx/TouchEvent;->ANDROID_API:I

    const/16 v1, 0x8

    if-ge v0, v1, :cond_8

    const/4 v0, 0x0

    return v0

    :cond_8
    sget v0, Lcom/ridhoae303/touchfx/TouchEvent;->ANDROID_API:I

    const/16 v1, 0x12

    if-lt v0, v1, :cond_10

    const/4 v0, 0x3

    goto :goto_11

    :cond_10
    const/4 v0, 0x2

    :goto_11
    return v0
.end method

.method private static disableOverlayAccessibility(Landroid/view/View;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    if-eqz p0, :cond_36

    sget v0, Lcom/ridhoae303/touchfx/TouchEvent;->ANDROID_API:I

    const/16 v1, 0x10

    if-lt v0, v1, :cond_36

    :try_start_8
    const-string v0, "android.view.View"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_e
    .catch Ljava/lang/ClassNotFoundException; {:try_start_8 .. :try_end_e} :catch_29
    .catchall {:try_start_8 .. :try_end_e} :catchall_34

    :try_start_e
    const-string v1, "setImportantForAccessibility"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v5

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_35

    :catch_29
    move-exception p0

    new-instance v0, Ljava/lang/NoClassDefFoundError;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NoClassDefFoundError;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_34
    .catchall {:try_start_e .. :try_end_34} :catchall_34

    :catchall_34
    move-exception p0

    :goto_35
    return-void

    :cond_36
    return-void
.end method

.method private static dispatchOnUi(Landroid/app/Activity;Ljava/lang/Runnable;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :cond_1a

    if-eqz p1, :cond_1a

    :try_start_5
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne v1, v2, :cond_13

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_16

    :cond_13
    invoke-virtual {p0, p1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_16
    .catchall {:try_start_5 .. :try_end_16} :catchall_18

    :goto_16
    const/4 p0, 0x1

    return p0

    :catchall_18
    move-exception p0

    return v0

    :cond_1a
    return v0
.end method

.method private static findActivity(Landroid/content/Context;)Landroid/app/Activity;
    .registers 4

    nop

    const/4 v0, 0x0

    :goto_2
    if-eqz p0, :cond_23

    add-int/lit8 v1, v0, 0x1

    const/16 v2, 0x10

    if-ge v0, v2, :cond_23

    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_11

    check-cast p0, Landroid/app/Activity;

    return-object p0

    :cond_11
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_22

    move-object v0, p0

    check-cast v0, Landroid/content/ContextWrapper;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    if-ne v0, p0, :cond_1f

    goto :goto_23

    :cond_1f
    move-object p0, v0

    move v0, v1

    goto :goto_2

    :cond_22
    nop

    :cond_23
    :goto_23
    const/4 p0, 0x0

    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    return-object p0
.end method

.method private static finishDestroy(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;",
            ")V"
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_2
    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->installPending:Z

    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->installed:Z

    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->lifecycleDispatchPending:Z

    iput v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->desiredLifecycle:I

    iput v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->appliedLifecycle:I
    :try_end_c
    .catchall {:try_start_2 .. :try_end_c} :catchall_e

    monitor-exit p0

    return-void

    :catchall_e
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private static finishInstall(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;",
            "Z)V"
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_2
    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->installPending:Z

    if-eqz p1, :cond_f

    iget-boolean p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->destroyed:Z

    if-nez p1, :cond_f

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->installed:Z

    iput v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->appliedLifecycle:I
    :try_end_f
    .catchall {:try_start_2 .. :try_end_f} :catchall_11

    :cond_f
    monitor-exit p0

    return-void

    :catchall_11
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private static finishLifecycleDispatch(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;",
            ")V"
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_2
    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->lifecycleDispatchPending:Z
    :try_end_4
    .catchall {:try_start_2 .. :try_end_4} :catchall_6

    monitor-exit p0

    return-void

    :catchall_6
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private static getActivityGuard(Landroid/app/Activity;Z)Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;
    .registers 4

    sget-object v0, Lcom/ridhoae303/touchfx/TouchEvent;->ACTIVITY_GUARDS:Ljava/util/WeakHashMap;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/ridhoae303/touchfx/TouchEvent;->ACTIVITY_GUARDS:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    if-nez v1, :cond_19

    if-eqz p1, :cond_19

    new-instance v1, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    invoke-direct {v1}, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;-><init>()V

    sget-object p1, Lcom/ridhoae303/touchfx/TouchEvent;->ACTIVITY_GUARDS:Ljava/util/WeakHashMap;

    invoke-virtual {p1, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_1b

    return-object v1

    :catchall_1b
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static getInstalled(Landroid/app/Activity;)Landroid/view/View;
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_7

    move-object p0, v0

    check-cast p0, Landroid/view/View;

    return-object v0

    :cond_7
    sget-object v1, Lcom/ridhoae303/touchfx/TouchEvent;->INSTALLED:Ljava/util/WeakHashMap;

    monitor-enter v1

    :try_start_a
    sget-object v2, Lcom/ridhoae303/touchfx/TouchEvent;->INSTALLED:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/ref/WeakReference;

    if-nez p0, :cond_18

    move-object p0, v0

    check-cast p0, Landroid/view/View;

    goto :goto_1f

    :cond_18
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Landroid/view/View;

    :goto_1f
    monitor-exit v1
    :try_end_20
    .catchall {:try_start_a .. :try_end_20} :catchall_21

    return-object v0

    :catchall_21
    move-exception p0

    monitor-exit v1

    throw p0
.end method

.method public static installTouchEffectsAfterSetContentView(Landroid/app/Activity;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")V"
        }
    .end annotation

    if-eqz p0, :cond_24

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_24

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/ridhoae303/touchfx/TouchEvent;->getActivityGuard(Landroid/app/Activity;Z)Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    move-result-object v0

    invoke-static {v0}, Lcom/ridhoae303/touchfx/TouchEvent;->tryBeginInstall(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)Z

    move-result v1

    if-nez v1, :cond_14

    return-void

    :cond_14
    new-instance v1, Lcom/ridhoae303/touchfx/TouchEvent$1;

    invoke-direct {v1, v0, p0}, Lcom/ridhoae303/touchfx/TouchEvent$1;-><init>(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;Landroid/app/Activity;)V

    invoke-static {p0, v1}, Lcom/ridhoae303/touchfx/TouchEvent;->dispatchOnUi(Landroid/app/Activity;Ljava/lang/Runnable;)Z

    move-result p0

    if-nez p0, :cond_23

    const/4 p0, 0x0

    invoke-static {v0, p0}, Lcom/ridhoae303/touchfx/TouchEvent;->finishInstall(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;Z)V

    :cond_23
    return-void

    :cond_24
    return-void
.end method

.method private static installTouchEffectsInternal(Landroid/app/Activity;Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)Z
    .registers 12

    const/4 v0, 0x0

    if-eqz p0, :cond_ee

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_ee

    invoke-static {p1}, Lcom/ridhoae303/touchfx/TouchEvent;->isGuardAlive(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)Z

    move-result v1

    if-eqz v1, :cond_ee

    invoke-static {p0}, Lcom/ridhoae303/touchfx/TouchEvent;->getInstalled(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1d

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    if-eqz v3, :cond_1d

    return v2

    :cond_1d
    instance-of v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;

    if-eqz v3, :cond_26

    check-cast v1, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;

    invoke-interface {v1}, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;->dispose()V

    :cond_26
    const v1, 0x1020002

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Landroid/view/View;

    instance-of v3, v1, Landroid/view/ViewGroup;

    if-nez v3, :cond_35

    return v0

    :cond_35
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v4, v3, Landroid/view/ViewGroup;

    if-nez v4, :cond_3e

    return v0

    :cond_3e
    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v4

    if-gez v4, :cond_47

    return v0

    :cond_47
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    new-instance v6, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    invoke-direct {v6, v7}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;-><init>(F)V

    nop

    nop

    invoke-static {}, Lcom/ridhoae303/touchfx/TouchEvent;->detectPreferredGlVersion()I

    move-result v7

    const/4 v8, 0x2

    if-lt v7, v8, :cond_7e

    const/4 v8, 0x0

    move-object v9, v8

    check-cast v9, Landroid/view/View;

    :try_start_67
    invoke-static {p0, v6, v7}, Lcom/ridhoae303/touchfx/TouchEvent;->createGlView(Landroid/content/Context;Lcom/ridhoae303/touchfx/TouchEvent$EffectState;I)Landroid/view/View;

    move-result-object v8
    :try_end_6b
    .catchall {:try_start_67 .. :try_end_6b} :catchall_6c

    goto :goto_6d

    :catchall_6c
    move-exception v7

    :goto_6d
    instance-of v7, v8, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;

    if-eqz v7, :cond_76

    nop

    move-object v7, v8

    check-cast v7, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;

    goto :goto_7d

    :cond_76
    new-instance v8, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;

    invoke-direct {v8, p0, v6}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;-><init>(Landroid/content/Context;Lcom/ridhoae303/touchfx/TouchEvent$EffectState;)V

    nop

    move-object v7, v8

    :goto_7d
    goto :goto_85

    :cond_7e
    new-instance v7, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;

    invoke-direct {v7, p0, v6}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;-><init>(Landroid/content/Context;Lcom/ridhoae303/touchfx/TouchEvent$EffectState;)V

    nop

    move-object v8, v7

    :goto_85
    new-instance v9, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;

    invoke-direct {v9, p0, v6, v7}, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;-><init>(Landroid/content/Context;Lcom/ridhoae303/touchfx/TouchEvent$EffectState;Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;)V

    invoke-static {p1}, Lcom/ridhoae303/touchfx/TouchEvent;->isGuardAlive(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)Z

    move-result p1

    if-nez p1, :cond_94

    invoke-interface {v7}, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;->dispose()V

    return v0

    :cond_94
    :try_start_94
    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    invoke-virtual {v3, v9, v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {p1, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v1, p1}, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v8, p1}, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_ab
    .catchall {:try_start_94 .. :try_end_ab} :catchall_bb

    invoke-virtual {v8, v0}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {v8, v0}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    invoke-virtual {v8, v0}, Landroid/view/View;->setClickable(Z)V

    invoke-static {v8}, Lcom/ridhoae303/touchfx/TouchEvent;->disableOverlayAccessibility(Landroid/view/View;)V

    invoke-static {p0, v8}, Lcom/ridhoae303/touchfx/TouchEvent;->putInstalled(Landroid/app/Activity;Landroid/view/View;)V

    return v2

    :catchall_bb
    move-exception p0

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    if-ne p0, v9, :cond_c5

    invoke-virtual {v9, v1}, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->removeView(Landroid/view/View;)V

    :cond_c5
    invoke-virtual {v8}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    if-ne p0, v9, :cond_ce

    invoke-virtual {v9, v8}, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->removeView(Landroid/view/View;)V

    :cond_ce
    invoke-virtual {v9}, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    if-ne p0, v3, :cond_d7

    invoke-virtual {v3, v9}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_d7
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    if-nez p0, :cond_ea

    :try_start_dd
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    invoke-static {v4, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-virtual {v3, v1, p0, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    :try_end_e8
    .catchall {:try_start_dd .. :try_end_e8} :catchall_e9

    goto :goto_ea

    :catchall_e9
    move-exception p0

    :cond_ea
    :goto_ea
    invoke-interface {v7}, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;->dispose()V

    return v0

    :cond_ee
    return v0
.end method

.method private static isGuardAlive(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)Z
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->destroyed:Z

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    goto :goto_8

    :cond_7
    const/4 v0, 0x1

    :goto_8
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_a

    return v0

    :catchall_a
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private static markLifecycleApplied(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;",
            "I)V"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->destroyed:Z

    if-nez v0, :cond_b

    iget v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->desiredLifecycle:I

    if-ne v0, p1, :cond_b

    iput p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->appliedLifecycle:I
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    :cond_b
    monitor-exit p0

    return-void

    :catchall_d
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public static pauseTouchEffectsInOnPause(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/ridhoae303/touchfx/TouchEvent;->requestLifecycle(Landroid/app/Activity;I)V

    return-void
.end method

.method private static putInstalled(Landroid/app/Activity;Landroid/view/View;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    if-nez p0, :cond_3

    return-void

    :cond_3
    sget-object v0, Lcom/ridhoae303/touchfx/TouchEvent;->INSTALLED:Ljava/util/WeakHashMap;

    monitor-enter v0

    :try_start_6
    sget-object v1, Lcom/ridhoae303/touchfx/TouchEvent;->INSTALLED:Ljava/util/WeakHashMap;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, p0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_10
    .catchall {:try_start_6 .. :try_end_10} :catchall_12

    monitor-exit v0

    return-void

    :catchall_12
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static readAndroidApiLevel()I
    .registers 3

    :try_start_0
    const-string v0, "android.os.Build$VERSION"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_6
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_6} :catch_15
    .catchall {:try_start_0 .. :try_end_6} :catchall_20

    :try_start_6
    const-string v1, "SDK_INT"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    return v0

    :catch_15
    move-exception v0

    new-instance v1, Ljava/lang/NoClassDefFoundError;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NoClassDefFoundError;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_20
    .catchall {:try_start_6 .. :try_end_20} :catchall_20

    :catchall_20
    move-exception v0

    const/4 v0, 0x1

    return v0
.end method

.method public static removeTouchEffectsInOnDestroy(Landroid/app/Activity;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")V"
        }
    .end annotation

    if-nez p0, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/ridhoae303/touchfx/TouchEvent;->getActivityGuard(Landroid/app/Activity;Z)Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    move-result-object v0

    invoke-static {v0}, Lcom/ridhoae303/touchfx/TouchEvent;->tryBeginDestroy(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)Z

    move-result v1

    if-nez v1, :cond_f

    return-void

    :cond_f
    new-instance v1, Lcom/ridhoae303/touchfx/TouchEvent$2;

    invoke-direct {v1, p0, v0}, Lcom/ridhoae303/touchfx/TouchEvent$2;-><init>(Landroid/app/Activity;Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V

    invoke-static {p0, v1}, Lcom/ridhoae303/touchfx/TouchEvent;->dispatchOnUi(Landroid/app/Activity;Ljava/lang/Runnable;)Z

    move-result p0

    if-nez p0, :cond_1d

    invoke-static {v0}, Lcom/ridhoae303/touchfx/TouchEvent;->finishDestroy(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V

    :cond_1d
    return-void
.end method

.method private static removeTouchEffectsInternal(Landroid/app/Activity;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")V"
        }
    .end annotation

    invoke-static {p0}, Lcom/ridhoae303/touchfx/TouchEvent;->getInstalled(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_13

    sget-object v0, Lcom/ridhoae303/touchfx/TouchEvent;->INSTALLED:Ljava/util/WeakHashMap;

    monitor-enter v0

    :try_start_9
    sget-object v1, Lcom/ridhoae303/touchfx/TouchEvent;->INSTALLED:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_e
    .catchall {:try_start_9 .. :try_end_e} :catchall_10

    monitor-exit v0

    return-void

    :catchall_10
    move-exception p0

    monitor-exit v0

    throw p0

    :cond_13
    :try_start_13
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;

    if-nez v2, :cond_34

    nop

    instance-of v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;

    if-eqz v1, :cond_26

    move-object v1, v0

    check-cast v1, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;

    invoke-interface {v1}, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;->dispose()V

    :cond_26
    sget-object v1, Lcom/ridhoae303/touchfx/TouchEvent;->INSTALLED:Ljava/util/WeakHashMap;

    monitor-enter v1
    :try_end_29
    .catchall {:try_start_13 .. :try_end_29} :catchall_9e

    :try_start_29
    sget-object v2, Lcom/ridhoae303/touchfx/TouchEvent;->INSTALLED:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2e
    .catchall {:try_start_29 .. :try_end_2e} :catchall_31

    :try_start_2e
    monitor-exit v1

    goto/16 :goto_b2

    :catchall_31
    move-exception v2

    monitor-exit v1

    throw v2

    :cond_34
    check-cast v1, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;

    const/4 v2, 0x0

    move-object v3, v2

    check-cast v3, Landroid/view/View;

    const/4 v3, 0x0

    :goto_3b
    invoke-virtual {v1}, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->getChildCount()I

    move-result v4

    if-lt v3, v4, :cond_42

    goto :goto_4a

    :cond_42
    invoke-virtual {v1, v3}, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-eq v4, v0, :cond_9b

    nop

    move-object v2, v4

    :goto_4a
    invoke-virtual {v1}, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_91

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v4

    invoke-virtual {v1}, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    if-eqz v2, :cond_67

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    if-ne v6, v1, :cond_67

    invoke-virtual {v1, v2}, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->removeView(Landroid/view/View;)V

    :cond_67
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    if-ne v6, v1, :cond_70

    invoke-virtual {v1, v0}, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->removeView(Landroid/view/View;)V

    :cond_70
    invoke-virtual {v1}, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    if-ne v6, v3, :cond_79

    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_79
    if-eqz v2, :cond_90

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1
    :try_end_7f
    .catchall {:try_start_2e .. :try_end_7f} :catchall_9e

    if-nez v1, :cond_90

    if-ltz v4, :cond_90

    :try_start_83
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {v3, v2, v1, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    :try_end_8e
    .catchall {:try_start_83 .. :try_end_8e} :catchall_8f

    goto :goto_90

    :catchall_8f
    move-exception v1

    :cond_90
    :goto_90
    goto :goto_9f

    :cond_91
    :try_start_91
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-ne v2, v1, :cond_9f

    invoke-virtual {v1, v0}, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->removeView(Landroid/view/View;)V
    :try_end_9a
    .catchall {:try_start_91 .. :try_end_9a} :catchall_9e

    goto :goto_9f

    :cond_9b
    add-int/lit8 v3, v3, 0x1

    goto :goto_3b

    :catchall_9e
    move-exception v1

    :cond_9f
    :goto_9f
    nop

    instance-of v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;

    if-eqz v1, :cond_a9

    check-cast v0, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;

    invoke-interface {v0}, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;->dispose()V

    :cond_a9
    sget-object v0, Lcom/ridhoae303/touchfx/TouchEvent;->INSTALLED:Ljava/util/WeakHashMap;

    monitor-enter v0

    :try_start_ac
    sget-object v1, Lcom/ridhoae303/touchfx/TouchEvent;->INSTALLED:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b1
    .catchall {:try_start_ac .. :try_end_b1} :catchall_b3

    monitor-exit v0

    :goto_b2
    return-void

    :catchall_b3
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static requestLifecycle(Landroid/app/Activity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "I)V"
        }
    .end annotation

    if-nez p0, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/ridhoae303/touchfx/TouchEvent;->getActivityGuard(Landroid/app/Activity;Z)Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/ridhoae303/touchfx/TouchEvent;->transitionLifecycle(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;I)Z

    move-result p1

    if-nez p1, :cond_f

    return-void

    :cond_f
    invoke-static {p0, v0}, Lcom/ridhoae303/touchfx/TouchEvent;->scheduleLifecycleApply(Landroid/app/Activity;Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V

    return-void
.end method

.method public static resumeTouchEffectsInOnResume(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x2

    invoke-static {p0, v0}, Lcom/ridhoae303/touchfx/TouchEvent;->requestLifecycle(Landroid/app/Activity;I)V

    return-void
.end method

.method private static scheduleLifecycleApply(Landroid/app/Activity;Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;",
            ")V"
        }
    .end annotation

    if-eqz p0, :cond_17

    invoke-static {p1}, Lcom/ridhoae303/touchfx/TouchEvent;->tryBeginLifecycleDispatch(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)Z

    move-result v0

    if-eqz v0, :cond_17

    new-instance v0, Lcom/ridhoae303/touchfx/TouchEvent$3;

    invoke-direct {v0, p1, p0}, Lcom/ridhoae303/touchfx/TouchEvent$3;-><init>(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;Landroid/app/Activity;)V

    invoke-static {p0, v0}, Lcom/ridhoae303/touchfx/TouchEvent;->dispatchOnUi(Landroid/app/Activity;Ljava/lang/Runnable;)Z

    move-result p0

    if-nez p0, :cond_16

    invoke-static {p1}, Lcom/ridhoae303/touchfx/TouchEvent;->finishLifecycleDispatch(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V

    :cond_16
    return-void

    :cond_17
    return-void
.end method

.method private static transitionLifecycle(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;I)Z
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->destroyed:Z

    if-nez v0, :cond_e

    iget v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->desiredLifecycle:I

    if-eq v0, p1, :cond_e

    iput p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->desiredLifecycle:I

    monitor-exit p0

    const/4 p0, 0x1

    return p0

    :cond_e
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_11

    const/4 p0, 0x0

    return p0

    :catchall_11
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private static tryBeginDestroy(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)Z
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->destroyed:Z

    if-eqz v0, :cond_8

    monitor-exit p0

    const/4 p0, 0x0

    return p0

    :cond_8
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->destroyed:Z

    monitor-exit p0
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_d

    return v0

    :catchall_d
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private static tryBeginInstall(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)Z
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->destroyed:Z

    if-nez v0, :cond_12

    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->installPending:Z

    if-nez v0, :cond_12

    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->installed:Z

    if-nez v0, :cond_12

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->installPending:Z

    monitor-exit p0

    return v0

    :cond_12
    monitor-exit p0
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_15

    const/4 p0, 0x0

    return p0

    :catchall_15
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private static tryBeginLifecycleDispatch(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)Z
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->destroyed:Z

    if-nez v0, :cond_18

    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->lifecycleDispatchPending:Z

    if-nez v0, :cond_18

    iget v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->desiredLifecycle:I

    if-eqz v0, :cond_18

    iget v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->desiredLifecycle:I

    iget v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->appliedLifecycle:I

    if-eq v0, v1, :cond_18

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->lifecycleDispatchPending:Z

    monitor-exit p0

    return v0

    :cond_18
    monitor-exit p0
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_1b

    const/4 p0, 0x0

    return p0

    :catchall_1b
    move-exception v0

    monitor-exit p0

    throw v0
.end method
