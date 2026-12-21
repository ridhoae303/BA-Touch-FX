.class final Lcom/ridhoae303/touchfx/TouchEvent$AdaptiveContextFactory;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/opengl/GLSurfaceView$EGLContextFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ridhoae303/touchfx/TouchEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x3a
    name = "AdaptiveContextFactory"
.end annotation


# static fields
.field private static final EGL_CONTEXT_CLIENT_VERSION:I = 0x3098

.field private static final EGL_ES2_BIT_VALUE:I = 0x4

.field private static final EGL_ES3_BIT_VALUE:I = 0x40

.field private static final EGL_RENDERABLE_TYPE_VALUE:I = 0x3040


# instance fields
.field private final owner:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

.field private final preferred:I


# direct methods
.method constructor <init>(ILcom/ridhoae303/touchfx/TouchEvent$GLFxView;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$AdaptiveContextFactory;->preferred:I

    iput-object p2, p0, Lcom/ridhoae303/touchfx/TouchEvent$AdaptiveContextFactory;->owner:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    return-void
.end method

.method private tryCreate(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I)Ljavax/microedition/khronos/egl/EGLContext;
    .registers 7

    const/16 v0, 0x3098

    const/16 v1, 0x3038

    filled-new-array {v0, p4, v1}, [I

    move-result-object p4

    :try_start_8
    sget-object v0, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {p1, p2, p3, v0, p4}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljavax/microedition/khronos/egl/EGLContext;[I)Ljavax/microedition/khronos/egl/EGLContext;

    move-result-object p1

    if-eqz p1, :cond_16

    sget-object p2, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;
    :try_end_12
    .catchall {:try_start_8 .. :try_end_12} :catchall_15

    if-eq p1, p2, :cond_16

    return-object p1

    :catchall_15
    move-exception p1

    :cond_16
    nop

    const/4 p1, 0x0

    move-object p2, p1

    check-cast p2, Ljavax/microedition/khronos/egl/EGLContext;

    return-object p1
.end method


# virtual methods
.method public createContext(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;)Ljavax/microedition/khronos/egl/EGLContext;
    .registers 8
    .annotation runtime Ljava/lang/Override;
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [I

    nop

    const/16 v1, 0x3040

    const/4 v2, 0x0

    :try_start_7
    invoke-interface {p1, p2, p3, v1, v0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetConfigAttrib(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    move-result v1

    if-eqz v1, :cond_10

    aget v0, v0, v2
    :try_end_f
    .catchall {:try_start_7 .. :try_end_f} :catchall_12

    goto :goto_11

    :cond_10
    move v0, v2

    :goto_11
    goto :goto_14

    :catchall_12
    move-exception v0

    move v0, v2

    :goto_14
    const/4 v1, 0x3

    if-nez v0, :cond_1f

    iget v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$AdaptiveContextFactory;->preferred:I

    if-lt v0, v1, :cond_1d

    const/16 v2, 0x40

    :cond_1d
    or-int/lit8 v0, v2, 0x4

    :cond_1f
    iget v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$AdaptiveContextFactory;->preferred:I

    if-lt v2, v1, :cond_36

    invoke-static {}, Lcom/ridhoae303/touchfx/TouchEvent;->access$L1000000()I

    move-result v2

    const/16 v3, 0x12

    if-lt v2, v3, :cond_36

    and-int/lit8 v2, v0, 0x40

    if-eqz v2, :cond_36

    invoke-direct {p0, p1, p2, p3, v1}, Lcom/ridhoae303/touchfx/TouchEvent$AdaptiveContextFactory;->tryCreate(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I)Ljavax/microedition/khronos/egl/EGLContext;

    move-result-object v2

    if-eqz v2, :cond_36

    return-object v2

    :cond_36
    and-int/lit8 v0, v0, 0x4

    if-nez v0, :cond_3f

    iget v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$AdaptiveContextFactory;->preferred:I

    if-lt v0, v1, :cond_3f

    goto :goto_47

    :cond_3f
    const/4 v0, 0x2

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/ridhoae303/touchfx/TouchEvent$AdaptiveContextFactory;->tryCreate(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I)Ljavax/microedition/khronos/egl/EGLContext;

    move-result-object p1

    if-eqz p1, :cond_47

    return-object p1

    :cond_47
    :goto_47
    iget-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$AdaptiveContextFactory;->owner:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    if-eqz p1, :cond_50

    iget-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$AdaptiveContextFactory;->owner:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    invoke-virtual {p1}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->requestCanvasFallback()V

    :cond_50
    sget-object p1, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    return-object p1
.end method

.method public destroyContext(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLContext;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/microedition/khronos/egl/EGL10;",
            "Ljavax/microedition/khronos/egl/EGLDisplay;",
            "Ljavax/microedition/khronos/egl/EGLContext;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    if-eqz p3, :cond_b

    sget-object v0, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    if-eq p3, v0, :cond_b

    :try_start_6
    invoke-interface {p1, p2, p3}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroyContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLContext;)Z
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_a

    goto :goto_b

    :catchall_a
    move-exception p1

    :cond_b
    :goto_b
    return-void
.end method
