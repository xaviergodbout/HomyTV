.class Lca/tvhome/launcher/Cover$1;
.super Landroid/widget/ImageView;
.source "Cover.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Cover;->set(Lca/tvhome/launcher/Main;Landroid/webkit/WebView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 51
    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .prologue
    .line 53
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    .line 54
    invoke-static {}, Lca/tvhome/launcher/Cover;->access$000()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lca/tvhome/launcher/Cover;->access$100(Landroid/graphics/Canvas;)V

    .line 55
    :cond_0
    return-void
.end method
