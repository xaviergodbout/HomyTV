.class Lca/tvhome/launcher/Extra$4$1;
.super Ljava/lang/Thread;
.source "Extra.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Extra$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lca/tvhome/launcher/Extra$4;

.field final synthetic val$c:Ljava/net/Socket;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Extra$4;Ljava/lang/String;Ljava/net/Socket;)V
    .locals 0

    .prologue
    .line 142
    iput-object p1, p0, Lca/tvhome/launcher/Extra$4$1;->this$1:Lca/tvhome/launcher/Extra$4;

    iput-object p3, p0, Lca/tvhome/launcher/Extra$4$1;->val$c:Ljava/net/Socket;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 143
    iget-object v0, p0, Lca/tvhome/launcher/Extra$4$1;->this$1:Lca/tvhome/launcher/Extra$4;

    iget-object v0, v0, Lca/tvhome/launcher/Extra$4;->this$0:Lca/tvhome/launcher/Extra;

    iget-object v1, p0, Lca/tvhome/launcher/Extra$4$1;->this$1:Lca/tvhome/launcher/Extra$4;

    iget-object v1, v1, Lca/tvhome/launcher/Extra$4;->val$s:Ljava/net/ServerSocket;

    iget-object v2, p0, Lca/tvhome/launcher/Extra$4$1;->val$c:Ljava/net/Socket;

    invoke-static {v0, v1, v2}, Lca/tvhome/launcher/Extra;->access$100(Lca/tvhome/launcher/Extra;Ljava/net/ServerSocket;Ljava/net/Socket;)V

    return-void
.end method
