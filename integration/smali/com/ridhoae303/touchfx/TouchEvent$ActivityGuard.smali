.class final Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ridhoae303/touchfx/TouchEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x3a
    name = "ActivityGuard"
.end annotation


# instance fields
.field appliedLifecycle:I

.field desiredLifecycle:I

.field destroyed:Z

.field installPending:Z

.field installed:Z

.field lifecycleDispatchPending:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->desiredLifecycle:I

    iput v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->appliedLifecycle:I

    return-void
.end method
