.class Lca/tvhome/launcher/Main$5;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Main;->js(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lca/tvhome/launcher/Main;

.field final synthetic val$code:Ljava/lang/String;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Main;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 143
    iput-object p1, p0, Lca/tvhome/launcher/Main$5;->this$0:Lca/tvhome/launcher/Main;

    iput-object p2, p0, Lca/tvhome/launcher/Main$5;->val$code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 144
    iget-object v0, p0, Lca/tvhome/launcher/Main$5;->this$0:Lca/tvhome/launcher/Main;

    invoke-static {v0}, Lca/tvhome/launcher/Main;->access$200(Lca/tvhome/launcher/Main;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lca/tvhome/launcher/Main$5;->this$0:Lca/tvhome/launcher/Main;

    invoke-static {v0}, Lca/tvhome/launcher/Main;->access$500(Lca/tvhome/launcher/Main;)Landroid/webkit/WebView;

    move-result-object v0

    iget-object v1, p0, Lca/tvhome/launcher/Main$5;->val$code:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lca/tvhome/launcher/Main$5;->val$code:Ljava/lang/String;

    const-string v1, "reply("

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lca/tvhome/launcher/Main$5;->this$0:Lca/tvhome/launcher/Main;

    invoke-static {v0}, Lca/tvhome/launcher/Main;->access$300(Lca/tvhome/launcher/Main;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lca/tvhome/launcher/Main$5;->val$code:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method
