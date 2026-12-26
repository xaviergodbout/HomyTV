.class Lca/tvhome/launcher/Main$Bridge$7;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Main$Bridge;->logo(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lca/tvhome/launcher/Main$Bridge;

.field final synthetic val$from:Ljava/lang/String;

.field final synthetic val$id:I


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Main$Bridge;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 339
    iput-object p1, p0, Lca/tvhome/launcher/Main$Bridge$7;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iput-object p2, p0, Lca/tvhome/launcher/Main$Bridge$7;->val$from:Ljava/lang/String;

    iput p3, p0, Lca/tvhome/launcher/Main$Bridge$7;->val$id:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    .prologue
    .line 342
    :try_start_0
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge$7;->val$from:Ljava/lang/String;

    const-string v1, "http"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 343
    new-instance v0, Ljava/net/URL;

    iget-object v1, p0, Lca/tvhome/launcher/Main$Bridge$7;->val$from:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 344
    const/16 v1, 0x1770

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 345
    const/16 v1, 0x1f40

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 346
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 347
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    move-object v0, v1

    .line 349
    :goto_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    const/4 v9, -0x1

    const/4 v8, -0x1

    .line 350
    mul-int v1, v3, v7

    new-array v1, v1, [I

    .line 351
    mul-int v2, v3, v7

    new-array v11, v2, [F

    .line 352
    const/4 v10, 0x0

    .line 353
    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move v6, v3

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 354
    const/4 v0, 0x0

    :goto_1
    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 355
    aget v2, v1, v0

    shr-int/lit8 v2, v2, 0x10

    and-int/lit16 v2, v2, 0xff

    aget v4, v1, v0

    shr-int/lit8 v4, v4, 0x8

    and-int/lit16 v4, v4, 0xff

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    aget v4, v1, v0

    and-int/lit16 v4, v4, 0xff

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    aget v4, v1, v0

    ushr-int/lit8 v4, v4, 0x18

    mul-int/2addr v2, v4

    int-to-float v2, v2

    const/high16 v4, 0x437f0000    # 255.0f

    div-float/2addr v2, v4

    aput v2, v11, v0

    .line 356
    aget v2, v11, v0

    invoke-static {v10, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 354
    add-int/lit8 v0, v0, 0x1

    move v10, v2

    goto :goto_1

    .line 348
    :cond_0
    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge$7;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iget-object v0, v0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    invoke-virtual {v0}, Lca/tvhome/launcher/Main;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lca/tvhome/launcher/Main$Bridge$7;->val$from:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/16 v1, 0xc0

    const/16 v2, 0xc0

    invoke-static {v0, v1, v2}, Lca/tvhome/launcher/Main;->access$1300(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    .line 358
    :cond_1
    const/4 v6, 0x0

    move v0, v8

    move v2, v9

    move v4, v7

    move v5, v3

    :goto_2
    array-length v8, v1

    if-ge v6, v8, :cond_3

    .line 359
    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    aget v12, v11, v6

    div-float/2addr v12, v10

    const v13, 0x3ee66666    # 0.45f

    sub-float/2addr v12, v13

    const/high16 v13, 0x3e800000    # 0.25f

    div-float/2addr v12, v13

    invoke-static {v9, v12}, Ljava/lang/Math;->min(FF)F

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->max(FF)F

    move-result v8

    .line 360
    const/high16 v9, 0x437f0000    # 255.0f

    mul-float/2addr v9, v8

    float-to-int v9, v9

    shl-int/lit8 v9, v9, 0x18

    const v12, 0xffffff

    or-int/2addr v9, v12

    aput v9, v1, v6

    .line 361
    const v9, 0x3e99999a    # 0.3f

    cmpl-float v8, v8, v9

    if-lez v8, :cond_2

    rem-int v8, v6, v3

    div-int v9, v6, v3

    invoke-static {v5, v8}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v2, v8}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v4, v9}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v0, v9}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 358
    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 363
    :cond_3
    if-ge v2, v5, :cond_4

    new-instance v0, Ljava/lang/Exception;

    const-string v1, "empty"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 366
    :catch_0
    move-exception v0

    iget-object v0, p0, Lca/tvhome/launcher/Main$Bridge$7;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iget-object v0, v0, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    iget v1, p0, Lca/tvhome/launcher/Main$Bridge$7;->val$id:I

    const/4 v2, 0x0

    const-string v3, ""

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Lca/tvhome/launcher/Main;->access$900(Lca/tvhome/launcher/Main;IILjava/lang/String;Ljava/lang/String;)V

    .line 367
    :goto_3
    return-void

    .line 364
    :cond_4
    :try_start_1
    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v3, v7, v6}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    sub-int/2addr v2, v5

    add-int/lit8 v2, v2, 0x1

    sub-int/2addr v0, v4

    add-int/lit8 v0, v0, 0x1

    invoke-static {v1, v5, v4, v2, v0}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 365
    iget-object v1, p0, Lca/tvhome/launcher/Main$Bridge$7;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iget-object v1, v1, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    iget v2, p0, Lca/tvhome/launcher/Main$Bridge$7;->val$id:I

    const/16 v3, 0xc8

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "src"

    iget-object v6, p0, Lca/tvhome/launcher/Main$Bridge$7;->this$1:Lca/tvhome/launcher/Main$Bridge;

    iget-object v6, v6, Lca/tvhome/launcher/Main$Bridge;->this$0:Lca/tvhome/launcher/Main;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "logo-"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, p0, Lca/tvhome/launcher/Main$Bridge$7;->val$from:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7, v0}, Lca/tvhome/launcher/Main;->access$1400(Lca/tvhome/launcher/Main;Ljava/lang/String;Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "ratio"

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-double v6, v6

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-double v8, v0

    div-double/2addr v6, v8

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v0, v4}, Lca/tvhome/launcher/Main;->access$900(Lca/tvhome/launcher/Main;IILjava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3
.end method
