.class Lca/tvhome/launcher/Extra$2;
.super Ljava/lang/Object;
.source "Extra.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Extra;->screensaver()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lca/tvhome/launcher/Extra;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Extra;)V
    .locals 0

    .prologue
    .line 105
    iput-object p1, p0, Lca/tvhome/launcher/Extra$2;->this$0:Lca/tvhome/launcher/Extra;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 106
    iget-object v0, p0, Lca/tvhome/launcher/Extra$2;->this$0:Lca/tvhome/launcher/Extra;

    invoke-static {v0}, Lca/tvhome/launcher/Extra;->access$000(Lca/tvhome/launcher/Extra;)Lca/tvhome/launcher/Main;

    move-result-object v0

    invoke-static {v0}, Lca/tvhome/launcher/Screens;->saver(Landroid/app/Activity;)V

    return-void
.end method
