.class Lca/tvhome/launcher/Cover$3$1;
.super Landroid/webkit/WebView$VisualStateCallback;
.source "Cover.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Cover$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lca/tvhome/launcher/Cover$3;

.field final synthetic val$me:I


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Cover$3;I)V
    .locals 0

    .prologue
    .line 124
    iput-object p1, p0, Lca/tvhome/launcher/Cover$3$1;->this$0:Lca/tvhome/launcher/Cover$3;

    iput p2, p0, Lca/tvhome/launcher/Cover$3$1;->val$me:I

    invoke-direct {p0}, Landroid/webkit/WebView$VisualStateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(J)V
    .locals 4

    .prologue
    .line 127
    invoke-static {}, Lca/tvhome/launcher/Cover;->access$400()Landroid/widget/ImageView;

    move-result-object v0

    new-instance v1, Lca/tvhome/launcher/Cover$3$1$1;

    invoke-direct {v1, p0}, Lca/tvhome/launcher/Cover$3$1$1;-><init>(Lca/tvhome/launcher/Cover$3$1;)V

    const-wide/16 v2, 0x28

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/ImageView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 130
    return-void
.end method
