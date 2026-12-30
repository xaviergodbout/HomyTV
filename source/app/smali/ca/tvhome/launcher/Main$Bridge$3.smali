.class Lca/tvhome/launcher/Main$Bridge$3;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Main$Bridge;->plex(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lca/tvhome/launcher/Main$Bridge;

.field final synthetic val$uri:Ljava/lang/String;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Main$Bridge;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 292
    iput-object p1, p0, Lca/tvhome/launcher/Main$Bridge$3;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iput-object p2, p0, Lca/tvhome/launcher/Main$Bridge$3;->val$uri:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    .line 293
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge$3;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iget-object v0, v0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    const-string v1, "com.plexapp.android"

    invoke-static {v0, v1}, Lca/tvhome/launcher/Main;->access$1100(Lca/tvhome/launcher/Main;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 294
    if-nez v1, :cond_1

    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge$3;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iget-object v0, v0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    const-string v1, "The Plex app isn\'t installed"

    invoke-static {v1}, Lca/tvhome/launcher/Words;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lca/tvhome/launcher/Main;->access$700(Lca/tvhome/launcher/Main;Ljava/lang/String;)V

    .line 298
    :cond_0
    :goto_0
    return-void

    .line 295
    :cond_1
    :try_start_0
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge$3;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iget-object v0, v0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    const-string v2, "activity"

    invoke-virtual {v0, v2}, Lca/tvhome/launcher/Main;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    const-string v2, "com.plexapp.android"

    invoke-virtual {v0, v2}, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 296
    :goto_1
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge$3;->val$uri:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2

    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge$3;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iget-object v0, v0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    iget-object v4, p0, Lca/tvhome/launcher/Main$Bridge$3;->val$uri:Ljava/lang/String;

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v3, "com.plexapp.android"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v0, v2, v3}, Lca/tvhome/launcher/Main;->access$1200(Lca/tvhome/launcher/Main;Landroid/content/Intent;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 297
    :cond_2
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge$3;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iget-object v0, v0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    const v2, 0x8000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "Plex can\'t be opened"

    invoke-static {v2}, Lca/tvhome/launcher/Words;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lca/tvhome/launcher/Main;->access$1200(Lca/tvhome/launcher/Main;Landroid/content/Intent;Ljava/lang/String;)Z

    goto :goto_0

    .line 295
    :catch_0
    move-exception v0

    const-string v2, "TVHome"

    const-string v3, "plex"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1
.end method
