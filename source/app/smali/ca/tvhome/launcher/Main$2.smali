.class Lca/tvhome/launcher/Main$2;
.super Landroid/media/tv/TvInputManager$TvInputCallback;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lca/tvhome/launcher/Main;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lca/tvhome/launcher/Main;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Main;)V
    .locals 0

    .prologue
    .line 79
    iput-object p1, p0, Lca/tvhome/launcher/Main$2;->this$0:Lca/tvhome/launcher/Main;

    invoke-direct {p0}, Landroid/media/tv/TvInputManager$TvInputCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onInputAdded(Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 81
    iget-object v0, p0, Lca/tvhome/launcher/Main$2;->this$0:Lca/tvhome/launcher/Main;

    const-string v1, "onInputs()"

    invoke-static {v0, v1}, Lca/tvhome/launcher/Main;->access$000(Lca/tvhome/launcher/Main;Ljava/lang/String;)V

    return-void
.end method

.method public onInputRemoved(Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 82
    iget-object v0, p0, Lca/tvhome/launcher/Main$2;->this$0:Lca/tvhome/launcher/Main;

    const-string v1, "onInputs()"

    invoke-static {v0, v1}, Lca/tvhome/launcher/Main;->access$000(Lca/tvhome/launcher/Main;Ljava/lang/String;)V

    return-void
.end method

.method public onInputStateChanged(Ljava/lang/String;I)V
    .locals 2

    .prologue
    .line 80
    iget-object v0, p0, Lca/tvhome/launcher/Main$2;->this$0:Lca/tvhome/launcher/Main;

    const-string v1, "onInputs()"

    invoke-static {v0, v1}, Lca/tvhome/launcher/Main;->access$000(Lca/tvhome/launcher/Main;Ljava/lang/String;)V

    return-void
.end method
