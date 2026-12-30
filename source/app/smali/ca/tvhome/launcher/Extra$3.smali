.class Lca/tvhome/launcher/Extra$3;
.super Ljava/lang/Object;
.source "Extra.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lca/tvhome/launcher/Extra;->up()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lca/tvhome/launcher/Extra;


# direct methods
.method constructor <init>(Lca/tvhome/launcher/Extra;)V
    .locals 0

    .prologue
    .line 112
    iput-object p1, p0, Lca/tvhome/launcher/Extra$3;->this$0:Lca/tvhome/launcher/Extra;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 113
    iget-object v0, p0, Lca/tvhome/launcher/Extra$3;->this$0:Lca/tvhome/launcher/Extra;

    invoke-static {v0}, Lca/tvhome/launcher/Extra;->access$000(Lca/tvhome/launcher/Extra;)Lca/tvhome/launcher/Main;

    move-result-object v0

    invoke-virtual {v0}, Lca/tvhome/launcher/Main;->getWindow()Landroid/view/Window;

    move-result-object v0

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const v2, -0xf8f7f4

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
