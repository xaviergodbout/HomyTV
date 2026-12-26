.class Lca/tvhome/launcher/Main$6;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Main;->say(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lca/tvhome/launcher/Main;

.field final synthetic val$m:Ljava/lang/String;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Main;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 260
    iput-object p1, p0, Lca/tvhome/launcher/Main$6;->this$0:Lca/tvhome/launcher/Main;

    iput-object p2, p0, Lca/tvhome/launcher/Main$6;->val$m:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 260
    iget-object v0, p0, Lca/tvhome/launcher/Main$6;->this$0:Lca/tvhome/launcher/Main;

    iget-object v1, p0, Lca/tvhome/launcher/Main$6;->val$m:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
