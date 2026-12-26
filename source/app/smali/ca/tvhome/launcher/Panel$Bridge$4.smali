.class Lca/tvhome/launcher/Panel$Bridge$4;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Lca/tvhome/launcher/Panel$Do;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Panel$Bridge;->note(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lca/tvhome/launcher/Panel$Bridge;

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Panel$Bridge;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 214
    iput-object p1, p0, Lca/tvhome/launcher/Panel$Bridge$4;->this$0:Lca/tvhome/launcher/Panel$Bridge;

    iput-object p2, p0, Lca/tvhome/launcher/Panel$Bridge$4;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public with(Lca/tvhome/launcher/Panel;)V
    .locals 1

    .prologue
    .line 215
    iget-object v0, p0, Lca/tvhome/launcher/Panel$Bridge$4;->val$key:Ljava/lang/String;

    invoke-static {p1, v0}, Lca/tvhome/launcher/Notes;->open(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lca/tvhome/launcher/Panel;->finish()V

    :cond_0
    return-void
.end method
