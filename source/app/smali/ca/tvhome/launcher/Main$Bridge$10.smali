.class Lca/tvhome/launcher/Main$Bridge$10;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Main$Bridge;->ask(ILjava/lang/String;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lca/tvhome/launcher/Main$Bridge;

.field final synthetic val$id:I

.field final synthetic val$pin:Z

.field final synthetic val$title:Ljava/lang/String;

.field final synthetic val$value:Ljava/lang/String;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Main$Bridge;ZLjava/lang/String;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 407
    iput-object p1, p0, Lca/tvhome/launcher/Main$Bridge$10;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iput-boolean p2, p0, Lca/tvhome/launcher/Main$Bridge$10;->val$pin:Z

    iput-object p3, p0, Lca/tvhome/launcher/Main$Bridge$10;->val$value:Ljava/lang/String;

    iput-object p4, p0, Lca/tvhome/launcher/Main$Bridge$10;->val$title:Ljava/lang/String;

    iput p5, p0, Lca/tvhome/launcher/Main$Bridge$10;->val$id:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 408
    new-instance v1, Landroid/widget/EditText;

    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge$10;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iget-object v0, v0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    invoke-direct {v1, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 409
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 410
    iget-boolean v0, p0, Lca/tvhome/launcher/Main$Bridge$10;->val$pin:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x12

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setInputType(I)V

    .line 412
    const/4 v0, 0x6

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 413
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge$10;->val$value:Ljava/lang/String;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 414
    invoke-virtual {v1}, Landroid/widget/EditText;->length()I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 415
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lca/tvhome/launcher/Main$Bridge$10;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iget-object v2, v2, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lca/tvhome/launcher/Main$Bridge$10;->val$title:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "OK"

    new-instance v3, Lca/tvhome/launcher/Main$Bridge$10$3;

    invoke-direct {v3, p0, v1}, Lca/tvhome/launcher/Main$Bridge$10$3;-><init>(Lca/tvhome/launcher/Main$Bridge$10;Landroid/widget/EditText;)V

    .line 416
    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "Cancel"

    invoke-static {v2}, Lca/tvhome/launcher/Words;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lca/tvhome/launcher/Main$Bridge$10$2;

    invoke-direct {v3, p0}, Lca/tvhome/launcher/Main$Bridge$10$2;-><init>(Lca/tvhome/launcher/Main$Bridge$10;)V

    .line 418
    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lca/tvhome/launcher/Main$Bridge$10$1;

    invoke-direct {v2, p0}, Lca/tvhome/launcher/Main$Bridge$10$1;-><init>(Lca/tvhome/launcher/Main$Bridge$10;)V

    .line 420
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 421
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 422
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 423
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 424
    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    .line 425
    new-instance v0, Lca/tvhome/launcher/Main$Bridge$10$4;

    invoke-direct {v0, p0, v1}, Lca/tvhome/launcher/Main$Bridge$10$4;-><init>(Lca/tvhome/launcher/Main$Bridge$10;Landroid/widget/EditText;)V

    const-wide/16 v2, 0xfa

    invoke-virtual {v1, v0, v2, v3}, Landroid/widget/EditText;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 427
    return-void

    .line 411
    :cond_0
    const/16 v0, 0x11

    goto :goto_0
.end method
