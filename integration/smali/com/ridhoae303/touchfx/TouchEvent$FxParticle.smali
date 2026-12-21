.class final Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ridhoae303/touchfx/TouchEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x3a
    name = "FxParticle"
.end annotation


# static fields
.field static final BUBBLE:I = 0x1

.field static final GLOW:I = 0x3

.field static final SMOKE:I = 0x2

.field static final SPECTRAL:I = 0x4


# instance fields
.field active:Z

.field alpha:I

.field color:I

.field lifeTime:J

.field phase:F

.field secondaryColor:I

.field size:F

.field startTime:J

.field type:I

.field vx:F

.field vy:F

.field wobbleAmplitude:F

.field wobbleFrequency:F

.field x:F

.field y:F


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method clear()V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->active:Z

    iput v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->type:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->startTime:J

    iput-wide v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$FxParticle;->lifeTime:J

    return-void
.end method
