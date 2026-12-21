.class final Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;
.super Landroid/widget/FrameLayout;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ridhoae303/touchfx/TouchEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x3a
    name = "TouchDispatchLayout"
.end annotation


# instance fields
.field private layer:Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;

.field private final state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/ridhoae303/touchfx/TouchEvent$EffectState;Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;)V
    .registers 4

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    iput-object p3, p0, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->layer:Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->setClipChildren(Z)V

    invoke-virtual {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->setClipToPadding(Z)V

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3
    .annotation runtime Ljava/lang/Override;
    .end annotation

    if-eqz p1, :cond_11

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->state:Lcom/ridhoae303/touchfx/TouchEvent$EffectState;

    invoke-virtual {v0, p1}, Lcom/ridhoae303/touchfx/TouchEvent$EffectState;->accept(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->layer:Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;

    if-eqz v0, :cond_11

    invoke-interface {v0}, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;->wake()V

    :cond_11
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 2
    .annotation runtime Ljava/lang/Override;
    .end annotation

    if-nez p1, :cond_4

    const/4 p1, 0x0

    goto :goto_5

    :cond_4
    const/4 p1, 0x1

    :goto_5
    return p1
.end method

.method replaceLayer(Landroid/view/View;Landroid/view/View;Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;)Z
    .registers 7

    invoke-virtual {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->indexOfChild(Landroid/view/View;)I

    move-result v0

    const/4 v1, 0x0

    if-ltz v0, :cond_4d

    if-eqz p2, :cond_4d

    if-eqz p3, :cond_4d

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    :try_start_f
    invoke-virtual {p0, p1}, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->removeView(Landroid/view/View;)V

    iput-object p3, p0, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->layer:Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;

    invoke-virtual {p0}, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->getChildCount()I

    move-result p3

    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    invoke-virtual {p0, p2, p3, v2}, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    :try_end_1f
    .catchall {:try_start_f .. :try_end_1f} :catchall_21

    const/4 p1, 0x1

    return p1

    :catchall_21
    move-exception p3

    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p3

    if-ne p3, p0, :cond_2b

    invoke-virtual {p0, p2}, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->removeView(Landroid/view/View;)V

    :cond_2b
    instance-of p2, p1, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;

    if-eqz p2, :cond_33

    move-object p2, p1

    check-cast p2, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;

    goto :goto_37

    :cond_33
    const/4 p2, 0x0

    move-object p3, p2

    check-cast p3, Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;

    :goto_37
    iput-object p2, p0, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->layer:Lcom/ridhoae303/touchfx/TouchEvent$FxLayer;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    if-nez p2, :cond_4c

    :try_start_3f
    invoke-virtual {p0}, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->getChildCount()I

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-virtual {p0, p1, p2, v2}, Lcom/ridhoae303/touchfx/TouchEvent$TouchDispatchLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    :try_end_4a
    .catchall {:try_start_3f .. :try_end_4a} :catchall_4b

    goto :goto_4c

    :catchall_4b
    move-exception p1

    :cond_4c
    :goto_4c
    return v1

    :cond_4d
    return v1
.end method
