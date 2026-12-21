.class final Lcom/ridhoae303/touchfx/TouchEvent$AdaptiveEGLConfigChooser;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/opengl/GLSurfaceView$EGLConfigChooser;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ridhoae303/touchfx/TouchEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x3a
    name = "AdaptiveEGLConfigChooser"
.end annotation


# static fields
.field private static final EGL_ALPHA_SIZE_VALUE:I = 0x3021

.field private static final EGL_BLUE_SIZE_VALUE:I = 0x3022

.field private static final EGL_ES2_BIT_VALUE:I = 0x4

.field private static final EGL_ES3_BIT_VALUE:I = 0x40

.field private static final EGL_GREEN_SIZE_VALUE:I = 0x3023

.field private static final EGL_RED_SIZE_VALUE:I = 0x3024

.field private static final EGL_RENDERABLE_TYPE_VALUE:I = 0x3040

.field private static final EGL_SURFACE_TYPE_VALUE:I = 0x3033

.field private static final EGL_WINDOW_BIT_VALUE:I = 0x4


# instance fields
.field private final owner:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

.field private final preferredVersion:I


# direct methods
.method constructor <init>(ILcom/ridhoae303/touchfx/TouchEvent$GLFxView;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$AdaptiveEGLConfigChooser;->preferredVersion:I

    iput-object p2, p0, Lcom/ridhoae303/touchfx/TouchEvent$AdaptiveEGLConfigChooser;->owner:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    return-void
.end method

.method private choose(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;I)Ljavax/microedition/khronos/egl/EGLConfig;
    .registers 23

    const/16 v10, 0x3040

    const/16 v12, 0x3038

    const/16 v0, 0x3033

    const/4 v1, 0x4

    const/16 v2, 0x3024

    const/16 v3, 0x8

    const/16 v4, 0x3023

    const/16 v5, 0x8

    const/16 v6, 0x3022

    const/16 v7, 0x8

    const/16 v8, 0x3021

    const/16 v9, 0x8

    move/from16 v11, p3

    filled-new-array/range {v0 .. v12}, [I

    move-result-object v15

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    const/16 v16, 0x0

    :try_start_23
    move-object/from16 v2, v16

    check-cast v2, [Ljavax/microedition/khronos/egl/EGLConfig;

    const/16 v17, 0x0

    move-object/from16 v13, p1

    move-object/from16 v14, p2

    move-object/from16 v18, v0

    invoke-interface/range {v13 .. v18}, Ljavax/microedition/khronos/egl/EGL10;->eglChooseConfig(Ljavax/microedition/khronos/egl/EGLDisplay;[I[Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    move-result v0

    if-eqz v0, :cond_57

    const/4 v0, 0x0

    aget v2, v18, v0

    if-lez v2, :cond_57

    aget v2, v18, v0

    new-array v3, v2, [Ljavax/microedition/khronos/egl/EGLConfig;

    move-object/from16 v13, p1

    move-object/from16 v14, p2

    move/from16 v17, v2

    move-object/from16 v16, v3

    invoke-interface/range {v13 .. v18}, Ljavax/microedition/khronos/egl/EGL10;->eglChooseConfig(Ljavax/microedition/khronos/egl/EGLDisplay;[I[Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    move-result v2

    if-eqz v2, :cond_53

    aget v2, v18, v0

    if-lez v2, :cond_53

    aget-object v0, v16, v0

    return-object v0

    :cond_53
    move-object v0, v1

    check-cast v0, Ljavax/microedition/khronos/egl/EGLConfig;

    return-object v1

    :cond_57
    move-object v0, v1

    check-cast v0, Ljavax/microedition/khronos/egl/EGLConfig;
    :try_end_5a
    .catchall {:try_start_23 .. :try_end_5a} :catchall_5b

    return-object v1

    :catchall_5b
    move-exception v0

    move-object v0, v1

    check-cast v0, Ljavax/microedition/khronos/egl/EGLConfig;

    return-object v1
.end method


# virtual methods
.method public chooseConfig(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;)Ljavax/microedition/khronos/egl/EGLConfig;
    .registers 6
    .annotation runtime Ljava/lang/Override;
    .end annotation

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, Ljavax/microedition/khronos/egl/EGLConfig;

    iget v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$AdaptiveEGLConfigChooser;->preferredVersion:I

    const/4 v2, 0x3

    if-lt v1, v2, :cond_17

    const/16 v0, 0x44

    invoke-direct {p0, p1, p2, v0}, Lcom/ridhoae303/touchfx/TouchEvent$AdaptiveEGLConfigChooser;->choose(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;I)Ljavax/microedition/khronos/egl/EGLConfig;

    move-result-object v0

    if-nez v0, :cond_17

    const/16 v0, 0x40

    invoke-direct {p0, p1, p2, v0}, Lcom/ridhoae303/touchfx/TouchEvent$AdaptiveEGLConfigChooser;->choose(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;I)Ljavax/microedition/khronos/egl/EGLConfig;

    move-result-object v0

    :cond_17
    if-nez v0, :cond_1e

    const/4 v0, 0x4

    invoke-direct {p0, p1, p2, v0}, Lcom/ridhoae303/touchfx/TouchEvent$AdaptiveEGLConfigChooser;->choose(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;I)Ljavax/microedition/khronos/egl/EGLConfig;

    move-result-object v0

    :cond_1e
    if-nez v0, :cond_29

    iget-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$AdaptiveEGLConfigChooser;->owner:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    if-eqz p1, :cond_29

    iget-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$AdaptiveEGLConfigChooser;->owner:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    invoke-virtual {p1}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->requestCanvasFallback()V

    :cond_29
    return-object v0
.end method
