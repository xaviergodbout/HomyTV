.class Lca/tvhome/launcher/Panel$5;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Panel;->run(Lca/tvhome/launcher/Panel$Do;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$d:Lca/tvhome/launcher/Panel$Do;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Panel$Do;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 243
    iput-object p1, p0, Lca/tvhome/launcher/Panel$5;->val$d:Lca/tvhome/launcher/Panel$Do;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 245
    invoke-static {}, Lca/tvhome/launcher/Panel;->access$300()Lca/tvhome/launcher/Panel;

    move-result-object v1

    .line 246
    if-nez v1, :cond_0

    .line 253
    :goto_0
    return-void

    .line 248
    :cond_0
    :try_start_0
    iget-object v0, p0, Lca/tvhome/launcher/Panel$5;->val$d:Lca/tvhome/launcher/Panel$Do;

    invoke-interface {v0, v1}, Lca/tvhome/launcher/Panel$Do;->with(Lca/tvhome/launcher/Panel;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 249
    :catch_0
    move-exception v0

    .line 250
    const-string v2, "TVHome"

    const-string v3, "panel"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 251
    const-string v0, "That didn\u2019t work on this TV"

    invoke-static {v1, v0}, Lca/tvhome/launcher/Panel;->access$700(Lca/tvhome/launcher/Panel;Ljava/lang/String;)V

    goto :goto_0
.end method
