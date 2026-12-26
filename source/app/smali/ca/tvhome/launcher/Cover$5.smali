.class Lca/tvhome/launcher/Cover$5;
.super Ljava/lang/Object;
.source "Cover.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Cover;->shootTop(Lca/tvhome/launcher/Main;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$m:Lca/tvhome/launcher/Main;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Main;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 152
    iput-object p1, p0, Lca/tvhome/launcher/Cover$5;->val$m:Lca/tvhome/launcher/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 153
    invoke-static {}, Lca/tvhome/launcher/Cover;->access$1300()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lca/tvhome/launcher/Cover$5;->val$m:Lca/tvhome/launcher/Main;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lca/tvhome/launcher/Cover;->access$1400(Lca/tvhome/launcher/Main;I)V

    :cond_0
    return-void
.end method
