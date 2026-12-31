.class public Lca/tvhome/launcher/Panel;
.super Landroid/app/Activity;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lca/tvhome/launcher/Panel$Do;,
        Lca/tvhome/launcher/Panel$Bridge;
    }
.end annotation


# static fields
.field private static around:Landroid/content/MutableContextWrapper;

.field private static live:Lca/tvhome/launcher/Panel;

.field private static ready:Z

.field private static final ui:Landroid/os/Handler;

.field private static web:Landroid/webkit/WebView;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 32
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lca/tvhome/launcher/Panel;->ui:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 31
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 31
    invoke-static {p0}, Lca/tvhome/launcher/Panel;->load(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$100()Landroid/webkit/WebView;
    .locals 1

    .prologue
    .line 31
    sget-object v0, Lca/tvhome/launcher/Panel;->web:Landroid/webkit/WebView;

    return-object v0
.end method

.method static synthetic access$102(Landroid/webkit/WebView;)Landroid/webkit/WebView;
    .locals 0

    .prologue
    .line 31
    sput-object p0, Lca/tvhome/launcher/Panel;->web:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$202(Z)Z
    .locals 0

    .prologue
    .line 31
    sput-boolean p0, Lca/tvhome/launcher/Panel;->ready:Z

    return p0
.end method

.method static synthetic access$300()Lca/tvhome/launcher/Panel;
    .locals 1

    .prologue
    .line 31
    sget-object v0, Lca/tvhome/launcher/Panel;->live:Lca/tvhome/launcher/Panel;

    return-object v0
.end method

.method static synthetic access$400(Lca/tvhome/launcher/Panel;)V
    .locals 0

    .prologue
    .line 31
    invoke-direct {p0}, Lca/tvhome/launcher/Panel;->enter()V

    return-void
.end method

.method static synthetic access$500(Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 31
    invoke-static {p0}, Lca/tvhome/launcher/Panel;->js(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Lca/tvhome/launcher/Panel$Do;)V
    .locals 0

    .prologue
    .line 31
    invoke-static {p0}, Lca/tvhome/launcher/Panel;->run(Lca/tvhome/launcher/Panel$Do;)V

    return-void
.end method

.method static synthetic access$700(Lca/tvhome/launcher/Panel;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 31
    invoke-direct {p0, p1}, Lca/tvhome/launcher/Panel;->say(Ljava/lang/String;)V

    return-void
.end method

.method private enter()V
    .locals 5

    .prologue
    .line 105
    sget-object v0, Lca/tvhome/launcher/Panel;->web:Landroid/webkit/WebView;

    .line 106
    new-instance v1, Lca/tvhome/launcher/Panel$3;

    invoke-direct {v1, p0, v0}, Lca/tvhome/launcher/Panel$3;-><init>(Lca/tvhome/launcher/Panel;Landroid/webkit/WebView;)V

    .line 117
    const-string v2, "show()"

    invoke-static {v2}, Lca/tvhome/launcher/Panel;->js(Ljava/lang/String;)V

    .line 118
    const-wide/16 v2, 0x1

    new-instance v4, Lca/tvhome/launcher/Panel$4;

    invoke-direct {v4, p0, v1}, Lca/tvhome/launcher/Panel$4;-><init>(Lca/tvhome/launcher/Panel;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v2, v3, v4}, Landroid/webkit/WebView;->postVisualStateCallback(JLandroid/webkit/WebView$VisualStateCallback;)V

    .line 121
    sget-object v0, Lca/tvhome/launcher/Panel;->ui:Landroid/os/Handler;

    const-wide/16 v2, 0x2bc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 122
    return-void
.end method

.method private static js(Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 151
    sget-object v0, Lca/tvhome/launcher/Panel;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    sget-object v0, Lca/tvhome/launcher/Panel;->web:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_0
    return-void
.end method

.method private static load(Landroid/content/Context;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 61
    sget-object v0, Lca/tvhome/launcher/Panel;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 89
    :goto_0
    return-void

    .line 62
    :cond_0
    sput-boolean v2, Lca/tvhome/launcher/Panel;->ready:Z

    .line 63
    new-instance v0, Landroid/content/MutableContextWrapper;

    invoke-direct {v0, p0}, Landroid/content/MutableContextWrapper;-><init>(Landroid/content/Context;)V

    sput-object v0, Lca/tvhome/launcher/Panel;->around:Landroid/content/MutableContextWrapper;

    .line 64
    new-instance v0, Landroid/webkit/WebView;

    sget-object v1, Lca/tvhome/launcher/Panel;->around:Landroid/content/MutableContextWrapper;

    invoke-direct {v0, v1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    sput-object v0, Lca/tvhome/launcher/Panel;->web:Landroid/webkit/WebView;

    .line 65
    sget-object v0, Lca/tvhome/launcher/Panel;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 66
    sget-object v0, Lca/tvhome/launcher/Panel;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 67
    sget-object v0, Lca/tvhome/launcher/Panel;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    .line 68
    sget-object v0, Lca/tvhome/launcher/Panel;->web:Landroid/webkit/WebView;

    new-instance v1, Lca/tvhome/launcher/Panel$2;

    invoke-direct {v1}, Lca/tvhome/launcher/Panel$2;-><init>()V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 87
    sget-object v0, Lca/tvhome/launcher/Panel;->web:Landroid/webkit/WebView;

    new-instance v1, Lca/tvhome/launcher/Panel$Bridge;

    invoke-direct {v1, p0}, Lca/tvhome/launcher/Panel$Bridge;-><init>(Landroid/content/Context;)V

    const-string v2, "P"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 88
    sget-object v0, Lca/tvhome/launcher/Panel;->web:Landroid/webkit/WebView;

    const-string v1, "file:///android_asset/panel.html"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    goto :goto_0
.end method

.method static network(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .prologue
    .line 261
    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    .line 262
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    const-string v0, ""

    :goto_0
    return-object v0

    :cond_1
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2

    const-string v0, "wifi"

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v0

    const/16 v1, 0x9

    if-ne v0, v1, :cond_3

    const-string v0, "cable"

    goto :goto_0

    :cond_3
    const-string v0, "other"

    goto :goto_0
.end method

.method static open()Z
    .locals 1

    .prologue
    .line 149
    sget-object v0, Lca/tvhome/launcher/Panel;->live:Lca/tvhome/launcher/Panel;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method static prepare(Landroid/content/Context;)V
    .locals 6

    .prologue
    .line 48
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 49
    sget-object v1, Lca/tvhome/launcher/Panel;->ui:Landroid/os/Handler;

    new-instance v2, Lca/tvhome/launcher/Panel$1;

    invoke-direct {v2, v0}, Lca/tvhome/launcher/Panel$1;-><init>(Landroid/content/Context;)V

    const-wide/16 v4, 0x1f40

    invoke-virtual {v1, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 58
    return-void
.end method

.method private static run(Lca/tvhome/launcher/Panel$Do;)V
    .locals 2

    .prologue
    .line 243
    sget-object v0, Lca/tvhome/launcher/Panel;->ui:Landroid/os/Handler;

    new-instance v1, Lca/tvhome/launcher/Panel$5;

    invoke-direct {v1, p0}, Lca/tvhome/launcher/Panel$5;-><init>(Lca/tvhome/launcher/Panel$Do;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 255
    return-void
.end method

.method private say(Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 257
    invoke-static {p1}, Lca/tvhome/launcher/Words;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static toggle(Landroid/content/Context;)V
    .locals 2

    .prologue
    .line 41
    sget-object v0, Lca/tvhome/launcher/Panel;->live:Lca/tvhome/launcher/Panel;

    if-nez v0, :cond_0

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lca/tvhome/launcher/Panel;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10010000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 44
    :goto_0
    return-void

    .line 42
    :cond_0
    sget-boolean v0, Lca/tvhome/launcher/Panel;->ready:Z

    if-eqz v0, :cond_1

    const-string v0, "close()"

    invoke-static {v0}, Lca/tvhome/launcher/Panel;->js(Ljava/lang/String;)V

    goto :goto_0

    .line 43
    :cond_1
    sget-object v0, Lca/tvhome/launcher/Panel;->live:Lca/tvhome/launcher/Panel;

    invoke-virtual {v0}, Lca/tvhome/launcher/Panel;->finish()V

    goto :goto_0
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3

    .prologue
    .line 155
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 162
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    .line 166
    :goto_0
    return v0

    .line 156
    :sswitch_0
    const-string v0, "ArrowLeft"

    .line 164
    :goto_1
    const-string v1, "Arrow"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    .line 165
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    if-nez v2, :cond_1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "press(\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\')"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lca/tvhome/launcher/Panel;->js(Ljava/lang/String;)V

    .line 166
    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    .line 157
    :sswitch_1
    const-string v0, "ArrowRight"

    goto :goto_1

    .line 158
    :sswitch_2
    const-string v0, "ArrowUp"

    goto :goto_1

    .line 159
    :sswitch_3
    const-string v0, "ArrowDown"

    goto :goto_1

    .line 160
    :sswitch_4
    const-string v0, "OK"

    goto :goto_1

    .line 161
    :sswitch_5
    const-string v0, "Back"

    goto :goto_1

    .line 155
    nop

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_5
        0x13 -> :sswitch_2
        0x14 -> :sswitch_3
        0x15 -> :sswitch_0
        0x16 -> :sswitch_1
        0x17 -> :sswitch_4
        0x42 -> :sswitch_4
        0x60 -> :sswitch_4
        0x61 -> :sswitch_5
        0x6f -> :sswitch_5
        0xa0 -> :sswitch_4
    .end sparse-switch
.end method

.method public finish()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 132
    sget-object v0, Lca/tvhome/launcher/Panel;->live:Lca/tvhome/launcher/Panel;

    if-ne v0, p0, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lca/tvhome/launcher/Panel;->live:Lca/tvhome/launcher/Panel;

    .line 133
    :cond_0
    sget-object v0, Lca/tvhome/launcher/Panel;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    sget-object v0, Lca/tvhome/launcher/Panel;->around:Landroid/content/MutableContextWrapper;

    invoke-virtual {v0}, Landroid/content/MutableContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    if-ne v0, p0, :cond_1

    sget-object v0, Lca/tvhome/launcher/Panel;->web:Landroid/webkit/WebView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 134
    :cond_1
    invoke-super {p0}, Landroid/app/Activity;->finish()V

    .line 135
    invoke-virtual {p0, v2, v2}, Lca/tvhome/launcher/Panel;->overridePendingTransition(II)V

    .line 136
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 92
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 93
    invoke-virtual {p0, v0, v0}, Lca/tvhome/launcher/Panel;->overridePendingTransition(II)V

    .line 94
    sput-object p0, Lca/tvhome/launcher/Panel;->live:Lca/tvhome/launcher/Panel;

    .line 95
    invoke-virtual {p0}, Lca/tvhome/launcher/Panel;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lca/tvhome/launcher/Panel;->load(Landroid/content/Context;)V

    .line 96
    sget-object v0, Lca/tvhome/launcher/Panel;->around:Landroid/content/MutableContextWrapper;

    invoke-virtual {v0, p0}, Landroid/content/MutableContextWrapper;->setBaseContext(Landroid/content/Context;)V

    .line 97
    sget-object v0, Lca/tvhome/launcher/Panel;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v0, Lca/tvhome/launcher/Panel;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    sget-object v1, Lca/tvhome/launcher/Panel;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 98
    :cond_0
    sget-object v0, Lca/tvhome/launcher/Panel;->web:Landroid/webkit/WebView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 99
    sget-object v0, Lca/tvhome/launcher/Panel;->web:Landroid/webkit/WebView;

    invoke-virtual {p0, v0}, Lca/tvhome/launcher/Panel;->setContentView(Landroid/view/View;)V

    .line 100
    sget-boolean v0, Lca/tvhome/launcher/Panel;->ready:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lca/tvhome/launcher/Panel;->enter()V

    .line 101
    :cond_1
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .prologue
    .line 139
    sget-object v0, Lca/tvhome/launcher/Panel;->live:Lca/tvhome/launcher/Panel;

    if-ne v0, p0, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lca/tvhome/launcher/Panel;->live:Lca/tvhome/launcher/Panel;

    .line 141
    :cond_0
    sget-object v0, Lca/tvhome/launcher/Panel;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_2

    sget-object v0, Lca/tvhome/launcher/Panel;->around:Landroid/content/MutableContextWrapper;

    invoke-virtual {v0}, Landroid/content/MutableContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    if-ne v0, p0, :cond_2

    .line 142
    const-string v0, "hide()"

    invoke-static {v0}, Lca/tvhome/launcher/Panel;->js(Ljava/lang/String;)V

    .line 143
    sget-object v0, Lca/tvhome/launcher/Panel;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_1

    sget-object v0, Lca/tvhome/launcher/Panel;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    sget-object v1, Lca/tvhome/launcher/Panel;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 144
    :cond_1
    sget-object v0, Lca/tvhome/launcher/Panel;->around:Landroid/content/MutableContextWrapper;

    invoke-virtual {p0}, Lca/tvhome/launcher/Panel;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/MutableContextWrapper;->setBaseContext(Landroid/content/Context;)V

    .line 146
    :cond_2
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 147
    return-void
.end method

.method protected onStop()V
    .locals 0

    .prologue
    .line 126
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    .line 127
    invoke-virtual {p0}, Lca/tvhome/launcher/Panel;->finish()V

    .line 128
    return-void
.end method
