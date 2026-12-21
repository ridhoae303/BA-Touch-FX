.class final Lcom/ridhoae303/touchfx/TouchEvent$MultiTouchCompat;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ridhoae303/touchfx/TouchEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x3a
    name = "MultiTouchCompat"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static getEventTime(Landroid/view/MotionEvent;)J
    .registers 3

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v0

    return-wide v0
.end method

.method static getHistoricalEventTime(Landroid/view/MotionEvent;I)J
    .registers 2

    invoke-virtual {p0, p1}, Landroid/view/MotionEvent;->getHistoricalEventTime(I)J

    move-result-wide p0

    return-wide p0
.end method

.method static getHistoricalX(Landroid/view/MotionEvent;II)F
    .registers 3

    invoke-virtual {p0, p1, p2}, Landroid/view/MotionEvent;->getHistoricalX(II)F

    move-result p0

    return p0
.end method

.method static getHistoricalY(Landroid/view/MotionEvent;II)F
    .registers 3

    invoke-virtual {p0, p1, p2}, Landroid/view/MotionEvent;->getHistoricalY(II)F

    move-result p0

    return p0
.end method

.method static getHistorySize(Landroid/view/MotionEvent;)I
    .registers 1

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getHistorySize()I

    move-result p0

    return p0
.end method

.method static getPointerCount(Landroid/view/MotionEvent;)I
    .registers 1

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result p0

    return p0
.end method

.method static getPointerId(Landroid/view/MotionEvent;I)I
    .registers 2

    invoke-virtual {p0, p1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p0

    return p0
.end method

.method static getX(Landroid/view/MotionEvent;I)F
    .registers 2

    invoke-virtual {p0, p1}, Landroid/view/MotionEvent;->getX(I)F

    move-result p0

    return p0
.end method

.method static getY(Landroid/view/MotionEvent;I)F
    .registers 2

    invoke-virtual {p0, p1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p0

    return p0
.end method
