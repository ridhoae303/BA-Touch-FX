.class Lcom/ridhoae303/touchfx/TouchEvent$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ridhoae303/touchfx/TouchEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "4"
.end annotation


# instance fields
.field private final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$4;->val$activity:Landroid/app/Activity;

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

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$4;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/ridhoae303/touchfx/TouchEvent;->access$1000010(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;

    if-eqz v1, :cond_f

    check-cast v0, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;

    invoke-interface {v0}, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;->resumeLayer()V

    :cond_f
    return-void
.end method
