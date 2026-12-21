.class final Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ridhoae303/touchfx/TouchEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x3a
    name = "VertexWriter"
.end annotation


# instance fields
.field final data:Ljava/nio/FloatBuffer;

.field final maxVertices:I

.field overflow:Z

.field private positionScale:F

.field private scalePivotX:F

.field private scalePivotY:F

.field vertices:I


# direct methods
.method constructor <init>(Ljava/nio/FloatBuffer;I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000  # 1.0f

    iput v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->positionScale:F

    iput-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->data:Ljava/nio/FloatBuffer;

    iput p2, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->maxVertices:I

    return-void
.end method


# virtual methods
.method clearPositionScale()V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    const/high16 v0, 0x3f800000  # 1.0f

    iput v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->positionScale:F

    return-void
.end method

.method reset()V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    const/4 v0, 0x0

    iput v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->vertices:I

    iput-boolean v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->overflow:Z

    const/high16 v0, 0x3f800000  # 1.0f

    iput v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->positionScale:F

    iget-object v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->data:Ljava/nio/FloatBuffer;

    invoke-virtual {v0}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    return-void
.end method

.method setPositionScale(FFF)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FFF)V"
        }
    .end annotation

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_30

    invoke-static {p1}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v0

    if-nez v0, :cond_30

    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_30

    invoke-static {p2}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v0

    if-nez v0, :cond_30

    invoke-static {p3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_30

    invoke-static {p3}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v0

    if-nez v0, :cond_30

    const/4 v0, 0x0

    cmpg-float v0, p3, v0

    if-lez v0, :cond_30

    iput p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->scalePivotX:F

    iput p2, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->scalePivotY:F

    iput p3, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->positionScale:F

    return-void

    :cond_30
    const/high16 p1, 0x3f800000  # 1.0f

    iput p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->positionScale:F

    return-void
.end method

.method triangle(FFIFFFIFFFIF)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FFIFFFIFFFIF)V"
        }
    .end annotation

    iget v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->vertices:I

    add-int/lit8 v0, v0, 0x3

    iget v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->maxVertices:I

    if-le v0, v1, :cond_c

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->overflow:Z

    return-void

    :cond_c
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->vertex(FFIF)V

    invoke-virtual {p0, p5, p6, p7, p8}, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->vertex(FFIF)V

    invoke-virtual {p0, p9, p10, p11, p12}, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->vertex(FFIF)V

    return-void
.end method

.method vertex(FFIF)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FFIF)V"
        }
    .end annotation

    iget v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->vertices:I

    iget v1, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->maxVertices:I

    const/4 v2, 0x1

    if-lt v0, v1, :cond_a

    iput-boolean v2, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->overflow:Z

    return-void

    :cond_a
    iget v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->positionScale:F

    const/high16 v1, 0x3f800000  # 1.0f

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_24

    iget v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->scalePivotX:F

    iget v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->scalePivotX:F

    sub-float/2addr p1, v3

    iget v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->positionScale:F

    mul-float/2addr p1, v3

    add-float/2addr p1, v0

    iget v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->scalePivotY:F

    iget v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->scalePivotY:F

    sub-float/2addr p2, v3

    iget v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->positionScale:F

    mul-float/2addr p2, v3

    add-float/2addr p2, v0

    :cond_24
    iget v0, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->vertices:I

    mul-int/lit8 v0, v0, 0x6

    iget-object v3, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->data:Ljava/nio/FloatBuffer;

    invoke-virtual {v3, v0, p1}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    iget-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->data:Ljava/nio/FloatBuffer;

    add-int/lit8 v3, v0, 0x1

    invoke-virtual {p1, v3, p2}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    iget-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->data:Ljava/nio/FloatBuffer;

    add-int/lit8 p2, v0, 0x2

    invoke-static {p3}, Landroid/graphics/Color;->red(I)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x437f0000  # 255.0f

    div-float/2addr v3, v4

    invoke-virtual {p1, p2, v3}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    iget-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->data:Ljava/nio/FloatBuffer;

    add-int/lit8 p2, v0, 0x3

    invoke-static {p3}, Landroid/graphics/Color;->green(I)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v4

    invoke-virtual {p1, p2, v3}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    iget-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->data:Ljava/nio/FloatBuffer;

    add-int/lit8 p2, v0, 0x4

    invoke-static {p3}, Landroid/graphics/Color;->blue(I)I

    move-result p3

    int-to-float p3, p3

    div-float/2addr p3, v4

    invoke-virtual {p1, p2, p3}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    iget-object p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->data:Ljava/nio/FloatBuffer;

    add-int/lit8 v0, v0, 0x5

    const/4 p2, 0x0

    invoke-static {v1, p4}, Ljava/lang/Math;->min(FF)F

    move-result p3

    invoke-static {p2, p3}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-virtual {p1, v0, p2}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    iget p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->vertices:I

    add-int/2addr p1, v2

    iput p1, p0, Lcom/ridhoae303/touchfx/TouchEvent$VertexWriter;->vertices:I

    return-void
.end method
