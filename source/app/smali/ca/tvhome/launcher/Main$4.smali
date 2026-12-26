.class Lca/tvhome/launcher/Main$4;
.super Landroid/webkit/WebViewClient;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Main;->makeWeb()V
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
    .line 121
    iput-object p1, p0, Lca/tvhome/launcher/Main$4;->this$0:Lca/tvhome/launcher/Main;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 3

    .prologue
    .line 123
    iget-object v0, p0, Lca/tvhome/launcher/Main$4;->this$0:Lca/tvhome/launcher/Main;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lca/tvhome/launcher/Main;->access$202(Lca/tvhome/launcher/Main;Z)Z

    .line 124
    iget-object v0, p0, Lca/tvhome/launcher/Main$4;->this$0:Lca/tvhome/launcher/Main;

    invoke-static {v0}, Lca/tvhome/launcher/Main;->access$300(Lca/tvhome/launcher/Main;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    goto :goto_0

    .line 125
    :cond_0
    iget-object v0, p0, Lca/tvhome/launcher/Main$4;->this$0:Lca/tvhome/launcher/Main;

    invoke-static {v0}, Lca/tvhome/launcher/Main;->access$300(Lca/tvhome/launcher/Main;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 126
    return-void
.end method

.method public onRenderProcessGone(Landroid/webkit/WebView;Landroid/webkit/RenderProcessGoneDetail;)Z
    .locals 1

    .prologue
    .line 132
    invoke-virtual {p1}, Landroid/webkit/WebView;->destroy()V

    .line 133
    iget-object v0, p0, Lca/tvhome/launcher/Main$4;->this$0:Lca/tvhome/launcher/Main;

    invoke-static {v0}, Lca/tvhome/launcher/Main;->access$400(Lca/tvhome/launcher/Main;)V

    .line 134
    const/4 v0, 0x1

    return v0
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 1

    .prologue
    .line 129
    const/4 v0, 0x1

    return v0
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 1

    .prologue
    .line 128
    const/4 v0, 0x1

    return v0
.end method
