###### Class mod.netmirror.PlayerControls$$ExternalSyntheticLambda8 (mod.netmirror.PlayerControls$$ExternalSyntheticLambda8)
.class public final synthetic Lmod/netmirror/PlayerControls$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/PlayerControls$$ExternalSyntheticLambda8;->f$0:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/PlayerControls$$ExternalSyntheticLambda8;->f$0:Landroid/app/Activity;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lmod/netmirror/PlayerControls;->lambda$feedbackTouch$8(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
