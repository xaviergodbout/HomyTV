.class Lca/tvhome/launcher/Update$3$1;
.super Ljava/lang/Object;
.source "Update.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Update$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lca/tvhome/launcher/Update$3;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Update$3;)V
    .locals 0

    .prologue
    .line 126
    iput-object p1, p0, Lca/tvhome/launcher/Update$3$1;->this$0:Lca/tvhome/launcher/Update$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 127
    invoke-static {}, Lca/tvhome/launcher/Update;->access$100()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lca/tvhome/launcher/Update;->access$1000()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lca/tvhome/launcher/Update;->access$1100()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lca/tvhome/launcher/Update;->access$1200()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lca/tvhome/launcher/Update;->access$100()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lca/tvhome/launcher/Update;->start(Landroid/content/Context;Z)V

    :cond_0
    return-void
.end method
