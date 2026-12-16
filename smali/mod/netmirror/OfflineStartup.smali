###### Class mod.netmirror.OfflineStartup (mod.netmirror.OfflineStartup)
.class public final Lmod/netmirror/OfflineStartup;
.super Landroid/app/Activity;
.source "OfflineStartup.java"


# static fields
.field private static fallback:Landroid/widget/Button;

.field private static final main:Landroid/os/Handler;

.field private static owner:Landroid/app/Activity;

.field private static pending:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 13
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lmod/netmirror/OfflineStartup;->main:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static browse(Landroid/app/Activity;)V
    .registers 4

    .line 20
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "app.netmirror.nmv2.MainActivity"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "nm_try_online"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x4000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method static clear()V
    .registers 3

    .line 23
    sget-object v0, Lmod/netmirror/OfflineStartup;->pending:Ljava/lang/Runnable;

    if-eqz v0, :cond_b

    sget-object v0, Lmod/netmirror/OfflineStartup;->main:Landroid/os/Handler;

    sget-object v1, Lmod/netmirror/OfflineStartup;->pending:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_b
    const/4 v0, 0x0

    sput-object v0, Lmod/netmirror/OfflineStartup;->pending:Ljava/lang/Runnable;

    sget-object v1, Lmod/netmirror/OfflineStartup;->fallback:Landroid/widget/Button;

    if-eqz v1, :cond_29

    sget-object v1, Lmod/netmirror/OfflineStartup;->fallback:Landroid/widget/Button;

    invoke-virtual {v1}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_29

    sget-object v1, Lmod/netmirror/OfflineStartup;->fallback:Landroid/widget/Button;

    invoke-virtual {v1}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    sget-object v2, Lmod/netmirror/OfflineStartup;->fallback:Landroid/widget/Button;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_29
    sput-object v0, Lmod/netmirror/OfflineStartup;->fallback:Landroid/widget/Button;

    sput-object v0, Lmod/netmirror/OfflineStartup;->owner:Landroid/app/Activity;

    return-void
.end method

.method static synthetic lambda$resume$0(Landroid/app/Activity;Landroid/view/View;)V
    .registers 3

    .line 21
    invoke-static {}, Lmod/netmirror/OfflineStartup;->clear()V

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lmod/netmirror/OfflineActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic lambda$resume$1(Landroid/app/Activity;)V
    .registers 5

    .line 21
    sget-object v0, Lmod/netmirror/OfflineStartup;->owner:Landroid/app/Activity;

    if-ne v0, p0, :cond_7b

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_7b

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_7b

    :cond_11
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    sput-object v0, Lmod/netmirror/OfflineStartup;->fallback:Landroid/widget/Button;

    sget-object v0, Lmod/netmirror/OfflineStartup;->fallback:Landroid/widget/Button;

    const-string v1, "Open offline downloads"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    sget-object v0, Lmod/netmirror/OfflineStartup;->fallback:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    sget-object v0, Lmod/netmirror/OfflineStartup;->fallback:Landroid/widget/Button;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v1, -0xfddddd8

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41c00000    # 24.0f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    sget-object v1, Lmod/netmirror/OfflineStartup;->fallback:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41800000    # 16.0f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    sget-object v1, Lmod/netmirror/OfflineStartup;->fallback:Landroid/widget/Button;

    div-int/lit8 v2, v0, 0x2

    invoke-virtual {v1, v0, v2, v0, v2}, Landroid/widget/Button;->setPadding(IIII)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x51

    const/4 v3, -0x2

    invoke-direct {v1, v3, v3, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    mul-int/lit8 v0, v0, 0x3

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    sget-object v0, Lmod/netmirror/OfflineStartup;->fallback:Landroid/widget/Button;

    new-instance v2, Lmod/netmirror/OfflineStartup$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lmod/netmirror/OfflineStartup$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-object v0, Lmod/netmirror/OfflineStartup;->fallback:Landroid/widget/Button;

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_7b
    :goto_7b
    return-void
.end method

.method static loaded(Landroid/app/Activity;)V
    .registers 2

    .line 22
    invoke-static {p0}, Lmod/netmirror/StartupTransition;->ready(Landroid/app/Activity;)V

    sget-object v0, Lmod/netmirror/OfflineStartup;->owner:Landroid/app/Activity;

    if-ne v0, p0, :cond_a

    invoke-static {}, Lmod/netmirror/OfflineStartup;->clear()V

    :cond_a
    return-void
.end method

.method public static online(Landroid/content/Context;)Z
    .registers 6

    .line 17
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "connectivity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v1

    if-nez v1, :cond_11

    const/4 p0, 0x0

    goto :goto_15

    :cond_11
    invoke-virtual {p0, v1}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object p0

    :goto_15
    const/4 v1, 0x1

    if-eqz p0, :cond_1a

    move v2, v1

    goto :goto_1b

    :cond_1a
    move v2, v0

    :goto_1b
    if-eqz p0, :cond_27

    const/16 v3, 0xc

    invoke-virtual {p0, v3}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v3

    if-eqz v3, :cond_27

    move v3, v1

    goto :goto_28

    :cond_27
    move v3, v0

    :goto_28
    if-eqz p0, :cond_33

    const/16 v4, 0x10

    invoke-virtual {p0, v4}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    if-eqz p0, :cond_33

    goto :goto_34

    :cond_33
    move v1, v0

    :goto_34
    invoke-static {v2, v3, v1}, Lmod/netmirror/OfflineStartup;->usable(ZZZ)Z

    move-result p0
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_38} :catch_39

    return p0

    :catch_39
    move-exception p0

    return v0
.end method

.method static resume(Landroid/app/Activity;)Z
    .registers 6

    .line 21
    invoke-static {}, Lmod/netmirror/OfflineStartup;->clear()V

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "drt_intro_start"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {p0}, Lmod/netmirror/OfflineStartup;->online(Landroid/content/Context;)Z

    move-result v3

    const-string v4, "nm_try_online"

    if-nez v3, :cond_32

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v3, v4, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_32

    new-instance v3, Landroid/content/Intent;

    const-class v4, Lmod/netmirror/OfflineActivity;

    invoke-direct {v3, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v3, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return v2

    :cond_32
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    if-eqz v0, :cond_45

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    invoke-static {p0, v2}, Lmod/netmirror/StartupTransition;->show(Landroid/app/Activity;Z)V

    :cond_45
    invoke-static {p0}, Lmod/netmirror/StartupTransition;->resume(Landroid/app/Activity;)V

    sput-object p0, Lmod/netmirror/OfflineStartup;->owner:Landroid/app/Activity;

    invoke-static {p0}, Lmod/netmirror/StartupTransition;->showing(Landroid/app/Activity;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_52

    return v1

    :cond_52
    new-instance v0, Lmod/netmirror/OfflineStartup$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lmod/netmirror/OfflineStartup$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;)V

    sput-object v0, Lmod/netmirror/OfflineStartup;->pending:Ljava/lang/Runnable;

    sget-object p0, Lmod/netmirror/OfflineStartup;->main:Landroid/os/Handler;

    sget-object v0, Lmod/netmirror/OfflineStartup;->pending:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f40

    invoke-virtual {p0, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return v1
.end method

.method public static usable(ZZZ)Z
    .registers 3

    .line 18
    invoke-static {p0, p1, p2}, Lmod/netmirror/OfflineMath;->online(ZZZ)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .registers 6

    .line 19
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lmod/netmirror/IntroCleanup;->run(Landroid/content/Context;)V

    invoke-static {}, Lmod/netmirror/FriendlyBridge;->begin()V

    invoke-static {p0}, Lmod/netmirror/OfflineStartup;->online(Landroid/content/Context;)Z

    move-result p1

    const-string v0, "drt_intro_start"

    const/4 v1, 0x1

    if-eqz p1, :cond_32

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    invoke-virtual {p0}, Lmod/netmirror/OfflineStartup;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "app.netmirror.nmv2.MainActivity"

    invoke-virtual {p1, v2, v3}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v2, "nm_try_online"

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p1

    const/high16 v0, 0x4000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    goto :goto_3d

    :cond_32
    new-instance p1, Landroid/content/Intent;

    const-class v2, Lmod/netmirror/OfflineActivity;

    invoke-direct {p1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p1

    :goto_3d
    invoke-virtual {p0, p1}, Lmod/netmirror/OfflineStartup;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0}, Lmod/netmirror/OfflineStartup;->finish()V

    const/4 p1, 0x0

    invoke-virtual {p0, p1, p1}, Lmod/netmirror/OfflineStartup;->overridePendingTransition(II)V

    return-void
.end method

###### Class mod.netmirror.OfflineStartup$$ExternalSyntheticLambda0 (mod.netmirror.OfflineStartup$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/OfflineStartup$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineStartup$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineStartup$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    invoke-static {v0, p1}, Lmod/netmirror/OfflineStartup;->lambda$resume$0(Landroid/app/Activity;Landroid/view/View;)V

    return-void
.end method

###### Class mod.netmirror.OfflineStartup$$ExternalSyntheticLambda1 (mod.netmirror.OfflineStartup$$ExternalSyntheticLambda1)
.class public final synthetic Lmod/netmirror/OfflineStartup$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineStartup$$ExternalSyntheticLambda1;->f$0:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineStartup$$ExternalSyntheticLambda1;->f$0:Landroid/app/Activity;

    invoke-static {v0}, Lmod/netmirror/OfflineStartup;->lambda$resume$1(Landroid/app/Activity;)V

    return-void
.end method
