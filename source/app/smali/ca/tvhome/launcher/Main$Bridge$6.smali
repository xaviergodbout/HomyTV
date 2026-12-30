.class Lca/tvhome/launcher/Main$Bridge$6;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Main$Bridge;->settings()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lca/tvhome/launcher/Main$Bridge;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Main$Bridge;)V
    .locals 0

    .prologue
    .line 327
    iput-object p1, p0, Lca/tvhome/launcher/Main$Bridge$6;->this$1:Lca/tvhome/launcher/Main$Bridge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 329
    invoke-static {}, Lca/tvhome/launcher/HomeKey;->panel()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 334
    :goto_0
    return-void

    .line 331
    :cond_0
    :try_start_0
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge$6;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iget-object v0, v0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    const-string v1, "statusbar"

    invoke-virtual {v0, v1}, Lca/tvhome/launcher/Main;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 332
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "expandNotificationsPanel"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 333
    :catch_0
    move-exception v0

    const-string v1, "TVHome"

    const-string v2, "panel"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge$6;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iget-object v0, v0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "TV settings can\'t be opened"

    invoke-static {v2}, Lca/tvhome/launcher/Words;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lca/tvhome/launcher/Main;->access$1200(Lca/tvhome/launcher/Main;Landroid/content/Intent;Ljava/lang/String;)Z

    goto :goto_0
.end method
