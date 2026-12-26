.class Lca/tvhome/launcher/Main$Bridge$10$3;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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

.field final synthetic val$t:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Main$Bridge$10;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 416
    iput-object p1, p0, Lca/tvhome/launcher/Main$Bridge$10$3;->this$2:Lca/tvhome/launcher/Main$Bridge$10;

    iput-object p2, p0, Lca/tvhome/launcher/Main$Bridge$10$3;->val$t:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 5

    .prologue
    .line 417
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge$10$3;->this$2:Lca/tvhome/launcher/Main$Bridge$10;

    iget-object v0, v0, Lca/tvhome/launcher/Main$Bridge$10;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iget-object v0, v0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    iget-object v1, p0, Lca/tvhome/launcher/Main$Bridge$10$3;->this$2:Lca/tvhome/launcher/Main$Bridge$10;

    iget v1, v1, Lca/tvhome/launcher/Main$Bridge$10;->val$id:I

    const/16 v2, 0xc8

    iget-object v3, p0, Lca/tvhome/launcher/Main$Bridge$10$3;->val$t:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-interface {v3}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Lca/tvhome/launcher/Main;->access$900(Lca/tvhome/launcher/Main;IILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
