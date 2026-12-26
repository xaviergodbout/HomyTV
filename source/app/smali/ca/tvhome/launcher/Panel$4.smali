.class Lca/tvhome/launcher/Panel$4;
.super Landroid/webkit/WebView$VisualStateCallback;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Panel;->enter()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lca/tvhome/launcher/Panel;

.field final synthetic val$in:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Panel;Ljava/lang/Runnable;)V
    .locals 0

    .prologue
    .line 118
    iput-object p1, p0, Lca/tvhome/launcher/Panel$4;->this$0:Lca/tvhome/launcher/Panel;

    iput-object p2, p0, Lca/tvhome/launcher/Panel$4;->val$in:Ljava/lang/Runnable;

    invoke-direct {p0}, Landroid/webkit/WebView$VisualStateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(J)V
    .locals 1

    .prologue
    .line 119
    iget-object v0, p0, Lca/tvhome/launcher/Panel$4;->val$in:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
