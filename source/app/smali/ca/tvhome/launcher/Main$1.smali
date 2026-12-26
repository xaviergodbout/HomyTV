.class Lca/tvhome/launcher/Main$1;
.super Landroid/content/BroadcastReceiver;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lca/tvhome/launcher/Main;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lca/tvhome/launcher/Main;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Main;)V
    .locals 0

    .prologue
    .line 75
    iput-object p1, p0, Lca/tvhome/launcher/Main$1;->this$0:Lca/tvhome/launcher/Main;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .prologue
    .line 76
    iget-object v0, p0, Lca/tvhome/launcher/Main$1;->this$0:Lca/tvhome/launcher/Main;

    const-string v1, "onApps()"

    invoke-static {v0, v1}, Lca/tvhome/launcher/Main;->access$000(Lca/tvhome/launcher/Main;Ljava/lang/String;)V

    return-void
.end method
