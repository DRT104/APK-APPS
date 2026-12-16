###### Class mod.netmirror.OfflineStartup$$ExternalSyntheticLambda2 (mod.netmirror.OfflineStartup$$ExternalSyntheticLambda2)
.class public final synthetic Lmod/netmirror/OfflineStartup$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineStartup;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineStartup;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineStartup$$ExternalSyntheticLambda2;->f$0:Lmod/netmirror/OfflineStartup;

    return-void
.end method


# virtual methods
.method public final onCompletion(Landroid/media/MediaPlayer;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineStartup$$ExternalSyntheticLambda2;->f$0:Lmod/netmirror/OfflineStartup;

    invoke-virtual {v0, p1}, Lmod/netmirror/OfflineStartup;->lambda$onCreate$3$mod-netmirror-OfflineStartup(Landroid/media/MediaPlayer;)V

    return-void
.end method
