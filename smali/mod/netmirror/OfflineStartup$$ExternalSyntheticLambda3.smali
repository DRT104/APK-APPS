###### Class mod.netmirror.OfflineStartup$$ExternalSyntheticLambda3 (mod.netmirror.OfflineStartup$$ExternalSyntheticLambda3)
.class public final synthetic Lmod/netmirror/OfflineStartup$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineStartup;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineStartup;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineStartup$$ExternalSyntheticLambda3;->f$0:Lmod/netmirror/OfflineStartup;

    return-void
.end method


# virtual methods
.method public final onError(Landroid/media/MediaPlayer;II)Z
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineStartup$$ExternalSyntheticLambda3;->f$0:Lmod/netmirror/OfflineStartup;

    invoke-virtual {v0, p1, p2, p3}, Lmod/netmirror/OfflineStartup;->lambda$onCreate$4$mod-netmirror-OfflineStartup(Landroid/media/MediaPlayer;II)Z

    move-result p1

    return p1
.end method
