.class Lcom/ridhoae303/touchfx/TouchEvent$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ridhoae303/touchfx/TouchEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "3"
.end annotation


# instance fields
.field private final synthetic val$activity:Landroid/app/Activity;

.field private final synthetic val$guard:Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;


# direct methods
.method constructor <init>(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;Landroid/app/Activity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$3;->val$guard:Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    iput-object p2, p0, Lcom/ridhoae303/touchfx/TouchEvent$3;->val$activity:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    nop

    :try_start_1
    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$3;->val$guard:Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    monitor-enter v0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_4d

    :try_start_4
    iget-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$3;->val$guard:Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    iget-boolean v1, v1, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->destroyed:Z

    if-eqz v1, :cond_c

    monitor-exit v0

    goto :goto_44

    :cond_c
    iget-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$3;->val$guard:Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    iget v1, v1, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->desiredLifecycle:I

    if-eqz v1, :cond_43

    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$3;->val$guard:Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    iget v2, v2, Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;->appliedLifecycle:I
    :try_end_16
    .catchall {:try_start_4 .. :try_end_16} :catchall_4a

    if-eq v1, v2, :cond_43

    :try_start_18
    monitor-exit v0

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$3;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/ridhoae303/touchfx/TouchEvent;->access$1000026(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    instance-of v2, v0, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;

    if-nez v2, :cond_2a

    nop

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$3;->val$guard:Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    invoke-static {v0}, Lcom/ridhoae303/touchfx/TouchEvent;->access$1000019(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V
    :try_end_29
    .catchall {:try_start_18 .. :try_end_29} :catchall_4d

    goto :goto_49

    :cond_2a
    :try_start_2a
    check-cast v0, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;

    invoke-static {v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent;->access$1000024(Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;I)V

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$3;->val$guard:Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    invoke-static {v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent;->access$1000020(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;I)V
    :try_end_34
    .catchall {:try_start_2a .. :try_end_34} :catchall_35

    goto :goto_36

    :catchall_35
    move-exception v0

    :goto_36
    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$3;->val$guard:Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    invoke-static {v0}, Lcom/ridhoae303/touchfx/TouchEvent;->access$1000019(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$3;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$3;->val$guard:Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    invoke-static {v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent;->access$1000022(Landroid/app/Activity;Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V

    return-void

    :cond_43
    :try_start_43
    monitor-exit v0

    :goto_44
    iget-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$3;->val$guard:Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    invoke-static {v1}, Lcom/ridhoae303/touchfx/TouchEvent;->access$1000019(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V
    :try_end_49
    .catchall {:try_start_43 .. :try_end_49} :catchall_4a

    :goto_49
    return-void

    :catchall_4a
    move-exception v1

    :try_start_4b
    monitor-exit v0

    throw v1
    :try_end_4d
    .catchall {:try_start_4b .. :try_end_4d} :catchall_4d

    :catchall_4d
    move-exception v0

    iget-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$3;->val$guard:Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    invoke-static {v1}, Lcom/ridhoae303/touchfx/TouchEvent;->access$1000019(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V

    throw v0
.end method
