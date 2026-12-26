.class Lca/tvhome/launcher/Main$Bridge$10$2;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Main$Bridge$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lca/tvhome/launcher/Main$Bridge$10;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Main$Bridge$10;)V
    .locals 0

    .prologue
    .line 418
    iput-object p1, p0, Lca/tvhome/launcher/Main$Bridge$10$2;->this$2:Lca/tvhome/launcher/Main$Bridge$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .prologue
    .line 419
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    return-void
.end method
