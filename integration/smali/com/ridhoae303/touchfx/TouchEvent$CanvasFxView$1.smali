.class Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "1"
.end annotation


# instance fields
.field private final this$0:Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;


# direct methods
.method constructor <init>(Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView$1;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;

    return-void
.end method

.method static access$0(Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView$1;)Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;
    .registers 1

    iget-object p0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView$1;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;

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

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView$1;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->access$S1000156(Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;Z)V

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView$1;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;

    invoke-static {v0}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->access$L1000153(Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;)Z

    move-result v0

    if-nez v0, :cond_1b

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView$1;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;

    invoke-static {v0}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->access$L1000154(Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;)Z

    move-result v0

    if-nez v0, :cond_1b

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView$1;->this$0:Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;

    invoke-virtual {v0}, Lcom/ridhoae303/touchfx/TouchEvent$CanvasFxView;->invalidate()V

    :cond_1b
    return-void
.end method
