.class final Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;
.super Landroid/view/View;

# interfaces
.implements Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ridhoae303/touchfx/TouchEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x3a
    name = "CanvasFxView"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView$1;
    }
.end annotation


# instance fields
.field private volatile disposed:Z

.field private final glowPaint:Landroid/graphics/Paint;

.field private lifecycleAction:I

.field private volatile lifecyclePaused:Z

.field private final particlePaint:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private final rect:Landroid/graphics/RectF;

.field private final redraw:Ljava/lang/Runnable;

.field private redrawPending:Z

.field private final state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

.field private final trailPaint:Landroid/graphics/Paint;

.field private final whitePaint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/ridhoae303/touchfx/TouchEvent$EffectState;)V
    .registers 4

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->glowPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->whitePaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->rect:Landroid/graphics/RectF;

    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->path:Landroid/graphics/Path;

    const/4 p1, 0x0

    iput p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->lifecycleAction:I

    new-instance v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView$1;

    invoke-direct {v0, p0}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView$1;-><init>(Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;)V

    iput-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->redraw:Ljava/lang/Runnable;

    iput-object p2, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    invoke-virtual {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->setWillNotDraw(Z)V

    invoke-virtual {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->setFocusable(Z)V

    invoke-virtual {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->setFocusableInTouchMode(Z)V

    invoke-virtual {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->setClickable(Z)V

    invoke-virtual {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->setBackgroundColor(I)V

    iget-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    iget-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->glowPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->glowPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->glowPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    iget-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->whitePaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method static synthetic access$L1000153(Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->disposed:Z

    return p0
.end method

.method static synthetic access$L1000154(Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->lifecyclePaused:Z

    return p0
.end method

.method static synthetic access$L1000156(Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->redrawPending:Z

    return p0
.end method

.method static synthetic access$S1000153(Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->disposed:Z

    return-void
.end method

.method static synthetic access$S1000154(Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->lifecyclePaused:Z

    return-void
.end method

.method static synthetic access$S1000156(Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->redrawPending:Z

    return-void
.end method

.method private drawParticles(Landroid/graphics/Canvas;J)V
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "J)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v3, 0x0

    :goto_5
    iget-object v4, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v4, v4, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->particles:[Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;

    array-length v4, v4

    if-lt v3, v4, :cond_1b

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void

    :cond_1b
    iget-object v4, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v4, v4, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->particles:[Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;

    aget-object v4, v4, v3

    iget-boolean v5, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->active:Z

    if-nez v5, :cond_28

    move v13, v3

    goto/16 :goto_210

    :cond_28
    iget-wide v5, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->startTime:J

    sub-long v5, p2, v5

    const-wide/16 v7, 0x0

    cmp-long v7, v5, v7

    if-gez v7, :cond_35

    move v13, v3

    goto/16 :goto_210

    :cond_35
    iget-wide v7, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->lifeTime:J

    cmp-long v7, v5, v7

    const/high16 v8, 0x447a0000  # 1000.0f

    const/4 v9, 0x1

    if-ltz v7, :cond_8c

    iget v7, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->type:I

    if-ne v7, v9, :cond_54

    iget-wide v10, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->lifeTime:J

    const-wide/16 v12, 0x258

    cmp-long v7, v10, v12

    if-lez v7, :cond_54

    iget-wide v10, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->lifeTime:J

    sub-long/2addr v5, v10

    const-wide/16 v10, 0x78

    cmp-long v5, v5, v10

    if-gtz v5, :cond_54

    goto :goto_55

    :cond_54
    const/4 v9, 0x0

    :goto_55
    iget-wide v5, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->lifeTime:J

    long-to-float v5, v5

    div-float/2addr v5, v8

    iget v6, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->x:F

    iget v7, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->vx:F

    mul-float/2addr v7, v5

    add-float/2addr v6, v7

    iget v7, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->y:F

    iget v8, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->vy:F

    mul-float/2addr v8, v5

    add-float v12, v7, v8

    if-eqz v9, :cond_7a

    iget v7, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->wobbleFrequency:F

    mul-float/2addr v5, v7

    iget v7, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->phase:F

    add-float/2addr v5, v7

    float-to-double v7, v5

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    double-to-float v5, v7

    iget v7, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->wobbleAmplitude:F

    mul-float/2addr v5, v7

    add-float/2addr v6, v5

    move v11, v6

    goto :goto_7b

    :cond_7a
    move v11, v6

    :goto_7b
    iget v13, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->color:I

    invoke-virtual {v4}, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->clear()V

    if-eqz v9, :cond_89

    iget-object v10, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    move-wide/from16 v14, p2

    invoke-static/range {v10 .. v15}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->access$1000074(Lcom/ridhoae303/touchfx/TouchEvent$EffectState;FFIJ)V

    :cond_89
    move v13, v3

    goto/16 :goto_210

    :cond_8c
    long-to-float v5, v5

    iget-wide v6, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->lifeTime:J

    long-to-float v6, v6

    div-float v6, v5, v6

    div-float/2addr v5, v8

    const/high16 v7, 0x3f800000  # 1.0f

    sub-float v8, v7, v6

    iget v10, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->type:I

    const/4 v11, 0x2

    if-eq v10, v11, :cond_9d

    mul-float/2addr v8, v8

    :cond_9d
    iget v10, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->alpha:I

    int-to-float v10, v10

    mul-float/2addr v10, v8

    float-to-int v8, v10

    iget v10, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->x:F

    iget v12, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->vx:F

    mul-float/2addr v12, v5

    add-float/2addr v10, v12

    iget v12, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->y:F

    iget v13, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->vy:F

    mul-float/2addr v13, v5

    add-float/2addr v12, v13

    iget v13, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->type:I

    if-ne v13, v11, :cond_d2

    const/high16 v10, -0x3fc00000  # -3.0f

    mul-float/2addr v10, v5

    float-to-double v12, v10

    invoke-static {v12, v13}, Ljava/lang/Math;->exp(D)D

    move-result-wide v12

    double-to-float v10, v12

    sub-float v10, v7, v10

    const/high16 v12, 0x40400000  # 3.0f

    div-float/2addr v10, v12

    iget v12, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->x:F

    iget v13, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->vx:F

    mul-float/2addr v13, v10

    add-float/2addr v12, v13

    iget v13, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->y:F

    iget v14, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->vy:F

    mul-float/2addr v14, v10

    add-float v10, v13, v14

    move/from16 v16, v12

    move v12, v10

    move/from16 v10, v16

    :cond_d2
    iget v13, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->type:I

    const v14, 0x3f333333  # 0.7f

    const v15, 0x3f3851ec  # 0.72f

    if-ne v13, v9, :cond_14f

    iget v7, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->wobbleFrequency:F

    mul-float/2addr v5, v7

    iget v7, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->phase:F

    add-float/2addr v5, v7

    move v13, v3

    float-to-double v2, v5

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    iget v3, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->wobbleAmplitude:F

    mul-float/2addr v2, v3

    add-float/2addr v10, v2

    iget v2, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->size:F

    const/high16 v3, 0x40c00000  # 6.0f

    mul-float/2addr v6, v3

    float-to-double v5, v6

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v3, v5

    const v5, 0x3da3d70a  # 0.08f

    mul-float/2addr v3, v5

    const v5, 0x3f6b851f  # 0.92f

    add-float/2addr v3, v5

    mul-float/2addr v2, v3

    iget-object v3, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v3, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    iget-object v5, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget v5, v5, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    mul-float/2addr v5, v15

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v3, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    iget v4, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->color:I

    int-to-float v5, v8

    mul-float/2addr v15, v5

    float-to-int v6, v15

    invoke-direct {v0, v4, v6}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->withAlpha(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v12, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v3, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    mul-float/2addr v5, v14

    float-to-int v4, v5

    const/16 v5, 0xff

    invoke-static {v4, v5, v5, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    const v3, 0x3e99999a  # 0.3f

    mul-float/2addr v3, v2

    sub-float/2addr v10, v3

    sub-float/2addr v12, v3

    iget-object v3, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget v3, v3, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const v4, 0x3ec28f5c  # 0.38f

    mul-float/2addr v3, v4

    const v4, 0x3e428f5c  # 0.19f

    mul-float/2addr v2, v4

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget-object v3, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v12, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_210

    :cond_14f
    move v13, v3

    iget v2, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->type:I

    const v3, 0x3e23d70a  # 0.16f

    if-ne v2, v11, :cond_18f

    iget v2, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->size:F

    const v5, 0x3f733333  # 0.95f

    mul-float/2addr v6, v5

    const/high16 v5, 0x3f400000  # 0.75f

    add-float/2addr v6, v5

    mul-float/2addr v2, v6

    iget-object v5, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    iget v6, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->color:I

    int-to-float v7, v8

    const v8, 0x3e6b851f  # 0.23f

    mul-float/2addr v8, v7

    float-to-int v8, v8

    invoke-direct {v0, v6, v8}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->withAlpha(II)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v5, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v12, v2, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v5, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    iget v4, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->color:I

    mul-float/2addr v7, v3

    float-to-int v3, v7

    invoke-direct {v0, v4, v3}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->withAlpha(II)I

    move-result v3

    invoke-virtual {v5, v3}, Landroid/graphics/Paint;->setColor(I)V

    const v3, 0x3f051eb8  # 0.52f

    mul-float/2addr v2, v3

    iget-object v3, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v12, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_210

    :cond_18f
    iget v2, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->type:I

    const/4 v5, 0x3

    const v11, 0x3ef5c28f  # 0.48f

    if-ne v2, v5, :cond_1d7

    iget v2, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->size:F

    mul-float/2addr v6, v14

    add-float/2addr v6, v7

    mul-float/2addr v2, v6

    iget-object v5, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    iget v6, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->color:I

    int-to-float v7, v8

    mul-float/2addr v3, v7

    float-to-int v3, v3

    invoke-direct {v0, v6, v3}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->withAlpha(II)I

    move-result v3

    invoke-virtual {v5, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v12, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v3, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v3, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    iget-object v5, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget v5, v5, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const v6, 0x3f59999a  # 0.85f

    mul-float/2addr v5, v6

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v3, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    iget v4, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->color:I

    mul-float/2addr v7, v11

    float-to-int v5, v7

    invoke-direct {v0, v4, v5}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->withAlpha(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    mul-float/2addr v2, v15

    iget-object v3, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v12, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_210

    :cond_1d7
    iget v2, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->type:I

    const/4 v3, 0x4

    if-ne v2, v3, :cond_210

    iget v2, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->size:F

    const v3, 0x3eb33333  # 0.35f

    mul-float/2addr v6, v3

    sub-float/2addr v7, v6

    mul-float/2addr v2, v7

    iget-object v3, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    iget v5, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->color:I

    int-to-float v6, v8

    mul-float/2addr v11, v6

    float-to-int v7, v11

    invoke-direct {v0, v5, v7}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->withAlpha(II)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v12, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v3, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    iget v4, v4, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->secondaryColor:I

    const v5, 0x3f3d70a4  # 0.74f

    mul-float/2addr v6, v5

    float-to-int v5, v6

    invoke-direct {v0, v4, v5}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->withAlpha(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    const v3, 0x3ed70a3d  # 0.42f

    mul-float/2addr v2, v3

    iget-object v3, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v12, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_210
    :goto_210
    add-int/lit8 v3, v13, 0x1

    goto/16 :goto_5
.end method

.method private drawRings(Landroid/graphics/Canvas;J)V
    .registers 35
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "J)V"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const/4 v8, 0x0

    :goto_5
    const/16 v3, 0x20

    if-lt v8, v3, :cond_18

    iget-object v0, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void

    :cond_18
    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v3, v3, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringStart:[J

    aget-wide v4, v3, v8

    const-wide/16 v6, 0x0

    cmp-long v3, v4, v6

    if-gtz v3, :cond_26

    goto/16 :goto_72d

    :cond_26
    sub-long v4, p2, v4

    long-to-float v3, v4

    const/high16 v4, 0x44480000  # 800.0f

    div-float v9, v3, v4

    const/4 v10, 0x0

    cmpl-float v3, v9, v10

    if-ltz v3, :cond_72c

    const/high16 v11, 0x3f800000  # 1.0f

    cmpl-float v3, v9, v11

    if-gez v3, :cond_72c

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v3, v3, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringVariant:[I

    aget v3, v3, v8

    iget-object v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v4, v4, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringColor:[I

    aget v12, v4, v8

    invoke-static {}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->access$L1000036()[I

    move-result-object v4

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    invoke-static {v5, v12}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->access$1000080(Lcom/ridhoae303/touchfx/TouchEvent$EffectState;I)I

    move-result v5

    add-int/lit8 v5, v5, 0x5

    invoke-static {}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->access$L1000036()[I

    move-result-object v6

    array-length v6, v6

    rem-int/2addr v5, v6

    aget v13, v4, v5

    iget-object v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v4, v4, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringPhase:[F

    aget v14, v4, v8

    sub-float v15, v11, v9

    const v16, 0x3e3851ec  # 0.18f

    mul-float v4, v9, v16

    sub-float v4, v11, v4

    mul-float v5, v15, v4

    invoke-static {v9}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->access$1000068(F)F

    move-result v6

    invoke-virtual {v2}, Landroid/graphics/Canvas;->save()I

    move-result v7

    iget-object v0, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v0, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v0, v0, v8

    iget-object v10, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v10, v10, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v10, v10, v8

    move/from16 v18, v5

    const v5, 0x3f4ccccd  # 0.8f

    invoke-virtual {v2, v5, v5, v0, v10}, Landroid/graphics/Canvas;->scale(FFFF)V

    const/high16 v19, 0x41600000  # 14.0f

    const v20, 0x3e4ccccd  # 0.2f

    const v21, 0x40c90fdb

    const v22, 0x3df5c28f  # 0.12f

    const v23, 0x3f8ccccd  # 1.1f

    const/4 v0, 0x1

    const v24, 0x3f3851ec  # 0.72f

    const/high16 v25, 0x437f0000  # 255.0f

    const v26, 0x3f6b851f  # 0.92f

    const/16 v10, 0xff

    if-ne v3, v0, :cond_1e4

    :try_start_a0
    iget-object v0, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget v0, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v3, 0x42780000  # 62.0f

    mul-float/2addr v6, v3

    const/high16 v3, 0x41300000  # 11.0f

    add-float/2addr v6, v3

    mul-float/2addr v0, v6

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget v3, v3, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const v4, 0x402ccccd  # 2.7f

    mul-float v5, v9, v11

    sub-float/2addr v4, v5

    mul-float v15, v3, v4

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v15}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    mul-float v5, v18, v25

    mul-float v5, v5, v26

    float-to-int v4, v5

    invoke-direct {v1, v12, v4}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->withAlpha(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->rect:Landroid/graphics/RectF;

    iget-object v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v4, v4, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v4, v4, v8

    sub-float/2addr v4, v0

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v5, v5, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v5, v5, v8

    sub-float/2addr v5, v0

    iget-object v6, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v6, v6, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v6, v6, v8

    add-float/2addr v6, v0

    iget-object v12, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v12, v12, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v12, v12, v8

    add-float/2addr v12, v0

    invoke-virtual {v3, v4, v5, v6, v12}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->rect:Landroid/graphics/RectF;

    const v0, 0x3fb33333  # 1.4f

    mul-float/2addr v0, v9

    sub-float v0, v14, v0

    float-to-double v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float v0, v9, v22

    sub-float v0, v11, v0

    mul-float v0, v0, v21

    float-to-double v5, v0

    invoke-static {v5, v6}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v5
    :try_end_10b
    .catchall {:try_start_a0 .. :try_end_10b} :catchall_1df

    double-to-float v5, v5

    move v6, v7

    :try_start_10d
    iget-object v7, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;
    :try_end_10f
    .catchall {:try_start_10d .. :try_end_10f} :catchall_1dc

    move v12, v6

    const/4 v6, 0x0

    :try_start_111
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
    :try_end_114
    .catchall {:try_start_111 .. :try_end_114} :catchall_366

    const v0, 0x3e051eb8  # 0.13f

    cmpl-float v2, v9, v0

    if-ltz v2, :cond_19e

    sub-float v0, v9, v0

    const v2, 0x3f5eb852  # 0.87f

    div-float/2addr v0, v2

    const/4 v2, 0x0

    :try_start_122
    invoke-static {v0, v2, v11}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->access$1000086(FFF)F

    move-result v0

    sub-float v2, v11, v0

    mul-float v22, v22, v0

    sub-float v3, v11, v22

    mul-float/2addr v2, v3

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget v3, v3, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    invoke-static {v0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->access$1000068(F)F

    move-result v4

    const/high16 v5, 0x42600000  # 56.0f

    mul-float/2addr v4, v5

    const/high16 v5, 0x41000000  # 8.0f

    add-float/2addr v4, v5

    mul-float/2addr v3, v4

    iget-object v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    mul-float v15, v15, v24

    invoke-virtual {v4, v15}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    mul-float v2, v2, v25

    const v5, 0x3f1eb852  # 0.62f

    mul-float/2addr v2, v5

    float-to-int v2, v2

    invoke-direct {v1, v13, v2}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->withAlpha(II)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->rect:Landroid/graphics/RectF;

    iget-object v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v4, v4, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v4, v4, v8

    sub-float/2addr v4, v3

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v5, v5, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v5, v5, v8

    sub-float/2addr v5, v3

    iget-object v6, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v6, v6, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v6, v6, v8

    add-float/2addr v6, v3

    iget-object v7, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v7, v7, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v7, v7, v8

    add-float/2addr v7, v3

    invoke-virtual {v2, v4, v5, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->rect:Landroid/graphics/RectF;

    const v2, 0x3fd9999a  # 1.7f

    add-float/2addr v14, v2

    mul-float v2, v0, v23

    add-float/2addr v14, v2

    float-to-double v4, v14

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    double-to-float v4, v4

    const v2, 0x3e23d70a  # 0.16f

    mul-float/2addr v0, v2

    sub-float v0, v11, v0

    mul-float v0, v0, v21

    float-to-double v5, v0

    invoke-static {v5, v6}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v5

    double-to-float v5, v5

    iget-object v7, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;
    :try_end_193
    .catchall {:try_start_122 .. :try_end_193} :catchall_19a

    const/4 v6, 0x0

    move-object/from16 v2, p1

    :try_start_196
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    goto :goto_1a0

    :catchall_19a
    move-exception v0

    move-object/from16 v2, p1

    goto :goto_1e1

    :cond_19e
    move-object/from16 v2, p1

    :goto_1a0
    cmpg-float v0, v9, v20

    if-gez v0, :cond_1d9

    div-float v9, v9, v20

    iget-object v0, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    sub-float/2addr v11, v9

    mul-float v25, v25, v11

    mul-float v25, v25, v11

    mul-float v3, v25, v24

    float-to-int v3, v3

    invoke-static {v3, v10, v10, v10}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v0, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v0, v0, v8

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v3, v3, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v3, v3, v8

    iget-object v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget v4, v4, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v5, 0x40c00000  # 6.0f

    mul-float v9, v9, v19

    add-float/2addr v9, v5

    mul-float/2addr v4, v9

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v0, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    :try_end_1d9
    .catchall {:try_start_196 .. :try_end_1d9} :catchall_366

    :cond_1d9
    move v10, v12

    goto/16 :goto_71e

    :catchall_1dc
    move-exception v0

    move v12, v6

    goto :goto_1e1

    :catchall_1df
    move-exception v0

    move v12, v7

    :goto_1e1
    move v10, v12

    goto/16 :goto_728

    :cond_1e4
    const/4 v5, 0x2

    const v28, 0x3f47ae14  # 0.78f

    const v29, 0x3f428f5c  # 0.76f

    if-ne v3, v5, :cond_36d

    :try_start_1ed
    iget-object v0, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget v0, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v3, 0x426c0000  # 59.0f

    mul-float/2addr v6, v3

    add-float v6, v6, v19

    mul-float/2addr v0, v6

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget v3, v3, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const v5, 0x3faccccd  # 1.35f

    mul-float/2addr v5, v9

    const/high16 v6, 0x40400000  # 3.0f

    sub-float/2addr v6, v5

    mul-float v15, v3, v6

    const v3, 0x4038fa1c

    mul-float/2addr v4, v3

    mul-float v22, v22, v9

    sub-float v3, v11, v22

    const v5, 0x4004b36d

    mul-float/2addr v3, v5

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    invoke-virtual {v5, v15}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    mul-float v17, v18, v25

    const v6, 0x3f7ae148  # 0.98f

    mul-float v6, v6, v17

    float-to-int v6, v6

    invoke-direct {v1, v12, v6}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->withAlpha(II)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->rect:Landroid/graphics/RectF;

    iget-object v6, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v6, v6, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v6, v6, v8

    sub-float/2addr v6, v0

    iget-object v12, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v12, v12, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v12, v12, v8

    sub-float/2addr v12, v0

    move/from16 v19, v11

    iget-object v11, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v11, v11, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v11, v11, v8

    add-float/2addr v11, v0

    iget-object v10, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v10, v10, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v10, v10, v8

    add-float/2addr v10, v0

    invoke-virtual {v5, v6, v12, v11, v10}, Landroid/graphics/RectF;->set(FFFF)V

    move v5, v3

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->rect:Landroid/graphics/RectF;

    const v6, 0x4099999a  # 4.8f

    mul-float/2addr v6, v9

    add-float/2addr v6, v14

    float-to-double v10, v6

    invoke-static {v10, v11}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v10

    double-to-float v6, v10

    float-to-double v10, v4

    invoke-static {v10, v11}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v10
    :try_end_263
    .catchall {:try_start_1ed .. :try_end_263} :catchall_369

    double-to-float v4, v10

    move v12, v7

    :try_start_265
    iget-object v7, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;
    :try_end_267
    .catchall {:try_start_265 .. :try_end_267} :catchall_366

    move v10, v5

    move v5, v4

    move v4, v6

    const/4 v6, 0x0

    move v11, v10

    move v10, v12

    :try_start_26d
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
    :try_end_270
    .catchall {:try_start_26d .. :try_end_270} :catchall_723

    mul-float v2, v0, v29

    :try_start_272
    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    mul-float v4, v15, v28

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    mul-float v4, v17, v28

    float-to-int v4, v4

    invoke-direct {v1, v13, v4}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->withAlpha(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->rect:Landroid/graphics/RectF;

    iget-object v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v4, v4, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v4, v4, v8

    sub-float/2addr v4, v2

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v5, v5, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v5, v5, v8

    sub-float/2addr v5, v2

    iget-object v6, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v6, v6, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v6, v6, v8

    add-float/2addr v6, v2

    iget-object v7, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v7, v7, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v7, v7, v8

    add-float/2addr v7, v2

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->rect:Landroid/graphics/RectF;

    const v2, 0x40166666  # 2.35f

    add-float/2addr v2, v14

    const v4, 0x406ccccd  # 3.7f

    mul-float/2addr v4, v9

    sub-float/2addr v2, v4

    float-to-double v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    double-to-float v4, v4

    float-to-double v5, v11

    invoke-static {v5, v6}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v5

    double-to-float v5, v5

    iget-object v7, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;
    :try_end_2bf
    .catchall {:try_start_272 .. :try_end_2bf} :catchall_725

    const/4 v6, 0x0

    move-object/from16 v2, p1

    :try_start_2c2
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
    :try_end_2c5
    .catchall {:try_start_2c2 .. :try_end_2c5} :catchall_723

    const v2, 0x3f8a3d71  # 1.08f

    mul-float/2addr v0, v2

    :try_start_2c9
    iget-object v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    const v3, 0x3ed70a3d  # 0.42f

    mul-float/2addr v15, v3

    invoke-virtual {v2, v15}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    const v3, 0x3ef5c28f  # 0.48f

    mul-float v3, v3, v17

    float-to-int v3, v3

    const/16 v4, 0xff

    invoke-static {v3, v4, v4, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->rect:Landroid/graphics/RectF;

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v3, v3, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v3, v3, v8

    sub-float/2addr v3, v0

    iget-object v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v4, v4, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v4, v4, v8

    sub-float/2addr v4, v0

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v5, v5, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v5, v5, v8

    add-float/2addr v5, v0

    iget-object v6, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v6, v6, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v6, v6, v8

    add-float/2addr v6, v0

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->rect:Landroid/graphics/RectF;

    const v0, 0x40866666  # 4.2f

    add-float/2addr v14, v0

    const v0, 0x400ccccd  # 2.2f

    mul-float/2addr v0, v9

    add-float/2addr v14, v0

    float-to-double v4, v14

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    double-to-float v4, v4

    const v0, 0x3f0a3d71  # 0.54f

    mul-float/2addr v0, v11

    float-to-double v5, v0

    invoke-static {v5, v6}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v5

    double-to-float v5, v5

    iget-object v7, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;
    :try_end_321
    .catchall {:try_start_2c9 .. :try_end_321} :catchall_725

    const/4 v6, 0x0

    move-object/from16 v2, p1

    :try_start_324
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    cmpg-float v0, v9, v16

    if-gez v0, :cond_364

    div-float v9, v9, v16

    iget-object v0, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    sub-float v11, v19, v9

    mul-float v25, v25, v11

    mul-float v25, v25, v11

    mul-float v3, v25, v29

    float-to-int v3, v3

    const/16 v4, 0xff

    invoke-static {v3, v4, v4, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v0, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v0, v0, v8

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v3, v3, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v3, v3, v8

    iget-object v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget v4, v4, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v5, 0x41200000  # 10.0f

    mul-float/2addr v9, v5

    const/high16 v5, 0x40e00000  # 7.0f

    add-float/2addr v9, v5

    mul-float/2addr v4, v9

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v0, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_364
    goto/16 :goto_71e

    :catchall_366
    move-exception v0

    goto/16 :goto_1e1

    :catchall_369
    move-exception v0

    move v10, v7

    goto/16 :goto_728

    :cond_36d
    move v10, v7

    move/from16 v19, v11

    const/4 v11, 0x3

    const/high16 v30, 0x40a00000  # 5.0f

    if-ne v3, v11, :cond_4aa

    iget-object v0, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget v0, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v3, 0x422c0000  # 43.0f

    mul-float/2addr v6, v3

    const/high16 v3, 0x41880000  # 17.0f

    add-float/2addr v6, v3

    mul-float/2addr v0, v6

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget v3, v3, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v4, 0x3fa00000  # 1.25f

    mul-float/2addr v4, v9

    const v11, 0x404ccccd  # 3.2f

    sub-float v4, v11, v4

    mul-float/2addr v3, v4

    iget-object v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    mul-float v16, v18, v25

    mul-float v5, v16, v29

    float-to-int v5, v5

    invoke-direct {v1, v12, v5}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->withAlpha(II)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->rect:Landroid/graphics/RectF;

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v5, v5, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v5, v5, v8

    sub-float/2addr v5, v0

    iget-object v6, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v6, v6, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v6, v6, v8

    sub-float/2addr v6, v0

    iget-object v7, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v7, v7, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v7, v7, v8

    add-float/2addr v7, v0

    move/from16 v17, v11

    iget-object v11, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v11, v11, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v11, v11, v8

    add-float/2addr v11, v0

    invoke-virtual {v4, v5, v6, v7, v11}, Landroid/graphics/RectF;->set(FFFF)V

    move v4, v3

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->rect:Landroid/graphics/RectF;

    const v5, 0x4019999a  # 2.4f

    mul-float/2addr v5, v9

    sub-float v5, v14, v5

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v5

    double-to-float v5, v5

    iget-object v7, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    move v6, v4

    move v4, v5

    const/high16 v5, 0x43b40000  # 360.0f

    move v11, v6

    const/4 v6, 0x0

    const v27, 0x3f4ccccd  # 0.8f

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
    :try_end_3e7
    .catchall {:try_start_324 .. :try_end_3e7} :catchall_723

    const v2, 0x3f28f5c3  # 0.66f

    mul-float/2addr v2, v0

    :try_start_3eb
    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    const v4, 0x3f333333  # 0.7f

    mul-float/2addr v4, v11

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    mul-float v4, v16, v24

    float-to-int v11, v4

    invoke-direct {v1, v13, v11}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->withAlpha(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->rect:Landroid/graphics/RectF;

    iget-object v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v4, v4, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v4, v4, v8

    sub-float/2addr v4, v2

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v5, v5, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v5, v5, v8

    sub-float/2addr v5, v2

    iget-object v6, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v6, v6, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v6, v6, v8

    add-float/2addr v6, v2

    iget-object v7, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v7, v7, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v7, v7, v8

    add-float/2addr v7, v2

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->rect:Landroid/graphics/RectF;

    mul-float v2, v9, v17

    add-float/2addr v2, v14

    add-float v2, v2, v27

    float-to-double v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    double-to-float v4, v4

    iget-object v7, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;
    :try_end_430
    .catchall {:try_start_3eb .. :try_end_430} :catchall_725

    const v5, 0x43853333  # 266.4f

    const/4 v6, 0x0

    move-object/from16 v2, p1

    :try_start_436
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    const v3, 0x40a33333  # 5.1f

    mul-float/2addr v9, v3

    add-float/2addr v14, v9

    mul-float v0, v0, v24

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v3, v3, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v3, v3, v8

    float-to-double v4, v14

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v6, v0

    add-float/2addr v3, v6

    iget-object v6, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v6, v6, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v6, v6, v8

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, v0

    add-float/2addr v6, v4

    iget-object v0, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    const/16 v4, 0xff

    invoke-static {v11, v4, v4, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget v0, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const v4, 0x3f99999a  # 1.2f

    mul-float/2addr v4, v15

    const/high16 v5, 0x40000000  # 2.0f

    add-float/2addr v4, v5

    mul-float/2addr v0, v4

    iget-object v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v3, v6, v0, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v0, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    const v3, 0x3e8f5c29  # 0.28f

    mul-float v3, v3, v16

    float-to-int v3, v3

    invoke-direct {v1, v12, v3}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->withAlpha(II)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v0, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v0, v0, v8

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v3, v3, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v3, v3, v8

    iget-object v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget v4, v4, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v5, 0x40800000  # 4.0f

    mul-float/2addr v15, v5

    add-float v15, v15, v30

    mul-float/2addr v4, v15

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v0, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_71e

    :cond_4aa
    const/4 v4, 0x4

    const/high16 v15, 0x40200000  # 2.5f

    if-ne v3, v4, :cond_5b1

    nop

    const/4 v3, 0x0

    :goto_4b1
    if-lt v3, v11, :cond_4f4

    cmpg-float v0, v9, v16

    if-gez v0, :cond_4f2

    div-float v9, v9, v16

    iget-object v0, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    sub-float v11, v19, v9

    mul-float v25, v25, v11

    mul-float v25, v25, v11

    const v3, 0x3f23d70a  # 0.64f

    mul-float v3, v3, v25

    float-to-int v3, v3

    const/16 v4, 0xff

    invoke-static {v3, v4, v4, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v0, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v0, v0, v8

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v3, v3, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v3, v3, v8

    iget-object v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget v4, v4, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v5, 0x41400000  # 12.0f

    mul-float/2addr v9, v5

    add-float v9, v9, v30

    mul-float/2addr v4, v9

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v0, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    :try_end_4f2
    .catchall {:try_start_436 .. :try_end_4f2} :catchall_723

    :cond_4f2
    goto/16 :goto_71e

    :cond_4f4
    int-to-float v4, v3

    const v5, 0x3dd70a3d  # 0.105f

    mul-float/2addr v5, v4

    cmpg-float v6, v9, v5

    if-gez v6, :cond_504

    move v0, v3

    move/from16 v17, v15

    const/16 v18, 0x0

    goto/16 :goto_5a5

    :cond_504
    sub-float v6, v9, v5

    sub-float v5, v19, v5

    div-float/2addr v6, v5

    move/from16 v7, v19

    const/4 v5, 0x0

    :try_start_50c
    invoke-static {v6, v5, v7}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->access$1000086(FFF)F

    move-result v6

    iget-object v7, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget v7, v7, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    invoke-static {v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->access$1000068(F)F

    move-result v17

    const/high16 v18, 0x42820000  # 65.0f

    mul-float v17, v17, v18

    const/high16 v18, 0x41100000  # 9.0f

    add-float v17, v17, v18

    mul-float v7, v7, v17

    const/high16 v19, 0x3f800000  # 1.0f

    sub-float v17, v19, v6

    const v18, 0x3da3d70a  # 0.08f

    mul-float v18, v18, v6

    sub-float v18, v19, v18

    mul-float v17, v17, v18

    if-ne v3, v0, :cond_533

    move v0, v13

    goto :goto_534

    :cond_533
    move v0, v12

    :goto_534
    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v11}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    iget-object v11, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget v11, v11, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v19, 0x3f800000  # 1.0f

    mul-float v23, v6, v19

    sub-float v23, v15, v23

    mul-float v11, v11, v23

    invoke-virtual {v5, v11}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    mul-float v17, v17, v25

    mul-float v11, v4, v22

    sub-float v11, v29, v11

    mul-float v11, v11, v17

    float-to-int v11, v11

    invoke-direct {v1, v0, v11}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->withAlpha(II)I

    move-result v0

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->rect:Landroid/graphics/RectF;

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v5, v5, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v5, v5, v8

    sub-float/2addr v5, v7

    iget-object v11, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v11, v11, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v11, v11, v8

    sub-float/2addr v11, v7

    move/from16 v17, v15

    iget-object v15, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v15, v15, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v15, v15, v8

    add-float/2addr v15, v7

    iget-object v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v2, v2, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v2, v2, v8

    add-float/2addr v2, v7

    invoke-virtual {v0, v5, v11, v15, v2}, Landroid/graphics/RectF;->set(FFFF)V

    move v0, v3

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->rect:Landroid/graphics/RectF;

    mul-float v4, v4, v24

    add-float/2addr v4, v14

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float v6, v6, v20

    const/high16 v19, 0x3f800000  # 1.0f

    sub-float v11, v19, v6

    mul-float v11, v11, v21

    float-to-double v5, v11

    invoke-static {v5, v6}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v5

    double-to-float v5, v5

    iget-object v7, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    move-object/from16 v2, p1

    const/16 v18, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    :goto_5a5
    add-int/lit8 v3, v0, 0x1

    move-object/from16 v2, p1

    move/from16 v15, v17

    const/4 v0, 0x1

    const/4 v11, 0x3

    const/high16 v19, 0x3f800000  # 1.0f

    goto/16 :goto_4b1

    :cond_5b1
    move/from16 v17, v15

    iget-object v0, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget v0, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v2, 0x42840000  # 66.0f

    mul-float/2addr v6, v2

    const/high16 v2, 0x41700000  # 15.0f

    add-float/2addr v6, v2

    mul-float/2addr v0, v6

    iget-object v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget v2, v2, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const v3, 0x3f666666  # 0.9f

    mul-float/2addr v3, v9

    sub-float v15, v17, v3

    mul-float v11, v2, v15

    iget-object v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    mul-float v15, v18, v25

    mul-float v3, v15, v26

    float-to-int v3, v3

    invoke-direct {v1, v12, v3}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->withAlpha(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->rect:Landroid/graphics/RectF;

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v3, v3, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v3, v3, v8

    sub-float/2addr v3, v0

    iget-object v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v4, v4, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v4, v4, v8

    sub-float/2addr v4, v0

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v5, v5, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v5, v5, v8

    add-float/2addr v5, v0

    iget-object v6, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v6, v6, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v6, v6, v8

    add-float/2addr v6, v0

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->rect:Landroid/graphics/RectF;

    const/high16 v2, 0x3fe00000  # 1.75f

    mul-float/2addr v2, v9

    add-float/2addr v14, v2

    neg-float v2, v14

    float-to-double v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    double-to-float v4, v4

    const v2, 0x3f2e147b  # 0.68f

    mul-float/2addr v2, v9

    const/high16 v19, 0x3f800000  # 1.0f

    sub-float v2, v19, v2

    mul-float v12, v2, v21

    float-to-double v5, v12

    invoke-static {v5, v6}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v5

    double-to-float v5, v5

    iget-object v7, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;
    :try_end_624
    .catchall {:try_start_50c .. :try_end_624} :catchall_725

    const/4 v6, 0x0

    move-object/from16 v2, p1

    :try_start_627
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
    :try_end_62a
    .catchall {:try_start_627 .. :try_end_62a} :catchall_723

    const v2, 0x3f30a3d7  # 0.69f

    mul-float/2addr v0, v2

    :try_start_62e
    iget-object v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    mul-float v11, v11, v24

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    mul-float v15, v15, v29

    float-to-int v3, v15

    invoke-direct {v1, v13, v3}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->withAlpha(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->rect:Landroid/graphics/RectF;

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v3, v3, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v3, v3, v8

    sub-float/2addr v3, v0

    iget-object v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v4, v4, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v4, v4, v8

    sub-float/2addr v4, v0

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v5, v5, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v5, v5, v8

    add-float/2addr v5, v0

    iget-object v6, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v6, v6, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v6, v6, v8

    add-float/2addr v6, v0

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->rect:Landroid/graphics/RectF;

    const v0, 0x3fcccccd  # 1.6f

    mul-float/2addr v14, v0

    add-float v14, v14, v23

    float-to-double v4, v14

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float v12, v12, v28

    float-to-double v5, v12

    invoke-static {v5, v6}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v5

    double-to-float v5, v5

    iget-object v7, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;
    :try_end_67a
    .catchall {:try_start_62e .. :try_end_67a} :catchall_725

    const/4 v6, 0x0

    move-object/from16 v2, p1

    :try_start_67d
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    const v0, 0x3e75c28f  # 0.24f

    cmpg-float v0, v9, v0

    if-gez v0, :cond_71e

    const v0, 0x3e75c28f  # 0.24f

    div-float/2addr v9, v0

    const/high16 v19, 0x3f800000  # 1.0f

    sub-float v11, v19, v9

    mul-float v0, v11, v11

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    mul-float v0, v0, v25

    const v4, 0x3f6147ae  # 0.88f

    mul-float/2addr v4, v0

    float-to-int v4, v4

    const/16 v5, 0xff

    invoke-static {v4, v5, v5, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v3, v3, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v3, v3, v8

    iget-object v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v4, v4, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v4, v4, v8

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget v5, v5, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v6, 0x41980000  # 19.0f

    mul-float/2addr v6, v9

    const/high16 v7, 0x40e00000  # 7.0f

    add-float/2addr v6, v7

    mul-float/2addr v5, v6

    iget-object v6, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    iget-object v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget v4, v4, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const v5, 0x40333333  # 2.8f

    mul-float/2addr v11, v5

    const v5, 0x3ee66666  # 0.45f

    add-float/2addr v11, v5

    mul-float/2addr v4, v11

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    const v4, 0x3f51eb85  # 0.82f

    mul-float/2addr v0, v4

    float-to-int v0, v0

    const/16 v4, 0xff

    invoke-static {v0, v4, v4, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget v0, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v3, 0x42080000  # 34.0f

    mul-float/2addr v9, v3

    add-float v9, v9, v30

    mul-float/2addr v0, v9

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->rect:Landroid/graphics/RectF;

    iget-object v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v4, v4, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v4, v4, v8

    sub-float/2addr v4, v0

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v5, v5, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v5, v5, v8

    sub-float/2addr v5, v0

    iget-object v6, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v6, v6, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v6, v6, v8

    add-float/2addr v6, v0

    iget-object v7, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v7, v7, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v7, v7, v8

    add-float/2addr v7, v0

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->rect:Landroid/graphics/RectF;

    iget-object v7, v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    const/high16 v5, 0x43b40000  # 360.0f

    const/4 v6, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
    :try_end_71e
    .catchall {:try_start_67d .. :try_end_71e} :catchall_723

    :cond_71e
    :goto_71e
    nop

    invoke-virtual {v2, v10}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto :goto_72d

    :catchall_723
    move-exception v0

    goto :goto_728

    :catchall_725
    move-exception v0

    move-object/from16 v2, p1

    :goto_728
    invoke-virtual {v2, v10}, Landroid/graphics/Canvas;->restoreToCount(I)V

    throw v0

    :cond_72c
    nop

    :goto_72d
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_5
.end method

.method private drawTrails(Landroid/graphics/Canvas;J)V
    .registers 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "J)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v8, 0x0

    :goto_5
    iget-object v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v2, v2, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    array-length v2, v2

    if-lt v8, v2, :cond_d

    return-void

    :cond_d
    iget-object v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v2, v2, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    aget-object v9, v2, v8

    iget v2, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->count:I

    const/4 v3, 0x2

    if-ge v2, v3, :cond_1a

    goto/16 :goto_c6

    :cond_1a
    iget-boolean v2, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pointerDown:Z

    const/4 v3, 0x0

    const/high16 v10, 0x3f800000  # 1.0f

    const/high16 v4, 0x437f0000  # 255.0f

    const/16 v11, 0xff

    if-eqz v2, :cond_27

    move v12, v11

    goto :goto_38

    :cond_27
    iget-wide v5, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->releaseTime:J

    sub-long v5, p2, v5

    long-to-float v2, v5

    const/high16 v5, 0x43eb0000  # 470.0f

    div-float/2addr v2, v5

    sub-float v2, v10, v2

    invoke-static {v2, v3, v10}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->access$1000086(FFF)F

    move-result v2

    mul-float/2addr v2, v4

    float-to-int v2, v2

    move v12, v2

    :goto_38
    iget v2, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->start:I

    iget v5, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->start:I

    iget v6, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->count:I

    add-int/2addr v5, v6

    const/4 v13, 0x1

    sub-int/2addr v5, v13

    rem-int/lit8 v14, v5, 0x60

    invoke-static {v3}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tailWidthProfile(F)F

    move-result v5

    invoke-static {v3}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tailAlphaProfile(F)F

    move-result v3

    iget-object v6, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    iget v15, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->currentColor:I

    mul-float/2addr v3, v4

    int-to-float v7, v12

    mul-float/2addr v3, v7

    div-float/2addr v3, v4

    float-to-int v3, v3

    invoke-direct {v0, v15, v3}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->withAlpha(II)I

    move-result v3

    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->x:[F

    aget v3, v3, v2

    iget-object v4, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->y:[F

    aget v2, v4, v2

    iget v4, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->strokeWidth:F

    const/high16 v15, 0x3f000000  # 0.5f

    mul-float/2addr v4, v15

    mul-float/2addr v4, v5

    iget-object v5, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v2, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    nop

    const/4 v2, 0x0

    :goto_70
    iget v3, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->count:I

    sub-int/2addr v3, v13

    if-lt v2, v3, :cond_ca

    iget-object v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    iget v3, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->currentColor:I

    invoke-direct {v0, v3, v12}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->withAlpha(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->x:[F

    aget v2, v2, v14

    iget-object v3, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->y:[F

    aget v3, v3, v14

    iget v4, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->strokeWidth:F

    const v5, 0x3ef5c28f  # 0.48f

    mul-float/2addr v4, v5

    iget-object v5, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->particlePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->whitePaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->whitePaint:Landroid/graphics/Paint;

    const v3, 0x3f3851ec  # 0.72f

    mul-float/2addr v7, v3

    float-to-int v3, v7

    invoke-static {v3, v11, v11, v11}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->x:[F

    aget v2, v2, v14

    iget-object v3, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->y:[F

    aget v3, v3, v14

    iget v4, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->strokeWidth:F

    const v5, 0x3e19999a  # 0.15f

    mul-float/2addr v4, v5

    invoke-static {v10, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iget-object v5, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->whitePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :goto_c6
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_5

    :cond_ca
    iget v3, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->start:I

    add-int/2addr v3, v2

    rem-int/lit8 v16, v3, 0x60

    iget v3, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->start:I

    add-int/2addr v3, v2

    add-int/2addr v3, v13

    rem-int/lit8 v17, v3, 0x60

    int-to-float v3, v2

    iget v4, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->count:I

    sub-int/2addr v4, v13

    invoke-static {v13, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    int-to-float v4, v2

    iget v5, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->count:I

    sub-int/2addr v5, v13

    invoke-static {v13, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    invoke-static {v3}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tailWidthProfile(F)F

    move-result v5

    invoke-static {v4}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tailWidthProfile(F)F

    move-result v6

    invoke-static {v3}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tailAlphaProfile(F)F

    move-result v3

    invoke-static {v4}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tailAlphaProfile(F)F

    move-result v4

    add-float/2addr v5, v6

    mul-float v18, v5, v15

    add-float/2addr v3, v4

    mul-float/2addr v3, v15

    mul-float/2addr v3, v7

    float-to-int v3, v3

    iget-object v4, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->glowPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v4, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->glowPaint:Landroid/graphics/Paint;

    iget v5, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->strokeWidth:F

    iget-object v6, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget v6, v6, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v19, 0x41000000  # 8.0f

    mul-float v6, v6, v19

    add-float/2addr v5, v6

    mul-float v5, v5, v18

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v4, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->glowPaint:Landroid/graphics/Paint;

    iget v5, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->currentColor:I

    int-to-float v6, v3

    const v19, 0x3e75c28f  # 0.24f

    mul-float v10, v6, v19

    float-to-int v10, v10

    invoke-direct {v0, v5, v10}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->withAlpha(II)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->x:[F

    aget v4, v4, v16

    iget-object v5, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->y:[F

    aget v5, v5, v16

    iget-object v10, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->x:[F

    aget v10, v10, v17

    iget-object v13, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->y:[F

    aget v13, v13, v17

    move/from16 v20, v6

    iget-object v6, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->glowPaint:Landroid/graphics/Paint;

    move/from16 v21, v10

    move v10, v2

    move v2, v4

    move/from16 v4, v21

    move/from16 v21, v13

    move v13, v3

    move v3, v5

    move/from16 v5, v21

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    iget v2, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->strokeWidth:F

    mul-float v2, v2, v18

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    iget v2, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->currentColor:I

    invoke-direct {v0, v2, v13}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->withAlpha(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->x:[F

    aget v2, v1, v16

    iget-object v1, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->y:[F

    aget v3, v1, v16

    iget-object v1, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->x:[F

    aget v4, v1, v17

    iget-object v1, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->y:[F

    aget v5, v1, v17

    iget-object v6, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->trailPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->whitePaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->whitePaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->whitePaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->whitePaint:Landroid/graphics/Paint;

    iget-object v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget v2, v2, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const v3, 0x3e8f5c29  # 0.28f

    mul-float/2addr v2, v3

    iget v3, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->strokeWidth:F

    const v4, 0x3e23d70a  # 0.16f

    mul-float/2addr v3, v4

    mul-float v3, v3, v18

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->whitePaint:Landroid/graphics/Paint;

    const v2, 0x3eae147b  # 0.34f

    mul-float v6, v20, v2

    float-to-int v2, v6

    invoke-static {v2, v11, v11, v11}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->x:[F

    aget v2, v1, v16

    iget-object v1, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->y:[F

    aget v3, v1, v16

    iget-object v1, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->x:[F

    aget v4, v1, v17

    iget-object v1, v9, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->y:[F

    aget v5, v1, v17

    iget-object v6, v0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->whitePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v2, v10

    const/high16 v10, 0x3f800000  # 1.0f

    const/4 v13, 0x1

    goto/16 :goto_70
.end method

.method private scheduleRedraw(J)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)V"
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->redrawPending:Z

    if-nez v0, :cond_20

    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->disposed:Z

    if-nez v0, :cond_20

    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->lifecyclePaused:Z

    if-nez v0, :cond_20

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->redrawPending:Z

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->redraw:Ljava/lang/Runnable;

    const-wide/16 v1, 0x10

    invoke-static {v1, v2, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    invoke-virtual {p0, v0, p1, p2}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result p1

    if-nez p1, :cond_20

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->redrawPending:Z

    :cond_20
    return-void
.end method

.method private withAlpha(II)I
    .registers 5

    const/4 v0, 0x0

    const/16 v1, 0xff

    invoke-static {p2, v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->access$1000088(III)I

    move-result p2

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    invoke-static {p2, v0, v1, p1}, Landroid/graphics/Color;->argb(IIII)I

    move-result p1

    return p1
.end method


# virtual methods
.method public dispose()V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->disposed:Z

    if-eqz v0, :cond_7

    monitor-exit p0

    return-void

    :cond_7
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->disposed:Z

    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->lifecyclePaused:Z

    iput v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->lifecycleAction:I
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_18

    monitor-exit p0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->redrawPending:Z

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->redraw:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void

    :catchall_18
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->disposed:Z

    if-nez v0, :cond_49

    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->lifecyclePaused:Z

    if-nez v0, :cond_49

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    nop

    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    monitor-enter v2

    nop

    const/4 v3, 0x0

    :goto_15
    :try_start_15
    iget-object v4, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v4, v4, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    array-length v4, v4

    if-lt v3, v4, :cond_38

    invoke-direct {p0, p1, v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->drawTrails(Landroid/graphics/Canvas;J)V

    invoke-direct {p0, p1, v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->drawRings(Landroid/graphics/Canvas;J)V

    invoke-direct {p0, p1, v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->drawParticles(Landroid/graphics/Canvas;J)V

    iget-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    invoke-virtual {p1, v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->active(J)Z

    move-result p1
    :try_end_2b
    .catchall {:try_start_15 .. :try_end_2b} :catchall_46

    monitor-exit v2

    if-eqz p1, :cond_37

    iget-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    invoke-virtual {p1, v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->recommendedFrameDelay(J)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->scheduleRedraw(J)V

    :cond_37
    return-void

    :cond_38
    :try_start_38
    iget-object v4, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v5, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iget-object v5, v5, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    aget-object v5, v5, v3

    invoke-static {v4, v5, v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->access$1000062(Lcom/ridhoae303/touchfx/TouchEvent$EffectState;Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;J)V
    :try_end_43
    .catchall {:try_start_38 .. :try_end_43} :catchall_46

    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    :catchall_46
    move-exception p1

    monitor-exit v2

    throw p1

    :cond_49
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
    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->disposed:Z

    if-nez v0, :cond_21

    iget v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->lifecycleAction:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_21

    iput v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->lifecycleAction:I

    iput-boolean v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->lifecyclePaused:Z
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_23

    monitor-exit p0

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->redraw:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->redrawPending:Z

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->cancelActivePointers(J)V

    return-void

    :cond_21
    :try_start_21
    monitor-exit p0
    :try_end_22
    .catchall {:try_start_21 .. :try_end_22} :catchall_23

    return-void

    :catchall_23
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
    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->disposed:Z

    if-nez v0, :cond_14

    iget v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->lifecycleAction:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_14

    iput v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->lifecycleAction:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->lifecyclePaused:Z
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_16

    monitor-exit p0

    invoke-virtual {p0}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->wake()V

    return-void

    :cond_14
    :try_start_14
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_16

    return-void

    :catchall_16
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public wake()V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->disposed:Z

    if-nez v0, :cond_17

    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->lifecyclePaused:Z

    if-nez v0, :cond_17

    iget-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->redrawPending:Z

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->redraw:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->redrawPending:Z

    :cond_14
    invoke-virtual {p0}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->invalidate()V

    :cond_17
    return-void
.end method
