.class Lca/tvhome/launcher/Cover$3$1$1;
.super Ljava/lang/Object;
.source "Cover.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Cover$3$1;->onComplete(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lca/tvhome/launcher/Cover$3$1;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Cover$3$1;)V
    .locals 0

    .prologue
    .line 127
    iput-object p1, p0, Lca/tvhome/launcher/Cover$3$1$1;->this$1:Lca/tvhome/launcher/Cover$3$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 128
    iget-object v0, p0, Lca/tvhome/launcher/Cover$3$1$1;->this$1:Lca/tvhome/launcher/Cover$3$1;

    iget v0, v0, Lca/tvhome/launcher/Cover$3$1;->val$me:I

    invoke-static {}, Lca/tvhome/launcher/Cover;->access$200()I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-static {}, Lca/tvhome/launcher/Cover;->access$300()V

    :cond_0
    return-void
.end method
