.class Lca/tvhome/launcher/Cover$4;
.super Ljava/lang/Object;
.source "Cover.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Cover;->clock(IIIIFFFILjava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$base:F

.field final synthetic val$h:I

.field final synthetic val$inSight:Z

.field final synthetic val$ink:I

.field final synthetic val$mid:F

.field final synthetic val$pattern:Ljava/lang/String;

.field final synthetic val$size:F

.field final synthetic val$w:I

.field final synthetic val$x:I

.field final synthetic val$y:I


# direct methods
.method constructor <init>(ZIIIIFFFILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 137
    iput-boolean p1, p0, Lca/tvhome/launcher/Cover$4;->val$inSight:Z

    iput p2, p0, Lca/tvhome/launcher/Cover$4;->val$w:I

    iput p3, p0, Lca/tvhome/launcher/Cover$4;->val$x:I

    iput p4, p0, Lca/tvhome/launcher/Cover$4;->val$y:I

    iput p5, p0, Lca/tvhome/launcher/Cover$4;->val$h:I

    iput p6, p0, Lca/tvhome/launcher/Cover$4;->val$size:F

    iput p7, p0, Lca/tvhome/launcher/Cover$4;->val$mid:F

    iput p8, p0, Lca/tvhome/launcher/Cover$4;->val$base:F

    iput p9, p0, Lca/tvhome/launcher/Cover$4;->val$ink:I

    iput-object p10, p0, Lca/tvhome/launcher/Cover$4;->val$pattern:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    .line 139
    iget-boolean v0, p0, Lca/tvhome/launcher/Cover$4;->val$inSight:Z

    invoke-static {v0}, Lca/tvhome/launcher/Cover;->access$602(Z)Z

    .line 140
    iget v0, p0, Lca/tvhome/launcher/Cover$4;->val$w:I

    if-nez v0, :cond_0

    .line 147
    :goto_0
    return-void

    .line 141
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    iget v1, p0, Lca/tvhome/launcher/Cover$4;->val$x:I

    iget v2, p0, Lca/tvhome/launcher/Cover$4;->val$y:I

    iget v3, p0, Lca/tvhome/launcher/Cover$4;->val$x:I

    iget v4, p0, Lca/tvhome/launcher/Cover$4;->val$w:I

    add-int/2addr v3, v4

    iget v4, p0, Lca/tvhome/launcher/Cover$4;->val$y:I

    iget v5, p0, Lca/tvhome/launcher/Cover$4;->val$h:I

    add-int/2addr v4, v5

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-static {v0}, Lca/tvhome/launcher/Cover;->access$702(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    .line 142
    iget v0, p0, Lca/tvhome/launcher/Cover$4;->val$size:F

    invoke-static {v0}, Lca/tvhome/launcher/Cover;->access$802(F)F

    .line 143
    iget v0, p0, Lca/tvhome/launcher/Cover$4;->val$mid:F

    invoke-static {v0}, Lca/tvhome/launcher/Cover;->access$902(F)F

    .line 144
    iget v0, p0, Lca/tvhome/launcher/Cover$4;->val$base:F

    invoke-static {v0}, Lca/tvhome/launcher/Cover;->access$1002(F)F

    .line 145
    iget v0, p0, Lca/tvhome/launcher/Cover$4;->val$ink:I

    invoke-static {v0}, Lca/tvhome/launcher/Cover;->access$1102(I)I

    .line 146
    iget-object v0, p0, Lca/tvhome/launcher/Cover$4;->val$pattern:Ljava/lang/String;

    invoke-static {v0}, Lca/tvhome/launcher/Cover;->access$1202(Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0
.end method
