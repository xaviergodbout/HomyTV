.class Lca/tvhome/launcher/Screens$2;
.super Ljava/lang/Object;
.source "Screens.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Screens;->saver(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$began:[Z

.field final synthetic val$p:Landroid/content/SharedPreferences;

.field final synthetic val$r:Landroid/content/BroadcastReceiver;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/content/BroadcastReceiver;[ZLandroid/app/Activity;Landroid/content/SharedPreferences;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 90
    iput-object p1, p0, Lca/tvhome/launcher/Screens$2;->val$app:Landroid/content/Context;

    iput-object p2, p0, Lca/tvhome/launcher/Screens$2;->val$r:Landroid/content/BroadcastReceiver;

    iput-object p3, p0, Lca/tvhome/launcher/Screens$2;->val$began:[Z

    iput-object p4, p0, Lca/tvhome/launcher/Screens$2;->val$a:Landroid/app/Activity;

    iput-object p5, p0, Lca/tvhome/launcher/Screens$2;->val$p:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 92
    iget-object v0, p0, Lca/tvhome/launcher/Screens$2;->val$app:Landroid/content/Context;

    iget-object v1, p0, Lca/tvhome/launcher/Screens$2;->val$r:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 94
    iget-object v0, p0, Lca/tvhome/launcher/Screens$2;->val$began:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    if-nez v0, :cond_0

    iget-object v0, p0, Lca/tvhome/launcher/Screens$2;->val$a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lca/tvhome/launcher/Screens$2;->val$a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->hasWindowFocus()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    iget-object v0, p0, Lca/tvhome/launcher/Screens$2;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lca/tvhome/launcher/Screens;->access$000(Landroid/app/Activity;)V

    .line 102
    :goto_0
    return-void

    .line 95
    :cond_1
    iget-object v0, p0, Lca/tvhome/launcher/Screens$2;->val$a:Landroid/app/Activity;

    sget-object v1, Lca/tvhome/launcher/Screens;->SAVER:[Ljava/lang/String;

    invoke-static {v0, v1}, Lca/tvhome/launcher/Screens;->open(Landroid/app/Activity;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 96
    iget-object v0, p0, Lca/tvhome/launcher/Screens$2;->val$p:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "deaf"

    sget-object v2, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 97
    iget-object v0, p0, Lca/tvhome/launcher/Screens$2;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lca/tvhome/launcher/Screens;->access$000(Landroid/app/Activity;)V

    goto :goto_0

    .line 99
    :cond_2
    iget-object v0, p0, Lca/tvhome/launcher/Screens$2;->val$a:Landroid/app/Activity;

    const-string v1, "This TV doesn\u2019t let Homy TV start the screensaver"

    invoke-static {v1}, Lca/tvhome/launcher/Words;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 100
    iget-object v0, p0, Lca/tvhome/launcher/Screens$2;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lca/tvhome/launcher/Screens;->access$000(Landroid/app/Activity;)V

    goto :goto_0
.end method
