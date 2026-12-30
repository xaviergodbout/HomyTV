.class Lca/tvhome/launcher/Main$Bridge$4;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Main$Bridge;->input(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lca/tvhome/launcher/Main$Bridge;

.field final synthetic val$id:Ljava/lang/String;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Main$Bridge;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 314
    iput-object p1, p0, Lca/tvhome/launcher/Main$Bridge$4;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iput-object p2, p0, Lca/tvhome/launcher/Main$Bridge$4;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 315
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge$4;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iget-object v0, v0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    iget-object v3, p0, Lca/tvhome/launcher/Main$Bridge$4;->val$id:Ljava/lang/String;

    invoke-static {v3}, Landroid/media/tv/TvContract;->buildChannelUriForPassthroughInput(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v2, "This TV doesn\'t let the launcher switch inputs"

    invoke-static {v2}, Lca/tvhome/launcher/Words;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lca/tvhome/launcher/Main;->access$1200(Lca/tvhome/launcher/Main;Landroid/content/Intent;Ljava/lang/String;)Z

    .line 316
    return-void
.end method
