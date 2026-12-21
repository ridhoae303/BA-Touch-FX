.class Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "b"
.end annotation


# instance fields
.field private final this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;


# direct methods
.method constructor <init>(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$b;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    return-void
.end method

.method static access$0(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$b;)Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;
    .registers 1

    iget-object p0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$b;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    return-object p0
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

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$b;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->access$S1000108(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;Z)V

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$b;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    invoke-static {v0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->access$L1000100(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;)Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$b;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    invoke-static {v0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->access$L1000101(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;)Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$b;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    invoke-static {v0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->access$L1000107(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;)Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$b;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    invoke-virtual {v0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->requestCanvasFallback()V

    :cond_23
    return-void
.end method
