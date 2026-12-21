.class Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "c"
.end annotation


# instance fields
.field private attempts:I

.field private final this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;


# direct methods
.method constructor <init>(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$c;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    return-void
.end method

.method static access$0(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$c;)Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;
    .registers 1

    iget-object p0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$c;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    return-object p0
.end method


# virtual methods
.method public run()V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$c;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    invoke-static {v0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->access$L1000100(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;)Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$c;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    invoke-static {v0, p0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->access$1000124(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;Ljava/lang/Runnable;)V

    return-void

    :cond_e
    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$c;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    invoke-virtual {v0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;

    if-nez v1, :cond_38

    iget v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$c;->attempts:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$c;->attempts:I

    const/16 v1, 0x28

    if-ge v0, v1, :cond_32

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$c;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    const-wide/16 v1, 0x32

    invoke-virtual {v0, p0, v1, v2}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v0

    if-nez v0, :cond_31

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$c;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    invoke-static {v0, p0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->access$1000124(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;Ljava/lang/Runnable;)V

    :cond_31
    goto :goto_37

    :cond_32
    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$c;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    invoke-static {v0, p0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->access$1000124(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;Ljava/lang/Runnable;)V

    :goto_37
    return-void

    :cond_38
    check-cast v0, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;

    new-instance v1, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;

    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$c;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    invoke-virtual {v2}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$c;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    invoke-static {v3}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->access$L1000095(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;)Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;-><init>(Landroid/content/Context;Lcom/ridhoae303/touchfx/TouchEvent$EffectState;)V

    iget-object v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$c;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    invoke-virtual {v2}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/ridhoae303/touchfx/TouchEvent;->access$1000025(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v2

    iget-object v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$c;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    invoke-virtual {v0, v3, v1, v1}, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->replaceLayer(Landroid/view/View;Landroid/view/View;Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;)Z

    move-result v0

    if-nez v0, :cond_66

    invoke-virtual {v1}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->dispose()V

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$c;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    invoke-static {v0, p0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->access$1000124(Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;Ljava/lang/Runnable;)V

    return-void

    :cond_66
    if-eqz v2, :cond_7a

    invoke-static {v2, v1}, Lcom/ridhoae303/touchfx/TouchEvent;->access$1000027(Landroid/app/Activity;Landroid/view/View;)V

    const/4 v0, 0x0

    invoke-static {v2, v0}, Lcom/ridhoae303/touchfx/TouchEvent;->access$1000011(Landroid/app/Activity;Z)Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;

    move-result-object v0

    if-eqz v0, :cond_76

    invoke-static {v2, v0}, Lcom/ridhoae303/touchfx/TouchEvent;->access$1000023(Landroid/app/Activity;Lcom/ridhoae303/touchfx/TouchEvent$ActivityGuard;)V

    goto :goto_79

    :cond_76
    invoke-virtual {v1}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->wake()V

    :goto_79
    goto :goto_7d

    :cond_7a
    invoke-virtual {v1}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->wake()V

    :goto_7d
    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView$c;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;

    invoke-virtual {v0}, Lcom/ridhoae303/touchfx/TouchEvent$GLFxView;->dispose()V

    return-void
.end method
