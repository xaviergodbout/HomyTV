.class Lca/tvhome/launcher/Cover$2;
.super Ljava/lang/Object;
.source "Cover.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Cover;->show(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$me:I


# direct methods
.method constructor <init>(I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 94
    iput p1, p0, Lca/tvhome/launcher/Cover$2;->val$me:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 95
    iget v0, p0, Lca/tvhome/launcher/Cover$2;->val$me:I

    invoke-static {}, Lca/tvhome/launcher/Cover;->access$200()I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-static {}, Lca/tvhome/launcher/Cover;->access$300()V

    :cond_0
    return-void
.end method
