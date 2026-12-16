###### Class mod.netmirror.PageTransition$$ExternalSyntheticLambda7 (mod.netmirror.PageTransition$$ExternalSyntheticLambda7)
.class public final synthetic Lmod/netmirror/PageTransition$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/PageTransition;

.field public final synthetic f$1:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/PageTransition;Landroid/app/Activity;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda7;->f$0:Lmod/netmirror/PageTransition;

    iput-object p2, p0, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda7;->f$1:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda7;->f$0:Lmod/netmirror/PageTransition;

    iget-object v1, p0, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda7;->f$1:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lmod/netmirror/PageTransition;->lambda$attach$2$mod-netmirror-PageTransition(Landroid/app/Activity;)V

    return-void
.end method
