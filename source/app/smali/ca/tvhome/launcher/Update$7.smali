.class Lca/tvhome/launcher/Update$7;
.super Ljava/lang/Thread;
.source "Update.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Update;->start(Landroid/content/Context;ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/content/Context;

.field final synthetic val$hand:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/content/Context;Z)V
    .locals 0

    .prologue
    .line 277
    iput-object p2, p0, Lca/tvhome/launcher/Update$7;->val$a:Landroid/content/Context;

    iput-boolean p3, p0, Lca/tvhome/launcher/Update$7;->val$hand:Z

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 279
    const-string v1, "down"

    .line 281
    :try_start_0
    iget-object v0, p0, Lca/tvhome/launcher/Update$7;->val$a:Landroid/content/Context;

    invoke-static {v0}, Lca/tvhome/launcher/Update;->access$1500(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 282
    const-string v1, "install"

    .line 283
    const-string v2, "install"

    invoke-static {v2}, Lca/tvhome/launcher/Update;->access$902(Ljava/lang/String;)Ljava/lang/String;

    .line 284
    iget-object v2, p0, Lca/tvhome/launcher/Update$7;->val$a:Landroid/content/Context;

    invoke-static {v2, v0}, Lca/tvhome/launcher/Update;->access$1600(Landroid/content/Context;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 290
    :goto_0
    return-void

    .line 285
    :catch_0
    move-exception v0

    .line 286
    const-string v2, "install"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-boolean v2, p0, Lca/tvhome/launcher/Update$7;->val$hand:Z

    if-nez v2, :cond_0

    iget-object v2, p0, Lca/tvhome/launcher/Update$7;->val$a:Landroid/content/Context;

    invoke-static {v2}, Lca/tvhome/launcher/Update;->access$1700(Landroid/content/Context;)V

    .line 287
    :cond_0
    invoke-static {v1, v0}, Lca/tvhome/launcher/Update;->access$800(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 288
    const-string v0, ""

    invoke-static {v0}, Lca/tvhome/launcher/Update;->access$902(Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0
.end method
