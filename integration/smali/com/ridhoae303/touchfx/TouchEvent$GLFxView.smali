.class final Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;
.super Landroid/opengl/GLSurfaceView;

# interfaces
.implements Landroid/opengl/GLSurfaceView$Renderer;
.implements Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ridhoae303/touchfx/TouchEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x3a
    name = "GLFxView"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$a;,
        Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$b;,
        Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$c;
    }
.end annotation


# static fields
.field private static final FRAGMENT_SHADER:Ljava/lang/String; = "precision mediump float;\nvarying vec3 vColor;\nvarying float vAlpha;\nvoid main(){\n gl_FragColor=vec4(vColor,vAlpha);\n}\n"

.field private static final FRAME_INTERVAL_MS:J = 0x10L

.field private static final MAX_VERTICES:I = 0x19000

.field private static final VERTEX_SHADER:Ljava/lang/String; = "attribute vec2 aPosition;\nattribute vec3 aColor;\nattribute float aAlpha;\nuniform vec2 uResolution;\nvarying vec3 vColor;\nvarying float vAlpha;\nvoid main(){\n vec2 p=vec2((aPosition.x/uResolution.x)*2.0-1.0,1.0-(aPosition.y/uResolution.y)*2.0);\n gl_Position=vec4(p,0.0,1.0); vColor=aColor; vAlpha=aAlpha;\n}\n"


# instance fields
.field private aAlpha:I

.field private aColor:I

.field private aPosition:I

.field private volatile disposed:Z

.field private volatile fallbackRequested:Z

.field private fallbackRunnable:Ljava/lang/Runnable;

.field private volatile firstFrameDrawn:Z

.field private final frameLock:Ljava/lang/Object;

.field private framePending:Z

.field private final frameRunnable:Ljava/lang/Runnable;

.field private height:I

.field private lastFrameRequestUptime:J

.field private lifecycleAction:I

.field private volatile lifecyclePaused:Z

.field private program:I

.field private final state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

.field private final surfaceWatchdog:Ljava/lang/Runnable;

.field private uResolution:I

.field private final vertexBuffer:Ljava/nio/FloatBuffer;

.field private volatile watchdogScheduled:Z

.field private width:I

.field private final writer:Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/ridhoae303/touchfx/TouchEvent$EffectState;I)V
    .registers 6

    invoke-direct {p0, p1}, Landroid/opengl/GLSurfaceView;-><init>(Landroid/content/Context;)V

    const p1, 0x258000

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->vertexBuffer:Ljava/nio/FloatBuffer;

    new-instance p1, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->vertexBuffer:Ljava/nio/FloatBuffer;

    const v1, 0x19000

    invoke-direct {p1, v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;-><init>(Ljava/nio/FloatBuffer;I)V

    iput-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->writer:Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->frameLock:Ljava/lang/Object;

    const/4 p1, 0x0

    iput p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->lifecycleAction:I

    new-instance v0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$a;

    invoke-direct {v0, p0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$a;-><init>(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;)V

    iput-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->frameRunnable:Ljava/lang/Runnable;

    new-instance v0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$b;

    invoke-direct {v0, p0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$b;-><init>(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;)V

    iput-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->surfaceWatchdog:Ljava/lang/Runnable;

    iput-object p2, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    invoke-virtual {p0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p2

    const/4 v0, -0x3

    invoke-interface {p2, v0}, Landroid/view/SurfaceHolder;->setFormat(I)V

    new-instance p2, Lcom/ridhoae303/touchfx/TouchEvent$AdaptiveEGLConfigChooser;

    invoke-direct {p2, p3, p0}, Lcom/ridhoae303/touchfx/TouchEvent$AdaptiveEGLConfigChooser;-><init>(ILcom/ridhoae303/touchfx/TouchEvent$GLFxView;)V

    invoke-virtual {p0, p2}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->setEGLConfigChooser(Landroid/opengl/GLSurfaceView$EGLConfigChooser;)V

    const/4 p2, 0x2

    invoke-virtual {p0, p2}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->setEGLContextClientVersion(I)V

    new-instance p2, Lcom/ridhoae303/touchfx/TouchEvent$AdaptiveContextFactory;

    invoke-direct {p2, p3, p0}, Lcom/ridhoae303/touchfx/TouchEvent$AdaptiveContextFactory;-><init>(ILcom/ridhoae303/touchfx/TouchEvent$GLFxView;)V

    invoke-virtual {p0, p2}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->setEGLContextFactory(Landroid/opengl/GLSurfaceView$EGLContextFactory;)V

    const/4 p2, 0x1

    invoke-virtual {p0, p2}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->setZOrderOnTop(Z)V

    invoke-virtual {p0, p0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    invoke-virtual {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->setRenderMode(I)V

    invoke-virtual {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->setFocusable(Z)V

    invoke-virtual {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->setClickable(Z)V

    invoke-virtual {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->setBackgroundColor(I)V

    return-void
.end method

.method static synthetic access$1000124(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;Ljava/lang/Runnable;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->clearFallbackRequest(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$L1000095(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;)Lcom/ridhoae303/touchfx/TouchEvent$EffectState;
    .registers 1

    iget-object p0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    return-object p0
.end method

.method static synthetic access$L1000099(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->frameLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$L1000100(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->disposed:Z

    return p0
.end method

.method static synthetic access$L1000101(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->lifecyclePaused:Z

    return p0
.end method

.method static synthetic access$L1000103(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->framePending:Z

    return p0
.end method

.method static synthetic access$L1000104(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;)J
    .registers 3

    iget-wide v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->lastFrameRequestUptime:J

    return-wide v0
.end method

.method static synthetic access$L1000107(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->firstFrameDrawn:Z

    return p0
.end method

.method static synthetic access$L1000108(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->watchdogScheduled:Z

    return p0
.end method

.method static synthetic access$S1000099(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->frameLock:Ljava/lang/Object;

    return-void
.end method

.method static synthetic access$S1000100(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->disposed:Z

    return-void
.end method

.method static synthetic access$S1000101(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->lifecyclePaused:Z

    return-void
.end method

.method static synthetic access$S1000103(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->framePending:Z

    return-void
.end method

.method static synthetic access$S1000104(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;J)V
    .registers 3

    iput-wide p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->lastFrameRequestUptime:J

    return-void
.end method

.method static synthetic access$S1000107(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->firstFrameDrawn:Z

    return-void
.end method

.method static synthetic access$S1000108(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->watchdogScheduled:Z

    return-void
.end method

.method private clearFallbackRequest(Ljava/lang/Runnable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->fallbackRunnable:Ljava/lang/Runnable;

    if-ne v0, p1, :cond_e

    const/4 p1, 0x0

    move-object v0, p1

    check-cast v0, Ljava/lang/Runnable;

    iput-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->fallbackRunnable:Ljava/lang/Runnable;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->fallbackRequested:Z
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_10

    :cond_e
    monitor-exit p0

    return-void

    :catchall_10
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private static compileShader(ILjava/lang/String;)I
    .registers 4

    invoke-static {p0}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_8

    return v0

    :cond_8
    invoke-static {p0, p1}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    invoke-static {p0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    const/4 p1, 0x1

    new-array p1, p1, [I

    const v1, 0x8b81

    invoke-static {p0, v1, p1, v0}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    aget p1, p1, v0

    if-nez p1, :cond_1f

    invoke-static {p0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    return v0

    :cond_1f
    return p0
.end method

.method private static createProgram(Ljava/lang/String;Ljava/lang/String;)I
    .registers 6

    const v0, 0x8b31

    invoke-static {v0, p0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->compileShader(ILjava/lang/String;)I

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_b

    return v0

    :cond_b
    const v1, 0x8b30

    invoke-static {v1, p1}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->compileShader(ILjava/lang/String;)I

    move-result p1

    if-nez p1, :cond_18

    invoke-static {p0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    return v0

    :cond_18
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v1

    if-nez v1, :cond_25

    invoke-static {p0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    invoke-static {p1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    return v0

    :cond_25
    invoke-static {v1, p0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    invoke-static {v1, p1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    invoke-static {v1}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    const/4 v2, 0x1

    new-array v2, v2, [I

    const v3, 0x8b82

    invoke-static {v1, v3, v2, v0}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    invoke-static {p0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    invoke-static {p1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    aget p0, v2, v0

    if-nez p0, :cond_45

    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    return v0

    :cond_45
    return v1
.end method

.method private queueFrameRequest(JZ)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JZ)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->frameLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-boolean v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->disposed:Z

    if-nez v1, :cond_4f

    iget-boolean v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->lifecyclePaused:Z

    if-nez v1, :cond_4f

    iget-boolean v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->framePending:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1b

    if-nez p3, :cond_14

    monitor-exit v0

    return-void

    :cond_14
    iget-object p3, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->frameRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p3}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->removeCallbacks(Ljava/lang/Runnable;)Z

    iput-boolean v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->framePending:Z

    :cond_1b
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->lastFrameRequestUptime:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x10

    cmp-long p3, v3, v5

    const-wide/16 v7, 0x0

    if-ltz p3, :cond_2c

    move-wide v5, v7

    goto :goto_2d

    :cond_2c
    sub-long/2addr v5, v3

    :goto_2d
    invoke-static {v7, v8, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    invoke-static {p1, p2, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    const/4 p3, 0x1

    iput-boolean p3, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->framePending:Z

    cmp-long p3, p1, v7

    if-nez p3, :cond_43

    iget-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->frameRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->post(Ljava/lang/Runnable;)Z

    move-result p1

    goto :goto_49

    :cond_43
    iget-object p3, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->frameRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p3, p1, p2}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result p1

    :goto_49
    if-nez p1, :cond_4d

    iput-boolean v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->framePending:Z
    :try_end_4d
    .catchall {:try_start_3 .. :try_end_4d} :catchall_51

    :cond_4d
    monitor-exit v0

    return-void

    :cond_4f
    :try_start_4f
    monitor-exit v0
    :try_end_50
    .catchall {:try_start_4f .. :try_end_50} :catchall_51

    return-void

    :catchall_51
    move-exception p1

    monitor-exit v0

    throw p1
.end method

.method private scheduleNextFrame()V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    invoke-virtual {v2, v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->recommendedFrameDelay(J)J

    move-result-wide v0

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->queueFrameRequest(JZ)V

    return-void
.end method


# virtual methods
.method public dispose()V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->disposed:Z

    if-eqz v0, :cond_7

    monitor-exit p0

    return-void

    :cond_7
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->disposed:Z

    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->lifecyclePaused:Z
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_45

    monitor-exit p0

    iget-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->frameRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->surfaceWatchdog:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->watchdogScheduled:Z

    nop

    monitor-enter p0

    :try_start_1c
    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->fallbackRunnable:Ljava/lang/Runnable;

    const/4 v3, 0x0

    move-object v4, v3

    check-cast v4, Ljava/lang/Runnable;

    iput-object v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->fallbackRunnable:Ljava/lang/Runnable;

    iput-boolean v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->fallbackRequested:Z
    :try_end_26
    .catchall {:try_start_1c .. :try_end_26} :catchall_42

    monitor-exit p0

    if-eqz v2, :cond_2c

    invoke-virtual {p0, v2}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_2c
    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->frameLock:Ljava/lang/Object;

    monitor-enter v2

    :try_start_2f
    iput-boolean v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->framePending:Z
    :try_end_31
    .catchall {:try_start_2f .. :try_end_31} :catchall_3f

    monitor-exit v2

    :try_start_32
    iget v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->lifecycleAction:I

    if-eq v1, v0, :cond_3b

    invoke-virtual {p0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->onPause()V
    :try_end_39
    .catchall {:try_start_32 .. :try_end_39} :catchall_3a

    goto :goto_3b

    :catchall_3a
    move-exception v1

    :cond_3b
    :goto_3b
    nop

    iput v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->lifecycleAction:I

    return-void

    :catchall_3f
    move-exception v0

    monitor-exit v2

    throw v0

    :catchall_42
    move-exception v0

    monitor-exit p0

    throw v0

    :catchall_45
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected onDetachedFromWindow()V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->frameRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->surfaceWatchdog:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->watchdogScheduled:Z

    iget-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->frameLock:Ljava/lang/Object;

    monitor-enter v1

    :try_start_10
    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->framePending:Z
    :try_end_12
    .catchall {:try_start_10 .. :try_end_12} :catchall_17

    monitor-exit v1

    invoke-super {p0}, Landroid/opengl/GLSurfaceView;->onDetachedFromWindow()V

    return-void

    :catchall_17
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/microedition/khronos/opengles/GL10;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    iget-boolean p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->disposed:Z

    if-nez p1, :cond_d2

    iget-boolean p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->lifecyclePaused:Z

    if-nez p1, :cond_d2

    const/16 p1, 0x4000

    :try_start_a
    invoke-static {p1}, Landroid/opengl/GLES20;->glClear(I)V

    iget p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->program:I

    if-eqz p1, :cond_c1

    iget p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->width:I

    if-lez p1, :cond_c1

    iget p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->height:I

    if-lez p1, :cond_c1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->writer:Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;

    invoke-virtual {p1, v2, v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->buildVertices(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;J)I

    move-result p1

    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->writer:Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;

    iget-boolean v2, v2, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->overflow:Z

    if-eqz v2, :cond_2f

    invoke-virtual {p0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->requestCanvasFallback()V

    return-void

    :cond_2f
    const/4 v2, 0x0

    if-lez p1, :cond_a1

    iget v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->program:I

    invoke-static {v3}, Landroid/opengl/GLES20;->glUseProgram(I)V

    iget v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->uResolution:I

    iget v4, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->width:I

    int-to-float v4, v4

    iget v5, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->height:I

    int-to-float v5, v5

    invoke-static {v3, v4, v5}, Landroid/opengl/GLES20;->glUniform2f(IFF)V

    iget-object v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->vertexBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v3, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    iget v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->aPosition:I

    invoke-static {v3}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    iget v4, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->aPosition:I

    iget-object v9, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->vertexBuffer:Ljava/nio/FloatBuffer;

    const/4 v5, 0x2

    const/16 v6, 0x1406

    const/4 v7, 0x0

    const/16 v8, 0x18

    invoke-static/range {v4 .. v9}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    iget-object v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->vertexBuffer:Ljava/nio/FloatBuffer;

    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    iget v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->aColor:I

    invoke-static {v3}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    iget v4, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->aColor:I

    iget-object v9, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->vertexBuffer:Ljava/nio/FloatBuffer;

    const/4 v5, 0x3

    const/16 v6, 0x1406

    const/4 v7, 0x0

    const/16 v8, 0x18

    invoke-static/range {v4 .. v9}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    iget-object v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->vertexBuffer:Ljava/nio/FloatBuffer;

    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    iget v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->aAlpha:I

    invoke-static {v3}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    iget v4, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->aAlpha:I

    iget-object v9, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->vertexBuffer:Ljava/nio/FloatBuffer;

    const/4 v5, 0x1

    const/16 v6, 0x1406

    const/4 v7, 0x0

    const/16 v8, 0x18

    invoke-static/range {v4 .. v9}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    iget-object v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->vertexBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v3, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v3, 0x4

    invoke-static {v3, v2, p1}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    iget p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->aPosition:I

    invoke-static {p1}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    iget p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->aColor:I

    invoke-static {p1}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    iget p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->aAlpha:I

    invoke-static {p1}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    :cond_a1
    invoke-static {}, Landroid/opengl/GLES20;->glGetError()I

    move-result p1

    if-eqz p1, :cond_ab

    invoke-virtual {p0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->requestCanvasFallback()V

    return-void

    :cond_ab
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->firstFrameDrawn:Z

    iget-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->surfaceWatchdog:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->removeCallbacks(Ljava/lang/Runnable;)Z

    iput-boolean v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->watchdogScheduled:Z

    iget-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    invoke-virtual {p1, v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->active(J)Z

    move-result p1

    if-eqz p1, :cond_c0

    invoke-direct {p0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->scheduleNextFrame()V

    :cond_c0
    goto :goto_d1

    :cond_c1
    iget p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->program:I

    if-nez p1, :cond_c9

    invoke-virtual {p0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->requestCanvasFallback()V

    goto :goto_cc

    :cond_c9
    invoke-direct {p0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->scheduleNextFrame()V
    :try_end_cc
    .catchall {:try_start_a .. :try_end_cc} :catchall_cd

    :goto_cc
    return-void

    :catchall_cd
    move-exception v0

    invoke-virtual {p0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->requestCanvasFallback()V

    :goto_d1
    return-void

    :cond_d2
    return-void
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/microedition/khronos/opengles/GL10;",
            "II)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    const/4 p1, 0x1

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->width:I

    invoke-static {p1, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->height:I

    :try_start_d
    iget p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->width:I

    iget p2, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->height:I

    const/4 p3, 0x0

    invoke-static {p3, p3, p1, p2}, Landroid/opengl/GLES20;->glViewport(IIII)V
    :try_end_15
    .catchall {:try_start_d .. :try_end_15} :catchall_16

    goto :goto_1a

    :catchall_16
    move-exception p1

    invoke-virtual {p0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->requestCanvasFallback()V

    :goto_1a
    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/microedition/khronos/opengles/GL10;",
            "Ljavax/microedition/khronos/egl/EGLConfig;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->firstFrameDrawn:Z

    iget-object p2, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->surfaceWatchdog:Ljava/lang/Runnable;

    invoke-virtual {p0, p2}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-boolean p2, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->lifecyclePaused:Z

    const/4 v0, 0x1

    if-nez p2, :cond_18

    iget-object p2, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->surfaceWatchdog:Ljava/lang/Runnable;

    const-wide/16 v1, 0x708

    invoke-virtual {p0, p2, v1, v2}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result p2

    if-eqz p2, :cond_18

    move p1, v0

    :cond_18
    iput-boolean p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->watchdogScheduled:Z

    const/4 p1, 0x0

    :try_start_1b
    invoke-static {p1, p1, p1, p1}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    const/16 p1, 0xb71

    invoke-static {p1}, Landroid/opengl/GLES20;->glDisable(I)V

    const/16 p1, 0xbe2

    invoke-static {p1}, Landroid/opengl/GLES20;->glEnable(I)V

    const/16 p1, 0x302

    const/16 p2, 0x303

    invoke-static {p1, p2, v0, p2}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    const-string p1, "attribute vec2 aPosition;\nattribute vec3 aColor;\nattribute float aAlpha;\nuniform vec2 uResolution;\nvarying vec3 vColor;\nvarying float vAlpha;\nvoid main(){\n vec2 p=vec2((aPosition.x/uResolution.x)*2.0-1.0,1.0-(aPosition.y/uResolution.y)*2.0);\n gl_Position=vec4(p,0.0,1.0); vColor=aColor; vAlpha=aAlpha;\n}\n"

    const-string p2, "precision mediump float;\nvarying vec3 vColor;\nvarying float vAlpha;\nvoid main(){\n gl_FragColor=vec4(vColor,vAlpha);\n}\n"

    invoke-static {p1, p2}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->createProgram(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->program:I

    iget p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->program:I

    if-nez p1, :cond_41

    invoke-virtual {p0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->requestCanvasFallback()V

    return-void

    :cond_41
    iget p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->program:I

    const-string p2, "aPosition"

    invoke-static {p1, p2}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->aPosition:I

    iget p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->program:I

    const-string p2, "aColor"

    invoke-static {p1, p2}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->aColor:I

    iget p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->program:I

    const-string p2, "aAlpha"

    invoke-static {p1, p2}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->aAlpha:I

    iget p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->program:I

    const-string p2, "uResolution"

    invoke-static {p1, p2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->uResolution:I

    iget p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->aPosition:I

    if-ltz p1, :cond_7a

    iget p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->aColor:I

    if-ltz p1, :cond_7a

    iget p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->aAlpha:I

    if-ltz p1, :cond_7a

    iget p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->uResolution:I

    if-ltz p1, :cond_7a

    goto :goto_7d

    :cond_7a
    invoke-virtual {p0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->requestCanvasFallback()V
    :try_end_7d
    .catchall {:try_start_1b .. :try_end_7d} :catchall_7e

    :goto_7d
    goto :goto_82

    :catchall_7e
    move-exception p1

    invoke-virtual {p0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->requestCanvasFallback()V

    :goto_82
    return-void
.end method

.method public pauseLayer()V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->disposed:Z

    if-nez v0, :cond_34

    iget v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->lifecycleAction:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_34

    iput v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->lifecycleAction:I

    iput-boolean v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->lifecyclePaused:Z
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_36

    monitor-exit p0

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->frameRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->surfaceWatchdog:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->watchdogScheduled:Z

    iget-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->frameLock:Ljava/lang/Object;

    monitor-enter v1

    :try_start_1f
    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->framePending:Z
    :try_end_21
    .catchall {:try_start_1f .. :try_end_21} :catchall_31

    monitor-exit v1

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->cancelActivePointers(J)V

    :try_start_2b
    invoke-virtual {p0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->onPause()V
    :try_end_2e
    .catchall {:try_start_2b .. :try_end_2e} :catchall_2f

    goto :goto_30

    :catchall_2f
    move-exception v0

    :goto_30
    return-void

    :catchall_31
    move-exception v0

    monitor-exit v1

    throw v0

    :cond_34
    :try_start_34
    monitor-exit p0
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_36

    return-void

    :catchall_36
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method requestCanvasFallback()V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->disposed:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    monitor-enter p0

    :try_start_6
    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->fallbackRequested:Z

    if-eqz v0, :cond_c

    monitor-exit p0

    return-void

    :cond_c
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->fallbackRequested:Z
    :try_end_f
    .catchall {:try_start_6 .. :try_end_f} :catchall_26

    monitor-exit p0

    new-instance v0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$c;

    invoke-direct {v0, p0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$c;-><init>(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;)V

    monitor-enter p0

    :try_start_16
    iput-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->fallbackRunnable:Ljava/lang/Runnable;
    :try_end_18
    .catchall {:try_start_16 .. :try_end_18} :catchall_23

    monitor-exit p0

    invoke-virtual {p0, v0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->post(Ljava/lang/Runnable;)Z

    move-result v1

    if-nez v1, :cond_22

    invoke-direct {p0, v0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->clearFallbackRequest(Ljava/lang/Runnable;)V

    :cond_22
    return-void

    :catchall_23
    move-exception v0

    monitor-exit p0

    throw v0

    :catchall_26
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public resumeLayer()V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->disposed:Z

    if-nez v0, :cond_1c

    iget v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->lifecycleAction:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1c

    iput v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->lifecycleAction:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->lifecyclePaused:Z
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_1e

    monitor-exit p0

    :try_start_10
    invoke-virtual {p0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->onResume()V
    :try_end_13
    .catchall {:try_start_10 .. :try_end_13} :catchall_17

    invoke-virtual {p0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->wake()V

    return-void

    :catchall_17
    move-exception v0

    invoke-virtual {p0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->requestCanvasFallback()V

    return-void

    :cond_1c
    :try_start_1c
    monitor-exit p0
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_1e

    return-void

    :catchall_1e
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public wake()V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->disposed:Z

    if-nez v0, :cond_21

    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->lifecyclePaused:Z

    if-nez v0, :cond_21

    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->firstFrameDrawn:Z

    if-nez v0, :cond_1a

    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->watchdogScheduled:Z

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->surfaceWatchdog:Ljava/lang/Runnable;

    const-wide/16 v1, 0x708

    invoke-virtual {p0, v0, v1, v2}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v0

    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->watchdogScheduled:Z

    :cond_1a
    const-wide/16 v0, 0x0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->queueFrameRequest(JZ)V

    return-void

    :cond_21
    return-void
.end method
