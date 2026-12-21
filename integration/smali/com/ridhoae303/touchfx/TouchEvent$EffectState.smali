.class final Lcom/ridhoae303/touchfx/TouchEvent$EffectState;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ridhoae303/touchfx/TouchEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x3a
    name = "EffectState"
.end annotation


# static fields
.field private static final ACTION_CANCEL_VALUE:I = 0x3

.field private static final ACTION_DOWN_VALUE:I = 0x0

.field private static final ACTION_MOVE_VALUE:I = 0x2

.field private static final ACTION_POINTER_DOWN_VALUE:I = 0x5

.field private static final ACTION_POINTER_UP_VALUE:I = 0x6

.field private static final ACTION_UP_VALUE:I = 0x1

.field private static final BUBBLE_SPACING_DP:F = 22.0f

.field private static final COLOR_CHECK_INTERVAL_MS:F = 220.0f

.field private static final COLOR_TRANSITION_MS:F = 455.0f

.field private static final GLOW_SPACING_DP:F = 66.0f

.field static final MAX_ACTIVE_BUBBLES:I = 0x18

.field static final MAX_PARTICLES:I = 0xa0

.field static final MAX_RINGS:I = 0x20

.field static final MAX_TRAIL_LENGTH_DP:F = 76.0f

.field static final MAX_TRAIL_POINTS:I = 0x60

.field static final MAX_TRAIL_TRACKS:I = 0x20

.field private static final MIN_INPUT_DISTANCE_DP:F = 0.8f

.field private static final RAINBOW_COLORS:[I

.field static final RELEASE_FADE_MS:J = 0x1d6L

.field static final RING_LIFE_MS:J = 0x320L

.field private static final SMOKE_SPACING_DP:F = 48.0f

.field static final TAP_CLASSIC_PULSE:I = 0x0

.field static final TAP_ORBIT_HALO:I = 0x3

.field static final TAP_PRISM_SWEEP:I = 0x2

.field static final TAP_SIZE_SCALE:F = 0.8f

.field static final TAP_TRIPLE_ECHO:I = 0x4

.field static final TAP_TWIN_RIPPLE:I = 0x1

.field static final TAP_VARIANT_COUNT:I = 0x5

.field private static final TRAIL_SAMPLE_STEP_DP:F = 3.2f


# instance fields
.field final density:F

.field private lastInputEventTime:J

.field private lastTapVariant:I

.field final normalX:[F

.field final normalY:[F

.field particleWrite:I

.field final particles:[Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;

.field final ringColor:[I

.field final ringPhase:[F

.field final ringStart:[J

.field final ringVariant:[I

.field ringWrite:I

.field final ringX:[F

.field final ringY:[F

.field seed:I

.field final tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

.field final trailWidth:F


# direct methods
.method static final constructor <clinit>()V
    .registers 27

    const/16 v0, 0xff

    const/16 v1, 0x50

    invoke-static {v0, v1, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    const/16 v3, 0x78

    const/16 v4, 0x5a

    invoke-static {v0, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    const/16 v6, 0xa0

    invoke-static {v0, v6, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    const/16 v8, 0xc8

    move v9, v5

    invoke-static {v0, v8, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    const/16 v10, 0xe6

    invoke-static {v0, v10, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    const/16 v11, 0xb4

    move v12, v7

    invoke-static {v11, v0, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    const/16 v13, 0x8c

    invoke-static {v3, v0, v13}, Landroid/graphics/Color;->rgb(III)I

    move-result v14

    move v15, v9

    invoke-static {v1, v0, v11}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    const/16 v8, 0xdc

    move/from16 v17, v10

    invoke-static {v1, v0, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    invoke-static {v1, v8, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v18

    invoke-static {v1, v11, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    const/16 v6, 0x64

    invoke-static {v6, v13, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v20

    move/from16 v21, v14

    invoke-static {v3, v3, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v14

    const/16 v13, 0x96

    invoke-static {v13, v6, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v13

    const/16 v23, 0xc8

    invoke-static {v11, v4, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v16

    const/16 v3, 0xd2

    invoke-static {v3, v4, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-static {v0, v4, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-static {v0, v6, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    const/16 v8, 0x78

    invoke-static {v0, v8, v11}, Landroid/graphics/Color;->rgb(III)I

    move-result v8

    move/from16 v24, v1

    move/from16 v19, v2

    const/16 v1, 0xa0

    const/16 v2, 0x8c

    invoke-static {v0, v2, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    move/from16 v2, v23

    invoke-static {v0, v11, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v22

    const/16 v2, 0xf0

    move/from16 v23, v1

    const/16 v1, 0xdc

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v25

    invoke-static {v11, v2, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-static {v1, v11, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-static {v0, v0, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v26

    move/from16 v11, v18

    move/from16 v18, v4

    move v4, v12

    move/from16 v12, v24

    move/from16 v24, v2

    move/from16 v2, v19

    move/from16 v19, v6

    move/from16 v6, v17

    move/from16 v17, v3

    move v3, v15

    move v15, v13

    move/from16 v13, v20

    move/from16 v20, v8

    move/from16 v8, v21

    move/from16 v21, v23

    move/from16 v23, v25

    move/from16 v25, v1

    filled-new-array/range {v2 .. v26}, [I

    move-result-object v0

    sput-object v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->RAINBOW_COLORS:[I

    return-void
.end method

.method constructor <init>(F)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x20

    new-array v1, v0, [Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    iput-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    const/16 v1, 0x60

    new-array v2, v1, [F

    iput-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->normalX:[F

    new-array v1, v1, [F

    iput-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->normalY:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringColor:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringVariant:[I

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringPhase:[F

    new-array v0, v0, [J

    iput-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringStart:[J

    const/4 v0, -0x1

    iput v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->lastTapVariant:I

    const/16 v0, 0xa0

    new-array v0, v0, [Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;

    iput-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->particles:[Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;

    const v0, 0x51f15e

    iput v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->seed:I

    invoke-static {p1}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_4b

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_4b

    const/high16 v0, 0x3f400000  # 0.75f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    goto :goto_4d

    :cond_4b
    const/high16 p1, 0x3f800000  # 1.0f

    :goto_4d
    iput p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    iget p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v0, 0x40a00000  # 5.0f

    mul-float/2addr p1, v0

    iput p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->trailWidth:F

    nop

    const/4 p1, 0x0

    move v0, p1

    :goto_59
    iget-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    array-length v1, v1

    if-lt v0, v1, :cond_71

    nop

    :goto_5f
    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->particles:[Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;

    array-length v0, v0

    if-lt p1, v0, :cond_65

    return-void

    :cond_65
    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->particles:[Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;

    new-instance v1, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;

    invoke-direct {v1}, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;-><init>()V

    aput-object v1, v0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_5f

    :cond_71
    iget-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    new-instance v2, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    invoke-direct {v2}, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;-><init>()V

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_59
.end method

.method static synthetic access$1000062(Lcom/ridhoae303/touchfx/TouchEvent$EffectState;Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;J)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->updateTrackColor(Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;J)V

    return-void
.end method

.method static synthetic access$1000068(F)F
    .registers 1

    invoke-static {p0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->easeOutCubic(F)F

    move-result p0

    return p0
.end method

.method static synthetic access$1000074(Lcom/ridhoae303/touchfx/TouchEvent$EffectState;FFIJ)V
    .registers 6

    invoke-direct/range {p0 .. p5}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->spawnBubblePop(FFIJ)V

    return-void
.end method

.method static synthetic access$1000080(Lcom/ridhoae303/touchfx/TouchEvent$EffectState;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->findPaletteIndex(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$1000086(FFF)F
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->clamp(FFF)F

    move-result p0

    return p0
.end method

.method static synthetic access$1000088(III)I
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->clampInt(III)I

    move-result p0

    return p0
.end method

.method static synthetic access$L1000036()[I
    .registers 1

    sget-object v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->RAINBOW_COLORS:[I

    return-object v0
.end method

.method static synthetic access$S1000036([I)V
    .registers 1

    sput-object p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->RAINBOW_COLORS:[I

    return-void
.end method

.method private addTrailPoint(Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;FFJ)V
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;",
            "FFJ)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    if-eqz v6, :cond_f9

    invoke-static/range {p2 .. p2}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->isFinite(F)Z

    move-result v1

    if-eqz v1, :cond_f9

    invoke-static/range {p3 .. p3}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->isFinite(F)Z

    move-result v1

    if-eqz v1, :cond_f9

    nop

    nop

    nop

    iget v1, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->count:I

    if-lez v1, :cond_b9

    iget v1, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleX:F

    sub-float v1, p2, v1

    iget v2, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleY:F

    sub-float v2, p3, v2

    mul-float/2addr v1, v1

    mul-float/2addr v2, v2

    add-float/2addr v1, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    double-to-float v1, v1

    iget v2, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pathDistance:F

    add-float/2addr v2, v1

    iput v2, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pathDistance:F

    iget v2, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->bubbleDistance:F

    add-float/2addr v2, v1

    iput v2, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->bubbleDistance:F

    iget v2, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->smokeDistance:F

    add-float/2addr v2, v1

    iput v2, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->smokeDistance:F

    iget v2, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->glowDistance:F

    add-float/2addr v2, v1

    iput v2, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->glowDistance:F

    iget v1, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->bubbleDistance:F

    iget v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v3, 0x41b00000  # 22.0f

    mul-float/2addr v2, v3

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_5c

    iget v1, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->bubbleDistance:F

    iget v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    mul-float/2addr v2, v3

    rem-float/2addr v1, v2

    iput v1, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->bubbleDistance:F

    iget v3, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->currentColor:I

    move/from16 v1, p2

    move/from16 v2, p3

    move-wide/from16 v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->spawnTouchBubble(FFIJ)V

    :cond_5c
    iget v1, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->smokeDistance:F

    iget v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v3, 0x42400000  # 48.0f

    mul-float/2addr v2, v3

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_7a

    iget v1, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->smokeDistance:F

    iget v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    mul-float/2addr v2, v3

    rem-float/2addr v1, v2

    iput v1, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->smokeDistance:F

    iget v3, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->currentColor:I

    move/from16 v1, p2

    move/from16 v2, p3

    move-wide/from16 v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->spawnMovingSmoke(FFIJ)V

    :cond_7a
    iget v1, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->glowDistance:F

    iget v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v3, 0x42840000  # 66.0f

    mul-float/2addr v2, v3

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_b2

    iget v1, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->glowDistance:F

    iget v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    mul-float/2addr v2, v3

    rem-float/2addr v1, v2

    iput v1, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->glowDistance:F

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    neg-float v1, v1

    const/high16 v2, 0x40000000  # 2.0f

    mul-float v5, v1, v2

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v2, 0x40400000  # 3.0f

    mul-float/2addr v1, v2

    iget v7, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->currentColor:I

    const/4 v12, 0x0

    const/4 v13, 0x0

    move v6, v1

    const/4 v1, 0x3

    const/4 v4, 0x0

    const/16 v8, 0x4b

    const-wide/16 v9, 0x1ae

    const/4 v11, 0x0

    move/from16 v2, p2

    move/from16 v3, p3

    move-wide/from16 v14, p4

    invoke-direct/range {v0 .. v15}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->spawnParticle(IFFFFFIIJFFFJ)V

    move v1, v2

    move v2, v3

    move-wide v4, v14

    goto :goto_bf

    :cond_b2
    move/from16 v1, p2

    move/from16 v2, p3

    move-wide/from16 v4, p4

    goto :goto_bf

    :cond_b9
    move/from16 v1, p2

    move/from16 v2, p3

    move-wide/from16 v4, p4

    :goto_bf
    move-object/from16 v6, p1

    iget v0, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->count:I

    const/16 v3, 0x60

    if-ne v0, v3, :cond_d4

    iget v0, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->start:I

    add-int/lit8 v0, v0, 0x1

    rem-int/2addr v0, v3

    iput v0, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->start:I

    iget v0, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->count:I

    add-int/lit8 v0, v0, -0x1

    iput v0, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->count:I

    :cond_d4
    iget v0, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->start:I

    iget v7, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->count:I

    add-int/2addr v0, v7

    rem-int/2addr v0, v3

    iget-object v3, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->x:[F

    aput v1, v3, v0

    iget-object v3, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->y:[F

    aput v2, v3, v0

    iget-object v3, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->time:[J

    aput-wide v4, v3, v0

    iget-object v3, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->distanceAt:[F

    iget v7, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pathDistance:F

    aput v7, v3, v0

    iput v1, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleX:F

    iput v2, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleY:F

    iput-wide v4, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleTime:J

    iget v0, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->count:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v6, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->count:I

    return-void

    :cond_f9
    return-void
.end method

.method private allocateParticle(J)I
    .registers 11

    nop

    const/4 v0, 0x0

    move v1, v0

    :goto_3
    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->particles:[Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;

    array-length v2, v2

    if-lt v1, v2, :cond_32

    nop

    nop

    const-wide p1, 0x7fffffffffffffffL

    move v1, v0

    :goto_10
    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->particles:[Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;

    array-length v2, v2

    if-lt v0, v2, :cond_1e

    add-int/lit8 p1, v1, 0x1

    iget-object p2, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->particles:[Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;

    array-length p2, p2

    rem-int/2addr p1, p2

    iput p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->particleWrite:I

    return v1

    :cond_1e
    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->particles:[Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;

    aget-object v2, v2, v0

    iget-wide v2, v2, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->startTime:J

    cmp-long v2, v2, p1

    if-gez v2, :cond_2f

    iget-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->particles:[Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;

    aget-object p1, p1, v0

    iget-wide p1, p1, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->startTime:J

    move v1, v0

    :cond_2f
    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    :cond_32
    iget v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->particleWrite:I

    add-int/2addr v2, v1

    iget-object v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->particles:[Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;

    array-length v3, v3

    rem-int/2addr v2, v3

    iget-object v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->particles:[Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;

    aget-object v3, v3, v2

    iget-boolean v4, v3, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->active:Z

    if-eqz v4, :cond_4e

    iget-wide v4, v3, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->startTime:J

    sub-long v4, p1, v4

    iget-wide v6, v3, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->lifeTime:J

    cmp-long v3, v4, v6

    if-gez v3, :cond_4e

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_4e
    add-int/lit8 p1, v2, 0x1

    iget-object p2, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->particles:[Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;

    array-length p2, p2

    rem-int/2addr p1, p2

    iput p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->particleWrite:I

    return v2
.end method

.method private allocateTrack()I
    .registers 10

    nop

    const/4 v0, 0x0

    move v1, v0

    :goto_3
    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    array-length v2, v2

    if-lt v1, v2, :cond_33

    nop

    nop

    const/4 v1, -0x1

    const-wide v2, 0x7fffffffffffffffL

    :goto_10
    iget-object v4, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    array-length v4, v4

    if-lt v0, v4, :cond_16

    return v1

    :cond_16
    iget-object v4, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    aget-object v4, v4, v0

    iget-boolean v5, v4, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pointerDown:Z

    if-nez v5, :cond_30

    iget-wide v5, v4, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->releaseTime:J

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-lez v5, :cond_30

    iget-wide v5, v4, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->releaseTime:J

    cmp-long v5, v5, v2

    if-gez v5, :cond_30

    iget-wide v1, v4, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->releaseTime:J

    move-wide v2, v1

    move v1, v0

    :cond_30
    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    :cond_33
    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    aget-object v2, v2, v1

    iget-boolean v2, v2, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pointerDown:Z

    if-nez v2, :cond_44

    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    aget-object v2, v2, v1

    iget v2, v2, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->count:I

    if-nez v2, :cond_44

    return v1

    :cond_44
    add-int/lit8 v1, v1, 0x1

    goto :goto_3
.end method

.method private appendArc(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFFFFIFI)V
    .registers 38
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;",
            "FFFFFFIFI)V"
        }
    .end annotation

    move/from16 v0, p10

    const v1, 0x3a83126f  # 0.001f

    cmpl-float v1, p7, v1

    if-lez v1, :cond_96

    if-lez v0, :cond_96

    const/high16 v1, 0x3f000000  # 0.5f

    mul-float v1, v1, p5

    sub-float v2, p4, v1

    const/high16 v3, 0x3f800000  # 1.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    add-float v1, p4, v1

    int-to-float v3, v0

    div-float v3, p7, v3

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    double-to-float v5, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    move/from16 v4, p6

    float-to-double v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v4, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    nop

    const/4 v7, 0x0

    :goto_36
    if-lt v7, v0, :cond_39

    return-void

    :cond_39
    mul-float v8, v4, v5

    mul-float v9, v6, v3

    sub-float/2addr v8, v9

    mul-float v9, v6, v5

    mul-float v10, v4, v3

    add-float/2addr v9, v10

    mul-float v10, v4, v1

    add-float v12, p2, v10

    mul-float v10, v6, v1

    add-float v13, p3, v10

    mul-float/2addr v4, v2

    add-float v16, p2, v4

    mul-float/2addr v6, v2

    add-float v17, p3, v6

    mul-float v4, v8, v1

    add-float v15, p2, v4

    mul-float v4, v9, v1

    add-float v21, p3, v4

    move/from16 v18, p8

    move/from16 v19, p9

    move/from16 v22, p8

    move/from16 v23, p9

    move-object/from16 v11, p1

    move/from16 v14, p8

    move/from16 v20, v15

    move/from16 v15, p9

    invoke-virtual/range {v11 .. v23}, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->triangle(FFIFFFIFFFIF)V

    move/from16 v15, v20

    mul-float v4, v8, v2

    add-float v23, p2, v4

    mul-float v4, v9, v2

    add-float v24, p3, v4

    move/from16 v4, v21

    move/from16 v21, p8

    move/from16 v22, p9

    move/from16 v25, p8

    move/from16 v26, p9

    move-object/from16 v14, p1

    move/from16 v18, p9

    move/from16 v19, v16

    move/from16 v20, v17

    move/from16 v17, p8

    move/from16 v16, v4

    invoke-virtual/range {v14 .. v26}, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->triangle(FFIFFFIFFFIF)V

    nop

    nop

    add-int/lit8 v7, v7, 0x1

    move v4, v8

    move v6, v9

    goto :goto_36

    :cond_96
    return-void
.end method

.method private appendDisk(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFIF)V
    .registers 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;",
            "FFFIF)V"
        }
    .end annotation

    nop

    nop

    const-wide v0, 0x3fd41b2f80000000L  # 0.3141592741012573

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    nop

    nop

    const/4 v1, -0x1

    const v3, 0x3e3851ec  # 0.18f

    move/from16 v11, p5

    invoke-static {v11, v1, v3}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->blendRgb(IIF)I

    move-result v7

    nop

    const/high16 v1, 0x3f800000  # 1.0f

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_22
    const/16 v5, 0x14

    if-lt v4, v5, :cond_27

    return-void

    :cond_27
    mul-float v5, v1, v2

    mul-float v6, v3, v0

    sub-float v17, v5, v6

    mul-float v5, v3, v2

    mul-float v6, v1, v0

    add-float v18, v5, v6

    mul-float v1, v1, p4

    add-float v9, p2, v1

    mul-float v3, v3, p4

    add-float v10, p3, v3

    const v1, 0x3c75c28f  # 0.015f

    mul-float v12, p6, v1

    mul-float v1, v17, p4

    add-float v13, p2, v1

    mul-float v1, v18, p4

    add-float v14, p3, v1

    move/from16 v15, p5

    move/from16 v16, v12

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v8, p6

    move v1, v4

    move-object/from16 v4, p1

    invoke-virtual/range {v4 .. v16}, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->triangle(FFIFFFIFFFIF)V

    nop

    nop

    add-int/lit8 v4, v1, 0x1

    move/from16 v11, p5

    move/from16 v1, v17

    move/from16 v3, v18

    goto :goto_22
.end method

.method private appendParticles(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;J)V
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;",
            "J)V"
        }
    .end annotation

    move-object/from16 v0, p0

    const/4 v11, 0x0

    move v12, v11

    :goto_4
    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->particles:[Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;

    array-length v1, v1

    if-lt v12, v1, :cond_a

    return-void

    :cond_a
    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->particles:[Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;

    aget-object v7, v1, v12

    iget-boolean v1, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->active:Z

    if-nez v1, :cond_14

    goto/16 :goto_1ad

    :cond_14
    iget-wide v1, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->startTime:J

    sub-long v1, p2, v1

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-gez v3, :cond_20

    goto/16 :goto_1ad

    :cond_20
    iget-wide v3, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->lifeTime:J

    cmp-long v3, v1, v3

    const/high16 v4, 0x447a0000  # 1000.0f

    const/4 v5, 0x1

    if-ltz v3, :cond_74

    iget v3, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->type:I

    if-ne v3, v5, :cond_3f

    iget-wide v8, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->lifeTime:J

    const-wide/16 v13, 0x258

    cmp-long v3, v8, v13

    if-lez v3, :cond_3f

    iget-wide v8, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->lifeTime:J

    sub-long/2addr v1, v8

    const-wide/16 v8, 0x78

    cmp-long v1, v1, v8

    if-gtz v1, :cond_3f

    goto :goto_40

    :cond_3f
    move v5, v11

    :goto_40
    iget-wide v1, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->lifeTime:J

    long-to-float v1, v1

    div-float/2addr v1, v4

    iget v2, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->x:F

    iget v3, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->vx:F

    mul-float/2addr v3, v1

    add-float/2addr v2, v3

    iget v3, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->y:F

    iget v4, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->vy:F

    mul-float/2addr v4, v1

    add-float/2addr v3, v4

    if-eqz v5, :cond_64

    iget v4, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->wobbleFrequency:F

    mul-float/2addr v1, v4

    iget v4, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->phase:F

    add-float/2addr v1, v4

    float-to-double v8, v1

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v1, v8

    iget v4, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->wobbleAmplitude:F

    mul-float/2addr v1, v4

    add-float/2addr v2, v1

    move v1, v2

    goto :goto_65

    :cond_64
    move v1, v2

    :goto_65
    move v2, v3

    iget v3, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->color:I

    invoke-virtual {v7}, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->clear()V

    if-eqz v5, :cond_72

    move-wide/from16 v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->spawnBubblePop(FFIJ)V

    :cond_72
    goto/16 :goto_1ad

    :cond_74
    long-to-float v1, v1

    iget-wide v2, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->lifeTime:J

    long-to-float v2, v2

    div-float v2, v1, v2

    div-float/2addr v1, v4

    const/high16 v3, 0x3f800000  # 1.0f

    sub-float v4, v3, v2

    iget v6, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->type:I

    const/4 v8, 0x2

    if-eq v6, v8, :cond_85

    mul-float/2addr v4, v4

    :cond_85
    iget v6, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->alpha:I

    int-to-float v6, v6

    const/high16 v9, 0x437f0000  # 255.0f

    div-float/2addr v6, v9

    mul-float v13, v6, v4

    iget v4, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->x:F

    iget v6, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->vx:F

    mul-float/2addr v6, v1

    add-float/2addr v4, v6

    iget v6, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->y:F

    iget v9, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->vy:F

    mul-float/2addr v9, v1

    add-float/2addr v6, v9

    iget v9, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->type:I

    if-ne v9, v8, :cond_bb

    const/high16 v4, -0x3fc00000  # -3.0f

    mul-float/2addr v4, v1

    float-to-double v9, v4

    invoke-static {v9, v10}, Ljava/lang/Math;->exp(D)D

    move-result-wide v9

    double-to-float v4, v9

    sub-float v4, v3, v4

    const/high16 v6, 0x40400000  # 3.0f

    div-float/2addr v4, v6

    iget v6, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->x:F

    iget v9, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->vx:F

    mul-float/2addr v9, v4

    add-float/2addr v6, v9

    iget v9, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->y:F

    iget v10, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->vy:F

    mul-float/2addr v10, v4

    add-float v4, v9, v10

    move v15, v6

    move v6, v4

    move v4, v15

    :cond_bb
    iget v9, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->type:I

    const v14, 0x3f333333  # 0.7f

    const v10, 0x3f3851ec  # 0.72f

    if-ne v9, v5, :cond_11f

    iget v3, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->wobbleFrequency:F

    mul-float/2addr v1, v3

    iget v3, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->phase:F

    add-float/2addr v1, v3

    float-to-double v8, v1

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v1, v8

    iget v3, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->wobbleAmplitude:F

    mul-float/2addr v1, v3

    add-float/2addr v4, v1

    iget v1, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->size:F

    const/high16 v3, 0x40c00000  # 6.0f

    mul-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const v3, 0x3da3d70a  # 0.08f

    mul-float/2addr v2, v3

    const v3, 0x3f6b851f  # 0.92f

    add-float/2addr v2, v3

    mul-float/2addr v1, v2

    iget v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    mul-float v5, v2, v10

    iget v8, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->color:I

    mul-float v9, v13, v10

    const/16 v10, 0xc

    move v3, v6

    const/4 v6, 0x0

    const v7, 0x40c90fdb

    move v2, v4

    move v4, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v10}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendArc(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFFFFIFI)V

    move v6, v3

    const v1, 0x3e99999a  # 0.3f

    mul-float/2addr v1, v4

    sub-float/2addr v2, v1

    sub-float v3, v6, v1

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const v5, 0x3ec28f5c  # 0.38f

    mul-float/2addr v1, v5

    const v5, 0x3e428f5c  # 0.19f

    mul-float/2addr v4, v5

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const/4 v5, -0x1

    mul-float v6, v13, v14

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendDisk(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFIF)V

    goto/16 :goto_1ad

    :cond_11f
    iget v0, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->type:I

    const v9, 0x3e23d70a  # 0.16f

    if-ne v0, v8, :cond_14f

    iget v0, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->size:F

    const v1, 0x3f733333  # 0.95f

    mul-float/2addr v2, v1

    const/high16 v1, 0x3f400000  # 0.75f

    add-float/2addr v2, v1

    mul-float/2addr v0, v2

    iget v5, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->color:I

    const v1, 0x3e6b851f  # 0.23f

    mul-float/2addr v1, v13

    move v2, v4

    move v3, v6

    move v4, v0

    move v6, v1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendDisk(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFIF)V

    const v0, 0x3f051eb8  # 0.52f

    mul-float/2addr v4, v0

    iget v5, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->color:I

    mul-float v6, v13, v9

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendDisk(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFIF)V

    goto :goto_1ad

    :cond_14f
    move v1, v2

    move v2, v4

    iget v0, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->type:I

    const/4 v4, 0x3

    const v8, 0x3ef5c28f  # 0.48f

    if-ne v0, v4, :cond_183

    iget v0, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->size:F

    mul-float/2addr v1, v14

    add-float/2addr v1, v3

    mul-float v4, v0, v1

    iget v5, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->color:I

    mul-float/2addr v9, v13

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v6

    move v6, v9

    invoke-direct/range {v0 .. v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendDisk(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFIF)V

    mul-float/2addr v4, v10

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const v5, 0x3f59999a  # 0.85f

    mul-float/2addr v5, v1

    move v6, v8

    iget v8, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->color:I

    mul-float v9, v13, v6

    const/16 v10, 0xc

    const/4 v6, 0x0

    const v7, 0x40c90fdb

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v10}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendArc(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFFFFIFI)V

    goto :goto_1ad

    :cond_183
    move v0, v3

    move v3, v6

    move v6, v8

    iget v4, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->type:I

    const/4 v5, 0x4

    if-ne v4, v5, :cond_1ad

    iget v4, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->size:F

    const v5, 0x3eb33333  # 0.35f

    mul-float/2addr v1, v5

    sub-float/2addr v0, v1

    mul-float/2addr v4, v0

    iget v5, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->color:I

    mul-float/2addr v6, v13

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendDisk(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFIF)V

    const v0, 0x3ed70a3d  # 0.42f

    mul-float/2addr v4, v0

    iget v5, v7, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->secondaryColor:I

    const v0, 0x3f3d70a4  # 0.74f

    mul-float v6, v13, v0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendDisk(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFIF)V

    :cond_1ad
    :goto_1ad
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v0, p0

    goto/16 :goto_4
.end method

.method private appendRings(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;J)V
    .registers 37
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;",
            "J)V"
        }
    .end annotation

    move-object/from16 v0, p0

    const/4 v11, 0x0

    move v12, v11

    :goto_4
    const/16 v1, 0x20

    if-lt v12, v1, :cond_9

    return-void

    :cond_9
    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringStart:[J

    aget-wide v2, v1, v12

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-gtz v1, :cond_15

    goto/16 :goto_3e1

    :cond_15
    sub-long v2, p2, v2

    long-to-float v1, v2

    const/high16 v2, 0x44480000  # 800.0f

    div-float v13, v1, v2

    const/4 v14, 0x0

    cmpl-float v1, v13, v14

    if-ltz v1, :cond_3e0

    const/high16 v15, 0x3f800000  # 1.0f

    cmpl-float v1, v13, v15

    if-gez v1, :cond_3e0

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringVariant:[I

    aget v1, v1, v12

    iget-object v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringColor:[I

    aget v8, v2, v12

    sget-object v2, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->RAINBOW_COLORS:[I

    invoke-direct {v0, v8}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->findPaletteIndex(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x5

    sget-object v4, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->RAINBOW_COLORS:[I

    array-length v4, v4

    rem-int/2addr v3, v4

    aget v16, v2, v3

    iget-object v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringPhase:[F

    aget v17, v2, v12

    sub-float v18, v15, v13

    const v19, 0x3e3851ec  # 0.18f

    mul-float v2, v13, v19

    sub-float v2, v15, v2

    mul-float v20, v18, v2

    invoke-static {v13}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->easeOutCubic(F)F

    move-result v3

    iget-object v4, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v4, v4, v12

    iget-object v5, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v5, v5, v12

    const v6, 0x3f4ccccd  # 0.8f

    move-object/from16 v7, p1

    invoke-virtual {v7, v4, v5, v6}, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->setPositionScale(FFF)V

    const v21, 0x3f8ccccd  # 1.1f

    const/high16 v22, 0x41600000  # 14.0f

    const v4, 0x3f6b851f  # 0.92f

    const v23, 0x3e4ccccd  # 0.2f

    const v24, 0x3df5c28f  # 0.12f

    const v25, 0x40c90fdb

    const/4 v5, 0x1

    const v26, 0x3f3851ec  # 0.72f

    if-ne v1, v5, :cond_121

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v2, 0x42780000  # 62.0f

    mul-float/2addr v3, v2

    const/high16 v2, 0x41300000  # 11.0f

    add-float/2addr v3, v2

    mul-float/2addr v1, v3

    iget v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const v3, 0x402ccccd  # 2.7f

    mul-float v5, v13, v15

    sub-float/2addr v3, v5

    mul-float v5, v2, v3

    iget-object v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v2, v2, v12

    iget-object v3, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v3, v3, v12

    const v6, 0x3fb33333  # 1.4f

    mul-float/2addr v6, v13

    sub-float v6, v17, v6

    mul-float v9, v13, v24

    sub-float v9, v15, v9

    mul-float v9, v9, v25

    mul-float v20, v20, v4

    const/16 v10, 0x20

    move v4, v1

    move-object v1, v7

    move v7, v9

    move/from16 v9, v20

    invoke-direct/range {v0 .. v10}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendArc(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFFFFIFI)V

    const v1, 0x3e051eb8  # 0.13f

    sub-float v2, v13, v1

    const v3, 0x3f5eb852  # 0.87f

    div-float/2addr v2, v3

    invoke-static {v2, v14, v15}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->clamp(FFF)F

    move-result v2

    cmpl-float v1, v13, v1

    if-ltz v1, :cond_fd

    sub-float v1, v15, v2

    mul-float v24, v24, v2

    sub-float v3, v15, v24

    mul-float/2addr v1, v3

    iget v3, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v4, 0x42600000  # 56.0f

    invoke-static {v2}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->easeOutCubic(F)F

    move-result v6

    mul-float/2addr v6, v4

    const/high16 v4, 0x41000000  # 8.0f

    add-float/2addr v6, v4

    mul-float v4, v3, v6

    iget-object v3, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v3, v3, v12

    iget-object v6, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v6, v6, v12

    mul-float v5, v5, v26

    const v7, 0x3fd9999a  # 1.7f

    add-float v17, v17, v7

    mul-float v21, v21, v2

    add-float v17, v17, v21

    const v7, 0x3e23d70a  # 0.16f

    mul-float/2addr v2, v7

    sub-float v2, v15, v2

    mul-float v7, v2, v25

    const v2, 0x3f1eb852  # 0.62f

    mul-float v9, v1, v2

    const/16 v10, 0x1c

    move-object/from16 v1, p1

    move v2, v3

    move v3, v6

    move/from16 v8, v16

    move/from16 v6, v17

    invoke-direct/range {v0 .. v10}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendArc(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFFFFIFI)V

    :cond_fd
    cmpg-float v1, v13, v23

    if-gez v1, :cond_11f

    div-float v13, v13, v23

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v2, v1, v12

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v3, v1, v12

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v4, 0x40c00000  # 6.0f

    mul-float v22, v22, v13

    add-float v22, v22, v4

    mul-float v4, v1, v22

    sub-float/2addr v15, v13

    mul-float/2addr v15, v15

    mul-float v6, v15, v26

    const/4 v5, -0x1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendDisk(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFIF)V

    :cond_11f
    goto/16 :goto_3dc

    :cond_121
    const/4 v7, 0x2

    const/high16 v27, 0x40e00000  # 7.0f

    const v28, 0x3f47ae14  # 0.78f

    const v29, 0x3f428f5c  # 0.76f

    if-ne v1, v7, :cond_1de

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v4, 0x426c0000  # 59.0f

    mul-float/2addr v3, v4

    add-float v3, v3, v22

    mul-float v4, v1, v3

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const v3, 0x3faccccd  # 1.35f

    mul-float/2addr v3, v13

    const/high16 v5, 0x40400000  # 3.0f

    sub-float/2addr v5, v3

    mul-float/2addr v5, v1

    const v1, 0x4038fa1c

    mul-float v7, v2, v1

    mul-float v24, v24, v13

    sub-float v1, v15, v24

    const v2, 0x4004b36d

    mul-float v14, v1, v2

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v2, v1, v12

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v3, v1, v12

    const v1, 0x4099999a  # 4.8f

    mul-float/2addr v1, v13

    add-float v6, v17, v1

    const v1, 0x3f7ae148  # 0.98f

    mul-float v9, v20, v1

    const/16 v10, 0x1e

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v10}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendArc(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFFFFIFI)V

    move/from16 v18, v4

    move/from16 v21, v5

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v2, v1, v12

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v3, v1, v12

    mul-float v4, v18, v29

    mul-float v5, v21, v28

    const v1, 0x40166666  # 2.35f

    add-float v1, v17, v1

    const v6, 0x406ccccd  # 3.7f

    mul-float/2addr v6, v13

    sub-float v6, v1, v6

    mul-float v9, v20, v28

    const/16 v10, 0x16

    move-object/from16 v1, p1

    move v7, v14

    move/from16 v8, v16

    invoke-direct/range {v0 .. v10}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendArc(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFFFFIFI)V

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v2, v1, v12

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v3, v1, v12

    const v1, 0x3f8a3d71  # 1.08f

    mul-float v4, v18, v1

    const v1, 0x3ed70a3d  # 0.42f

    mul-float v5, v21, v1

    const v1, 0x40866666  # 4.2f

    add-float v17, v17, v1

    const v1, 0x400ccccd  # 2.2f

    mul-float/2addr v1, v13

    add-float v6, v17, v1

    const v1, 0x3f0a3d71  # 0.54f

    mul-float/2addr v7, v1

    const v1, 0x3ef5c28f  # 0.48f

    mul-float v9, v20, v1

    const/16 v10, 0xe

    const/4 v8, -0x1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v10}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendArc(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFFFFIFI)V

    cmpg-float v1, v13, v19

    if-gez v1, :cond_1dc

    div-float v13, v13, v19

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v2, v1, v12

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v3, v1, v12

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v4, 0x41200000  # 10.0f

    mul-float/2addr v4, v13

    add-float v4, v4, v27

    mul-float/2addr v4, v1

    sub-float/2addr v15, v13

    mul-float/2addr v15, v15

    mul-float v6, v15, v29

    const/4 v5, -0x1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendDisk(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFIF)V

    :cond_1dc
    goto/16 :goto_3dc

    :cond_1de
    const/4 v2, 0x3

    const/high16 v22, 0x40a00000  # 5.0f

    if-ne v1, v2, :cond_28e

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v2, 0x422c0000  # 43.0f

    mul-float/2addr v3, v2

    const/high16 v2, 0x41880000  # 17.0f

    add-float/2addr v3, v2

    mul-float v4, v1, v3

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v2, 0x3fa00000  # 1.25f

    mul-float/2addr v2, v13

    const v14, 0x404ccccd  # 3.2f

    sub-float v2, v14, v2

    mul-float v5, v1, v2

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v2, v1, v12

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v3, v1, v12

    const v1, 0x4019999a  # 2.4f

    mul-float/2addr v1, v13

    sub-float v1, v17, v1

    mul-float v9, v20, v29

    const/16 v10, 0x22

    const v7, 0x40c90fdb

    move v15, v6

    move v6, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v10}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendArc(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFFFFIFI)V

    move/from16 v21, v4

    move/from16 v19, v8

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v2, v1, v12

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v3, v1, v12

    const v1, 0x3f28f5c3  # 0.66f

    mul-float v4, v21, v1

    const v1, 0x3f333333  # 0.7f

    mul-float/2addr v5, v1

    mul-float/2addr v14, v13

    add-float v14, v17, v14

    add-float v6, v14, v15

    mul-float v9, v20, v26

    const/16 v10, 0x18

    const v7, 0x4094c92c

    move-object/from16 v1, p1

    move/from16 v8, v16

    invoke-direct/range {v0 .. v10}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendArc(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFFFFIFI)V

    move v6, v9

    const v1, 0x40a33333  # 5.1f

    mul-float/2addr v13, v1

    add-float v1, v17, v13

    mul-float v4, v21, v26

    iget-object v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v2, v2, v12

    float-to-double v7, v1

    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    double-to-float v1, v9

    mul-float/2addr v1, v4

    add-float/2addr v2, v1

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v1, v1, v12

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    double-to-float v3, v7

    mul-float/2addr v3, v4

    add-float/2addr v3, v1

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const v4, 0x3f99999a  # 1.2f

    mul-float v4, v4, v18

    const/high16 v5, 0x40000000  # 2.0f

    add-float/2addr v4, v5

    mul-float/2addr v4, v1

    const/4 v5, -0x1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendDisk(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFIF)V

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v2, v1, v12

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v3, v1, v12

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v4, 0x40800000  # 4.0f

    mul-float v18, v18, v4

    add-float v18, v18, v22

    mul-float v4, v1, v18

    const v1, 0x3e8f5c29  # 0.28f

    mul-float v6, v20, v1

    move-object/from16 v1, p1

    move/from16 v5, v19

    invoke-direct/range {v0 .. v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendDisk(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFIF)V

    goto/16 :goto_3dc

    :cond_28e
    move/from16 v18, v16

    move/from16 v16, v8

    const/4 v6, 0x4

    const/high16 v30, 0x40200000  # 2.5f

    if-ne v1, v6, :cond_332

    nop

    move v1, v11

    :goto_299
    if-lt v1, v2, :cond_2c0

    cmpg-float v1, v13, v19

    if-gez v1, :cond_2be

    div-float v13, v13, v19

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v2, v1, v12

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v3, v1, v12

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v4, 0x41400000  # 12.0f

    mul-float/2addr v4, v13

    add-float v4, v4, v22

    mul-float/2addr v4, v1

    sub-float/2addr v15, v13

    mul-float/2addr v15, v15

    const v1, 0x3f23d70a  # 0.64f

    mul-float v6, v15, v1

    const/4 v5, -0x1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendDisk(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFIF)V

    :cond_2be
    goto/16 :goto_3dc

    :cond_2c0
    int-to-float v3, v1

    const v4, 0x3dd70a3d  # 0.105f

    mul-float/2addr v4, v3

    cmpg-float v6, v13, v4

    if-gez v6, :cond_2d0

    move/from16 v20, v1

    move/from16 v31, v2

    move/from16 v32, v5

    goto :goto_32a

    :cond_2d0
    sub-float v6, v13, v4

    sub-float v4, v15, v4

    div-float/2addr v6, v4

    invoke-static {v6, v14, v15}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->clamp(FFF)F

    move-result v4

    iget v6, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v7, 0x42820000  # 65.0f

    invoke-static {v4}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->easeOutCubic(F)F

    move-result v8

    mul-float/2addr v8, v7

    const/high16 v7, 0x41100000  # 9.0f

    add-float/2addr v8, v7

    mul-float/2addr v6, v8

    sub-float v7, v15, v4

    const v8, 0x3da3d70a  # 0.08f

    mul-float/2addr v8, v4

    sub-float v8, v15, v8

    mul-float/2addr v7, v8

    if-ne v1, v5, :cond_2f4

    move/from16 v8, v18

    goto :goto_2f6

    :cond_2f4
    move/from16 v8, v16

    :goto_2f6
    iget-object v9, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v9, v9, v12

    iget-object v10, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v10, v10, v12

    iget v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    mul-float v20, v4, v15

    sub-float v20, v30, v20

    mul-float v2, v2, v20

    mul-float v20, v3, v26

    add-float v20, v17, v20

    mul-float v4, v4, v23

    sub-float v4, v15, v4

    mul-float v4, v4, v25

    mul-float v3, v3, v24

    sub-float v3, v29, v3

    mul-float/2addr v7, v3

    move v3, v10

    const/16 v10, 0x1a

    move/from16 v32, v5

    const/16 v31, 0x3

    move v5, v2

    move v2, v9

    move v9, v7

    move v7, v4

    move v4, v6

    move/from16 v6, v20

    move/from16 v20, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v10}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendArc(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFFFFIFI)V

    :goto_32a
    add-int/lit8 v1, v20, 0x1

    move/from16 v2, v31

    move/from16 v5, v32

    goto/16 :goto_299

    :cond_332
    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v2, 0x42840000  # 66.0f

    mul-float/2addr v3, v2

    const/high16 v2, 0x41700000  # 15.0f

    add-float/2addr v3, v2

    mul-float/2addr v1, v3

    iget v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const v3, 0x3f666666  # 0.9f

    mul-float/2addr v3, v13

    sub-float v30, v30, v3

    mul-float v5, v2, v30

    const/high16 v2, 0x3fe00000  # 1.75f

    mul-float/2addr v2, v13

    add-float v14, v17, v2

    const v2, 0x3f2e147b  # 0.68f

    mul-float/2addr v2, v13

    sub-float v2, v15, v2

    mul-float v7, v2, v25

    iget-object v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v2, v2, v12

    iget-object v3, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v3, v3, v12

    neg-float v6, v14

    mul-float v9, v20, v4

    const/16 v10, 0x22

    move v4, v1

    move/from16 v8, v16

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v10}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendArc(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFFFFIFI)V

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v2, v1, v12

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v3, v1, v12

    const v1, 0x3f30a3d7  # 0.69f

    mul-float/2addr v4, v1

    mul-float v5, v5, v26

    const v1, 0x3fcccccd  # 1.6f

    mul-float/2addr v1, v14

    add-float v6, v1, v21

    mul-float v7, v7, v28

    mul-float v9, v20, v29

    const/16 v10, 0x1e

    move-object/from16 v1, p1

    move/from16 v8, v18

    invoke-direct/range {v0 .. v10}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendArc(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFFFFIFI)V

    const v1, 0x3e75c28f  # 0.24f

    cmpg-float v2, v13, v1

    if-gez v2, :cond_3dc

    div-float/2addr v13, v1

    sub-float/2addr v15, v13

    mul-float v7, v15, v15

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v2, v1, v12

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v3, v1, v12

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v4, 0x41980000  # 19.0f

    mul-float/2addr v4, v13

    add-float v4, v4, v27

    mul-float/2addr v4, v1

    const v1, 0x3f6147ae  # 0.88f

    mul-float v6, v7, v1

    const/4 v5, -0x1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendDisk(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFIF)V

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aget v2, v1, v12

    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aget v3, v1, v12

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v4, 0x42080000  # 34.0f

    mul-float/2addr v13, v4

    add-float v13, v13, v22

    mul-float v4, v1, v13

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const v5, 0x40333333  # 2.8f

    mul-float/2addr v15, v5

    const v5, 0x3ee66666  # 0.45f

    add-float/2addr v15, v5

    mul-float v5, v1, v15

    const v1, 0x3f51eb85  # 0.82f

    mul-float v9, v7, v1

    const/16 v10, 0x1a

    const v7, 0x40c90fdb

    const/4 v8, -0x1

    move-object/from16 v1, p1

    move v6, v14

    invoke-direct/range {v0 .. v10}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendArc(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFFFFIFI)V

    :cond_3dc
    :goto_3dc
    invoke-virtual/range {p1 .. p1}, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->clearPositionScale()V

    goto :goto_3e1

    :cond_3e0
    nop

    :goto_3e1
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v0, p0

    goto/16 :goto_4
.end method

.method private appendRoundCap(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFIF)V
    .registers 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;",
            "FFFIF)V"
        }
    .end annotation

    nop

    nop

    const-wide v0, 0x3fe41b2f80000000L  # 0.6283185482025146

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    nop

    nop

    nop

    const/high16 v1, 0x3f800000  # 1.0f

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_18
    const/16 v5, 0xa

    if-lt v4, v5, :cond_1d

    return-void

    :cond_1d
    mul-float v5, v1, v2

    mul-float v6, v3, v0

    sub-float/2addr v5, v6

    mul-float v6, v3, v2

    mul-float v7, v1, v0

    add-float/2addr v6, v7

    mul-float v1, v1, p4

    add-float v12, p2, v1

    mul-float v3, v3, p4

    add-float v13, p3, v3

    mul-float v1, v5, p4

    add-float v16, p2, v1

    mul-float v1, v6, p4

    add-float v17, p3, v1

    move/from16 v14, p5

    move/from16 v15, p6

    move/from16 v18, p5

    move/from16 v19, p6

    move-object/from16 v7, p1

    move/from16 v8, p2

    move/from16 v9, p3

    move/from16 v10, p5

    move/from16 v11, p6

    invoke-virtual/range {v7 .. v19}, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->triangle(FFIFFFIFFFIF)V

    nop

    nop

    add-int/lit8 v4, v4, 0x1

    move v1, v5

    move v3, v6

    goto :goto_18
.end method

.method private appendTrailPass(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;FIF)V
    .registers 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;",
            "Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;",
            "FIF)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    iget v8, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->count:I

    const/4 v2, 0x2

    if-ge v8, v2, :cond_a

    return-void

    :cond_a
    nop

    const/4 v9, 0x0

    move v2, v9

    :goto_d
    if-lt v2, v8, :cond_bf

    nop

    nop

    :goto_11
    add-int/lit8 v2, v8, -0x1

    if-lt v9, v2, :cond_16

    return-void

    :cond_16
    iget v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->start:I

    add-int/2addr v3, v9

    rem-int/lit8 v3, v3, 0x60

    iget v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->start:I

    add-int/2addr v4, v9

    add-int/lit8 v4, v4, 0x1

    rem-int/lit8 v4, v4, 0x60

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->x:[F

    aget v5, v5, v4

    iget-object v6, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->x:[F

    aget v6, v6, v3

    sub-float/2addr v5, v6

    iget-object v6, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->y:[F

    aget v6, v6, v4

    iget-object v7, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->y:[F

    aget v7, v7, v3

    sub-float/2addr v6, v7

    mul-float/2addr v5, v5

    mul-float/2addr v6, v6

    add-float/2addr v5, v6

    const v6, 0x358637bd  # 1.0E-6f

    cmpg-float v5, v5, v6

    if-gez v5, :cond_40

    goto/16 :goto_bb

    :cond_40
    int-to-float v5, v9

    int-to-float v2, v2

    div-float/2addr v5, v2

    add-int/lit8 v6, v9, 0x1

    int-to-float v7, v6

    div-float/2addr v7, v2

    invoke-static {v5}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tailAlphaProfile(F)F

    move-result v2

    mul-float v14, p5, v2

    invoke-static {v7}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tailAlphaProfile(F)F

    move-result v2

    mul-float v22, p5, v2

    iget-object v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->x:[F

    aget v2, v2, v3

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->miterX:[F

    aget v5, v5, v9

    add-float v11, v2, v5

    iget-object v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->y:[F

    aget v2, v2, v3

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->miterY:[F

    aget v5, v5, v9

    add-float v12, v2, v5

    iget-object v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->x:[F

    aget v2, v2, v3

    iget-object v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->miterX:[F

    aget v5, v5, v9

    sub-float v15, v2, v5

    iget-object v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->y:[F

    aget v2, v2, v3

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->miterY:[F

    aget v3, v3, v9

    sub-float v16, v2, v3

    iget-object v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->x:[F

    aget v2, v2, v4

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->miterX:[F

    aget v3, v3, v6

    add-float v19, v2, v3

    iget-object v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->y:[F

    aget v2, v2, v4

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->miterY:[F

    aget v3, v3, v6

    add-float v20, v2, v3

    iget-object v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->x:[F

    aget v2, v2, v4

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->miterX:[F

    aget v3, v3, v6

    sub-float/2addr v2, v3

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->y:[F

    aget v3, v3, v4

    iget-object v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->miterY:[F

    aget v4, v4, v6

    sub-float/2addr v3, v4

    move/from16 v17, p4

    move/from16 v18, v14

    move/from16 v21, p4

    move-object/from16 v10, p1

    move/from16 v13, p4

    invoke-virtual/range {v10 .. v22}, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->triangle(FFIFFFIFFFIF)V

    move/from16 v11, v19

    move/from16 v12, v20

    move/from16 v14, v22

    move/from16 v19, v2

    move/from16 v20, v3

    invoke-virtual/range {v10 .. v22}, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->triangle(FFIFFFIFFFIF)V

    :goto_bb
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_11

    :cond_bf
    int-to-float v3, v2

    add-int/lit8 v4, v8, -0x1

    int-to-float v5, v4

    div-float/2addr v3, v5

    invoke-static {v3}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tailWidthProfile(F)F

    move-result v3

    const/4 v5, 0x0

    if-lez v2, :cond_d2

    iget-object v6, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->normalX:[F

    add-int/lit8 v7, v2, -0x1

    aget v6, v6, v7

    goto :goto_d3

    :cond_d2
    move v6, v5

    :goto_d3
    if-lez v2, :cond_dc

    iget-object v7, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->normalY:[F

    add-int/lit8 v10, v2, -0x1

    aget v7, v7, v10

    goto :goto_dd

    :cond_dc
    move v7, v5

    :goto_dd
    if-ge v2, v4, :cond_e4

    iget-object v10, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->normalX:[F

    aget v10, v10, v2

    goto :goto_e5

    :cond_e4
    move v10, v5

    :goto_e5
    if-ge v2, v4, :cond_eb

    iget-object v4, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->normalY:[F

    aget v5, v4, v2

    :cond_eb
    mul-float v3, v3, p3

    move v4, v7

    move v7, v3

    move v3, v6

    move v6, v5

    move v5, v10

    invoke-direct/range {v0 .. v7}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->computeMiter(Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;IFFFFF)V

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    goto/16 :goto_d
.end method

.method private appendTrails(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;J)V
    .registers 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;",
            "J)V"
        }
    .end annotation

    move-object/from16 v0, p0

    const/4 v7, 0x0

    move v8, v7

    :goto_4
    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    array-length v1, v1

    if-lt v8, v1, :cond_a

    return-void

    :cond_a
    iget-object v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    aget-object v2, v1, v8

    iget v1, v2, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->count:I

    const/4 v3, 0x2

    if-ge v1, v3, :cond_15

    goto/16 :goto_105

    :cond_15
    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v3, 0x3fc00000  # 1.5f

    mul-float/2addr v1, v3

    iget v3, v2, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->strokeWidth:F

    const/high16 v4, 0x3f000000  # 0.5f

    mul-float/2addr v3, v4

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iget v9, v2, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->start:I

    iget v1, v2, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->start:I

    iget v3, v2, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->count:I

    add-int/2addr v1, v3

    add-int/lit8 v1, v1, -0x1

    rem-int/lit8 v10, v1, 0x60

    nop

    move v1, v7

    :goto_30
    iget v3, v2, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->count:I

    add-int/lit8 v3, v3, -0x1

    const/4 v11, 0x0

    if-lt v1, v3, :cond_109

    iget-boolean v1, v2, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pointerDown:Z

    const/high16 v3, 0x3f800000  # 1.0f

    if-nez v1, :cond_4b

    iget-wide v4, v2, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->releaseTime:J

    sub-long v4, p2, v4

    long-to-float v1, v4

    const/high16 v4, 0x43eb0000  # 470.0f

    div-float/2addr v1, v4

    sub-float v1, v3, v1

    invoke-static {v1, v11, v3}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->clamp(FFF)F

    move-result v3

    :cond_4b
    move v12, v3

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const v13, 0x40866666  # 4.2f

    mul-float/2addr v1, v13

    add-float v3, v6, v1

    iget v4, v2, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->currentColor:I

    const v14, 0x3e75c28f  # 0.24f

    mul-float v5, v12, v14

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendTrailPass(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;FIF)V

    iget v4, v2, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->currentColor:I

    const v15, 0x3f7ae148  # 0.98f

    mul-float v5, v12, v15

    move-object/from16 v0, p0

    move v3, v6

    invoke-direct/range {v0 .. v5}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendTrailPass(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;FIF)V

    move/from16 v16, v3

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const v3, 0x3ef5c28f  # 0.48f

    mul-float/2addr v1, v3

    const v3, 0x3e23d70a  # 0.16f

    mul-float v6, v16, v3

    invoke-static {v1, v6}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const v1, 0x3eb851ec  # 0.36f

    mul-float v5, v12, v1

    const/4 v4, -0x1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendTrailPass(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;FIF)V

    move-object v1, v2

    iget-object v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->time:[J

    aget-wide v3, v2, v9

    sub-long v3, p2, v3

    iget-object v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->time:[J

    aget-wide v5, v2, v10

    sub-long v17, p2, v5

    const-wide/16 v19, 0x0

    cmp-long v2, v3, v19

    if-ltz v2, :cond_d3

    invoke-static {v11}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tailWidthProfile(F)F

    move-result v21

    invoke-static {v11}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tailAlphaProfile(F)F

    move-result v11

    iget-object v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->x:[F

    aget v2, v2, v9

    iget-object v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->y:[F

    aget v3, v3, v9

    iget v4, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    mul-float/2addr v4, v13

    add-float v6, v16, v4

    mul-float v4, v6, v21

    iget v5, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->currentColor:I

    mul-float/2addr v14, v11

    mul-float v6, v14, v12

    move-object v13, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendRoundCap(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFIF)V

    iget-object v0, v13, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->x:[F

    aget v2, v0, v9

    iget-object v0, v13, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->y:[F

    aget v3, v0, v9

    mul-float v4, v16, v21

    iget v5, v13, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->currentColor:I

    mul-float/2addr v11, v15

    mul-float v6, v11, v12

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendRoundCap(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFIF)V

    goto :goto_d4

    :cond_d3
    move-object v13, v1

    :goto_d4
    cmp-long v0, v17, v19

    if-ltz v0, :cond_103

    iget-object v0, v13, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->x:[F

    aget v2, v0, v10

    iget-object v0, v13, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->y:[F

    aget v3, v0, v10

    iget v5, v13, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->currentColor:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v6, v12

    move/from16 v4, v16

    invoke-direct/range {v0 .. v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendRoundCap(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFIF)V

    iget-object v0, v13, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->x:[F

    aget v2, v0, v10

    iget-object v0, v13, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->y:[F

    aget v3, v0, v10

    const/high16 v0, 0x3e800000  # 0.25f

    mul-float v4, v16, v0

    const v0, 0x3f23d70a  # 0.64f

    mul-float/2addr v6, v0

    const/4 v5, -0x1

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendRoundCap(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;FFFIF)V

    goto :goto_105

    :cond_103
    move-object/from16 v0, p0

    :goto_105
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_4

    :cond_109
    move-object v13, v2

    move/from16 v16, v6

    iget v2, v13, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->start:I

    add-int/2addr v2, v1

    rem-int/lit8 v2, v2, 0x60

    iget v3, v13, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->start:I

    add-int/2addr v3, v1

    add-int/lit8 v3, v3, 0x1

    rem-int/lit8 v3, v3, 0x60

    iget-object v4, v13, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->x:[F

    aget v4, v4, v3

    iget-object v5, v13, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->x:[F

    aget v5, v5, v2

    sub-float/2addr v4, v5

    iget-object v5, v13, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->y:[F

    aget v3, v5, v3

    iget-object v5, v13, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->y:[F

    aget v2, v5, v2

    sub-float/2addr v3, v2

    mul-float v2, v4, v4

    mul-float v5, v3, v3

    add-float/2addr v2, v5

    float-to-double v5, v2

    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    double-to-float v2, v5

    const v5, 0x3a83126f  # 0.001f

    cmpl-float v5, v2, v5

    if-lez v5, :cond_148

    iget-object v5, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->normalX:[F

    neg-float v3, v3

    div-float/2addr v3, v2

    aput v3, v5, v1

    iget-object v3, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->normalY:[F

    div-float/2addr v4, v2

    aput v4, v3, v1

    goto :goto_150

    :cond_148
    iget-object v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->normalX:[F

    aput v11, v2, v1

    iget-object v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->normalY:[F

    aput v11, v2, v1

    :goto_150
    add-int/lit8 v1, v1, 0x1

    move-object v2, v13

    move/from16 v6, v16

    goto/16 :goto_30
.end method

.method private begin(IFFJ)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IFFJ)V"
        }
    .end annotation

    invoke-static {p2}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->isFinite(F)Z

    move-result v3

    if-eqz v3, :cond_a3

    invoke-static {p3}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->isFinite(F)Z

    move-result v3

    if-eqz v3, :cond_a3

    invoke-direct/range {p0 .. p1}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->findTrackForPointer(I)I

    move-result v3

    if-ltz v3, :cond_1e

    iget-object v6, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    aget-object v3, v6, v3

    const/4 v6, 0x0

    iput-boolean v6, v3, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pointerDown:Z

    const/4 v6, -0x1

    iput v6, v3, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pointerId:I

    iput-wide p4, v3, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->releaseTime:J

    :cond_1e
    invoke-direct {p0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->allocateTrack()I

    move-result v3

    if-gez v3, :cond_25

    return-void

    :cond_25
    iget-object v6, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    aget-object v3, v6, v3

    invoke-virtual {v3}, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->reset()V

    iput p1, v3, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pointerId:I

    const/4 v6, 0x1

    iput-boolean v6, v3, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pointerDown:Z

    iput p2, v3, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleX:F

    iput p3, v3, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleY:F

    iput p2, v3, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->previousX:F

    iput p3, v3, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->previousY:F

    iput-wide p4, v3, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleTime:J

    iget v6, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->trailWidth:F

    iput v6, v3, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->strokeWidth:F

    sget-object v6, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->RAINBOW_COLORS:[I

    array-length v6, v6

    invoke-direct {p0, v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->randomInt(I)I

    move-result v6

    iput v6, v3, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->colorIndex:I

    iget v6, v3, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->colorIndex:I

    iput v6, v3, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->previousColorIndex:I

    sget-object v6, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->RAINBOW_COLORS:[I

    iget v7, v3, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->colorIndex:I

    aget v6, v6, v7

    iput v6, v3, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->currentColor:I

    iget v6, v3, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->currentColor:I

    iput v6, v3, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->fromColor:I

    iget v6, v3, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->currentColor:I

    iput v6, v3, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->targetColor:I

    iput-wide p4, v3, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->lastColorChange:J

    iput-wide p4, v3, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->lastSpectralSpawn:J

    move-object v0, p0

    move v2, p2

    move-wide v4, p4

    move-object v1, v3

    move v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->addTrailPoint(Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;FFJ)V

    iget v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringWrite:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringWrite:I

    rem-int/lit8 v2, v2, 0x20

    iget-object v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringX:[F

    aput p2, v3, v2

    iget-object v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringY:[F

    aput p3, v3, v2

    iget-object v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringColor:[I

    iget v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->currentColor:I

    aput v4, v3, v2

    iget-object v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringVariant:[I

    invoke-direct {p0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->chooseTapVariant()I

    move-result v4

    aput v4, v3, v2

    iget-object v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringPhase:[F

    invoke-direct {p0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->random01()F

    move-result v4

    const v5, 0x40c90fdb

    mul-float/2addr v4, v5

    aput v4, v3, v2

    iget-object v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringStart:[J

    aput-wide p4, v3, v2

    iget v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->currentColor:I

    iget-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringVariant:[I

    aget v4, v1, v2

    move v1, p2

    move v2, p3

    move-wide v5, p4

    invoke-direct/range {v0 .. v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->spawnTouchImpact(FFIIJ)V

    return-void

    :cond_a3
    return-void
.end method

.method private static blendRgb(IIF)I
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->lerpRgb(IIF)I

    move-result p0

    return p0
.end method

.method private cancelPointers(J)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)V"
        }
    .end annotation

    nop

    const/4 v0, 0x0

    move v1, v0

    :goto_3
    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    array-length v2, v2

    if-lt v1, v2, :cond_9

    return-void

    :cond_9
    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    aget-object v2, v2, v1

    iget-boolean v3, v2, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pointerDown:Z

    if-eqz v3, :cond_18

    iput-boolean v0, v2, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pointerDown:Z

    const/4 v3, -0x1

    iput v3, v2, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pointerId:I

    iput-wide p1, v2, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->releaseTime:J

    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_3
.end method

.method private chooseTapVariant()I
    .registers 3

    nop

    iget v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->lastTapVariant:I

    if-gez v0, :cond_b

    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->randomInt(I)I

    move-result v0

    goto :goto_16

    :cond_b
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->randomInt(I)I

    move-result v0

    iget v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->lastTapVariant:I

    if-lt v0, v1, :cond_16

    add-int/lit8 v0, v0, 0x1

    :cond_16
    :goto_16
    iput v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->lastTapVariant:I

    return v0
.end method

.method private static clamp(FFF)F
    .registers 3

    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method private static clampInt(III)I
    .registers 3

    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private computeMiter(Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;IFFFFF)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;",
            "IFFFFF)V"
        }
    .end annotation

    mul-float v0, p3, p3

    mul-float v1, p4, p4

    add-float/2addr v0, v1

    mul-float v1, p5, p5

    mul-float v2, p6, p6

    add-float/2addr v1, v2

    const/high16 v2, 0x3e800000  # 0.25f

    cmpg-float v0, v0, v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-gtz v0, :cond_14

    move v0, v3

    goto :goto_15

    :cond_14
    move v0, v4

    :goto_15
    cmpg-float v1, v1, v2

    if-lez v1, :cond_1a

    move v3, v4

    :cond_1a
    if-nez v0, :cond_29

    if-nez v3, :cond_29

    iget-object p3, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->miterX:[F

    const/4 p4, 0x0

    aput p4, p3, p2

    iget-object p1, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->miterY:[F

    neg-float p3, p7

    aput p3, p1, p2

    return-void

    :cond_29
    if-nez v0, :cond_36

    iget-object p3, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->miterX:[F

    mul-float/2addr p5, p7

    aput p5, p3, p2

    iget-object p1, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->miterY:[F

    mul-float/2addr p6, p7

    aput p6, p1, p2

    return-void

    :cond_36
    if-nez v3, :cond_43

    iget-object p5, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->miterX:[F

    mul-float/2addr p3, p7

    aput p3, p5, p2

    iget-object p1, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->miterY:[F

    mul-float/2addr p4, p7

    aput p4, p1, p2

    return-void

    :cond_43
    add-float/2addr p3, p5

    add-float/2addr p4, p6

    mul-float v0, p3, p3

    mul-float v1, p4, p4

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    const v1, 0x3a83126f  # 0.001f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_62

    iget-object p3, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->miterX:[F

    mul-float/2addr p5, p7

    aput p5, p3, p2

    iget-object p1, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->miterY:[F

    mul-float/2addr p6, p7

    aput p6, p1, p2

    return-void

    :cond_62
    div-float/2addr p3, v0

    div-float/2addr p4, v0

    mul-float v0, p3, p5

    mul-float v1, p4, p6

    add-float/2addr v0, v1

    const v1, 0x3e8f5c29  # 0.28f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_7b

    iget-object p3, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->miterX:[F

    mul-float/2addr p5, p7

    aput p5, p3, p2

    iget-object p1, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->miterY:[F

    mul-float/2addr p6, p7

    aput p6, p1, p2

    return-void

    :cond_7b
    const p5, 0x4019999a  # 2.4f

    mul-float/2addr p5, p7

    div-float/2addr p7, v0

    invoke-static {p5, p7}, Ljava/lang/Math;->min(FF)F

    move-result p5

    iget-object p6, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->miterX:[F

    mul-float/2addr p3, p5

    aput p3, p6, p2

    iget-object p1, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->miterY:[F

    mul-float/2addr p4, p5

    aput p4, p1, p2

    return-void
.end method

.method private static easeOutCubic(F)F
    .registers 3

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000  # 1.0f

    invoke-static {p0, v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->clamp(FFF)F

    move-result p0

    sub-float p0, v1, p0

    mul-float v0, p0, p0

    mul-float/2addr v0, p0

    sub-float/2addr v1, v0

    return v1
.end method

.method private findPaletteIndex(I)I
    .registers 5

    nop

    const/4 v0, 0x0

    move v1, v0

    :goto_3
    sget-object v2, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->RAINBOW_COLORS:[I

    array-length v2, v2

    if-lt v1, v2, :cond_9

    return v0

    :cond_9
    sget-object v2, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->RAINBOW_COLORS:[I

    aget v2, v2, v1

    if-ne v2, p1, :cond_10

    return v1

    :cond_10
    add-int/lit8 v1, v1, 0x1

    goto :goto_3
.end method

.method private findTrackForPointer(I)I
    .registers 4

    nop

    const/4 v0, 0x0

    :goto_2
    iget-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    array-length v1, v1

    if-lt v0, v1, :cond_9

    const/4 p1, -0x1

    return p1

    :cond_9
    iget-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    aget-object v1, v1, v0

    iget-boolean v1, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pointerDown:Z

    if-eqz v1, :cond_1a

    iget-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    aget-object v1, v1, v0

    iget v1, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pointerId:I

    if-ne v1, p1, :cond_1a

    return v0

    :cond_1a
    add-int/lit8 v0, v0, 0x1

    goto :goto_2
.end method

.method private finishPointer(IFFJ)V
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IFFJ)V"
        }
    .end annotation

    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p1}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->findTrackForPointer(I)I

    move-result v1

    if-gez v1, :cond_9

    return-void

    :cond_9
    iget-object v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    aget-object v1, v2, v1

    iget-wide v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleTime:J

    move-wide/from16 v14, p4

    invoke-static {v14, v15, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    const/4 v6, 0x1

    move/from16 v2, p2

    move/from16 v3, p3

    invoke-direct/range {v0 .. v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->move(Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;FFJZ)V

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pointerDown:Z

    const/4 v2, -0x1

    iput v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pointerId:I

    iput-wide v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->releaseTime:J

    iget v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleX:F

    iget v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleY:F

    iget v4, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    neg-float v4, v4

    const v5, 0x3f99999a  # 1.2f

    mul-float/2addr v5, v4

    iget v4, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v6, 0x40a00000  # 5.0f

    mul-float/2addr v6, v4

    iget v7, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->currentColor:I

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v1, 0x3

    const/4 v4, 0x0

    const/16 v8, 0x5c

    const-wide/16 v9, 0x12c

    const/4 v11, 0x0

    invoke-direct/range {v0 .. v15}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->spawnParticle(IFFFFFIIJFFFJ)V

    return-void
.end method

.method private static isFinite(F)Z
    .registers 2

    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_e

    invoke-static {p0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result p0

    if-nez p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method private static lerpRgb(IIF)I
    .registers 7

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000  # 1.0f

    invoke-static {p2, v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->clamp(FFF)F

    move-result p2

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v1, p2

    mul-float/2addr v0, v1

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v0, v2

    float-to-int v0, v0

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    float-to-int v2, v2

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, v1

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    float-to-int p0, p0

    invoke-static {v0, v2, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method private move(Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;FFJ)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;",
            "FFJ)V"
        }
    .end annotation

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-wide v4, p4

    invoke-direct/range {v0 .. v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->move(Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;FFJZ)V

    return-void
.end method

.method private move(Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;FFJZ)V
    .registers 33
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;",
            "FFJZ)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :cond_209

    iget-boolean v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pointerDown:Z

    if-eqz v2, :cond_209

    invoke-static/range {p2 .. p2}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->isFinite(F)Z

    move-result v2

    if-eqz v2, :cond_209

    invoke-static/range {p3 .. p3}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->isFinite(F)Z

    move-result v2

    if-eqz v2, :cond_209

    iget-wide v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleTime:J

    cmp-long v2, p4, v2

    if-gez v2, :cond_20

    iget-wide v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleTime:J

    move-wide v6, v2

    goto :goto_22

    :cond_20
    move-wide/from16 v6, p4

    :goto_22
    iget v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleX:F

    iget v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleY:F

    iget-wide v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleTime:J

    sub-float v8, p2, v2

    sub-float v9, p3, v3

    mul-float v10, v8, v8

    mul-float v11, v9, v9

    add-float/2addr v10, v11

    float-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v10

    double-to-float v10, v10

    invoke-static {v10}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->isFinite(F)Z

    move-result v11

    if-nez v11, :cond_3e

    return-void

    :cond_3e
    iget v11, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const v12, 0x3f4ccccd  # 0.8f

    mul-float/2addr v11, v12

    cmpg-float v11, v10, v11

    if-gez v11, :cond_4b

    if-nez p6, :cond_4b

    return-void

    :cond_4b
    const v11, 0x3a83126f  # 0.001f

    cmpg-float v12, v10, v11

    if-gez v12, :cond_53

    return-void

    :cond_53
    sub-long v12, v6, v4

    const-wide/16 v14, 0x1

    invoke-static {v14, v15, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v14

    const/high16 v16, 0x447a0000  # 1000.0f

    mul-float v16, v16, v10

    long-to-float v14, v14

    div-float v16, v16, v14

    iget v14, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const v15, 0x44bb8000  # 1500.0f

    mul-float/2addr v14, v15

    div-float v14, v16, v14

    const/4 v15, 0x0

    move/from16 p4, v11

    const/high16 v11, 0x3f800000  # 1.0f

    invoke-static {v14, v15, v11}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->clamp(FFF)F

    move-result v14

    iget v11, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const v16, 0x3fd9999a  # 1.7f

    mul-float v14, v14, v16

    const v16, 0x40933333  # 4.6f

    add-float v14, v14, v16

    mul-float/2addr v11, v14

    iget v14, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->strokeWidth:F

    iget v15, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->strokeWidth:F

    sub-float/2addr v11, v15

    const v15, 0x3e8f5c29  # 0.28f

    mul-float/2addr v11, v15

    add-float/2addr v14, v11

    iput v14, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->strokeWidth:F

    iget v11, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v14, 0x42980000  # 76.0f

    mul-float/2addr v11, v14

    nop

    nop

    nop

    cmpl-float v14, v10, v11

    if-lez v14, :cond_c7

    sub-float v14, v10, v11

    div-float/2addr v14, v10

    mul-float/2addr v8, v14

    add-float/2addr v2, v8

    mul-float/2addr v9, v14

    add-float/2addr v3, v9

    long-to-float v8, v12

    mul-float/2addr v8, v14

    float-to-long v8, v8

    add-long/2addr v4, v8

    const/4 v8, 0x0

    iput v8, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->start:I

    iput v8, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->count:I

    iput v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleX:F

    iput v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleY:F

    iput-wide v4, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleTime:J

    iput v2, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->previousX:F

    iput v3, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->previousY:F

    const/4 v8, 0x0

    iput v8, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->bubbleDistance:F

    iput v8, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->smokeDistance:F

    iput v8, v1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->glowDistance:F

    invoke-direct/range {v0 .. v5}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->addTrailPoint(Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;FFJ)V

    sub-float v8, p2, v2

    sub-float v9, p3, v3

    move v1, v8

    move v8, v2

    move v2, v9

    move v9, v3

    move v3, v11

    move-wide v10, v4

    goto :goto_cd

    :cond_c7
    move v1, v8

    move v8, v2

    move v2, v9

    move v9, v3

    move v3, v10

    move-wide v10, v4

    :goto_cd
    nop

    nop

    nop

    iget v4, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const v5, 0x404ccccd  # 3.2f

    mul-float/2addr v4, v5

    const/high16 v5, 0x3f400000  # 0.75f

    mul-float/2addr v5, v4

    cmpg-float v5, v3, v5

    if-gez v5, :cond_eb

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-wide v4, v6

    invoke-direct/range {v0 .. v5}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->addTrailPoint(Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;FFJ)V

    move-object v0, v1

    move-wide v5, v4

    goto/16 :goto_161

    :cond_eb
    move-object/from16 v0, p1

    move-wide v5, v6

    const/high16 v7, 0x3f800000  # 1.0f

    invoke-static {v7, v4}, Ljava/lang/Math;->max(FF)F

    move-result v12

    div-float v7, v3, v12

    float-to-double v12, v7

    invoke-static {v12, v13}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v12

    double-to-int v7, v12

    const/4 v12, 0x1

    invoke-static {v12, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    const/16 v13, 0x40

    invoke-static {v13, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    iget v13, v0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->previousX:F

    sub-float v13, v8, v13

    iget v14, v0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->previousY:F

    sub-float v14, v9, v14

    mul-float v15, v13, v13

    mul-float v16, v14, v14

    add-float v15, v15, v16

    move/from16 v17, v13

    float-to-double v12, v15

    invoke-static {v12, v13}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v12

    double-to-float v12, v12

    mul-float v13, v17, v1

    mul-float v15, v14, v2

    add-float/2addr v13, v15

    const/4 v15, 0x0

    cmpg-float v13, v13, v15

    if-gtz v13, :cond_12d

    nop

    nop

    move v12, v15

    move v14, v12

    move/from16 v17, v14

    :cond_12d
    const v13, 0x3e23d70a  # 0.16f

    mul-float/2addr v4, v13

    const v13, 0x3da3d70a  # 0.08f

    mul-float/2addr v3, v13

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    cmpl-float v4, v12, p4

    if-lez v4, :cond_149

    div-float/2addr v3, v12

    const v4, 0x3e6147ae  # 0.22f

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float v15, v17, v3

    mul-float/2addr v3, v14

    goto :goto_14b

    :cond_149
    nop

    move v3, v15

    :goto_14b
    const/high16 v12, 0x3f000000  # 0.5f

    mul-float/2addr v1, v12

    add-float/2addr v1, v8

    add-float v13, v1, v15

    mul-float/2addr v2, v12

    add-float/2addr v2, v9

    add-float v14, v2, v3

    const-wide/16 v1, 0x0

    sub-long v3, v5, v10

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    nop

    const/4 v15, 0x1

    :goto_15f
    if-le v15, v7, :cond_186

    :goto_161
    iput v8, v0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->previousX:F

    iput v9, v0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->previousY:F

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleX:F

    cmpg-float v1, v1, p2

    if-nez v1, :cond_176

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleY:F

    cmpl-float v1, v1, p3

    if-nez v1, :cond_176

    move-object v3, v0

    move-wide v4, v5

    move-object/from16 v0, p0

    goto :goto_182

    :cond_176
    move/from16 v2, p2

    move/from16 v3, p3

    move-object v1, v0

    move-wide v4, v5

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->addTrailPoint(Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;FFJ)V

    move-object v3, v1

    :goto_182
    invoke-direct {v0, v3, v4, v5}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->pruneTrail(Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;J)V

    return-void

    :cond_186
    move-object v3, v0

    move-wide v4, v5

    move-object/from16 v0, p0

    int-to-float v6, v15

    sub-float v16, v6, v12

    int-to-float v12, v7

    div-float v16, v16, v12

    div-float/2addr v6, v12

    const/high16 v12, 0x3f800000  # 1.0f

    sub-float v17, v12, v16

    sub-float v18, v12, v6

    mul-float v19, v17, v17

    mul-float v20, v19, v8

    const/high16 v21, 0x40000000  # 2.0f

    mul-float v17, v17, v21

    mul-float v17, v17, v16

    mul-float v22, v17, v13

    add-float v20, v20, v22

    mul-float v22, v16, v16

    mul-float v23, v22, p2

    add-float v20, v20, v23

    mul-float v19, v19, v9

    mul-float v17, v17, v14

    add-float v19, v19, v17

    mul-float v22, v22, p3

    add-float v19, v19, v22

    long-to-float v12, v1

    mul-float v0, v12, v16

    move-wide/from16 v16, v1

    float-to-long v0, v0

    add-long/2addr v0, v10

    move/from16 v2, v20

    move-wide/from16 v24, v0

    move-object/from16 v0, p0

    move-object v1, v3

    move/from16 v3, v19

    move-wide/from16 v19, v16

    move-wide/from16 v16, v4

    move-wide/from16 v4, v24

    invoke-direct/range {v0 .. v5}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->addTrailPoint(Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;FFJ)V

    nop

    nop

    if-ne v15, v7, :cond_1d8

    nop

    move/from16 v2, p2

    move/from16 v3, p3

    goto :goto_1f2

    :cond_1d8
    mul-float v0, v18, v18

    mul-float v1, v0, v8

    mul-float v18, v18, v21

    mul-float v18, v18, v6

    mul-float v2, v18, v13

    add-float/2addr v1, v2

    mul-float v2, v6, v6

    mul-float v3, v2, p2

    add-float/2addr v1, v3

    mul-float/2addr v0, v9

    mul-float v18, v18, v14

    add-float v0, v0, v18

    mul-float v2, v2, p3

    add-float/2addr v0, v2

    move v3, v0

    move v2, v1

    :goto_1f2
    mul-float/2addr v12, v6

    float-to-long v0, v12

    add-long v4, v10, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->addTrailPoint(Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;FFJ)V

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, p1

    move-wide/from16 v5, v16

    move-wide/from16 v1, v19

    const/high16 v12, 0x3f000000  # 0.5f

    goto/16 :goto_15f

    :cond_209
    return-void
.end method

.method private pruneAllTrails(J)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)V"
        }
    .end annotation

    nop

    const/4 v0, 0x0

    :goto_2
    iget-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    array-length v1, v1

    if-lt v0, v1, :cond_8

    return-void

    :cond_8
    iget-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    aget-object v1, v1, v0

    invoke-direct {p0, v1, p1, p2}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->pruneTrail(Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2
.end method

.method private pruneTrail(Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;J)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;",
            "J)V"
        }
    .end annotation

    iget v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v1, 0x42980000  # 76.0f

    mul-float/2addr v0, v1

    :goto_5
    iget v1, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->count:I

    const/4 v2, 0x2

    if-gt v1, v2, :cond_b

    goto :goto_24

    :cond_b
    iget v1, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->start:I

    iget v2, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->start:I

    iget v3, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->count:I

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, -0x1

    rem-int/lit8 v2, v2, 0x60

    iget-object v3, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->distanceAt:[F

    aget v2, v3, v2

    iget-object v3, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->distanceAt:[F

    aget v1, v3, v1

    sub-float/2addr v2, v1

    cmpg-float v1, v2, v0

    if-gtz v1, :cond_41

    nop

    :goto_24
    iget-boolean v0, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pointerDown:Z

    if-nez v0, :cond_40

    iget-wide v0, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->releaseTime:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_40

    iget-wide v0, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->releaseTime:J

    sub-long/2addr p2, v0

    const-wide/16 v0, 0x1d6

    cmp-long p2, p2, v0

    if-ltz p2, :cond_40

    const/4 p2, 0x0

    iput p2, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->count:I

    iput p2, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->start:I

    iput-wide v2, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->releaseTime:J

    :cond_40
    return-void

    :cond_41
    iget v1, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->start:I

    add-int/lit8 v1, v1, 0x1

    rem-int/lit8 v1, v1, 0x60

    iput v1, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->start:I

    iget v1, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->count:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->count:I

    goto :goto_5
.end method

.method private random01()F
    .registers 3

    iget v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->seed:I

    iget v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->seed:I

    shl-int/lit8 v1, v1, 0xd

    xor-int/2addr v0, v1

    iput v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->seed:I

    iget v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->seed:I

    iget v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->seed:I

    ushr-int/lit8 v1, v1, 0x11

    xor-int/2addr v0, v1

    iput v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->seed:I

    iget v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->seed:I

    iget v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->seed:I

    shl-int/lit8 v1, v1, 0x5

    xor-int/2addr v0, v1

    iput v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->seed:I

    iget v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->seed:I

    const v1, 0xffffff

    and-int/2addr v0, v1

    int-to-float v0, v0

    const v1, 0x4b7fffff  # 1.6777215E7f

    div-float/2addr v0, v1

    return v0
.end method

.method private randomBoolean()Z
    .registers 3

    invoke-direct {p0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->random01()F

    move-result v0

    const/high16 v1, 0x3f000000  # 0.5f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_c

    const/4 v0, 0x0

    goto :goto_d

    :cond_c
    const/4 v0, 0x1

    :goto_d
    return v0
.end method

.method private randomInt(I)I
    .registers 4

    const/4 v0, 0x1

    if-gt p1, v0, :cond_5

    const/4 p1, 0x0

    return p1

    :cond_5
    invoke-direct {p0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->random01()F

    move-result v0

    int-to-float v1, p1

    mul-float/2addr v0, v1

    float-to-int v0, v0

    rem-int/2addr v0, p1

    return v0
.end method

.method private spawnBubblePop(FFIJ)V
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FFIJ)V"
        }
    .end annotation

    move-object/from16 v0, p0

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    neg-float v1, v1

    const v2, 0x3f19999a  # 0.6f

    mul-float v5, v1, v2

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const v2, 0x40266666  # 2.6f

    mul-float v6, v1, v2

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v1, 0x3

    const/4 v4, 0x0

    const/16 v8, 0x48

    const-wide/16 v9, 0xdc

    const/4 v11, 0x0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v7, p3

    move-wide/from16 v14, p4

    invoke-direct/range {v0 .. v15}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->spawnParticle(IFFFFFIIJFFFJ)V

    return-void
.end method

.method private spawnMovingSmoke(FFIJ)V
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FFIJ)V"
        }
    .end annotation

    move-object/from16 v0, p0

    invoke-direct {v0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->random01()F

    move-result v1

    const v2, 0x40c90fdb

    mul-float v13, v1, v2

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    invoke-direct {v0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->random01()F

    move-result v2

    const/high16 v3, 0x41400000  # 12.0f

    mul-float/2addr v2, v3

    const/high16 v3, 0x40c00000  # 6.0f

    add-float/2addr v2, v3

    mul-float/2addr v1, v2

    float-to-double v2, v13

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, v1

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v3, 0x40000000  # 2.0f

    mul-float/2addr v1, v3

    sub-float v5, v2, v1

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    invoke-direct {v0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->random01()F

    move-result v2

    const/high16 v3, 0x40400000  # 3.0f

    mul-float/2addr v2, v3

    const v3, 0x4019999a  # 2.4f

    add-float/2addr v2, v3

    mul-float v6, v1, v2

    const/16 v1, 0x32

    invoke-direct {v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->randomInt(I)I

    move-result v1

    add-int/lit8 v8, v1, 0x41

    const/16 v1, 0x118

    invoke-direct {v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->randomInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide/16 v9, 0x208

    add-long/2addr v9, v1

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v1, 0x2

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v7, p3

    move-wide/from16 v14, p4

    invoke-direct/range {v0 .. v15}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->spawnParticle(IFFFFFIIJFFFJ)V

    return-void
.end method

.method private spawnParticle(IFFFFFIIJFFFJ)V
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IFFFFFIIJFFFJ)V"
        }
    .end annotation

    move-wide/from16 v0, p14

    invoke-direct {p0, v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->allocateParticle(J)I

    move-result v2

    if-gez v2, :cond_9

    return-void

    :cond_9
    iget-object v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->particles:[Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;

    aget-object v2, v3, v2

    const/4 v3, 0x1

    iput-boolean v3, v2, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->active:Z

    iput p1, v2, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->type:I

    iput p2, v2, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->x:F

    iput p3, v2, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->y:F

    iput p4, v2, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->vx:F

    iput p5, v2, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->vy:F

    iput p6, v2, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->size:F

    iput p7, v2, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->color:I

    const/4 p1, -0x1

    const p2, 0x3f0ccccd  # 0.55f

    invoke-static {p7, p1, p2}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->blendRgb(IIF)I

    move-result p1

    iput p1, v2, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->secondaryColor:I

    const/4 p1, 0x0

    const/16 p2, 0xff

    invoke-static {p8, p1, p2}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->clampInt(III)I

    move-result p1

    iput p1, v2, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->alpha:I

    iput-wide v0, v2, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->startTime:J

    const-wide/16 p1, 0x50

    invoke-static {p1, p2, p9, p10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, v2, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->lifeTime:J

    iput p11, v2, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->wobbleAmplitude:F

    move/from16 p1, p12

    iput p1, v2, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->wobbleFrequency:F

    move/from16 p1, p13

    iput p1, v2, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->phase:F

    return-void
.end method

.method private spawnSpectralParticle(FFIJ)V
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FFIJ)V"
        }
    .end annotation

    move-object/from16 v0, p0

    invoke-direct {v0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->random01()F

    move-result v1

    const/high16 v2, 0x3f000000  # 0.5f

    sub-float/2addr v1, v2

    iget v3, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    mul-float/2addr v1, v3

    const/high16 v3, 0x40000000  # 2.0f

    mul-float/2addr v1, v3

    add-float v1, p1, v1

    invoke-direct {v0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->random01()F

    move-result v4

    sub-float/2addr v4, v2

    iget v5, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    mul-float/2addr v4, v5

    mul-float/2addr v4, v3

    add-float v3, p2, v4

    invoke-direct {v0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->random01()F

    move-result v4

    sub-float/2addr v4, v2

    iget v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    mul-float/2addr v4, v2

    const v2, 0x3f4ccccd  # 0.8f

    mul-float/2addr v4, v2

    iget v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    neg-float v2, v2

    invoke-direct {v0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->random01()F

    move-result v5

    const v6, 0x3f666666  # 0.9f

    mul-float/2addr v5, v6

    const v6, 0x3ee66666  # 0.45f

    add-float/2addr v5, v6

    mul-float/2addr v5, v2

    iget v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    invoke-direct {v0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->random01()F

    move-result v6

    const v7, 0x3f99999a  # 1.2f

    mul-float/2addr v6, v7

    const/high16 v7, 0x3f800000  # 1.0f

    add-float/2addr v6, v7

    mul-float/2addr v6, v2

    const/16 v2, 0x38

    invoke-direct {v0, v2}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->randomInt(I)I

    move-result v2

    add-int/lit8 v8, v2, 0x52

    const/16 v2, 0xb4

    invoke-direct {v0, v2}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->randomInt(I)I

    move-result v2

    int-to-long v9, v2

    const-wide/16 v11, 0x154

    add-long/2addr v9, v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    move v2, v1

    const/4 v1, 0x4

    const/4 v11, 0x0

    move/from16 v7, p3

    move-wide/from16 v14, p4

    invoke-direct/range {v0 .. v15}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->spawnParticle(IFFFFFIIJFFFJ)V

    return-void
.end method

.method private spawnTouchBubble(FFIJ)V
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FFIJ)V"
        }
    .end annotation

    move-object/from16 v0, p0

    nop

    const/4 v1, 0x0

    move v2, v1

    :goto_5
    iget-object v3, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->particles:[Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;

    array-length v3, v3

    if-lt v1, v3, :cond_7e

    const/16 v1, 0x18

    if-lt v2, v1, :cond_f

    return-void

    :cond_f
    invoke-direct {v0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->random01()F

    move-result v1

    const v2, 0x40c90fdb

    mul-float v13, v1, v2

    invoke-direct {v0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->random01()F

    move-result v1

    const/high16 v2, 0x3f000000  # 0.5f

    sub-float/2addr v1, v2

    iget v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    mul-float/2addr v1, v2

    const/high16 v2, 0x40a00000  # 5.0f

    mul-float v4, v1, v2

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    neg-float v1, v1

    invoke-direct {v0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->random01()F

    move-result v2

    const/high16 v3, 0x41880000  # 17.0f

    mul-float/2addr v2, v3

    const/high16 v3, 0x41100000  # 9.0f

    add-float/2addr v2, v3

    mul-float v5, v1, v2

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    invoke-direct {v0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->random01()F

    move-result v2

    const/high16 v3, 0x40800000  # 4.0f

    mul-float/2addr v2, v3

    const/high16 v3, 0x40600000  # 3.5f

    add-float/2addr v2, v3

    mul-float v6, v1, v2

    const/16 v1, 0x46

    invoke-direct {v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->randomInt(I)I

    move-result v1

    add-int/lit8 v8, v1, 0x7d

    const/16 v1, 0x320

    invoke-direct {v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->randomInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide/16 v9, 0x514

    add-long/2addr v9, v1

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    invoke-direct {v0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->random01()F

    move-result v2

    const/high16 v3, 0x40400000  # 3.0f

    mul-float/2addr v2, v3

    const v3, 0x3f99999a  # 1.2f

    add-float/2addr v2, v3

    mul-float v11, v1, v2

    invoke-direct {v0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->random01()F

    move-result v1

    const v2, 0x40333333  # 2.8f

    mul-float/2addr v1, v2

    const v2, 0x3fe66666  # 1.8f

    add-float v12, v1, v2

    const/4 v1, 0x1

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v7, p3

    move-wide/from16 v14, p4

    invoke-direct/range {v0 .. v15}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->spawnParticle(IFFFFFIIJFFFJ)V

    return-void

    :cond_7e
    iget-object v3, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->particles:[Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;

    aget-object v3, v3, v1

    iget-boolean v4, v3, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->active:Z

    if-eqz v4, :cond_97

    iget v4, v3, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->type:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_97

    iget-wide v4, v3, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->startTime:J

    sub-long v4, p4, v4

    iget-wide v6, v3, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->lifeTime:J

    cmp-long v3, v4, v6

    if-gez v3, :cond_97

    add-int/lit8 v2, v2, 0x1

    :cond_97
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_5
.end method

.method private spawnTouchImpact(FFIIJ)V
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FFIIJ)V"
        }
    .end annotation

    move-object/from16 v0, p0

    nop

    nop

    packed-switch p4, :pswitch_data_64

    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v2, 0x41080000  # 8.5f

    mul-float/2addr v1, v2

    nop

    nop

    const/16 v2, 0x80

    const-wide/16 v3, 0x1ae

    move v8, v2

    move-wide v9, v3

    goto :goto_4c

    :pswitch_15  #0x4
    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v2, 0x40d00000  # 6.5f

    mul-float/2addr v1, v2

    nop

    nop

    const/16 v2, 0x68

    const-wide/16 v3, 0x19a

    move v8, v2

    move-wide v9, v3

    goto :goto_4c

    :pswitch_23  #0x3
    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v2, 0x41200000  # 10.0f

    mul-float/2addr v1, v2

    nop

    nop

    const/16 v2, 0x74

    const-wide/16 v3, 0x208

    move v8, v2

    move-wide v9, v3

    goto :goto_4c

    :pswitch_31  #0x2
    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v2, 0x40b00000  # 5.5f

    mul-float/2addr v1, v2

    nop

    nop

    const/16 v2, 0x60

    const-wide/16 v3, 0x186

    move v8, v2

    move-wide v9, v3

    goto :goto_4c

    :pswitch_3f  #0x1
    iget v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->density:F

    const/high16 v2, 0x40e00000  # 7.0f

    mul-float/2addr v1, v2

    nop

    nop

    const/16 v2, 0x70

    const-wide/16 v3, 0x168

    move v8, v2

    move-wide v9, v3

    :goto_4c
    const v2, 0x3f4ccccd  # 0.8f

    mul-float v6, v1, v2

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v1, 0x3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v11, 0x0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v7, p3

    move-wide/from16 v14, p5

    invoke-direct/range {v0 .. v15}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->spawnParticle(IFFFFFIIJFFFJ)V

    return-void

    nop

    :pswitch_data_64
    .packed-switch 0x1
        :pswitch_3f  #00000001
        :pswitch_31  #00000002
        :pswitch_23  #00000003
        :pswitch_15  #00000004
    .end packed-switch
.end method

.method static tailAlphaProfile(F)F
    .registers 3

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000  # 1.0f

    invoke-static {p0, v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->clamp(FFF)F

    move-result p0

    mul-float v0, p0, p0

    const/high16 v1, 0x40000000  # 2.0f

    mul-float/2addr p0, v1

    const/high16 v1, 0x40400000  # 3.0f

    sub-float/2addr v1, p0

    mul-float/2addr v0, v1

    const p0, 0x3ec28f5c  # 0.38f

    mul-float/2addr v0, p0

    const p0, 0x3f1eb852  # 0.62f

    add-float/2addr v0, p0

    return v0
.end method

.method static tailWidthProfile(F)F
    .registers 3

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000  # 1.0f

    invoke-static {p0, v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->clamp(FFF)F

    move-result p0

    mul-float v0, p0, p0

    const/high16 v1, 0x40000000  # 2.0f

    mul-float/2addr p0, v1

    const/high16 v1, 0x40400000  # 3.0f

    sub-float/2addr v1, p0

    mul-float/2addr v0, v1

    const p0, 0x3f570a3d  # 0.84f

    mul-float/2addr v0, p0

    const p0, 0x3e23d70a  # 0.16f

    add-float/2addr v0, p0

    return v0
.end method

.method private updateTrackColor(Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;J)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;",
            "J)V"
        }
    .end annotation

    iget-boolean v0, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pointerDown:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-wide v0, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->lastColorChange:J

    sub-long v0, p2, v0

    const-wide/16 v2, 0xdc

    cmp-long v0, v0, v2

    if-lez v0, :cond_33

    iget-boolean v0, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->colorTransitioning:Z

    if-nez v0, :cond_31

    iget v0, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->colorIndex:I

    iput v0, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->previousColorIndex:I

    iget v0, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->colorIndex:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    sget-object v2, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->RAINBOW_COLORS:[I

    array-length v2, v2

    rem-int/2addr v0, v2

    iput v0, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->colorIndex:I

    iget v0, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->currentColor:I

    iput v0, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->fromColor:I

    sget-object v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->RAINBOW_COLORS:[I

    iget v2, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->colorIndex:I

    aget v0, v0, v2

    iput v0, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->targetColor:I

    iput-wide p2, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->transitionStart:J

    iput-boolean v1, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->colorTransitioning:Z

    :cond_31
    iput-wide p2, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->lastColorChange:J

    :cond_33
    iget-boolean v0, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->colorTransitioning:Z

    if-eqz v0, :cond_94

    iget-wide v0, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->transitionStart:J

    sub-long v0, p2, v0

    long-to-float v0, v0

    const v1, 0x43e38000  # 455.0f

    div-float/2addr v0, v1

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000  # 1.0f

    invoke-static {v0, v1, v2}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->clamp(FFF)F

    move-result v0

    iget v1, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->fromColor:I

    iget v3, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->targetColor:I

    invoke-static {v1, v3, v0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->lerpRgb(IIF)I

    move-result v1

    iput v1, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->currentColor:I

    cmpl-float v1, v0, v2

    if-ltz v1, :cond_5d

    iget p2, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->targetColor:I

    iput p2, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->currentColor:I

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->colorTransitioning:Z

    goto :goto_94

    :cond_5d
    const v1, 0x3e4ccccd  # 0.2f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_94

    const v1, 0x3f4ccccd  # 0.8f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_94

    iget-wide v0, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->lastSpectralSpawn:J

    sub-long v0, p2, v0

    const-wide/16 v2, 0xa0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_94

    iput-wide p2, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->lastSpectralSpawn:J

    invoke-direct {p0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->randomBoolean()Z

    move-result v0

    if-eqz v0, :cond_84

    sget-object v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->RAINBOW_COLORS:[I

    iget v1, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->previousColorIndex:I

    aget v0, v0, v1

    goto :goto_8a

    :cond_84
    sget-object v0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->RAINBOW_COLORS:[I

    iget v1, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->colorIndex:I

    aget v0, v0, v1

    :goto_8a
    move v4, v0

    iget v2, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleX:F

    iget v3, p1, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleY:F

    move-object v1, p0

    move-wide v5, p2

    invoke-direct/range {v1 .. v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->spawnSpectralParticle(FFIJ)V

    :cond_94
    :goto_94
    return-void
.end method


# virtual methods
.method declared-synchronized accept(Landroid/view/MotionEvent;)Z
    .registers 16

    monitor-enter p0

    const/4 v0, 0x0

    if-nez p1, :cond_6

    monitor-exit p0

    return v0

    :cond_6
    :try_start_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    const v3, 0xff00

    and-int/2addr v2, v3

    shr-int/lit8 v2, v2, 0x8

    invoke-static {p1}, Lcom/ridhoae303/touchfx/TouchEvent$MultiTouchCompat;->getEventTime(Landroid/view/MotionEvent;)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-gtz v5, :cond_24

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    :cond_24
    iget-wide v5, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->lastInputEventTime:J

    cmp-long v5, v3, v5

    if-gez v5, :cond_2e

    iget-wide v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->lastInputEventTime:J

    move-wide v5, v3

    goto :goto_2f

    :cond_2e
    move-wide v5, v3

    :goto_2f
    iput-wide v5, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->lastInputEventTime:J

    const/4 v3, 0x1

    const/4 v4, 0x5

    if-eqz v1, :cond_fe

    if-eq v1, v4, :cond_fe

    const/4 v7, 0x2

    if-ne v1, v7, :cond_ad

    invoke-static {}, Lcom/ridhoae303/touchfx/TouchEvent;->access$L1000000()I

    move-result v1

    if-lt v1, v4, :cond_95

    invoke-static {p1}, Lcom/ridhoae303/touchfx/TouchEvent$MultiTouchCompat;->getPointerCount(Landroid/view/MotionEvent;)I

    move-result v7

    invoke-static {p1}, Lcom/ridhoae303/touchfx/TouchEvent$MultiTouchCompat;->getHistorySize(Landroid/view/MotionEvent;)I

    move-result v1

    nop

    nop

    move v2, v0

    :goto_4b
    if-lt v2, v1, :cond_6e

    nop

    :goto_4e
    if-lt v0, v7, :cond_51

    goto :goto_ab

    :cond_51
    invoke-static {p1, v0}, Lcom/ridhoae303/touchfx/TouchEvent$MultiTouchCompat;->getPointerId(Landroid/view/MotionEvent;I)I

    move-result v1

    invoke-direct {p0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->findTrackForPointer(I)I

    move-result v1

    if-ltz v1, :cond_6b

    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    aget-object v2, v2, v1

    invoke-static {p1, v0}, Lcom/ridhoae303/touchfx/TouchEvent$MultiTouchCompat;->getX(Landroid/view/MotionEvent;I)F

    move-result v3

    invoke-static {p1, v0}, Lcom/ridhoae303/touchfx/TouchEvent$MultiTouchCompat;->getY(Landroid/view/MotionEvent;I)F

    move-result v4

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->move(Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;FFJ)V

    :cond_6b
    add-int/lit8 v0, v0, 0x1

    goto :goto_4e

    :cond_6e
    invoke-static {p1, v2}, Lcom/ridhoae303/touchfx/TouchEvent$MultiTouchCompat;->getHistoricalEventTime(Landroid/view/MotionEvent;I)J

    move-result-wide v12

    move v3, v0

    :goto_73
    if-lt v3, v7, :cond_78

    add-int/lit8 v2, v2, 0x1

    goto :goto_4b

    :cond_78
    invoke-static {p1, v3}, Lcom/ridhoae303/touchfx/TouchEvent$MultiTouchCompat;->getPointerId(Landroid/view/MotionEvent;I)I

    move-result v4

    invoke-direct {p0, v4}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->findTrackForPointer(I)I

    move-result v4

    if-ltz v4, :cond_92

    iget-object v8, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    aget-object v9, v8, v4

    invoke-static {p1, v3, v2}, Lcom/ridhoae303/touchfx/TouchEvent$MultiTouchCompat;->getHistoricalX(Landroid/view/MotionEvent;II)F

    move-result v10

    invoke-static {p1, v3, v2}, Lcom/ridhoae303/touchfx/TouchEvent$MultiTouchCompat;->getHistoricalY(Landroid/view/MotionEvent;II)F

    move-result v11

    move-object v8, p0

    invoke-direct/range {v8 .. v13}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->move(Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;FFJ)V

    :cond_92
    add-int/lit8 v3, v3, 0x1

    goto :goto_73

    :cond_95
    invoke-direct {p0, v0}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->findTrackForPointer(I)I

    move-result v0

    if-ltz v0, :cond_ab

    iget-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    aget-object v2, v1, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->move(Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;FFJ)V

    :cond_ab
    :goto_ab
    goto/16 :goto_13b

    :cond_ad
    if-eq v1, v3, :cond_ba

    const/4 v7, 0x6

    if-eq v1, v7, :cond_ba

    const/4 p1, 0x3

    if-ne v1, p1, :cond_13b

    invoke-direct {p0, v5, v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->cancelPointers(J)V

    goto/16 :goto_13b

    :cond_ba
    invoke-static {}, Lcom/ridhoae303/touchfx/TouchEvent;->access$L1000000()I

    move-result v1

    if-lt v1, v4, :cond_c4

    invoke-static {p1}, Lcom/ridhoae303/touchfx/TouchEvent$MultiTouchCompat;->getPointerCount(Landroid/view/MotionEvent;)I

    move-result v3

    :cond_c4
    if-ltz v2, :cond_f8

    if-ge v2, v3, :cond_f8

    invoke-static {}, Lcom/ridhoae303/touchfx/TouchEvent;->access$L1000000()I

    move-result v1

    if-lt v1, v4, :cond_d2

    invoke-static {p1, v2}, Lcom/ridhoae303/touchfx/TouchEvent$MultiTouchCompat;->getPointerId(Landroid/view/MotionEvent;I)I

    move-result v0

    :cond_d2
    invoke-static {}, Lcom/ridhoae303/touchfx/TouchEvent;->access$L1000000()I

    move-result v1

    if-lt v1, v4, :cond_dd

    invoke-static {p1, v2}, Lcom/ridhoae303/touchfx/TouchEvent$MultiTouchCompat;->getX(Landroid/view/MotionEvent;I)F

    move-result v1

    goto :goto_e1

    :cond_dd
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    :goto_e1
    move v3, v1

    invoke-static {}, Lcom/ridhoae303/touchfx/TouchEvent;->access$L1000000()I

    move-result v1

    if-lt v1, v4, :cond_ed

    invoke-static {p1, v2}, Lcom/ridhoae303/touchfx/TouchEvent$MultiTouchCompat;->getY(Landroid/view/MotionEvent;I)F

    move-result p1

    goto :goto_f1

    :cond_ed
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    :goto_f1
    move v4, p1

    move-object v1, p0

    move v2, v0

    invoke-direct/range {v1 .. v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->finishPointer(IFFJ)V

    goto :goto_13b

    :cond_f8
    invoke-virtual {p0, v5, v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->active(J)Z

    move-result p1
    :try_end_fc
    .catchall {:try_start_6 .. :try_end_fc} :catchall_149

    monitor-exit p0

    return p1

    :cond_fe
    :try_start_fe
    invoke-static {}, Lcom/ridhoae303/touchfx/TouchEvent;->access$L1000000()I

    move-result v1

    if-lt v1, v4, :cond_108

    invoke-static {p1}, Lcom/ridhoae303/touchfx/TouchEvent$MultiTouchCompat;->getPointerCount(Landroid/view/MotionEvent;)I

    move-result v3

    :cond_108
    if-ltz v2, :cond_141

    if-ge v2, v3, :cond_141

    invoke-static {}, Lcom/ridhoae303/touchfx/TouchEvent;->access$L1000000()I

    move-result v1

    if-lt v1, v4, :cond_116

    invoke-static {p1, v2}, Lcom/ridhoae303/touchfx/TouchEvent$MultiTouchCompat;->getPointerId(Landroid/view/MotionEvent;I)I

    move-result v0

    :cond_116
    invoke-static {}, Lcom/ridhoae303/touchfx/TouchEvent;->access$L1000000()I

    move-result v1

    if-lt v1, v4, :cond_121

    invoke-static {p1, v2}, Lcom/ridhoae303/touchfx/TouchEvent$MultiTouchCompat;->getX(Landroid/view/MotionEvent;I)F

    move-result v1

    goto :goto_125

    :cond_121
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    :goto_125
    move v3, v1

    invoke-static {}, Lcom/ridhoae303/touchfx/TouchEvent;->access$L1000000()I

    move-result v1

    if-lt v1, v4, :cond_131

    invoke-static {p1, v2}, Lcom/ridhoae303/touchfx/TouchEvent$MultiTouchCompat;->getY(Landroid/view/MotionEvent;I)F

    move-result p1

    goto :goto_135

    :cond_131
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    :goto_135
    move v4, p1

    move-object v1, p0

    move v2, v0

    invoke-direct/range {v1 .. v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->begin(IFFJ)V

    :cond_13b
    :goto_13b
    invoke-virtual {p0, v5, v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->active(J)Z

    move-result p1
    :try_end_13f
    .catchall {:try_start_fe .. :try_end_13f} :catchall_149

    monitor-exit p0

    return p1

    :cond_141
    :try_start_141
    invoke-virtual {p0, v5, v6}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->active(J)Z

    move-result p1
    :try_end_145
    .catchall {:try_start_141 .. :try_end_145} :catchall_149

    monitor-exit p0

    return p1

    :goto_147
    :try_start_147
    monitor-exit p0
    :try_end_148
    .catchall {:try_start_147 .. :try_end_148} :catchall_149

    throw p1

    :catchall_149
    move-exception v0

    move-object p1, v0

    goto :goto_147
.end method

.method declared-synchronized active(J)Z
    .registers 11

    monitor-enter p0

    :try_start_1
    invoke-direct {p0, p1, p2}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->pruneAllTrails(J)V

    nop

    const/4 v0, 0x0

    move v1, v0

    :goto_7
    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    array-length v2, v2

    const/4 v3, 0x1

    if-lt v1, v2, :cond_4c

    move v1, v0

    :goto_e
    const/16 v2, 0x20

    if-lt v1, v2, :cond_31

    move v1, v0

    :goto_13
    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->particles:[Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;

    array-length v2, v2
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_5f

    if-lt v1, v2, :cond_1a

    monitor-exit p0

    return v0

    :cond_1a
    :try_start_1a
    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->particles:[Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;

    aget-object v2, v2, v1

    iget-boolean v4, v2, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->active:Z

    if-eqz v4, :cond_2e

    iget-wide v4, v2, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->startTime:J

    sub-long v4, p1, v4

    iget-wide v6, v2, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->lifeTime:J
    :try_end_28
    .catchall {:try_start_1a .. :try_end_28} :catchall_5f

    cmp-long v2, v4, v6

    if-gez v2, :cond_2e

    monitor-exit p0

    return v3

    :cond_2e
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    :cond_31
    :try_start_31
    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringStart:[J

    aget-wide v4, v2, v1

    const-wide/16 v6, 0x0

    cmp-long v2, v4, v6

    if-lez v2, :cond_49

    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->ringStart:[J

    aget-wide v4, v2, v1
    :try_end_3f
    .catchall {:try_start_31 .. :try_end_3f} :catchall_5f

    sub-long v4, p1, v4

    const-wide/16 v6, 0x320

    cmp-long v2, v4, v6

    if-gez v2, :cond_49

    monitor-exit p0

    return v3

    :cond_49
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    :cond_4c
    :try_start_4c
    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    aget-object v2, v2, v1

    iget-boolean v4, v2, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pointerDown:Z

    if-nez v4, :cond_5b

    iget v2, v2, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->count:I
    :try_end_56
    .catchall {:try_start_4c .. :try_end_56} :catchall_5f

    if-gt v2, v3, :cond_5b

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_5b
    monitor-exit p0

    return v3

    :goto_5d
    :try_start_5d
    monitor-exit p0
    :try_end_5e
    .catchall {:try_start_5d .. :try_end_5e} :catchall_5f

    throw p1

    :catchall_5f
    move-exception p1

    goto :goto_5d
.end method

.method declared-synchronized buildVertices(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;J)I
    .registers 6

    monitor-enter p0

    :try_start_1
    invoke-direct {p0, p2, p3}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->pruneAllTrails(J)V

    invoke-virtual {p1}, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->reset()V

    nop

    const/4 v0, 0x0

    :goto_9
    iget-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    array-length v1, v1

    if-lt v0, v1, :cond_1b

    invoke-direct {p0, p1, p2, p3}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendTrails(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;J)V

    invoke-direct {p0, p1, p2, p3}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendRings(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;J)V

    invoke-direct {p0, p1, p2, p3}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->appendParticles(Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;J)V

    iget p1, p1, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->vertices:I
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_27

    monitor-exit p0

    return p1

    :cond_1b
    :try_start_1b
    iget-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    aget-object v1, v1, v0

    invoke-direct {p0, v1, p2, p3}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->updateTrackColor(Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :goto_25
    monitor-exit p0
    :try_end_26
    .catchall {:try_start_1b .. :try_end_26} :catchall_27

    throw p1

    :catchall_27
    move-exception p1

    goto :goto_25
.end method

.method declared-synchronized cancelActivePointers(J)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)V"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    invoke-direct {p0, p1, p2}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->cancelPointers(J)V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_8

    monitor-exit p0

    return-void

    :goto_6
    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_8

    throw p1

    :catchall_8
    move-exception p1

    goto :goto_6
.end method

.method declared-synchronized recommendedFrameDelay(J)J
    .registers 6

    monitor-enter p0

    nop

    nop

    const/4 v0, 0x0

    move v1, v0

    :goto_5
    :try_start_5
    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    array-length v2, v2

    if-lt v1, v2, :cond_b

    goto :goto_15

    :cond_b
    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->tracks:[Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;

    aget-object v2, v2, v1

    iget-boolean v2, v2, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pointerDown:Z

    if-eqz v2, :cond_28

    nop

    const/4 v0, 0x1

    :goto_15
    if-eqz v0, :cond_24

    iget-wide v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->lastInputEventTime:J
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_2d

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x8c

    cmp-long p1, p1, v0

    if-gez p1, :cond_24

    monitor-exit p0

    const-wide/16 p1, 0x10

    return-wide p1

    :cond_24
    monitor-exit p0

    const-wide/16 p1, 0x21

    return-wide p1

    :cond_28
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :goto_2b
    :try_start_2b
    monitor-exit p0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2d

    throw p1

    :catchall_2d
    move-exception p1

    goto :goto_2b
.end method
