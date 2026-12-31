.class Lca/tvhome/launcher/Panel$Bridge$5;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Lca/tvhome/launcher/Panel$Do;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Panel$Bridge;->toast(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lca/tvhome/launcher/Panel$Bridge;

.field final synthetic val$t:Ljava/lang/String;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Panel$Bridge;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 228
    iput-object p1, p0, Lca/tvhome/launcher/Panel$Bridge$5;->this$0:Lca/tvhome/launcher/Panel$Bridge;

    iput-object p2, p0, Lca/tvhome/launcher/Panel$Bridge$5;->val$t:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public with(Lca/tvhome/launcher/Panel;)V
    .locals 1

    .prologue
    .line 229
    iget-object v0, p0, Lca/tvhome/launcher/Panel$Bridge$5;->val$t:Ljava/lang/String;

    invoke-static {p1, v0}, Lca/tvhome/launcher/Panel;->access$700(Lca/tvhome/launcher/Panel;Ljava/lang/String;)V

    return-void
.end method
