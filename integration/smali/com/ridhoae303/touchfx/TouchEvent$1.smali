.class Lcom/ridhoae303/touchfx/TouchEvent$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ridhoae303/touchfx/TouchEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "1"
.end annotation


# instance fields
.field private final synthetic val$activity:Landroid/app/Activity;

.field private final synthetic val$guard:Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;


# direct methods
.method constructor <init>(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;Landroid/app/Activity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$1;->val$guard:Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    iput-object p2, p0, Lcom/ridhoae303/touchfx/TouchEvent$1;->val$activity:Landroid/app/Activity;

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

    const/4 v0, 0x0

    :try_start_2
    iget-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$1;->val$guard:Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    invoke-static {v1}, Lcom/ridhoae303/touchfx/TouchEvent;->access$1000017(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)Z

    move-result v1

    if-eqz v1, :cond_14

    iget-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$1;->val$activity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$1;->val$guard:Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    invoke-static {v1, v2}, Lcom/ridhoae303/touchfx/TouchEvent;->access$1000028(Landroid/app/Activity;Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)Z

    move-result v0
    :try_end_12
    .catchall {:try_start_2 .. :try_end_12} :catchall_13

    goto :goto_14

    :catchall_13
    move-exception v1

    :cond_14
    :goto_14
    nop

    iget-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$1;->val$guard:Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    invoke-static {v1, v0}, Lcom/ridhoae303/touchfx/TouchEvent;->access$1000013(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;Z)V

    if-eqz v0, :cond_25

    :try_start_1c
    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$1;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$1;->val$guard:Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    invoke-static {v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent;->access$1000023(Landroid/app/Activity;Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V
    :try_end_23
    .catchall {:try_start_1c .. :try_end_23} :catchall_24

    goto :goto_25

    :catchall_24
    move-exception v0

    :cond_25
    :goto_25
    return-void
.end method
