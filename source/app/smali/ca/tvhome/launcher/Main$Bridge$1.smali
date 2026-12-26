.class Lca/tvhome/launcher/Main$Bridge$1;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Main$Bridge;->apps(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lca/tvhome/launcher/Main$Bridge;

.field final synthetic val$id:I


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Main$Bridge;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 278
    iput-object p1, p0, Lca/tvhome/launcher/Main$Bridge$1;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iput p2, p0, Lca/tvhome/launcher/Main$Bridge$1;->val$id:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 279
    :try_start_0
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge$1;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iget-object v0, v0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    iget v1, p0, Lca/tvhome/launcher/Main$Bridge$1;->val$id:I

    const/16 v2, 0xc8

    iget-object v3, p0, Lca/tvhome/launcher/Main$Bridge$1;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iget-object v3, v3, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    invoke-static {v3}, Lca/tvhome/launcher/Main;->access$800(Lca/tvhome/launcher/Main;)Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Lca/tvhome/launcher/Main;->access$900(Lca/tvhome/launcher/Main;IILjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 280
    :goto_0
    return-void

    .line 279
    :catch_0
    move-exception v0

    iget-object v1, p0, Lca/tvhome/launcher/Main$Bridge$1;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iget-object v1, v1, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    iget v2, p0, Lca/tvhome/launcher/Main$Bridge$1;->val$id:I

    const/4 v3, 0x0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v2, v3, v0, v5}, Lca/tvhome/launcher/Main;->access$900(Lca/tvhome/launcher/Main;IILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method
