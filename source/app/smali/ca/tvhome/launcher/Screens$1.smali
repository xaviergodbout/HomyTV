.class Lca/tvhome/launcher/Screens$1;
.super Landroid/content/BroadcastReceiver;
.source "Screens.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Screens;->saver(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$began:[Z


# direct methods
.method constructor <init>([Z)V
    .locals 0

    .prologue
    .line 80
    iput-object p1, p0, Lca/tvhome/launcher/Screens$1;->val$began:[Z

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .prologue
    .line 81
    iget-object v0, p0, Lca/tvhome/launcher/Screens$1;->val$began:[Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    aput-boolean v2, v0, v1

    return-void
.end method
