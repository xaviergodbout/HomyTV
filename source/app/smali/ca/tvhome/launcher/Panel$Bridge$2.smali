.class Lca/tvhome/launcher/Panel$Bridge$2;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Lca/tvhome/launcher/Panel$Do;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Panel$Bridge;->open(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lca/tvhome/launcher/Panel$Bridge;

.field final synthetic val$what:Ljava/lang/String;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Panel$Bridge;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 202
    iput-object p1, p0, Lca/tvhome/launcher/Panel$Bridge$2;->this$0:Lca/tvhome/launcher/Panel$Bridge;

    iput-object p2, p0, Lca/tvhome/launcher/Panel$Bridge$2;->val$what:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public with(Lca/tvhome/launcher/Panel;)V
    .locals 1

    .prologue
    .line 204
    iget-object v0, p0, Lca/tvhome/launcher/Panel$Bridge$2;->val$what:Ljava/lang/String;

    invoke-static {v0}, Lca/tvhome/launcher/Screens;->named(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lca/tvhome/launcher/Screens;->open(Landroid/app/Activity;[Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "This TV can\u2019t open that screen"

    invoke-static {p1, v0}, Lca/tvhome/launcher/Panel;->access$700(Lca/tvhome/launcher/Panel;Ljava/lang/String;)V

    .line 205
    :cond_0
    return-void
.end method
