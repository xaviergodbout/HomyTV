.class Lca/tvhome/launcher/Update$5;
.super Ljava/lang/Object;
.source "Update.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Update;->waitForLeave()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 248
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 249
    invoke-static {}, Lca/tvhome/launcher/Update;->access$100()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1, v1}, Lca/tvhome/launcher/Update;->access$1400(Landroid/content/Context;ZZ)V

    return-void
.end method
