.class Lca/tvhome/launcher/Main$Bridge;
.super Ljava/lang/Object;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lca/tvhome/launcher/Main;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Bridge"
.end annotation


# instance fields
.field final synthetic this$0:Lca/tvhome/launcher/Main;


# direct methods
.method private constructor <init>(Lca/tvhome/launcher/Main;)V
    .locals 0

    .prologue
    .line 271
    iput-object p1, p0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lca/tvhome/launcher/Main;Lca/tvhome/launcher/Main$1;)V
    .locals 0

    .prologue
    .line 271
    invoke-direct {p0, p1}, Lca/tvhome/launcher/Main$Bridge;-><init>(Lca/tvhome/launcher/Main;)V

    return-void
.end method


# virtual methods
.method public apps(I)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 278
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    invoke-static {v0}, Lca/tvhome/launcher/Main;->access$1000(Lca/tvhome/launcher/Main;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lca/tvhome/launcher/Main$Bridge$1;

    invoke-direct {v1, p0, p1}, Lca/tvhome/launcher/Main$Bridge$1;-><init>(Lca/tvhome/launcher/Main$Bridge;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 281
    return-void
.end method

.method public ask(ILjava/lang/String;Ljava/lang/String;Z)V
    .locals 7
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 407
    iget-object v6, p0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    new-instance v0, Lca/tvhome/launcher/Main$Bridge$10;

    move-object v1, p0

    move v2, p4

    move-object v3, p3

    move-object v4, p2

    move v5, p1

    invoke-direct/range {v0 .. v5}, Lca/tvhome/launcher/Main$Bridge$10;-><init>(Lca/tvhome/launcher/Main$Bridge;ZLjava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v6, v0}, Lca/tvhome/launcher/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 428
    return-void
.end method

.method public backup(Ljava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    :try_start_0
    new-instance v1, Ljava/io/File;

    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lca/tvhome/launcher/Main;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const-string v2, "settings.json"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v2, Ljava/io/FileOutputStream;

    const/4 v3, 0x0

    invoke-direct {v2, v1, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    const-string v1, "UTF-8"

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    const-string v1, "TVHome"

    const-string v2, "backup"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method

.method public restore()Ljava/lang/String;
    .locals 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    :try_start_0
    new-instance v1, Ljava/io/File;

    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lca/tvhome/launcher/Main;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const-string v2, "restore.json"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, ""

    return-object v0

    :cond_0
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v0, "r"

    invoke-direct {v2, v1, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v0

    long-to-int v0, v0

    new-array v3, v0, [B

    invoke-virtual {v2, v3}, Ljava/io/RandomAccessFile;->readFully([B)V

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V

    new-instance v0, Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-direct {v0, v3, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-object v0

    :catch_0
    move-exception v0

    const-string v1, "TVHome"

    const-string v2, "restore"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string v0, ""

    goto :goto_0
.end method

.method public device()Ljava/lang/String;
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 274
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    invoke-static {v0}, Lca/tvhome/launcher/Main;->access$600(Lca/tvhome/launcher/Main;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "device"

    const-string v2, "tvhome"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public homeOn()Z
    .locals 9
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 383
    :try_start_0
    iget-object v2, p0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    invoke-virtual {v2}, Lca/tvhome/launcher/Main;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.MAIN"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v4, "android.intent.category.HOME"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    const/high16 v4, 0x10000

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v2

    .line 384
    if-eqz v2, :cond_1

    iget-object v3, p0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    invoke-virtual {v3}, Lca/tvhome/launcher/Main;->getPackageName()Ljava/lang/String;

    move-result-object v3

    iget-object v2, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 391
    :cond_0
    :goto_0
    return v0

    .line 385
    :cond_1
    iget-object v2, p0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    invoke-virtual {v2}, Lca/tvhome/launcher/Main;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "enabled_accessibility_services"

    invoke-static {v2, v3}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 386
    if-eqz v2, :cond_3

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    move v2, v1

    :goto_1
    if-ge v2, v4, :cond_3

    aget-object v5, v3, v2

    .line 387
    invoke-static {v5}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v5

    .line 388
    if-eqz v5, :cond_2

    new-instance v6, Landroid/content/ComponentName;

    iget-object v7, p0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    const-class v8, Lca/tvhome/launcher/HomeKey;

    invoke-direct {v6, v7, v8}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v5, v6}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v5

    if-nez v5, :cond_0

    .line 386
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 390
    :catch_0
    move-exception v0

    const-string v2, "TVHome"

    const-string v3, "home"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_3
    move v0, v1

    .line 391
    goto :goto_0
.end method

.method public homeSettings()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 395
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    new-instance v1, Lca/tvhome/launcher/Main$Bridge$8;

    invoke-direct {v1, p0}, Lca/tvhome/launcher/Main$Bridge$8;-><init>(Lca/tvhome/launcher/Main$Bridge;)V

    invoke-virtual {v0, v1}, Lca/tvhome/launcher/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 398
    return-void
.end method

.method public http(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 9
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 431
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    invoke-static {v0}, Lca/tvhome/launcher/Main;->access$1000(Lca/tvhome/launcher/Main;)Ljava/util/concurrent/ExecutorService;

    move-result-object v8

    new-instance v0, Lca/tvhome/launcher/Main$Bridge$11;

    move-object v1, p0

    move-object v2, p3

    move-object v3, p2

    move v4, p6

    move-object v5, p4

    move-object v6, p5

    move v7, p1

    invoke-direct/range {v0 .. v7}, Lca/tvhome/launcher/Main$Bridge$11;-><init>(Lca/tvhome/launcher/Main$Bridge;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;I)V

    invoke-interface {v8, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 460
    return-void
.end method

.method public info(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 401
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    new-instance v1, Lca/tvhome/launcher/Main$Bridge$9;

    invoke-direct {v1, p0, p1}, Lca/tvhome/launcher/Main$Bridge$9;-><init>(Lca/tvhome/launcher/Main$Bridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lca/tvhome/launcher/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 404
    return-void
.end method

.method public input(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 314
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    new-instance v1, Lca/tvhome/launcher/Main$Bridge$4;

    invoke-direct {v1, p0, p1}, Lca/tvhome/launcher/Main$Bridge$4;-><init>(Lca/tvhome/launcher/Main$Bridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lca/tvhome/launcher/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 317
    return-void
.end method

.method public inputs()Ljava/lang/String;
    .locals 7
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 302
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 304
    :try_start_0
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    const-string v1, "tv_input"

    invoke-virtual {v0, v1}, Lca/tvhome/launcher/Main;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/tv/TvInputManager;

    .line 305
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

    .line 306
    invoke-virtual {v1}, Landroid/media/tv/TvInputInfo;->isPassthroughInput()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v1}, Landroid/media/tv/TvInputInfo;->getParentId()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_0

    .line 307
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "id"

    invoke-virtual {v1}, Landroid/media/tv/TvInputInfo;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "label"

    iget-object v6, p0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    invoke-virtual {v1, v6}, Landroid/media/tv/TvInputInfo;->loadLabel(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "type"

    invoke-virtual {v1}, Landroid/media/tv/TvInputInfo;->getType()I

    move-result v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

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

    .line 309
    :catch_0
    move-exception v0

    const-string v1, "TVHome"

    const-string v3, "inputs"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 310
    :cond_1
    invoke-virtual {v2}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public launch(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 284
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    new-instance v1, Lca/tvhome/launcher/Main$Bridge$2;

    invoke-direct {v1, p0, p1}, Lca/tvhome/launcher/Main$Bridge$2;-><init>(Lca/tvhome/launcher/Main$Bridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lca/tvhome/launcher/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 288
    return-void
.end method

.method public load()Ljava/lang/String;
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 272
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    invoke-static {v0}, Lca/tvhome/launcher/Main;->access$600(Lca/tvhome/launcher/Main;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "state"

    const-string v2, "{}"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public log(Ljava/lang/String;)V
    .locals 8
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 373
    :try_start_0
    new-instance v1, Ljava/io/File;

    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lca/tvhome/launcher/Main;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const-string v2, "log.txt"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 374
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/32 v6, 0xea60

    cmp-long v0, v4, v6

    if-gez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-direct {v2, v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 375
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 376
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 378
    :goto_1
    return-void

    .line 374
    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    .line 377
    :catch_0
    move-exception v0

    const-string v1, "TVHome"

    const-string v2, "log"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1
.end method

.method public logo(ILjava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 339
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    invoke-static {v0}, Lca/tvhome/launcher/Main;->access$1000(Lca/tvhome/launcher/Main;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lca/tvhome/launcher/Main$Bridge$7;

    invoke-direct {v1, p0, p2, p1}, Lca/tvhome/launcher/Main$Bridge$7;-><init>(Lca/tvhome/launcher/Main$Bridge;Ljava/lang/String;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 368
    return-void
.end method

.method public plex(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 292
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    new-instance v1, Lca/tvhome/launcher/Main$Bridge$3;

    invoke-direct {v1, p0, p1}, Lca/tvhome/launcher/Main$Bridge$3;-><init>(Lca/tvhome/launcher/Main$Bridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lca/tvhome/launcher/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 299
    return-void
.end method

.method public save(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 273
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    invoke-static {v0}, Lca/tvhome/launcher/Main;->access$600(Lca/tvhome/launcher/Main;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "state"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public screensaver()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 321
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    new-instance v1, Lca/tvhome/launcher/Main$Bridge$5;

    invoke-direct {v1, p0}, Lca/tvhome/launcher/Main$Bridge$5;-><init>(Lca/tvhome/launcher/Main$Bridge;)V

    invoke-virtual {v0, v1}, Lca/tvhome/launcher/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 324
    return-void
.end method

.method public settings()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 327
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    new-instance v1, Lca/tvhome/launcher/Main$Bridge$6;

    invoke-direct {v1, p0}, Lca/tvhome/launcher/Main$Bridge$6;-><init>(Lca/tvhome/launcher/Main$Bridge;)V

    invoke-virtual {v0, v1}, Lca/tvhome/launcher/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 335
    return-void
.end method

.method public toast(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 275
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    invoke-static {v0, p1}, Lca/tvhome/launcher/Main;->access$700(Lca/tvhome/launcher/Main;Ljava/lang/String;)V

    return-void
.end method
