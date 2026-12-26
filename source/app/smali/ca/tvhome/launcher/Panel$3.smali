.class Lca/tvhome/launcher/Panel$3;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Panel;->enter()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field done:Z

.field final synthetic this$0:Lca/tvhome/launcher/Panel;

.field final synthetic val$w:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Panel;Landroid/webkit/WebView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 106
    iput-object p1, p0, Lca/tvhome/launcher/Panel$3;->this$0:Lca/tvhome/launcher/Panel;

    iput-object p2, p0, Lca/tvhome/launcher/Panel$3;->val$w:Landroid/webkit/WebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 110
    iget-boolean v0, p0, Lca/tvhome/launcher/Panel$3;->done:Z

    if-nez v0, :cond_0

    invoke-static {}, Lca/tvhome/launcher/Panel;->access$300()Lca/tvhome/launcher/Panel;

    move-result-object v0

    iget-object v1, p0, Lca/tvhome/launcher/Panel$3;->this$0:Lca/tvhome/launcher/Panel;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lca/tvhome/launcher/Panel$3;->val$w:Landroid/webkit/WebView;

    invoke-static {}, Lca/tvhome/launcher/Panel;->access$100()Landroid/webkit/WebView;

    move-result-object v1

    if-eq v0, v1, :cond_1

    .line 115
    :cond_0
    :goto_0
    return-void

    .line 111
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lca/tvhome/launcher/Panel$3;->done:Z

    .line 112
    iget-object v0, p0, Lca/tvhome/launcher/Panel$3;->val$w:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 113
    iget-object v0, p0, Lca/tvhome/launcher/Panel$3;->val$w:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->requestFocus()Z

    .line 114
    const-string v0, "enter()"

    invoke-static {v0}, Lca/tvhome/launcher/Panel;->access$500(Ljava/lang/String;)V

    goto :goto_0
.end method
