.class public Lca/tvhome/launcher/Main;
.super Landroid/app/Activity;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lca/tvhome/launcher/Main$Bridge;
    }
.end annotation


# static fields
.field private static final PAGE:Ljava/lang/String; = "file:///android_asset/home.html"

.field private static final PLEX:Ljava/lang/String; = "com.plexapp.android"

.field private static final TAG:Ljava/lang/String; = "TVHome"


# instance fields
.field private final early:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final inputsChanged:Landroid/media/tv/TvInputManager$TvInputCallback;

.field private longPressed:Z

.field private final packages:Landroid/content/BroadcastReceiver;

.field private final pool:Ljava/util/concurrent/ExecutorService;

.field private prefs:Landroid/content/SharedPreferences;

.field private ready:Z

.field private web:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 63
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lca/tvhome/launcher/Main;->early:Ljava/util/List;

    .line 73
    const/16 v0, 0x8

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lca/tvhome/launcher/Main;->pool:Ljava/util/concurrent/ExecutorService;

    .line 75
    new-instance v0, Lca/tvhome/launcher/Main$1;

    invoke-direct {v0, p0}, Lca/tvhome/launcher/Main$1;-><init>(Lca/tvhome/launcher/Main;)V

    iput-object v0, p0, Lca/tvhome/launcher/Main;->packages:Landroid/content/BroadcastReceiver;

    .line 79
    new-instance v0, Lca/tvhome/launcher/Main$2;

    invoke-direct {v0, p0}, Lca/tvhome/launcher/Main$2;-><init>(Lca/tvhome/launcher/Main;)V

    iput-object v0, p0, Lca/tvhome/launcher/Main;->inputsChanged:Landroid/media/tv/TvInputManager$TvInputCallback;

    return-void
.end method

.method static synthetic access$000(Lca/tvhome/launcher/Main;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 63
    invoke-direct {p0, p1}, Lca/tvhome/launcher/Main;->js(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000(Lca/tvhome/launcher/Main;)Ljava/util/concurrent/ExecutorService;
    .locals 1

    .prologue
    .line 63
    iget-object v0, p0, Lca/tvhome/launcher/Main;->pool:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method static synthetic access$1100(Lca/tvhome/launcher/Main;Ljava/lang/String;)Landroid/content/Intent;
    .locals 1

    .prologue
    .line 63
    invoke-direct {p0, p1}, Lca/tvhome/launcher/Main;->launchIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1200(Lca/tvhome/launcher/Main;Landroid/content/Intent;Ljava/lang/String;)Z
    .locals 1

    .prologue
    .line 63
    invoke-direct {p0, p1, p2}, Lca/tvhome/launcher/Main;->go(Landroid/content/Intent;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$1300(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/Bitmap;
    .locals 1

    .prologue
    .line 63
    invoke-static {p0, p1, p2}, Lca/tvhome/launcher/Main;->draw(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1400(Lca/tvhome/launcher/Main;Ljava/lang/String;Landroid/graphics/Bitmap;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 63
    invoke-direct {p0, p1, p2}, Lca/tvhome/launcher/Main;->png(Ljava/lang/String;Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200(Lca/tvhome/launcher/Main;)Z
    .locals 1

    .prologue
    .line 63
    iget-boolean v0, p0, Lca/tvhome/launcher/Main;->ready:Z

    return v0
.end method

.method static synthetic access$202(Lca/tvhome/launcher/Main;Z)Z
    .locals 0

    .prologue
    .line 63
    iput-boolean p1, p0, Lca/tvhome/launcher/Main;->ready:Z

    return p1
.end method

.method static synthetic access$300(Lca/tvhome/launcher/Main;)Ljava/util/List;
    .locals 1

    .prologue
    .line 63
    iget-object v0, p0, Lca/tvhome/launcher/Main;->early:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$400(Lca/tvhome/launcher/Main;)V
    .locals 0

    .prologue
    .line 63
    invoke-direct {p0}, Lca/tvhome/launcher/Main;->makeWeb()V

    return-void
.end method

.method static synthetic access$500(Lca/tvhome/launcher/Main;)Landroid/webkit/WebView;
    .locals 1

    .prologue
    .line 63
    iget-object v0, p0, Lca/tvhome/launcher/Main;->web:Landroid/webkit/WebView;

    return-object v0
.end method

.method static synthetic access$600(Lca/tvhome/launcher/Main;)Landroid/content/SharedPreferences;
    .locals 1

    .prologue
    .line 63
    iget-object v0, p0, Lca/tvhome/launcher/Main;->prefs:Landroid/content/SharedPreferences;

    return-object v0
.end method

.method static synthetic access$700(Lca/tvhome/launcher/Main;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 63
    invoke-direct {p0, p1}, Lca/tvhome/launcher/Main;->say(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Lca/tvhome/launcher/Main;)Lorg/json/JSONArray;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 63
    invoke-direct {p0}, Lca/tvhome/launcher/Main;->listApps()Lorg/json/JSONArray;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$900(Lca/tvhome/launcher/Main;IILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 63
    invoke-direct {p0, p1, p2, p3, p4}, Lca/tvhome/launcher/Main;->reply(IILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static color(Landroid/graphics/Bitmap;)Ljava/lang/String;
    .locals 14

    .prologue
    .line 198
    const-wide/16 v8, 0x0

    const-wide/16 v6, 0x0

    const-wide/16 v4, 0x0

    const-wide/16 v2, 0x0

    .line 199
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-ge v0, v1, :cond_2

    const/4 v1, 0x0

    :goto_1
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    if-ge v1, v10, :cond_1

    .line 200
    invoke-virtual {p0, v1, v0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v10

    .line 201
    ushr-int/lit8 v11, v10, 0x18

    const/16 v12, 0xc8

    if-ge v11, v12, :cond_0

    .line 199
    :goto_2
    add-int/lit8 v1, v1, 0x6

    goto :goto_1

    .line 202
    :cond_0
    shr-int/lit8 v11, v10, 0x10

    and-int/lit16 v11, v11, 0xff

    int-to-long v12, v11

    add-long/2addr v8, v12

    shr-int/lit8 v11, v10, 0x8

    and-int/lit16 v11, v11, 0xff

    int-to-long v12, v11

    add-long/2addr v6, v12

    and-int/lit16 v10, v10, 0xff

    int-to-long v10, v10

    add-long/2addr v4, v10

    const-wide/16 v10, 0x1

    add-long/2addr v2, v10

    goto :goto_2

    .line 199
    :cond_1
    add-int/lit8 v0, v0, 0x6

    goto :goto_0

    .line 204
    :cond_2
    const-wide/16 v0, 0x0

    cmp-long v0, v2, v0

    if-nez v0, :cond_3

    const-string v0, "#2b3040"

    .line 205
    :goto_3
    return-object v0

    :cond_3
    const-string v0, "#%02x%02x%02x"

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v10, 0x0

    div-long/2addr v8, v2

    const-wide/16 v12, 0x6

    mul-long/2addr v8, v12

    const-wide/16 v12, 0xa

    div-long/2addr v8, v12

    long-to-int v8, v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v1, v10

    const/4 v8, 0x1

    div-long/2addr v6, v2

    const-wide/16 v10, 0x6

    mul-long/2addr v6, v10

    const-wide/16 v10, 0xa

    div-long/2addr v6, v10

    long-to-int v6, v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v1, v8

    const/4 v6, 0x2

    div-long v2, v4, v2

    const-wide/16 v4, 0x6

    mul-long/2addr v2, v4

    const-wide/16 v4, 0xa

    div-long/2addr v2, v4

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v6

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_3
.end method

.method private static draw(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/Bitmap;
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 190
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 191
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 192
    invoke-virtual {p0, v2, v2, p1, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 193
    invoke-virtual {p0, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 194
    return-object v0
.end method

.method private go(Landroid/content/Intent;Ljava/lang/String;)Z
    .locals 3

    .prologue
    .line 245
    const/high16 v0, 0x10000000

    :try_start_0
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lca/tvhome/launcher/Main;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    .line 249
    :goto_0
    return v0

    .line 246
    :catch_0
    move-exception v0

    .line 247
    const-string v1, "TVHome"

    const-string v2, "open failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 248
    if-eqz p2, :cond_0

    invoke-direct {p0, p2}, Lca/tvhome/launcher/Main;->say(Ljava/lang/String;)V

    .line 249
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private js(Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 143
    new-instance v0, Lca/tvhome/launcher/Main$5;

    invoke-direct {v0, p0, p1}, Lca/tvhome/launcher/Main$5;-><init>(Lca/tvhome/launcher/Main;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lca/tvhome/launcher/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 146
    return-void
.end method

.method private launchIntent(Ljava/lang/String;)Landroid/content/Intent;
    .locals 2

    .prologue
    .line 254
    invoke-virtual {p0}, Lca/tvhome/launcher/Main;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 255
    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManager;->getLeanbackLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 256
    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    goto :goto_0
.end method

.method private listApps()Lorg/json/JSONArray;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 219
    invoke-virtual {p0}, Lca/tvhome/launcher/Main;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 220
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    .line 221
    const/4 v0, 0x2

    new-array v5, v0, [Ljava/lang/String;

    const-string v0, "android.intent.category.LEANBACK_LAUNCHER"

    aput-object v0, v5, v2

    const/4 v0, 0x1

    const-string v1, "android.intent.category.LAUNCHER"

    aput-object v1, v5, v0

    array-length v6, v5

    move v1, v2

    :goto_0
    if-ge v1, v6, :cond_2

    aget-object v0, v5, v1

    .line 222
    new-instance v7, Landroid/content/Intent;

    const-string v8, "android.intent.action.MAIN"

    invoke-direct {v7, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v3, v0, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_0
    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    .line 223
    iget-object v8, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v8, v8, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-interface {v4, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_0

    iget-object v8, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v8, v8, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p0}, Lca/tvhome/launcher/Main;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_0

    .line 224
    iget-object v8, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v8, v8, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-interface {v4, v8, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 221
    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 225
    :cond_2
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 226
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/util/Map$Entry;

    .line 228
    :try_start_0
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    iget-object v2, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 229
    iget-object v0, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    const/4 v6, 0x0

    invoke-virtual {v3, v0, v6}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-wide v6, v0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    .line 230
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "id"

    iget-object v9, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v8, "label"

    iget-object v9, v2, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v9, v3}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v8

    .line 231
    invoke-virtual {v2, v3}, Landroid/content/pm/ActivityInfo;->loadBanner(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 232
    if-nez v0, :cond_3

    iget-object v0, v2, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v0, v3}, Landroid/content/pm/ApplicationInfo;->loadBanner(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 233
    :cond_3
    if-eqz v0, :cond_4

    const-string v9, "banner"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v11, "-b"

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v11, 0x1e0

    const/16 v12, 0x10e

    invoke-static {v0, v11, v12}, Lca/tvhome/launcher/Main;->draw(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-direct {p0, v2, v0}, Lca/tvhome/launcher/Main;->png(Ljava/lang/String;Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "?"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 238
    :goto_3
    invoke-virtual {v5, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_2

    .line 239
    :catch_0
    move-exception v0

    move-object v2, v0

    const-string v6, "TVHome"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "skip "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto/16 :goto_2

    .line 235
    :cond_4
    :try_start_1
    invoke-virtual {v2, v3}, Landroid/content/pm/ActivityInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/16 v9, 0x90

    const/16 v10, 0x90

    invoke-static {v0, v9, v10}, Lca/tvhome/launcher/Main;->draw(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 236
    const-string v9, "icon"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v11, "-i"

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, v0}, Lca/tvhome/launcher/Main;->png(Ljava/lang/String;Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v10, "?"

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v9, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v6, "color"

    invoke-static {v0}, Lca/tvhome/launcher/Main;->color(Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    .line 241
    :cond_5
    return-object v5
.end method

.method private makeWeb()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 102
    iput-boolean v3, p0, Lca/tvhome/launcher/Main;->ready:Z

    .line 103
    iget-object v0, p0, Lca/tvhome/launcher/Main;->early:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 104
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lca/tvhome/launcher/Main;->web:Landroid/webkit/WebView;

    .line 105
    iget-object v0, p0, Lca/tvhome/launcher/Main;->web:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 106
    iget-object v0, p0, Lca/tvhome/launcher/Main;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setFocusable(Z)V

    .line 107
    iget-object v0, p0, Lca/tvhome/launcher/Main;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, v3}, Landroid/webkit/WebView;->setVerticalScrollBarEnabled(Z)V

    .line 108
    iget-object v0, p0, Lca/tvhome/launcher/Main;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, v3}, Landroid/webkit/WebView;->setHorizontalScrollBarEnabled(Z)V

    .line 109
    iget-object v0, p0, Lca/tvhome/launcher/Main;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    .line 110
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 111
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 112
    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    .line 113
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 114
    iget-object v0, p0, Lca/tvhome/launcher/Main;->web:Landroid/webkit/WebView;

    new-instance v1, Lca/tvhome/launcher/Main$Bridge;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lca/tvhome/launcher/Main$Bridge;-><init>(Lca/tvhome/launcher/Main;Lca/tvhome/launcher/Main$1;)V

    const-string v2, "Native"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lca/tvhome/launcher/Main;->web:Landroid/webkit/WebView;

    new-instance v1, Lca/tvhome/launcher/Extra;

    invoke-direct {v1, p0}, Lca/tvhome/launcher/Extra;-><init>(Lca/tvhome/launcher/Main;)V

    const-string v2, "Extra"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 115
    iget-object v0, p0, Lca/tvhome/launcher/Main;->web:Landroid/webkit/WebView;

    new-instance v1, Lca/tvhome/launcher/Main$3;

    invoke-direct {v1, p0}, Lca/tvhome/launcher/Main$3;-><init>(Lca/tvhome/launcher/Main;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 121
    iget-object v0, p0, Lca/tvhome/launcher/Main;->web:Landroid/webkit/WebView;

    new-instance v1, Lca/tvhome/launcher/Main$4;

    invoke-direct {v1, p0}, Lca/tvhome/launcher/Main$4;-><init>(Lca/tvhome/launcher/Main;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 137
    iget-object v0, p0, Lca/tvhome/launcher/Main;->web:Landroid/webkit/WebView;

    invoke-static {p0, v0}, Lca/tvhome/launcher/Cover;->set(Lca/tvhome/launcher/Main;Landroid/webkit/WebView;)V

    .line 138
    iget-object v0, p0, Lca/tvhome/launcher/Main;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->requestFocus()Z

    .line 139
    iget-object v0, p0, Lca/tvhome/launcher/Main;->web:Landroid/webkit/WebView;

    const-string v1, "file:///android_asset/home.html"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 140
    return-void
.end method

.method private png(Ljava/lang/String;Landroid/graphics/Bitmap;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 209
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lca/tvhome/launcher/Main;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "art"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 210
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 211
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".png"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 212
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 213
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x64

    invoke-virtual {p2, v2, v3, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 214
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 215
    invoke-static {v1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static quote(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .prologue
    .line 268
    if-nez p0, :cond_0

    const-string v0, "null"

    :goto_0
    return-object v0

    :cond_0
    invoke-static {p0}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u2028"

    const-string v2, "\\u2028"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u2029"

    const-string v2, "\\u2029"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method private reply(IILjava/lang/String;Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 264
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "reply("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p3}, Lca/tvhome/launcher/Main;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p4}, Lca/tvhome/launcher/Main;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lca/tvhome/launcher/Main;->js(Ljava/lang/String;)V

    .line 265
    return-void
.end method

.method private say(Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 260
    new-instance v0, Lca/tvhome/launcher/Main$6;

    invoke-direct {v0, p0, p1}, Lca/tvhome/launcher/Main$6;-><init>(Lca/tvhome/launcher/Main;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lca/tvhome/launcher/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 261
    return-void
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 6

    .prologue
    const/4 v0, 0x1

    .line 166
    const/4 v1, 0x0

    .line 167
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_0

    .line 184
    :goto_0
    if-nez v1, :cond_4

    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    .line 186
    :cond_0
    :goto_1
    return v0

    .line 168
    :sswitch_0
    const-string v1, "ArrowLeft"

    goto :goto_0

    .line 169
    :sswitch_1
    const-string v1, "ArrowRight"

    goto :goto_0

    .line 170
    :sswitch_2
    const-string v1, "ArrowUp"

    goto :goto_0

    .line 171
    :sswitch_3
    const-string v1, "ArrowDown"

    goto :goto_0

    .line 172
    :sswitch_4
    const-string v1, "Menu"

    goto :goto_0

    .line 178
    :sswitch_5
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_3

    .line 179
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x0

    iput-boolean v1, p0, Lca/tvhome/launcher/Main;->longPressed:Z

    goto :goto_1

    .line 180
    :cond_1
    iget-boolean v1, p0, Lca/tvhome/launcher/Main;->longPressed:Z

    if-nez v1, :cond_0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->isLongPress()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getEventTime()J

    move-result-wide v2

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDownTime()J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x1c2

    cmp-long v1, v2, v4

    if-lez v1, :cond_0

    :cond_2
    iput-boolean v0, p0, Lca/tvhome/launcher/Main;->longPressed:Z

    const-string v1, "press(\'Menu\')"

    invoke-direct {p0, v1}, Lca/tvhome/launcher/Main;->js(Ljava/lang/String;)V

    goto :goto_1

    .line 181
    :cond_3
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-ne v1, v0, :cond_0

    iget-boolean v1, p0, Lca/tvhome/launcher/Main;->longPressed:Z

    if-nez v1, :cond_0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "press(\'OK\')"

    invoke-direct {p0, v1}, Lca/tvhome/launcher/Main;->js(Ljava/lang/String;)V

    goto :goto_1

    .line 185
    :cond_4
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Menu"
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :arrow
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I
    move-result v3
    if-nez v3, :cond_0
    const-string v1, "press(\'Menu\')"
    invoke-direct {p0, v1}, Lca/tvhome/launcher/Main;->js(Ljava/lang/String;)V
    goto :goto_1
    :arrow
    const-string v3, "key(\'"
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v3, "\',"
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I
    move-result v3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v3, ","
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getEventTime()J
    move-result-wide v4
    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    const-string v3, ","
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDownTime()J
    move-result-wide v4
    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    const-string v3, ","
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDeviceId()I
    move-result v3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v3, ","
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I
    move-result v3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v3, ")"
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct {p0, v1}, Lca/tvhome/launcher/Main;->js(Ljava/lang/String;)V
    goto/16 :goto_1

    nop

    :sswitch_data_0
    .sparse-switch
        0x13 -> :sswitch_2
        0x14 -> :sswitch_3
        0x15 -> :sswitch_0
        0x16 -> :sswitch_1
        0x17 -> :sswitch_5
        0x42 -> :sswitch_5
        0x52 -> :sswitch_4
        0x60 -> :sswitch_5
        0xa0 -> :sswitch_5
    .end sparse-switch
.end method

.method public onBackPressed()V
    .locals 1

    .prologue
    .line 163
    const-string v0, "press(\'Back\')"

    invoke-direct {p0, v0}, Lca/tvhome/launcher/Main;->js(Ljava/lang/String;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .prologue
    .line 86
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 87
    const-string v0, "home"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lca/tvhome/launcher/Main;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lca/tvhome/launcher/Main;->prefs:Landroid/content/SharedPreferences;

    .line 88
    iget-object v0, p0, Lca/tvhome/launcher/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "device"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lca/tvhome/launcher/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "device"

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 89
    :cond_0
    invoke-virtual {p0}, Lca/tvhome/launcher/Main;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, 0x1000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 90
    invoke-direct {p0}, Lca/tvhome/launcher/Main;->makeWeb()V

    .line 91
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 92
    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 93
    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 94
    const-string v1, "android.intent.action.PACKAGE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 95
    const-string v1, "package"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 96
    iget-object v1, p0, Lca/tvhome/launcher/Main;->packages:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lca/tvhome/launcher/Main;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 97
    const-string v0, "tv_input"

    invoke-virtual {p0, v0}, Lca/tvhome/launcher/Main;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/tv/TvInputManager;

    .line 98
    if-eqz v0, :cond_1

    iget-object v1, p0, Lca/tvhome/launcher/Main;->inputsChanged:Landroid/media/tv/TvInputManager$TvInputCallback;

    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroid/media/tv/TvInputManager;->registerCallback(Landroid/media/tv/TvInputManager$TvInputCallback;Landroid/os/Handler;)V

    .line 99
    :cond_1
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .prologue
    .line 159
    iget-object v0, p0, Lca/tvhome/launcher/Main;->packages:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lca/tvhome/launcher/Main;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 160
    const-string v0, "tv_input"

    invoke-virtual {p0, v0}, Lca/tvhome/launcher/Main;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/tv/TvInputManager;

    .line 161
    if-eqz v0, :cond_0

    iget-object v1, p0, Lca/tvhome/launcher/Main;->inputsChanged:Landroid/media/tv/TvInputManager$TvInputCallback;

    invoke-virtual {v0, v1}, Landroid/media/tv/TvInputManager;->unregisterCallback(Landroid/media/tv/TvInputManager$TvInputCallback;)V

    .line 162
    :cond_0
    iget-object v0, p0, Lca/tvhome/launcher/Main;->pool:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v0, p0, Lca/tvhome/launcher/Main;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 1

    .prologue
    .line 156
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    invoke-static {}, Lca/tvhome/launcher/Cover;->home()V

    const-string v0, "onHome()"

    invoke-direct {p0, v0}, Lca/tvhome/launcher/Main;->js(Ljava/lang/String;)V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .prologue
    .line 158
    const-string v0, "onHide()"

    invoke-direct {p0, v0}, Lca/tvhome/launcher/Main;->js(Ljava/lang/String;)V

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    invoke-static {p0}, Lca/tvhome/launcher/Cover;->left(Lca/tvhome/launcher/Main;)V

    iget-object v0, p0, Lca/tvhome/launcher/Main;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .prologue
    .line 157
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-static {}, Lca/tvhome/launcher/Cover;->back()V

    iget-object v0, p0, Lca/tvhome/launcher/Main;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->onResume()V

    const-string v0, "onShow()"

    invoke-direct {p0, v0}, Lca/tvhome/launcher/Main;->js(Ljava/lang/String;)V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 2

    .prologue
    .line 149
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    .line 150
    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lca/tvhome/launcher/Main;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1706

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 154
    :cond_0
    return-void
.end method
