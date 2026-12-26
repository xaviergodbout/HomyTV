.class Lca/tvhome/launcher/Panel$Bridge$3;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Lca/tvhome/launcher/Panel$Do;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Panel$Bridge;->screensaver()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lca/tvhome/launcher/Panel$Bridge;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Panel$Bridge;)V
    .locals 0

    .prologue
    .line 208
    iput-object p1, p0, Lca/tvhome/launcher/Panel$Bridge$3;->this$0:Lca/tvhome/launcher/Panel$Bridge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public with(Lca/tvhome/launcher/Panel;)V
    .locals 0

    .prologue
    .line 209
    invoke-static {p1}, Lca/tvhome/launcher/Screens;->saver(Landroid/app/Activity;)V

    return-void
.end method
