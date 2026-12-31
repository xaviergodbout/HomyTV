.class final Lca/tvhome/launcher/Words;
.super Ljava/lang/Object;
.source "Words.java"


# static fields
.field private static final FR:[Ljava/lang/String;

.field static volatile fr:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 7
    const/16 v0, 0x1a

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "That app can\'t be opened"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "Impossible d\u2019ouvrir cette application"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "The Plex app isn\'t installed"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "L\u2019application Plex n\u2019est pas install\u00e9e"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "Plex can\'t be opened"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "Impossible d\u2019ouvrir Plex"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "This TV doesn\'t let the launcher switch inputs"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "Ce t\u00e9l\u00e9viseur ne permet pas au lanceur de changer d\u2019entr\u00e9e"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "This TV doesn\'t let the launcher start the screensaver"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "Ce t\u00e9l\u00e9viseur ne permet pas au lanceur de d\u00e9marrer l\u2019\u00e9cran de veille"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "This TV doesn\u2019t let Homy TV start the screensaver"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "Ce t\u00e9l\u00e9viseur ne permet pas \u00e0 Homy TV de d\u00e9marrer l\u2019\u00e9cran de veille"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "TV settings can\'t be opened"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "Impossible d\u2019ouvrir les param\u00e8tres du t\u00e9l\u00e9viseur"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "App info can\'t be opened"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "Impossible d\u2019ouvrir les infos de l\u2019application"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "This TV can\u2019t open that screen"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "Ce t\u00e9l\u00e9viseur ne peut pas ouvrir cet \u00e9cran"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "That didn\u2019t work on this TV"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "Cela n\u2019a pas fonctionn\u00e9 sur ce t\u00e9l\u00e9viseur"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "Turn on Homy TV here, so it can update itself"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "Activez Homy TV ici pour qu\u2019il puisse se mettre \u00e0 jour"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "Homy TV is up to date"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string v2, "Homy TV est \u00e0 jour"

    aput-object v2, v0, v1

    const/16 v1, 0x18

    const-string v2, "Cancel"

    aput-object v2, v0, v1

    const/16 v1, 0x19

    const-string v2, "Annuler"

    aput-object v2, v0, v1

    sput-object v0, Lca/tvhome/launcher/Words;->FR:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .prologue
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static t(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 24
    sget-boolean v0, Lca/tvhome/launcher/Words;->fr:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lca/tvhome/launcher/Words;->FR:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    sget-object v1, Lca/tvhome/launcher/Words;->FR:[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lca/tvhome/launcher/Words;->FR:[Ljava/lang/String;

    add-int/lit8 v0, v0, 0x1

    aget-object p0, v1, v0

    .line 25
    :cond_0
    return-object p0

    .line 24
    :cond_1
    add-int/lit8 v0, v0, 0x2

    goto :goto_0
.end method
