.class Lca/tvhome/launcher/Main$Bridge$10$1;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Main$Bridge$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lca/tvhome/launcher/Main$Bridge$10;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Main$Bridge$10;)V
    .locals 0

    .prologue
    .line 420
    iput-object p1, p0, Lca/tvhome/launcher/Main$Bridge$10$1;->this$2:Lca/tvhome/launcher/Main$Bridge$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 5

    .prologue
    .line 421
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge$10$1;->this$2:Lca/tvhome/launcher/Main$Bridge$10;

    iget-object v0, v0, Lca/tvhome/launcher/Main$Bridge$10;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iget-object v0, v0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    iget-object v1, p0, Lca/tvhome/launcher/Main$Bridge$10$1;->this$2:Lca/tvhome/launcher/Main$Bridge$10;

    iget v1, v1, Lca/tvhome/launcher/Main$Bridge$10;->val$id:I

    const/4 v2, 0x0

    const-string v3, ""

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Lca/tvhome/launcher/Main;->access$900(Lca/tvhome/launcher/Main;IILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
