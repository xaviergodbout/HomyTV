.class Lca/tvhome/launcher/Cover$6;
.super Ljava/lang/Object;
.source "Cover.java"

# interfaces
.implements Landroid/view/PixelCopy$OnPixelCopyFinishedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Cover;->shoot(Lca/tvhome/launcher/Main;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$b:Landroid/graphics/Bitmap;

.field final synthetic val$which:I


# direct methods
.method constructor <init>(ILandroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 164
    iput p1, p0, Lca/tvhome/launcher/Cover$6;->val$which:I

    iput-object p2, p0, Lca/tvhome/launcher/Cover$6;->val$b:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPixelCopyFinished(I)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 166
    invoke-static {v3}, Lca/tvhome/launcher/Cover;->access$1502(Z)Z

    .line 167
    if-nez p1, :cond_0

    iget v0, p0, Lca/tvhome/launcher/Cover$6;->val$which:I

    if-nez v0, :cond_1

    invoke-static {}, Lca/tvhome/launcher/Cover;->access$1300()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 171
    :cond_0
    :goto_0
    return-void

    .line 168
    :cond_1
    invoke-static {}, Lca/tvhome/launcher/Cover;->access$1700()[Landroid/graphics/Bitmap;

    move-result-object v0

    iget v1, p0, Lca/tvhome/launcher/Cover$6;->val$which:I

    aget-object v0, v0, v1

    invoke-static {v0}, Lca/tvhome/launcher/Cover;->access$1602(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 169
    invoke-static {}, Lca/tvhome/launcher/Cover;->access$1700()[Landroid/graphics/Bitmap;

    move-result-object v0

    iget v1, p0, Lca/tvhome/launcher/Cover$6;->val$which:I

    iget-object v2, p0, Lca/tvhome/launcher/Cover$6;->val$b:Landroid/graphics/Bitmap;

    aput-object v2, v0, v1

    .line 170
    invoke-static {}, Lca/tvhome/launcher/Cover;->access$1800()[Z

    move-result-object v0

    iget v1, p0, Lca/tvhome/launcher/Cover$6;->val$which:I

    aput-boolean v3, v0, v1

    goto :goto_0
.end method
