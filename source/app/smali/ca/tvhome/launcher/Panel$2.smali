.class Lca/tvhome/launcher/Panel$2;
.super Landroid/webkit/WebViewClient;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Panel;->load(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 68
    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 70
    invoke-static {}, Lca/tvhome/launcher/Panel;->access$100()Landroid/webkit/WebView;

    move-result-object v0

    if-eq p1, v0, :cond_1

    .line 73
    :cond_0
    :goto_0
    return-void

    .line 71
    :cond_1
    const/4 v0, 0x1

    invoke-static {v0}, Lca/tvhome/launcher/Panel;->access$202(Z)Z

    .line 72
    invoke-static {}, Lca/tvhome/launcher/Panel;->access$300()Lca/tvhome/launcher/Panel;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lca/tvhome/launcher/Panel;->access$300()Lca/tvhome/launcher/Panel;

    move-result-object v0

    invoke-static {v0}, Lca/tvhome/launcher/Panel;->access$400(Lca/tvhome/launcher/Panel;)V

    goto :goto_0
.end method

.method public onRenderProcessGone(Landroid/webkit/WebView;Landroid/webkit/RenderProcessGoneDetail;)Z
    .locals 1

    .prologue
    .line 77
    invoke-static {}, Lca/tvhome/launcher/Panel;->access$100()Landroid/webkit/WebView;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 78
    const/4 v0, 0x0

    invoke-static {v0}, Lca/tvhome/launcher/Panel;->access$102(Landroid/webkit/WebView;)Landroid/webkit/WebView;

    .line 79
    const/4 v0, 0x0

    invoke-static {v0}, Lca/tvhome/launcher/Panel;->access$202(Z)Z

    .line 80
    invoke-static {}, Lca/tvhome/launcher/Panel;->access$300()Lca/tvhome/launcher/Panel;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lca/tvhome/launcher/Panel;->access$300()Lca/tvhome/launcher/Panel;

    move-result-object v0

    invoke-virtual {v0}, Lca/tvhome/launcher/Panel;->finish()V

    .line 82
    :cond_0
    invoke-virtual {p1}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 83
    :cond_1
    invoke-virtual {p1}, Landroid/webkit/WebView;->destroy()V

    .line 84
    const/4 v0, 0x1

    return v0
.end method
