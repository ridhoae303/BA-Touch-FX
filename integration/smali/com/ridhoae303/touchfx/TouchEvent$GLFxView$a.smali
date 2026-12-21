.class Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "a"
.end annotation


# instance fields
.field private final this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;


# direct methods
.method constructor <init>(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$a;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    return-void
.end method

.method static access$0(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$a;)Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;
    .registers 1

    iget-object p0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$a;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    return-object p0
.end method


# virtual methods
.method public run()V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$a;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    invoke-static {v2}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->access$L1000099(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    :try_start_b
    iget-object v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$a;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->access$S1000103(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;Z)V

    iget-object v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$a;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    invoke-static {v3, v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->access$S1000104(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;J)V
    :try_end_16
    .catchall {:try_start_b .. :try_end_16} :catchall_2d

    monitor-exit v2

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$a;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    invoke-static {v0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->access$L1000100(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;)Z

    move-result v0

    if-nez v0, :cond_2c

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$a;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    invoke-static {v0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->access$L1000101(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;)Z

    move-result v0

    if-nez v0, :cond_2c

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$a;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    invoke-virtual {v0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->requestRender()V

    :cond_2c
    return-void

    :catchall_2d
    move-exception v0

    monitor-exit v2

    throw v0
.end method
