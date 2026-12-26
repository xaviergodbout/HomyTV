.class Lca/tvhome/launcher/Panel$Bridge$1;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Lca/tvhome/launcher/Panel$Do;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Panel$Bridge;->input(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lca/tvhome/launcher/Panel$Bridge;

.field final synthetic val$id:Ljava/lang/String;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Panel$Bridge;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 194
    iput-object p1, p0, Lca/tvhome/launcher/Panel$Bridge$1;->this$0:Lca/tvhome/launcher/Panel$Bridge;

    iput-object p2, p0, Lca/tvhome/launcher/Panel$Bridge$1;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public with(Lca/tvhome/launcher/Panel;)V
    .locals 3

    .prologue
    .line 195
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    iget-object v2, p0, Lca/tvhome/launcher/Panel$Bridge$1;->val$id:Ljava/lang/String;

    invoke-static {v2}, Landroid/media/tv/TvContract;->buildChannelUriForPassthroughInput(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p1, v0}, Lca/tvhome/launcher/Panel;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p1}, Lca/tvhome/launcher/Panel;->finish()V

    return-void
.end method
