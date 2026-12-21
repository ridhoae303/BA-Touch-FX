.class Lcom/ridhoae303/touchfx/TouchEvent$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ridhoae303/touchfx/TouchEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "2"
.end annotation


# instance fields
.field private final synthetic val$activity:Landroid/app/Activity;

.field private final synthetic val$guard:Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$2;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/ridhoae303/touchfx/TouchEvent$2;->val$guard:Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$2;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/ridhoae303/touchfx/TouchEvent;->access$1000029(Landroid/app/Activity;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_b

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$2;->val$guard:Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    invoke-static {v0}, Lcom/ridhoae303/touchfx/TouchEvent;->access$1000015(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V

    return-void

    :catchall_b
    move-exception v0

    iget-object v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$2;->val$guard:Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    invoke-static {v1}, Lcom/ridhoae303/touchfx/TouchEvent;->access$1000015(Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V

    throw v0
.end method
