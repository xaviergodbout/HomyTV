.class Lca/tvhome/launcher/Panel$Bridge;
.super Ljava/lang/Object;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lca/tvhome/launcher/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Bridge"
.end annotation


# instance fields
.field private final app:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 173
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lca/tvhome/launcher/Panel$Bridge;->app:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public clear(Ljava/lang/String;)V
    .locals 0
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 225
    invoke-static {}, Lca/tvhome/launcher/Notes;->clear()V

    return-void
.end method

.method public close()V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 234
    new-instance v0, Lca/tvhome/launcher/Panel$Bridge$6;

    invoke-direct {v0, p0}, Lca/tvhome/launcher/Panel$Bridge$6;-><init>(Lca/tvhome/launcher/Panel$Bridge;)V

    invoke-static {v0}, Lca/tvhome/launcher/Panel;->access$600(Lca/tvhome/launcher/Panel$Do;)V

    .line 237
    return-void
.end method

.method public input(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 196
    new-instance v0, Lca/tvhome/launcher/Panel$Bridge$1;

    invoke-direct {v0, p0, p1}, Lca/tvhome/launcher/Panel$Bridge$1;-><init>(Lca/tvhome/launcher/Panel$Bridge;Ljava/lang/String;)V

    invoke-static {v0}, Lca/tvhome/launcher/Panel;->access$600(Lca/tvhome/launcher/Panel$Do;)V

    .line 199
    return-void
.end method

.method public inputs()Ljava/lang/String;
    .locals 7
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 183
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 185
    :try_start_0
    iget-object v0, p0, Lca/tvhome/launcher/Panel$Bridge;->app:Landroid/content/Context;

    const-string v1, "tv_input"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/tv/TvInputManager;

    .line 186
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/media/tv/TvInputManager;->getTvInputList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/tv/TvInputInfo;

    .line 187
    invoke-virtual {v1}, Landroid/media/tv/TvInputInfo;->isPassthroughInput()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v1}, Landroid/media/tv/TvInputInfo;->getParentId()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_0

    .line 188
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "id"

    invoke-virtual {v1}, Landroid/media/tv/TvInputInfo;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "label"

    iget-object v6, p0, Lca/tvhome/launcher/Panel$Bridge;->app:Landroid/content/Context;

    invoke-virtual {v1, v6}, Landroid/media/tv/TvInputInfo;->loadLabel(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "state"

    invoke-virtual {v1}, Landroid/media/tv/TvInputInfo;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/tv/TvInputManager;->getInputState(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v4, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 189
    :catch_0
    move-exception v0

    .line 190
    const-string v1, "TVHome"

    const-string v3, "inputs"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 192
    :cond_1
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public network()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 178
    iget-object v0, p0, Lca/tvhome/launcher/Panel$Bridge;->app:Landroid/content/Context;

    invoke-static {v0}, Lca/tvhome/launcher/Panel;->network(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public note(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 216
    new-instance v0, Lca/tvhome/launcher/Panel$Bridge$4;

    invoke-direct {v0, p0, p1}, Lca/tvhome/launcher/Panel$Bridge$4;-><init>(Lca/tvhome/launcher/Panel$Bridge;Ljava/lang/String;)V

    invoke-static {v0}, Lca/tvhome/launcher/Panel;->access$600(Lca/tvhome/launcher/Panel$Do;)V

    .line 219
    return-void
.end method

.method public notes()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 180
    iget-object v0, p0, Lca/tvhome/launcher/Panel$Bridge;->app:Landroid/content/Context;

    invoke-static {v0}, Lca/tvhome/launcher/Notes;->list(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public open(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 202
    new-instance v0, Lca/tvhome/launcher/Panel$Bridge$2;

    invoke-direct {v0, p0, p1}, Lca/tvhome/launcher/Panel$Bridge$2;-><init>(Lca/tvhome/launcher/Panel$Bridge;Ljava/lang/String;)V

    invoke-static {v0}, Lca/tvhome/launcher/Panel;->access$600(Lca/tvhome/launcher/Panel$Do;)V

    .line 207
    return-void
.end method

.method public saved()Ljava/lang/String;
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 176
    iget-object v0, p0, Lca/tvhome/launcher/Panel$Bridge;->app:Landroid/content/Context;

    const-string v1, "home"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "state"

    const-string v2, "{}"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public screensaver()V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 210
    new-instance v0, Lca/tvhome/launcher/Panel$Bridge$3;

    invoke-direct {v0, p0}, Lca/tvhome/launcher/Panel$Bridge$3;-><init>(Lca/tvhome/launcher/Panel$Bridge;)V

    invoke-static {v0}, Lca/tvhome/launcher/Panel;->access$600(Lca/tvhome/launcher/Panel$Do;)V

    .line 213
    return-void
.end method

.method public toast(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 228
    new-instance v0, Lca/tvhome/launcher/Panel$Bridge$5;

    invoke-direct {v0, p0, p1}, Lca/tvhome/launcher/Panel$Bridge$5;-><init>(Lca/tvhome/launcher/Panel$Bridge;Ljava/lang/String;)V

    invoke-static {v0}, Lca/tvhome/launcher/Panel;->access$600(Lca/tvhome/launcher/Panel$Do;)V

    .line 231
    return-void
.end method

.method public update()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 221
    iget-object v0, p0, Lca/tvhome/launcher/Panel$Bridge;->app:Landroid/content/Context;

    invoke-static {v0}, Lca/tvhome/launcher/Update;->state(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public updateStart()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 223
    iget-object v0, p0, Lca/tvhome/launcher/Panel$Bridge;->app:Landroid/content/Context;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lca/tvhome/launcher/Update;->start(Landroid/content/Context;Z)V

    return-void
.end method
