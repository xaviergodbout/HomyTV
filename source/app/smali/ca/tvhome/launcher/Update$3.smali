.class Lca/tvhome/launcher/Update$3;
.super Ljava/lang/Thread;
.source "Update.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Update;->check(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 108
    iput-object p2, p0, Lca/tvhome/launcher/Update$3;->val$c:Landroid/content/Context;

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 111
    :try_start_0
    const-string v0, "https://api.github.com/repos/xaviergodbout/HomyTV/releases/latest"

    invoke-static {v0}, Lca/tvhome/launcher/Update;->access$300(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v1

    .line 113
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v2, 0x194

    if-ne v0, v2, :cond_0

    const-string v0, "{}"

    .line 114
    :goto_0
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 115
    iget-object v1, p0, Lca/tvhome/launcher/Update$3;->val$c:Landroid/content/Context;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v2}, Lca/tvhome/launcher/Update;->access$500(Landroid/content/Context;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 119
    const-string v0, ""

    invoke-static {v0}, Lca/tvhome/launcher/Update;->access$702(Ljava/lang/String;)Ljava/lang/String;

    .line 121
    :goto_1
    invoke-static {}, Lca/tvhome/launcher/Update;->access$200()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lca/tvhome/launcher/Update$3$1;

    invoke-direct {v1, p0}, Lca/tvhome/launcher/Update$3$1;-><init>(Lca/tvhome/launcher/Update$3;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 124
    return-void

    .line 113
    :cond_0
    :try_start_1
    invoke-static {v1}, Lca/tvhome/launcher/Update;->access$400(Ljava/net/HttpURLConnection;)Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result-object v0

    goto :goto_0

    .line 116
    :catch_0
    move-exception v0

    .line 117
    :try_start_2
    const-string v1, "check"

    invoke-static {v1, v0}, Lca/tvhome/launcher/Update;->access$600(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 119
    const-string v0, ""

    invoke-static {v0}, Lca/tvhome/launcher/Update;->access$702(Ljava/lang/String;)Ljava/lang/String;

    goto :goto_1

    :catchall_0
    move-exception v0

    const-string v1, ""

    invoke-static {v1}, Lca/tvhome/launcher/Update;->access$702(Ljava/lang/String;)Ljava/lang/String;

    .line 120
    throw v0
.end method
