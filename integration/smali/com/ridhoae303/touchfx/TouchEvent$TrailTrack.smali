.class final Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ridhoae303/touchfx/TouchEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x3a
    name = "TrailTrack"
.end annotation


# instance fields
.field bubbleDistance:F

.field colorIndex:I

.field colorTransitioning:Z

.field count:I

.field currentColor:I

.field final distanceAt:[F

.field fromColor:I

.field glowDistance:F

.field lastColorChange:J

.field lastSpectralSpawn:J

.field final miterX:[F

.field final miterY:[F

.field pathDistance:F

.field pointerDown:Z

.field pointerId:I

.field previousColorIndex:I

.field previousX:F

.field previousY:F

.field releaseTime:J

.field sampleTime:J

.field sampleX:F

.field sampleY:F

.field smokeDistance:F

.field start:I

.field strokeWidth:F

.field targetColor:I

.field final time:[J

.field transitionStart:J

.field final x:[F

.field final y:[F


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x60

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->x:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->y:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->distanceAt:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->miterX:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->miterY:[F

    new-array v0, v0, [J

    iput-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->time:[J

    const/4 v0, -0x1

    iput v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pointerId:I

    return-void
.end method


# virtual methods
.method reset()V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    const/4 v0, 0x0

    iput v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->start:I

    iput v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->count:I

    const/4 v1, -0x1

    iput v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pointerId:I

    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pointerDown:Z

    const/4 v2, 0x0

    iput v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleX:F

    iput v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleY:F

    iput v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->previousX:F

    iput v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->previousY:F

    iput v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->pathDistance:F

    iput v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->bubbleDistance:F

    iput v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->smokeDistance:F

    iput v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->glowDistance:F

    iput v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->strokeWidth:F

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->sampleTime:J

    iput-wide v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->releaseTime:J

    iput-wide v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->lastColorChange:J

    iput-wide v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->transitionStart:J

    iput-wide v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->lastSpectralSpawn:J

    iput v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->colorIndex:I

    iput v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->previousColorIndex:I

    iput v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->currentColor:I

    iput v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->fromColor:I

    iput v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->targetColor:I

    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$TrailTrack;->colorTransitioning:Z

    return-void
.end method
