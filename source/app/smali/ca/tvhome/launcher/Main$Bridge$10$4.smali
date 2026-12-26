.class Lca/tvhome/launcher/Main$Bridge$10$4;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Ljava/lang/Runnable;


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
    .line 425
    iput-object p1, p0, Lca/tvhome/launcher/Main$Bridge$10$4;->this$2:Lca/tvhome/launcher/Main$Bridge$10;

    iput-object p2, p0, Lca/tvhome/launcher/Main$Bridge$10$4;->val$t:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 426
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge$10$4;->this$2:Lca/tvhome/launcher/Main$Bridge$10;

    iget-object v0, v0, Lca/tvhome/launcher/Main$Bridge$10;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iget-object v0, v0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Lca/tvhome/launcher/Main;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Lca/tvhome/launcher/Main$Bridge$10$4;->val$t:Landroid/widget/EditText;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    return-void
.end method
