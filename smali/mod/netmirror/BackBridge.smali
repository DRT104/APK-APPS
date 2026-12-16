###### Class mod.netmirror.BackBridge (mod.netmirror.BackBridge)
.class final Lmod/netmirror/BackBridge;
.super Ljava/lang/Object;
.source "BackBridge.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmod/netmirror/BackBridge$Api33;
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static attach(Landroid/app/Activity;)V
    .registers 3

    .line 5
    if-eqz p0, :cond_b

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_b

    invoke-static {p0}, Lmod/netmirror/BackBridge$Api33;->attach(Landroid/app/Activity;)V

    :cond_b
    return-void
.end method

.method static detach(Landroid/app/Activity;)V
    .registers 3

    .line 6
    if-eqz p0, :cond_b

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_b

    invoke-static {p0}, Lmod/netmirror/BackBridge$Api33;->detach(Landroid/app/Activity;)V

    :cond_b
    return-void
.end method

###### Class mod.netmirror.BackBridge.Api33 (mod.netmirror.BackBridge$Api33)
.class final Lmod/netmirror/BackBridge$Api33;
.super Ljava/lang/Object;
.source "BackBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/BackBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Api33"
.end annotation


# static fields
.field private static final callbacks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/app/Activity;",
            "Landroid/window/OnBackInvokedCallback;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 8
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    sput-object v0, Lmod/netmirror/BackBridge$Api33;->callbacks:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static attach(Landroid/app/Activity;)V
    .registers 4

    .line 9
    sget-object v0, Lmod/netmirror/BackBridge$Api33;->callbacks:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    new-instance v0, Lmod/netmirror/BackBridge$Api33$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lmod/netmirror/BackBridge$Api33$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;)V

    :try_start_e
    invoke-virtual {p0}, Landroid/app/Activity;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v2, v0}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V

    sget-object v1, Lmod/netmirror/BackBridge$Api33;->callbacks:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1b
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_1b} :catch_1c

    goto :goto_1d

    :catch_1c
    move-exception p0

    :goto_1d
    return-void
.end method

.method static detach(Landroid/app/Activity;)V
    .registers 2

    .line 10
    sget-object v0, Lmod/netmirror/BackBridge$Api33;->callbacks:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/window/OnBackInvokedCallback;

    if-eqz v0, :cond_13

    :try_start_a
    invoke-virtual {p0}, Landroid/app/Activity;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object p0

    invoke-interface {p0, v0}, Landroid/window/OnBackInvokedDispatcher;->unregisterOnBackInvokedCallback(Landroid/window/OnBackInvokedCallback;)V
    :try_end_11
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_11} :catch_12

    goto :goto_13

    :catch_12
    move-exception p0

    :cond_13
    :goto_13
    return-void
.end method

.method static synthetic lambda$attach$0(Landroid/app/Activity;)V
    .registers 2

    .line 9
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_9

    invoke-virtual {p0}, Landroid/app/Activity;->onBackPressed()V

    :cond_9
    return-void
.end method

###### Class mod.netmirror.BackBridge$Api33$$ExternalSyntheticLambda0 (mod.netmirror.BackBridge$Api33$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/BackBridge$Api33$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/window/OnBackInvokedCallback;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/BackBridge$Api33$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onBackInvoked()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/BackBridge$Api33$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    invoke-static {v0}, Lmod/netmirror/BackBridge$Api33;->lambda$attach$0(Landroid/app/Activity;)V

    return-void
.end method
