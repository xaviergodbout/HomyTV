.class Lca/tvhome/launcher/Update$8;
.super Ljava/lang/Object;
.source "Update.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Update;->replaced(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 401
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 402
    invoke-static {}, Lca/tvhome/launcher/Update;->access$000()I

    move-result v0

    if-gtz v0, :cond_0

    invoke-static {}, Lca/tvhome/launcher/Update;->access$100()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lca/tvhome/launcher/Update;->access$200(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "reopen"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lca/tvhome/launcher/Update;->access$100()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lca/tvhome/launcher/Update;->access$1800(Landroid/content/Context;)V

    :cond_0
    return-void
.end method
