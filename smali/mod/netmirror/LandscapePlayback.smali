###### Class mod.netmirror.LandscapePlayback (mod.netmirror.LandscapePlayback)
.class public final Lmod/netmirror/LandscapePlayback;
.super Ljava/lang/Object;
.source "LandscapePlayback.java"


# instance fields
.field private owner:Landroid/app/Activity;

.field private previous:I

.field private priorRotation:I

.field private watching:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    const/16 v0, 0xd

    iput v0, p0, Lmod/netmirror/LandscapePlayback;->previous:I

    return-void
.end method

.method private transition(Landroid/app/Activity;Z)V
    .registers 6

    .line 14
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 15
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 16
    if-eqz p2, :cond_e

    iget v2, v1, Landroid/view/WindowManager$LayoutParams;->rotationAnimation:I

    iput v2, p0, Lmod/netmirror/LandscapePlayback;->priorRotation:I

    .line 17
    :cond_e
    if-eqz p2, :cond_1a

    invoke-static {p1}, Lmod/netmirror/CinemaMotion;->enabled(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_18

    const/4 p1, 0x1

    goto :goto_1c

    :cond_18
    const/4 p1, 0x2

    goto :goto_1c

    :cond_1a
    iget p1, p0, Lmod/netmirror/LandscapePlayback;->priorRotation:I

    :goto_1c
    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->rotationAnimation:I

    .line 18
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_21
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_21} :catch_22

    goto :goto_23

    .line 19
    :catch_22
    move-exception p1

    :goto_23
    nop

    .line 20
    return-void
.end method


# virtual methods
.method public isWatching()Z
    .registers 2

    .line 21
    iget-boolean v0, p0, Lmod/netmirror/LandscapePlayback;->watching:Z

    return v0
.end method

.method public resolve(I)I
    .registers 3

    .line 22
    iget-boolean v0, p0, Lmod/netmirror/LandscapePlayback;->watching:Z

    if-eqz v0, :cond_5

    const/4 p1, 0x6

    :cond_5
    return p1
.end method

.method public sync(Landroid/app/Activity;Z)V
    .registers 5

    .line 24
    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p2, :cond_37

    if-eqz p1, :cond_37

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p2

    if-eqz p2, :cond_d

    goto :goto_37

    .line 29
    :cond_d
    iget-object p2, p0, Lmod/netmirror/LandscapePlayback;->owner:Landroid/app/Activity;

    if-eqz p2, :cond_18

    iget-object p2, p0, Lmod/netmirror/LandscapePlayback;->owner:Landroid/app/Activity;

    if-eq p2, p1, :cond_18

    invoke-virtual {p0, v0, v1}, Lmod/netmirror/LandscapePlayback;->sync(Landroid/app/Activity;Z)V

    .line 30
    :cond_18
    iget-boolean p2, p0, Lmod/netmirror/LandscapePlayback;->watching:Z

    if-nez p2, :cond_2a

    iput-object p1, p0, Lmod/netmirror/LandscapePlayback;->owner:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getRequestedOrientation()I

    move-result p2

    iput p2, p0, Lmod/netmirror/LandscapePlayback;->previous:I

    const/4 p2, 0x1

    iput-boolean p2, p0, Lmod/netmirror/LandscapePlayback;->watching:Z

    invoke-direct {p0, p1, p2}, Lmod/netmirror/LandscapePlayback;->transition(Landroid/app/Activity;Z)V

    .line 31
    :cond_2a
    :try_start_2a
    invoke-virtual {p1}, Landroid/app/Activity;->getRequestedOrientation()I

    move-result p2

    const/4 v0, 0x6

    if-eq p2, v0, :cond_36

    invoke-virtual {p1, v0}, Landroid/app/Activity;->setRequestedOrientation(I)V
    :try_end_34
    .catch Ljava/lang/RuntimeException; {:try_start_2a .. :try_end_34} :catch_35

    goto :goto_36

    :catch_35
    move-exception p1

    .line 32
    :cond_36
    :goto_36
    return-void

    .line 25
    :cond_37
    :goto_37
    iget-object p1, p0, Lmod/netmirror/LandscapePlayback;->owner:Landroid/app/Activity;

    iget p2, p0, Lmod/netmirror/LandscapePlayback;->previous:I

    iput-object v0, p0, Lmod/netmirror/LandscapePlayback;->owner:Landroid/app/Activity;

    iput-boolean v1, p0, Lmod/netmirror/LandscapePlayback;->watching:Z

    .line 26
    if-eqz p1, :cond_4f

    invoke-virtual {p1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_4f

    :try_start_47
    invoke-virtual {p1, p2}, Landroid/app/Activity;->setRequestedOrientation(I)V

    invoke-direct {p0, p1, v1}, Lmod/netmirror/LandscapePlayback;->transition(Landroid/app/Activity;Z)V
    :try_end_4d
    .catch Ljava/lang/RuntimeException; {:try_start_47 .. :try_end_4d} :catch_4e

    goto :goto_4f

    :catch_4e
    move-exception p1

    .line 27
    :cond_4f
    :goto_4f
    return-void
.end method
