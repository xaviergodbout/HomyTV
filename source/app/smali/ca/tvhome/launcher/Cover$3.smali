.class Lca/tvhome/launcher/Cover$3;
.super Ljava/lang/Object;
.source "Cover.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Cover;->ready()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    .line 122
    invoke-static {}, Lca/tvhome/launcher/Cover;->access$400()Landroid/widget/ImageView;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lca/tvhome/launcher/Cover;->access$400()Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_1

    .line 132
    :cond_0
    :goto_0
    return-void

    .line 123
    :cond_1
    invoke-static {}, Lca/tvhome/launcher/Cover;->access$200()I

    move-result v0

    .line 124
    invoke-static {}, Lca/tvhome/launcher/Cover;->access$500()Landroid/webkit/WebView;

    move-result-object v1

    int-to-long v2, v0

    new-instance v4, Lca/tvhome/launcher/Cover$3$1;

    invoke-direct {v4, p0, v0}, Lca/tvhome/launcher/Cover$3$1;-><init>(Lca/tvhome/launcher/Cover$3;I)V

    invoke-virtual {v1, v2, v3, v4}, Landroid/webkit/WebView;->postVisualStateCallback(JLandroid/webkit/WebView$VisualStateCallback;)V

    goto :goto_0
.end method
