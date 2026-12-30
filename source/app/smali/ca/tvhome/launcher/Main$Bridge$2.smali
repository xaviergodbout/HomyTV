.class Lca/tvhome/launcher/Main$Bridge$2;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Main$Bridge;->launch(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lca/tvhome/launcher/Main$Bridge;

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Main$Bridge;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 284
    iput-object p1, p0, Lca/tvhome/launcher/Main$Bridge$2;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iput-object p2, p0, Lca/tvhome/launcher/Main$Bridge$2;->val$pkg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 285
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge$2;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iget-object v0, v0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    iget-object v1, p0, Lca/tvhome/launcher/Main$Bridge$2;->val$pkg:Ljava/lang/String;

    invoke-static {v0, v1}, Lca/tvhome/launcher/Main;->access$1100(Lca/tvhome/launcher/Main;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 286
    if-nez v0, :cond_0

    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge$2;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iget-object v0, v0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    const-string v1, "That app can\'t be opened"

    invoke-static {v1}, Lca/tvhome/launcher/Words;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lca/tvhome/launcher/Main;->access$700(Lca/tvhome/launcher/Main;Ljava/lang/String;)V

    .line 287
    :goto_0
    return-void

    .line 286
    :cond_0
    iget-object v1, p0, Lca/tvhome/launcher/Main$Bridge$2;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iget-object v1, v1, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    const-string v2, "That app can\'t be opened"

    invoke-static {v2}, Lca/tvhome/launcher/Words;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lca/tvhome/launcher/Main;->access$1200(Lca/tvhome/launcher/Main;Landroid/content/Intent;Ljava/lang/String;)Z

    goto :goto_0
.end method
