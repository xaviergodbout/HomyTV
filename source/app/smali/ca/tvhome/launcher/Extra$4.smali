.class Lca/tvhome/launcher/Extra$4;
.super Ljava/lang/Thread;
.source "Extra.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Extra;->iconPage(Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lca/tvhome/launcher/Extra;

.field final synthetic val$s:Ljava/net/ServerSocket;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Extra;Ljava/lang/String;Ljava/net/ServerSocket;)V
    .locals 0

    .prologue
    .line 141
    iput-object p1, p0, Lca/tvhome/launcher/Extra$4;->this$0:Lca/tvhome/launcher/Extra;

    iput-object p3, p0, Lca/tvhome/launcher/Extra$4;->val$s:Ljava/net/ServerSocket;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 143
    :cond_0
    :goto_0
    iget-object v0, p0, Lca/tvhome/launcher/Extra$4;->val$s:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_1

    .line 144
    :try_start_0
    iget-object v0, p0, Lca/tvhome/launcher/Extra$4;->val$s:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v0

    .line 145
    new-instance v1, Lca/tvhome/launcher/Extra$4$1;

    const-string v2, "icons-1"

    invoke-direct {v1, p0, v2, v0}, Lca/tvhome/launcher/Extra$4$1;-><init>(Lca/tvhome/launcher/Extra$4;Ljava/lang/String;Ljava/net/Socket;)V

    .line 147
    invoke-virtual {v1}, Lca/tvhome/launcher/Extra$4$1;->start()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 148
    :catch_0
    move-exception v0

    .line 149
    iget-object v1, p0, Lca/tvhome/launcher/Extra$4;->val$s:Ljava/net/ServerSocket;

    invoke-virtual {v1}, Ljava/net/ServerSocket;->isClosed()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "TVHome"

    const-string v2, "icons"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    .line 151
    :cond_1
    return-void
.end method
