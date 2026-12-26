.class Lca/tvhome/launcher/Cover;
.super Ljava/lang/Object;
.source "Cover.java"


# static fields
.field private static final LAST:I = 0x1

.field private static final TOP:I

.field private static away:Z

.field private static final blanked:[Z

.field private static busy:Z

.field private static clock:Landroid/graphics/Rect;

.field private static color:I

.field private static font:Landroid/graphics/Typeface;

.field private static homed:Z

.field private static final kept:[Landroid/graphics/Bitmap;

.field private static letters:F

.field private static line:F

.field private static middle:F

.field private static seen:Z

.field private static spare:Landroid/graphics/Bitmap;

.field private static time:Ljava/lang/String;

.field private static turn:I

.field private static final ui:Landroid/os/Handler;

.field private static view:Landroid/widget/ImageView;

.field private static web:Landroid/webkit/WebView;

.field private static writes:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    const/4 v2, 0x2

    .line 28
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lca/tvhome/launcher/Cover;->ui:Landroid/os/Handler;

    .line 29
    new-array v0, v2, [Landroid/graphics/Bitmap;

    sput-object v0, Lca/tvhome/launcher/Cover;->kept:[Landroid/graphics/Bitmap;

    .line 31
    new-array v0, v2, [Z

    sput-object v0, Lca/tvhome/launcher/Cover;->blanked:[Z

    .line 40
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Lca/tvhome/launcher/Cover;->clock:Landroid/graphics/Rect;

    .line 42
    const/4 v0, -0x1

    sput v0, Lca/tvhome/launcher/Cover;->color:I

    .line 43
    const-string v0, ""

    sput-object v0, Lca/tvhome/launcher/Cover;->time:Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Z
    .locals 1

    .prologue
    .line 27
    sget-boolean v0, Lca/tvhome/launcher/Cover;->writes:Z

    return v0
.end method

.method static synthetic access$100(Landroid/graphics/Canvas;)V
    .locals 0

    .prologue
    .line 27
    invoke-static {p0}, Lca/tvhome/launcher/Cover;->write(Landroid/graphics/Canvas;)V

    return-void
.end method

.method static synthetic access$1002(F)F
    .locals 0

    .prologue
    .line 27
    sput p0, Lca/tvhome/launcher/Cover;->line:F

    return p0
.end method

.method static synthetic access$1102(I)I
    .locals 0

    .prologue
    .line 27
    sput p0, Lca/tvhome/launcher/Cover;->color:I

    return p0
.end method

.method static synthetic access$1202(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .prologue
    .line 27
    sput-object p0, Lca/tvhome/launcher/Cover;->time:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1300()Z
    .locals 1

    .prologue
    .line 27
    sget-boolean v0, Lca/tvhome/launcher/Cover;->away:Z

    return v0
.end method

.method static synthetic access$1400(Lca/tvhome/launcher/Main;I)V
    .locals 0

    .prologue
    .line 27
    invoke-static {p0, p1}, Lca/tvhome/launcher/Cover;->shoot(Lca/tvhome/launcher/Main;I)V

    return-void
.end method

.method static synthetic access$1502(Z)Z
    .locals 0

    .prologue
    .line 27
    sput-boolean p0, Lca/tvhome/launcher/Cover;->busy:Z

    return p0
.end method

.method static synthetic access$1602(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 0

    .prologue
    .line 27
    sput-object p0, Lca/tvhome/launcher/Cover;->spare:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$1700()[Landroid/graphics/Bitmap;
    .locals 1

    .prologue
    .line 27
    sget-object v0, Lca/tvhome/launcher/Cover;->kept:[Landroid/graphics/Bitmap;

    return-object v0
.end method

.method static synthetic access$1800()[Z
    .locals 1

    .prologue
    .line 27
    sget-object v0, Lca/tvhome/launcher/Cover;->blanked:[Z

    return-object v0
.end method

.method static synthetic access$200()I
    .locals 1

    .prologue
    .line 27
    sget v0, Lca/tvhome/launcher/Cover;->turn:I

    return v0
.end method

.method static synthetic access$300()V
    .locals 0

    .prologue
    .line 27
    invoke-static {}, Lca/tvhome/launcher/Cover;->hide()V

    return-void
.end method

.method static synthetic access$400()Landroid/widget/ImageView;
    .locals 1

    .prologue
    .line 27
    sget-object v0, Lca/tvhome/launcher/Cover;->view:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$500()Landroid/webkit/WebView;
    .locals 1

    .prologue
    .line 27
    sget-object v0, Lca/tvhome/launcher/Cover;->web:Landroid/webkit/WebView;

    return-object v0
.end method

.method static synthetic access$602(Z)Z
    .locals 0

    .prologue
    .line 27
    sput-boolean p0, Lca/tvhome/launcher/Cover;->seen:Z

    return p0
.end method

.method static synthetic access$702(Landroid/graphics/Rect;)Landroid/graphics/Rect;
    .locals 0

    .prologue
    .line 27
    sput-object p0, Lca/tvhome/launcher/Cover;->clock:Landroid/graphics/Rect;

    return-object p0
.end method

.method static synthetic access$802(F)F
    .locals 0

    .prologue
    .line 27
    sput p0, Lca/tvhome/launcher/Cover;->letters:F

    return p0
.end method

.method static synthetic access$902(F)F
    .locals 0

    .prologue
    .line 27
    sput p0, Lca/tvhome/launcher/Cover;->middle:F

    return p0
.end method

.method static back()V
    .locals 1

    .prologue
    .line 83
    sget-boolean v0, Lca/tvhome/launcher/Cover;->away:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Lca/tvhome/launcher/Cover;->homed:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    invoke-static {v0}, Lca/tvhome/launcher/Cover;->show(I)V

    .line 84
    :cond_0
    const/4 v0, 0x0

    sput-boolean v0, Lca/tvhome/launcher/Cover;->away:Z

    .line 85
    return-void
.end method

.method private static blank(Landroid/graphics/Bitmap;F)V
    .locals 21

    .prologue
    .line 181
    sget-object v2, Lca/tvhome/launcher/Cover;->clock:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    mul-float v8, v2, p1

    .line 182
    sget-object v2, Lca/tvhome/launcher/Cover;->clock:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    mul-float v2, v2, p1

    const v3, 0x3e6147ae    # 0.22f

    mul-float/2addr v3, v8

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v6

    sget-object v2, Lca/tvhome/launcher/Cover;->clock:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    mul-float v2, v2, p1

    const v3, 0x3e6147ae    # 0.22f

    mul-float/2addr v3, v8

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v9

    sub-int v5, v9, v6

    .line 183
    sget-object v2, Lca/tvhome/launcher/Cover;->clock:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    mul-float v2, v2, p1

    const v3, 0x3e23d70a    # 0.16f

    mul-float/2addr v3, v8

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v7

    sget-object v2, Lca/tvhome/launcher/Cover;->clock:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    int-to-float v2, v2

    mul-float v2, v2, p1

    const v3, 0x3e23d70a    # 0.16f

    mul-float/2addr v3, v8

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v10

    .line 184
    const/4 v2, 0x4

    if-lt v5, v2, :cond_0

    const/4 v2, 0x3

    if-lt v6, v2, :cond_0

    if-ltz v7, :cond_0

    add-int/lit8 v2, v9, 0x3

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    if-gt v2, v3, :cond_0

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-le v10, v2, :cond_1

    .line 195
    :cond_0
    :goto_0
    return-void

    .line 185
    :cond_1
    sub-int v2, v10, v7

    mul-int/2addr v2, v5

    new-array v3, v2, [I

    move v4, v7

    .line 186
    :goto_1
    if-ge v4, v10, :cond_3

    .line 187
    add-int/lit8 v2, v6, -0x3

    move-object/from16 v0, p0

    invoke-static {v0, v2, v4, v7, v10}, Lca/tvhome/launcher/Cover;->near(Landroid/graphics/Bitmap;IIII)I

    move-result v11

    move-object/from16 v0, p0

    invoke-static {v0, v9, v4, v7, v10}, Lca/tvhome/launcher/Cover;->near(Landroid/graphics/Bitmap;IIII)I

    move-result v12

    .line 188
    const/4 v2, 0x1

    const v13, 0x3e0f5c29    # 0.14f

    mul-float/2addr v13, v8

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-static {v2, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    sub-int v2, v4, v7

    add-int/lit8 v14, v10, -0x1

    sub-int/2addr v14, v4

    invoke-static {v2, v14}, Ljava/lang/Math;->min(II)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-static {v13, v2}, Ljava/lang/Math;->min(II)I

    move-result v14

    .line 189
    const/4 v2, 0x0

    :goto_2
    if-ge v2, v5, :cond_2

    .line 190
    add-int v15, v6, v2

    move-object/from16 v0, p0

    invoke-virtual {v0, v15, v4}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v15

    .line 191
    sub-int v16, v4, v7

    mul-int v16, v16, v5

    add-int v16, v16, v2

    const/high16 v17, -0x1000000

    shr-int/lit8 v18, v15, 0x10

    shr-int/lit8 v19, v11, 0x10

    shr-int/lit8 v20, v12, 0x10

    move/from16 v0, v19

    move/from16 v1, v20

    invoke-static {v0, v1, v2, v5}, Lca/tvhome/launcher/Cover;->mix(IIII)I

    move-result v19

    move/from16 v0, v18

    move/from16 v1, v19

    invoke-static {v0, v1, v14, v13}, Lca/tvhome/launcher/Cover;->mix(IIII)I

    move-result v18

    shl-int/lit8 v18, v18, 0x10

    or-int v17, v17, v18

    shr-int/lit8 v18, v15, 0x8

    shr-int/lit8 v19, v11, 0x8

    shr-int/lit8 v20, v12, 0x8

    move/from16 v0, v19

    move/from16 v1, v20

    invoke-static {v0, v1, v2, v5}, Lca/tvhome/launcher/Cover;->mix(IIII)I

    move-result v19

    move/from16 v0, v18

    move/from16 v1, v19

    invoke-static {v0, v1, v14, v13}, Lca/tvhome/launcher/Cover;->mix(IIII)I

    move-result v18

    shl-int/lit8 v18, v18, 0x8

    or-int v17, v17, v18

    invoke-static {v11, v12, v2, v5}, Lca/tvhome/launcher/Cover;->mix(IIII)I

    move-result v18

    move/from16 v0, v18

    invoke-static {v15, v0, v14, v13}, Lca/tvhome/launcher/Cover;->mix(IIII)I

    move-result v15

    or-int v15, v15, v17

    aput v15, v3, v16

    .line 189
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 186
    :cond_2
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto/16 :goto_1

    .line 194
    :cond_3
    const/4 v4, 0x0

    sub-int v9, v10, v7

    move-object/from16 v2, p0

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    goto/16 :goto_0
.end method

.method static clock(IIIIFFFILjava/lang/String;Z)V
    .locals 12

    .prologue
    .line 137
    sget-object v11, Lca/tvhome/launcher/Cover;->ui:Landroid/os/Handler;

    new-instance v0, Lca/tvhome/launcher/Cover$4;

    move/from16 v1, p9

    move v2, p2

    move v3, p0

    move v4, p1

    move v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move-object/from16 v10, p8

    invoke-direct/range {v0 .. v10}, Lca/tvhome/launcher/Cover$4;-><init>(ZIIIIFFFILjava/lang/String;)V

    invoke-virtual {v11, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 149
    return-void
.end method

.method private static hide()V
    .locals 2

    .prologue
    const/16 v1, 0x8

    .line 112
    sget v0, Lca/tvhome/launcher/Cover;->turn:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lca/tvhome/launcher/Cover;->turn:I

    .line 113
    sget-object v0, Lca/tvhome/launcher/Cover;->view:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    sget-object v0, Lca/tvhome/launcher/Cover;->view:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    if-ne v0, v1, :cond_1

    .line 116
    :cond_0
    :goto_0
    return-void

    .line 114
    :cond_1
    sget-object v0, Lca/tvhome/launcher/Cover;->view:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 115
    sget-object v0, Lca/tvhome/launcher/Cover;->view:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_0
.end method

.method static home()V
    .locals 1

    .prologue
    .line 77
    sget-boolean v0, Lca/tvhome/launcher/Cover;->away:Z

    if-nez v0, :cond_0

    .line 80
    :goto_0
    return-void

    .line 78
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lca/tvhome/launcher/Cover;->homed:Z

    .line 79
    const/4 v0, 0x0

    invoke-static {v0}, Lca/tvhome/launcher/Cover;->show(I)V

    goto :goto_0
.end method

.method static left(Lca/tvhome/launcher/Main;)V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 68
    invoke-static {}, Lca/tvhome/launcher/Cover;->hide()V

    .line 69
    sget-object v0, Lca/tvhome/launcher/Cover;->kept:[Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    aput-object v1, v0, v2

    .line 70
    invoke-static {p0, v2}, Lca/tvhome/launcher/Cover;->shoot(Lca/tvhome/launcher/Main;I)V

    .line 71
    sput-boolean v2, Lca/tvhome/launcher/Cover;->away:Z

    .line 72
    const/4 v0, 0x0

    sput-boolean v0, Lca/tvhome/launcher/Cover;->homed:Z

    .line 73
    return-void
.end method

.method private static mix(IIII)I
    .locals 2

    .prologue
    .line 209
    and-int/lit16 v0, p0, 0xff

    sub-int v1, p3, p2

    mul-int/2addr v0, v1

    and-int/lit16 v1, p1, 0xff

    mul-int/2addr v1, p2

    add-int/2addr v0, v1

    div-int/2addr v0, p3

    return v0
.end method

.method private static near(Landroid/graphics/Bitmap;IIII)I
    .locals 8

    .prologue
    const/4 v2, 0x0

    .line 199
    .line 200
    add-int/lit8 v0, p2, -0x3

    invoke-static {p3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    move v1, v2

    move v3, v2

    move v4, v2

    move v5, v2

    :goto_0
    add-int/lit8 v2, p4, -0x1

    add-int/lit8 v6, p2, 0x3

    invoke-static {v2, v6}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-gt v0, v2, :cond_1

    move v6, p1

    move v2, v3

    :goto_1
    add-int/lit8 v3, p1, 0x3

    if-ge v6, v3, :cond_0

    .line 201
    invoke-virtual {p0, v6, v0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v3

    .line 202
    shr-int/lit8 v7, v3, 0x10

    and-int/lit16 v7, v7, 0xff

    add-int/2addr v5, v7

    .line 203
    shr-int/lit8 v7, v3, 0x8

    and-int/lit16 v7, v7, 0xff

    add-int/2addr v4, v7

    .line 204
    and-int/lit16 v3, v3, 0xff

    add-int/2addr v2, v3

    .line 200
    add-int/lit8 v3, v6, 0x1

    add-int/lit8 v1, v1, 0x1

    move v6, v3

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    move v3, v2

    goto :goto_0

    .line 206
    :cond_1
    div-int v0, v5, v1

    shl-int/lit8 v0, v0, 0x10

    div-int v2, v4, v1

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v0, v2

    div-int v1, v3, v1

    or-int/2addr v0, v1

    return v0
.end method

.method static ready()V
    .locals 2

    .prologue
    .line 120
    sget-object v0, Lca/tvhome/launcher/Cover;->ui:Landroid/os/Handler;

    new-instance v1, Lca/tvhome/launcher/Cover$3;

    invoke-direct {v1}, Lca/tvhome/launcher/Cover$3;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 134
    return-void
.end method

.method static set(Lca/tvhome/launcher/Main;Landroid/webkit/WebView;)V
    .locals 3

    .prologue
    const/4 v2, -0x1

    .line 50
    sput-object p1, Lca/tvhome/launcher/Cover;->web:Landroid/webkit/WebView;

    .line 51
    new-instance v0, Lca/tvhome/launcher/Cover$1;

    invoke-direct {v0, p0}, Lca/tvhome/launcher/Cover$1;-><init>(Landroid/content/Context;)V

    sput-object v0, Lca/tvhome/launcher/Cover;->view:Landroid/widget/ImageView;

    .line 57
    sget-object v0, Lca/tvhome/launcher/Cover;->view:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 58
    sget-object v0, Lca/tvhome/launcher/Cover;->view:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 59
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 60
    invoke-virtual {v0, p1, v2, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;II)V

    .line 61
    sget-object v1, Lca/tvhome/launcher/Cover;->view:Landroid/widget/ImageView;

    invoke-virtual {v0, v1, v2, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;II)V

    .line 62
    invoke-virtual {p0, v0}, Lca/tvhome/launcher/Main;->setContentView(Landroid/view/View;)V

    .line 63
    invoke-static {p0}, Lca/tvhome/launcher/Panel;->prepare(Landroid/content/Context;)V

    .line 64
    sget-object v0, Lca/tvhome/launcher/Cover;->font:Landroid/graphics/Typeface;

    if-nez v0, :cond_0

    :try_start_0
    invoke-virtual {p0}, Lca/tvhome/launcher/Main;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "clock.ttf"

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lca/tvhome/launcher/Cover;->font:Landroid/graphics/Typeface;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 65
    :cond_0
    :goto_0
    return-void

    .line 64
    :catch_0
    move-exception v0

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    sput-object v0, Lca/tvhome/launcher/Cover;->font:Landroid/graphics/Typeface;

    goto :goto_0
.end method

.method private static shoot(Lca/tvhome/launcher/Main;I)V
    .locals 8

    .prologue
    const/4 v7, 0x0

    .line 158
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    sget-boolean v0, Lca/tvhome/launcher/Cover;->busy:Z

    if-nez v0, :cond_0

    sget-object v0, Lca/tvhome/launcher/Cover;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    sget-object v0, Lca/tvhome/launcher/Cover;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getWidth()I

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lca/tvhome/launcher/Cover;->view:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    sget-object v0, Lca/tvhome/launcher/Cover;->view:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_1

    .line 177
    :cond_0
    :goto_0
    return-void

    .line 160
    :cond_1
    :try_start_0
    sget-object v0, Lca/tvhome/launcher/Cover;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getWidth()I

    move-result v1

    const/16 v0, 0x500

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    sget-object v2, Lca/tvhome/launcher/Cover;->web:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->getHeight()I

    move-result v2

    mul-int/2addr v2, v0

    div-int/2addr v2, v1

    .line 161
    sget-object v3, Lca/tvhome/launcher/Cover;->spare:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_2

    sget-object v3, Lca/tvhome/launcher/Cover;->spare:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    if-ne v3, v0, :cond_2

    sget-object v3, Lca/tvhome/launcher/Cover;->spare:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    if-ne v3, v2, :cond_2

    sget-object v0, Lca/tvhome/launcher/Cover;->spare:Landroid/graphics/Bitmap;

    .line 162
    :goto_1
    const/4 v2, 0x0

    sput-object v2, Lca/tvhome/launcher/Cover;->spare:Landroid/graphics/Bitmap;

    .line 163
    const/4 v2, 0x1

    sput-boolean v2, Lca/tvhome/launcher/Cover;->busy:Z

    .line 164
    invoke-virtual {p0}, Lca/tvhome/launcher/Main;->getWindow()Landroid/view/Window;

    move-result-object v2

    new-instance v3, Landroid/graphics/Rect;

    const/4 v4, 0x0

    const/4 v5, 0x0

    sget-object v6, Lca/tvhome/launcher/Cover;->web:Landroid/webkit/WebView;

    invoke-virtual {v6}, Landroid/webkit/WebView;->getHeight()I

    move-result v6

    invoke-direct {v3, v4, v5, v1, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v1, Lca/tvhome/launcher/Cover$6;

    invoke-direct {v1, p1, v0}, Lca/tvhome/launcher/Cover$6;-><init>(ILandroid/graphics/Bitmap;)V

    sget-object v4, Lca/tvhome/launcher/Cover;->ui:Landroid/os/Handler;

    invoke-static {v2, v3, v0, v1, v4}, Landroid/view/PixelCopy;->request(Landroid/view/Window;Landroid/graphics/Rect;Landroid/graphics/Bitmap;Landroid/view/PixelCopy$OnPixelCopyFinishedListener;Landroid/os/Handler;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 173
    :catch_0
    move-exception v0

    .line 174
    sput-boolean v7, Lca/tvhome/launcher/Cover;->busy:Z

    .line 175
    const-string v1, "TVHome"

    const-string v2, "cover"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    .line 161
    :cond_2
    :try_start_1
    sget-object v3, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v0

    goto :goto_1
.end method

.method static shootTop(Lca/tvhome/launcher/Main;)V
    .locals 2

    .prologue
    .line 152
    sget-object v0, Lca/tvhome/launcher/Cover;->ui:Landroid/os/Handler;

    new-instance v1, Lca/tvhome/launcher/Cover$5;

    invoke-direct {v1, p0}, Lca/tvhome/launcher/Cover$5;-><init>(Lca/tvhome/launcher/Main;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 155
    return-void
.end method

.method private static show(I)V
    .locals 6

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 88
    sget-object v2, Lca/tvhome/launcher/Cover;->kept:[Landroid/graphics/Bitmap;

    aget-object v2, v2, p0

    if-eqz v2, :cond_0

    sget-object v2, Lca/tvhome/launcher/Cover;->view:Landroid/widget/ImageView;

    if-nez v2, :cond_1

    .line 97
    :cond_0
    :goto_0
    return-void

    .line 89
    :cond_1
    sget-object v2, Lca/tvhome/launcher/Cover;->time:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_4

    sget-object v2, Lca/tvhome/launcher/Cover;->clock:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    if-eqz p0, :cond_2

    sget-boolean v2, Lca/tvhome/launcher/Cover;->seen:Z

    if-eqz v2, :cond_4

    :cond_2
    :goto_1
    sput-boolean v0, Lca/tvhome/launcher/Cover;->writes:Z

    .line 90
    sget-boolean v0, Lca/tvhome/launcher/Cover;->writes:Z

    if-eqz v0, :cond_3

    sget-object v0, Lca/tvhome/launcher/Cover;->blanked:[Z

    aget-boolean v0, v0, p0

    if-nez v0, :cond_3

    :try_start_0
    sget-object v0, Lca/tvhome/launcher/Cover;->blanked:[Z

    const/4 v2, 0x1

    aput-boolean v2, v0, p0

    sget-object v0, Lca/tvhome/launcher/Cover;->kept:[Landroid/graphics/Bitmap;

    aget-object v0, v0, p0

    sget-object v2, Lca/tvhome/launcher/Cover;->kept:[Landroid/graphics/Bitmap;

    aget-object v2, v2, p0

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x1

    sget-object v4, Lca/tvhome/launcher/Cover;->web:Landroid/webkit/WebView;

    invoke-virtual {v4}, Landroid/webkit/WebView;->getWidth()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-static {v0, v2}, Lca/tvhome/launcher/Cover;->blank(Landroid/graphics/Bitmap;F)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 91
    :cond_3
    :goto_2
    sget-object v0, Lca/tvhome/launcher/Cover;->view:Landroid/widget/ImageView;

    sget-object v2, Lca/tvhome/launcher/Cover;->kept:[Landroid/graphics/Bitmap;

    aget-object v2, v2, p0

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 92
    sget-object v0, Lca/tvhome/launcher/Cover;->view:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 93
    sget v0, Lca/tvhome/launcher/Cover;->turn:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lca/tvhome/launcher/Cover;->turn:I

    .line 94
    sget-object v1, Lca/tvhome/launcher/Cover;->ui:Landroid/os/Handler;

    new-instance v2, Lca/tvhome/launcher/Cover$2;

    invoke-direct {v2, v0}, Lca/tvhome/launcher/Cover$2;-><init>(I)V

    const-wide/16 v4, 0xfa0

    invoke-virtual {v1, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    :cond_4
    move v0, v1

    .line 89
    goto :goto_1

    .line 90
    :catch_0
    move-exception v0

    const-string v2, "TVHome"

    const-string v3, "cover"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_2
.end method

.method private static write(Landroid/graphics/Canvas;)V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 101
    new-instance v0, Landroid/graphics/Paint;

    const/16 v1, 0x81

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 102
    sget-object v1, Lca/tvhome/launcher/Cover;->font:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 103
    sget v1, Lca/tvhome/launcher/Cover;->color:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 104
    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 105
    sget v1, Lca/tvhome/launcher/Cover;->letters:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 107
    const v1, 0x3dcccccd    # 0.1f

    sget v2, Lca/tvhome/launcher/Cover;->letters:F

    const/high16 v3, 0x40800000    # 4.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x3f000000    # 0.5f

    sub-float/2addr v2, v3

    const v3, 0x3f13cd36

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/high16 v2, -0x56000000

    invoke-virtual {v0, v1, v4, v4, v2}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 108
    new-instance v1, Ljava/text/SimpleDateFormat;

    sget-object v2, Lca/tvhome/launcher/Cover;->time:Ljava/lang/String;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    sget v2, Lca/tvhome/launcher/Cover;->middle:F

    sget v3, Lca/tvhome/launcher/Cover;->line:F

    invoke-virtual {p0, v1, v2, v3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 109
    return-void
.end method
