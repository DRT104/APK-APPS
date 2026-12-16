###### Class mod.netmirror.StartupTransition (mod.netmirror.StartupTransition)
.class public final Lmod/netmirror/StartupTransition;
.super Ljava/lang/Object;
.source "StartupTransition.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# static fields
.field private static current:Lmod/netmirror/StartupTransition;


# instance fields
.field private final activity:Landroid/app/Activity;

.field private dismissing:Z

.field private final downloads:Landroid/widget/Button;

.field private finishAt:J

.field private foreground:Z

.field private final handler:Landroid/os/Handler;

.field private held:Z

.field private final layer:Landroid/widget/FrameLayout;

.field private final loading:Landroid/widget/LinearLayout;

.field private media:Landroid/media/MediaPlayer;

.field private final openApp:Landroid/widget/Button;

.field private pageReady:Z

.field private pausedAt:J

.field private final placeholder:Landroid/widget/ImageView;

.field private position:I

.field private prepared:Z

.field private final previousCutout:I

.field private final previousFlags:I

.field private final previousOrientation:I

.field private final previousUi:I

.field private released:Z

.field private stableSince:J

.field private started:J

.field private surface:Landroid/view/Surface;

.field private final texture:Landroid/view/TextureView;

.field private final tick:Ljava/lang/Runnable;

.field private videoFinished:Z

.field private videoHeight:I

.field private videoWidth:I

.field private waitLogged:Z


# direct methods
.method public static synthetic $r8$lambda$syEpGgh0uOqmgfo757ZcuWeJLRI(Lmod/netmirror/StartupTransition;)V
    .registers 1

    invoke-direct {p0}, Lmod/netmirror/StartupTransition;->fade()V

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;Z)V
    .registers 10

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lmod/netmirror/StartupTransition;->handler:Landroid/os/Handler;

    .line 9
    const/4 v0, 0x1

    iput-boolean v0, p0, Lmod/netmirror/StartupTransition;->foreground:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lmod/netmirror/StartupTransition;->started:J

    .line 10
    new-instance v1, Lmod/netmirror/StartupTransition$1;

    invoke-direct {v1, p0}, Lmod/netmirror/StartupTransition$1;-><init>(Lmod/netmirror/StartupTransition;)V

    iput-object v1, p0, Lmod/netmirror/StartupTransition;->tick:Ljava/lang/Runnable;

    .line 20
    iput-object p1, p0, Lmod/netmirror/StartupTransition;->activity:Landroid/app/Activity;

    iput-boolean p2, p0, Lmod/netmirror/StartupTransition;->pageReady:Z

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v1

    iput v1, p0, Lmod/netmirror/StartupTransition;->previousUi:I

    invoke-virtual {p2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    iput v1, p0, Lmod/netmirror/StartupTransition;->previousFlags:I

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v2, 0x0

    const/16 v3, 0x1c

    if-lt v1, v3, :cond_46

    invoke-virtual {p2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    goto :goto_47

    :cond_46
    move p2, v2

    :goto_47
    iput p2, p0, Lmod/netmirror/StartupTransition;->previousCutout:I

    invoke-virtual {p1}, Landroid/app/Activity;->getRequestedOrientation()I

    move-result p2

    iput p2, p0, Lmod/netmirror/StartupTransition;->previousOrientation:I

    .line 21
    new-instance p2, Landroid/widget/FrameLayout;

    invoke-direct {p2, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lmod/netmirror/StartupTransition;->layer:Landroid/widget/FrameLayout;

    iget-object p2, p0, Lmod/netmirror/StartupTransition;->layer:Landroid/widget/FrameLayout;

    const v1, -0xfdf4e5

    invoke-virtual {p2, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    iget-object p2, p0, Lmod/netmirror/StartupTransition;->layer:Landroid/widget/FrameLayout;

    invoke-virtual {p2, v0}, Landroid/widget/FrameLayout;->setClickable(Z)V

    iget-object p2, p0, Lmod/netmirror/StartupTransition;->layer:Landroid/widget/FrameLayout;

    const-string v1, "DRT opening screen"

    invoke-virtual {p2, v1}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance p2, Landroid/view/TextureView;

    invoke-direct {p2, p1}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lmod/netmirror/StartupTransition;->texture:Landroid/view/TextureView;

    iget-object p2, p0, Lmod/netmirror/StartupTransition;->texture:Landroid/view/TextureView;

    invoke-virtual {p2, v2}, Landroid/view/TextureView;->setOpaque(Z)V

    iget-object p2, p0, Lmod/netmirror/StartupTransition;->texture:Landroid/view/TextureView;

    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Landroid/view/TextureView;->setAlpha(F)V

    iget-object p2, p0, Lmod/netmirror/StartupTransition;->texture:Landroid/view/TextureView;

    invoke-virtual {p2, p0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    iget-object p2, p0, Lmod/netmirror/StartupTransition;->layer:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lmod/netmirror/StartupTransition;->texture:Landroid/view/TextureView;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v2, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p2, Landroid/widget/ImageView;

    invoke-direct {p2, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lmod/netmirror/StartupTransition;->placeholder:Landroid/widget/ImageView;

    iget-object p2, p0, Lmod/netmirror/StartupTransition;->placeholder:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const-string v1, "drawable"

    invoke-virtual {p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v5, "drt_logo"

    invoke-virtual {p2, v5, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    if-eqz p2, :cond_b3

    iget-object v1, p0, Lmod/netmirror/StartupTransition;->placeholder:Landroid/widget/ImageView;

    invoke-virtual {v1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_b3
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    int-to-float p2, p2

    const v1, 0x3f266666    # 0.65f

    mul-float/2addr p2, v1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    iget-object v1, p0, Lmod/netmirror/StartupTransition;->layer:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lmod/netmirror/StartupTransition;->placeholder:Landroid/widget/ImageView;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v6, 0x11

    invoke-direct {v5, p2, p2, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 22
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lmod/netmirror/StartupTransition;->loading:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lmod/netmirror/StartupTransition;->loading:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object p2, p0, Lmod/netmirror/StartupTransition;->loading:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object p2, p0, Lmod/netmirror/StartupTransition;->loading:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    new-instance p2, Landroid/widget/ProgressBar;

    invoke-direct {p2, p1}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    const v1, -0xb62a01

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/ProgressBar;->setIndeterminateTintList(Landroid/content/res/ColorStateList;)V

    iget-object v1, p0, Lmod/netmirror/StartupTransition;->loading:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v3}, Lmod/netmirror/StartupTransition;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lmod/netmirror/StartupTransition;->dp(I)I

    move-result v3

    invoke-direct {v2, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string p1, "Loading DRT\u2026"

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const p1, -0x291201

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p2, v6}, Landroid/widget/TextView;->setGravity(I)V

    const/16 p1, 0xc

    invoke-direct {p0, p1}, Lmod/netmirror/StartupTransition;->dp(I)I

    move-result v1

    invoke-direct {p0, p1}, Lmod/netmirror/StartupTransition;->dp(I)I

    move-result v2

    invoke-direct {p0, p1}, Lmod/netmirror/StartupTransition;->dp(I)I

    move-result p1

    const/16 v3, 0xa

    invoke-direct {p0, v3}, Lmod/netmirror/StartupTransition;->dp(I)I

    move-result v3

    invoke-virtual {p2, v1, v2, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object p1, p0, Lmod/netmirror/StartupTransition;->loading:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p1, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda2;-><init>(Lmod/netmirror/StartupTransition;)V

    const-string p2, "Offline downloads"

    invoke-direct {p0, p2, p1}, Lmod/netmirror/StartupTransition;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object p1

    iput-object p1, p0, Lmod/netmirror/StartupTransition;->downloads:Landroid/widget/Button;

    iget-object p1, p0, Lmod/netmirror/StartupTransition;->downloads:Landroid/widget/Button;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    iget-object p1, p0, Lmod/netmirror/StartupTransition;->loading:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lmod/netmirror/StartupTransition;->downloads:Landroid/widget/Button;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p1, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0}, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda3;-><init>(Lmod/netmirror/StartupTransition;)V

    const-string p2, "Open app"

    invoke-direct {p0, p2, p1}, Lmod/netmirror/StartupTransition;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object p1

    iput-object p1, p0, Lmod/netmirror/StartupTransition;->openApp:Landroid/widget/Button;

    iget-object p1, p0, Lmod/netmirror/StartupTransition;->openApp:Landroid/widget/Button;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    iget-object p1, p0, Lmod/netmirror/StartupTransition;->loading:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lmod/netmirror/StartupTransition;->openApp:Landroid/widget/Button;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p2, -0x2

    const/16 v0, 0x51

    invoke-direct {p1, v4, p2, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/16 p2, 0x34

    invoke-direct {p0, p2}, Lmod/netmirror/StartupTransition;->dp(I)I

    move-result p2

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object p2, p0, Lmod/netmirror/StartupTransition;->layer:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->loading:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v0, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 23
    return-void
.end method

.method static synthetic access$000(Lmod/netmirror/StartupTransition;)Z
    .registers 1

    .line 6
    iget-boolean p0, p0, Lmod/netmirror/StartupTransition;->released:Z

    return p0
.end method

.method static synthetic access$100(Lmod/netmirror/StartupTransition;)Z
    .registers 1

    .line 6
    iget-boolean p0, p0, Lmod/netmirror/StartupTransition;->foreground:Z

    return p0
.end method

.method static synthetic access$1000(Lmod/netmirror/StartupTransition;)V
    .registers 1

    .line 6
    invoke-direct {p0}, Lmod/netmirror/StartupTransition;->showLoading()V

    return-void
.end method

.method static synthetic access$1100(Lmod/netmirror/StartupTransition;)J
    .registers 3

    .line 6
    iget-wide v0, p0, Lmod/netmirror/StartupTransition;->finishAt:J

    return-wide v0
.end method

.method static synthetic access$1200(Lmod/netmirror/StartupTransition;Landroid/view/View;)Z
    .registers 2

    .line 6
    invoke-direct {p0, p1}, Lmod/netmirror/StartupTransition;->nativeSpinner(Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1300(Lmod/netmirror/StartupTransition;)Z
    .registers 1

    .line 6
    iget-boolean p0, p0, Lmod/netmirror/StartupTransition;->pageReady:Z

    return p0
.end method

.method static synthetic access$1400(Lmod/netmirror/StartupTransition;)J
    .registers 3

    .line 6
    iget-wide v0, p0, Lmod/netmirror/StartupTransition;->stableSince:J

    return-wide v0
.end method

.method static synthetic access$1402(Lmod/netmirror/StartupTransition;J)J
    .registers 3

    .line 6
    iput-wide p1, p0, Lmod/netmirror/StartupTransition;->stableSince:J

    return-wide p1
.end method

.method static synthetic access$1500(Lmod/netmirror/StartupTransition;)V
    .registers 1

    .line 6
    invoke-direct {p0}, Lmod/netmirror/StartupTransition;->fade()V

    return-void
.end method

.method static synthetic access$1600(Lmod/netmirror/StartupTransition;)Landroid/widget/Button;
    .registers 1

    .line 6
    iget-object p0, p0, Lmod/netmirror/StartupTransition;->downloads:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$1700(Lmod/netmirror/StartupTransition;)Landroid/widget/Button;
    .registers 1

    .line 6
    iget-object p0, p0, Lmod/netmirror/StartupTransition;->openApp:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$1800(Lmod/netmirror/StartupTransition;)Landroid/os/Handler;
    .registers 1

    .line 6
    iget-object p0, p0, Lmod/netmirror/StartupTransition;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$200(Lmod/netmirror/StartupTransition;)Landroid/app/Activity;
    .registers 1

    .line 6
    iget-object p0, p0, Lmod/netmirror/StartupTransition;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$300(Lmod/netmirror/StartupTransition;)Landroid/media/MediaPlayer;
    .registers 1

    .line 6
    iget-object p0, p0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic access$400(Lmod/netmirror/StartupTransition;)Z
    .registers 1

    .line 6
    iget-boolean p0, p0, Lmod/netmirror/StartupTransition;->prepared:Z

    return p0
.end method

.method static synthetic access$500(Lmod/netmirror/StartupTransition;)Z
    .registers 1

    .line 6
    iget-boolean p0, p0, Lmod/netmirror/StartupTransition;->videoFinished:Z

    return p0
.end method

.method static synthetic access$502(Lmod/netmirror/StartupTransition;Z)Z
    .registers 2

    .line 6
    iput-boolean p1, p0, Lmod/netmirror/StartupTransition;->videoFinished:Z

    return p1
.end method

.method static synthetic access$600(Lmod/netmirror/StartupTransition;)Z
    .registers 1

    .line 6
    iget-boolean p0, p0, Lmod/netmirror/StartupTransition;->held:Z

    return p0
.end method

.method static synthetic access$700(Lmod/netmirror/StartupTransition;)V
    .registers 1

    .line 6
    invoke-direct {p0}, Lmod/netmirror/StartupTransition;->hold()V

    return-void
.end method

.method static synthetic access$800(Lmod/netmirror/StartupTransition;)J
    .registers 3

    .line 6
    iget-wide v0, p0, Lmod/netmirror/StartupTransition;->started:J

    return-wide v0
.end method

.method static synthetic access$900(Lmod/netmirror/StartupTransition;)V
    .registers 1

    .line 6
    invoke-direct {p0}, Lmod/netmirror/StartupTransition;->releaseMedia()V

    return-void
.end method

.method public static active()Z
    .registers 1

    .line 12
    sget-object v0, Lmod/netmirror/StartupTransition;->current:Lmod/netmirror/StartupTransition;

    if-eqz v0, :cond_12

    sget-object v0, Lmod/netmirror/StartupTransition;->current:Lmod/netmirror/StartupTransition;

    iget-boolean v0, v0, Lmod/netmirror/StartupTransition;->released:Z

    if-nez v0, :cond_12

    sget-object v0, Lmod/netmirror/StartupTransition;->current:Lmod/netmirror/StartupTransition;

    iget-boolean v0, v0, Lmod/netmirror/StartupTransition;->dismissing:Z

    if-nez v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return v0
.end method

.method public static back(Landroid/app/Activity;)Z
    .registers 3

    .line 18
    invoke-static {p0}, Lmod/netmirror/StartupTransition;->showing(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    :cond_8
    sget-object v0, Lmod/netmirror/StartupTransition;->current:Lmod/netmirror/StartupTransition;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lmod/netmirror/StartupTransition;->release(Z)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return v1
.end method

.method private begin()V
    .registers 5

    .line 26
    iget-object v0, p0, Lmod/netmirror/StartupTransition;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lmod/netmirror/StartupTransition;->layer:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->activity:Landroid/app/Activity;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lmod/netmirror/StartupTransition;->enforce(Landroid/app/Activity;)V

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->placeholder:Landroid/widget/ImageView;

    const v1, 0x3f6147ae    # 0.88f

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleX(F)V

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->placeholder:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleY(F)V

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->placeholder:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x118

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lmod/netmirror/StartupTransition;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const-string v0, "DRTStartup"

    const-string v1, "Intro overlay attached; destination loading"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;
    .registers 5

    .line 25
    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lmod/netmirror/StartupTransition;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    const/16 p1, 0x2c

    invoke-direct {p0, p1}, Lmod/netmirror/StartupTransition;->dp(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinHeight(I)V

    const p1, -0x4ae4cbb3

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackgroundColor(I)V

    new-instance p1, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda0;

    invoke-direct {p1, p2}, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method public static destroy(Landroid/app/Activity;)V
    .registers 2

    .line 17
    invoke-static {p0}, Lmod/netmirror/StartupTransition;->showing(Landroid/app/Activity;)Z

    move-result p0

    if-eqz p0, :cond_c

    sget-object p0, Lmod/netmirror/StartupTransition;->current:Lmod/netmirror/StartupTransition;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lmod/netmirror/StartupTransition;->release(Z)V

    :cond_c
    return-void
.end method

.method private dp(I)I
    .registers 3

    .line 24
    int-to-float p1, p1

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method public static enforce(Landroid/app/Activity;)V
    .registers 4

    .line 19
    invoke-static {p0}, Lmod/netmirror/StartupTransition;->showing(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_4e

    sget-object v0, Lmod/netmirror/StartupTransition;->current:Lmod/netmirror/StartupTransition;

    iget-boolean v0, v0, Lmod/netmirror/StartupTransition;->dismissing:Z

    if-eqz v0, :cond_d

    goto :goto_4e

    :cond_d
    :try_start_d
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/high16 v0, 0xc000000

    invoke-virtual {p0, v0}, Landroid/view/Window;->clearFlags(I)V

    const/16 v0, 0x480

    invoke-virtual {p0, v0}, Landroid/view/Window;->addFlags(I)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_25

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    :cond_25
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_39

    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_39

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    invoke-virtual {p0, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_39
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v0

    const/16 v1, 0x1706

    if-eq v0, v1, :cond_4e

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V
    :try_end_4c
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_4c} :catch_4d

    goto :goto_4e

    :catch_4d
    move-exception p0

    :cond_4e
    :goto_4e
    return-void
.end method

.method private fade()V
    .registers 4

    .line 32
    iget-boolean v0, p0, Lmod/netmirror/StartupTransition;->released:Z

    if-nez v0, :cond_40

    iget-boolean v0, p0, Lmod/netmirror/StartupTransition;->dismissing:Z

    if-nez v0, :cond_40

    iget-boolean v0, p0, Lmod/netmirror/StartupTransition;->foreground:Z

    if-nez v0, :cond_d

    goto :goto_40

    :cond_d
    const/4 v0, 0x1

    iput-boolean v0, p0, Lmod/netmirror/StartupTransition;->dismissing:Z

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lmod/netmirror/StartupTransition;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lmod/netmirror/StartupTransition;->restoreWindow()V

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->layer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xa0

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda8;-><init>(Lmod/netmirror/StartupTransition;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_40
    :goto_40
    return-void
.end method

.method private hold()V
    .registers 6

    .line 30
    iget-boolean v0, p0, Lmod/netmirror/StartupTransition;->held:Z

    if-nez v0, :cond_40

    iget-boolean v0, p0, Lmod/netmirror/StartupTransition;->released:Z

    if-nez v0, :cond_40

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_40

    iget-boolean v0, p0, Lmod/netmirror/StartupTransition;->prepared:Z

    if-nez v0, :cond_11

    goto :goto_40

    :cond_11
    :try_start_11
    iget-object v0, p0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    iput v0, p0, Lmod/netmirror/StartupTransition;->position:I

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v0

    iget v1, p0, Lmod/netmirror/StartupTransition;->position:I

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget-object v1, p0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->pause()V

    const/4 v1, 0x1

    iput-boolean v1, p0, Lmod/netmirror/StartupTransition;->held:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    int-to-long v3, v0

    add-long/2addr v1, v3

    iput-wide v1, p0, Lmod/netmirror/StartupTransition;->finishAt:J

    const-string v0, "DRTStartup"

    const-string v1, "Hold branded video frame"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_3e} :catch_3f

    goto :goto_40

    :catch_3f
    move-exception v0

    :cond_40
    :goto_40
    return-void
.end method

.method static synthetic lambda$button$1(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 25
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private nativeSpinner(Landroid/view/View;)Z
    .registers 7

    .line 29
    iget-object v0, p0, Lmod/netmirror/StartupTransition;->layer:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    if-eq p1, v0, :cond_65

    invoke-virtual {p1}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_65

    invoke-virtual {p1}, Landroid/view/View;->getAlpha()F

    move-result v0

    const v2, 0x3c23d70a    # 0.01f

    cmpg-float v0, v0, v2

    if-gez v0, :cond_17

    goto :goto_65

    :cond_17
    instance-of v0, p1, Landroid/widget/ProgressBar;

    const/4 v2, 0x1

    if-eqz v0, :cond_49

    move-object v0, p1

    check-cast v0, Landroid/widget/ProgressBar;

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->isIndeterminate()Z

    move-result v0

    if-eqz v0, :cond_49

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_49

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v0

    if-lez v0, :cond_49

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p1, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v3

    if-eqz v3, :cond_49

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    if-lez v3, :cond_49

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-lez v0, :cond_49

    return v2

    :cond_49
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_65

    move v0, v1

    :goto_4e
    move-object v3, p1

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v0, v4, :cond_65

    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-direct {p0, v3}, Lmod/netmirror/StartupTransition;->nativeSpinner(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_62

    return v2

    :cond_62
    add-int/lit8 v0, v0, 0x1

    goto :goto_4e

    :cond_65
    :goto_65
    return v1
.end method

.method public static pause(Landroid/app/Activity;)V
    .registers 3

    .line 15
    invoke-static {p0}, Lmod/netmirror/StartupTransition;->showing(Landroid/app/Activity;)Z

    move-result p0

    if-nez p0, :cond_7

    return-void

    :cond_7
    sget-object p0, Lmod/netmirror/StartupTransition;->current:Lmod/netmirror/StartupTransition;

    iget-boolean v0, p0, Lmod/netmirror/StartupTransition;->dismissing:Z

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lmod/netmirror/StartupTransition;->release(Z)V

    return-void

    :cond_12
    const/4 v0, 0x0

    iput-boolean v0, p0, Lmod/netmirror/StartupTransition;->foreground:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lmod/netmirror/StartupTransition;->pausedAt:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lmod/netmirror/StartupTransition;->stableSince:J

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lmod/netmirror/StartupTransition;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_41

    iget-boolean v0, p0, Lmod/netmirror/StartupTransition;->prepared:Z

    if-eqz v0, :cond_41

    iget-boolean v0, p0, Lmod/netmirror/StartupTransition;->videoFinished:Z

    if-nez v0, :cond_41

    :try_start_32
    iget-object v0, p0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    iput v0, p0, Lmod/netmirror/StartupTransition;->position:I

    iget-object p0, p0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    invoke-virtual {p0}, Landroid/media/MediaPlayer;->pause()V
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_3f} :catch_40

    goto :goto_41

    :catch_40
    move-exception p0

    :cond_41
    :goto_41
    return-void
.end method

.method private prepare(Landroid/graphics/SurfaceTexture;)V
    .registers 8

    .line 27
    iget-boolean v0, p0, Lmod/netmirror/StartupTransition;->released:Z

    if-nez v0, :cond_a9

    iget-boolean v0, p0, Lmod/netmirror/StartupTransition;->videoFinished:Z

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Lmod/netmirror/StartupTransition;->held:Z

    if-eqz v0, :cond_a9

    :cond_c
    iget-object v0, p0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    if-nez v0, :cond_a9

    if-nez p1, :cond_14

    goto/16 :goto_a9

    :cond_14
    :try_start_14
    iget-object v0, p0, Lmod/netmirror/StartupTransition;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drt_intro"

    const-string v2, "raw"

    iget-object v3, p0, Lmod/netmirror/StartupTransition;->activity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_99

    new-instance v1, Landroid/view/Surface;

    invoke-direct {v1, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v1, p0, Lmod/netmirror/StartupTransition;->surface:Landroid/view/Surface;

    new-instance p1, Landroid/media/MediaPlayer;

    invoke-direct {p1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object p1, p0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    iget-object p1, p0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    iget-object v1, p0, Lmod/netmirror/StartupTransition;->surface:Landroid/view/Surface;

    invoke-virtual {p1, v1}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V

    iget-object p1, p0, Lmod/netmirror/StartupTransition;->activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->openRawResourceFd(I)Landroid/content/res/AssetFileDescriptor;

    move-result-object p1
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_49} :catch_9f

    :try_start_49
    iget-object v0, p0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v2

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v4

    invoke-virtual/range {v0 .. v5}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V
    :try_end_5a
    .catchall {:try_start_49 .. :try_end_5a} :catchall_8d

    if-eqz p1, :cond_5f

    :try_start_5c
    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->close()V

    :cond_5f
    iget-object p1, p0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    new-instance v0, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda4;-><init>(Lmod/netmirror/StartupTransition;)V

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    iget-object p1, p0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    new-instance v0, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda5;-><init>(Lmod/netmirror/StartupTransition;)V

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnInfoListener(Landroid/media/MediaPlayer$OnInfoListener;)V

    iget-object p1, p0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    new-instance v0, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda6;-><init>(Lmod/netmirror/StartupTransition;)V

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    iget-object p1, p0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    new-instance v0, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda7;-><init>(Lmod/netmirror/StartupTransition;)V

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    iget-object p1, p0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_8c
    .catch Ljava/lang/Exception; {:try_start_5c .. :try_end_8c} :catch_9f

    goto :goto_a9

    :catchall_8d
    move-exception v0

    if-eqz p1, :cond_98

    :try_start_90
    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_93
    .catchall {:try_start_90 .. :try_end_93} :catchall_94

    goto :goto_98

    :catchall_94
    move-exception p1

    :try_start_95
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_98
    :goto_98
    throw v0

    :cond_99
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
    :try_end_9f
    .catch Ljava/lang/Exception; {:try_start_95 .. :try_end_9f} :catch_9f

    :catch_9f
    move-exception p1

    const/4 p1, 0x1

    iput-boolean p1, p0, Lmod/netmirror/StartupTransition;->videoFinished:Z

    invoke-direct {p0}, Lmod/netmirror/StartupTransition;->releaseMedia()V

    invoke-direct {p0}, Lmod/netmirror/StartupTransition;->showLoading()V

    :cond_a9
    :goto_a9
    return-void
.end method

.method public static ready(Landroid/app/Activity;)V
    .registers 2

    .line 14
    invoke-static {p0}, Lmod/netmirror/StartupTransition;->showing(Landroid/app/Activity;)Z

    move-result p0

    if-eqz p0, :cond_18

    sget-object p0, Lmod/netmirror/StartupTransition;->current:Lmod/netmirror/StartupTransition;

    iget-boolean p0, p0, Lmod/netmirror/StartupTransition;->pageReady:Z

    if-nez p0, :cond_18

    sget-object p0, Lmod/netmirror/StartupTransition;->current:Lmod/netmirror/StartupTransition;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lmod/netmirror/StartupTransition;->pageReady:Z

    const-string p0, "DRTStartup"

    const-string v0, "Destination ready"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_18
    return-void
.end method

.method private release(Z)V
    .registers 4

    .line 35
    iget-boolean v0, p0, Lmod/netmirror/StartupTransition;->released:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lmod/netmirror/StartupTransition;->released:Z

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->layer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    invoke-direct {p0}, Lmod/netmirror/StartupTransition;->releaseMedia()V

    if-eqz p1, :cond_1f

    invoke-direct {p0}, Lmod/netmirror/StartupTransition;->restoreWindow()V

    :cond_1f
    iget-object p1, p0, Lmod/netmirror/StartupTransition;->layer:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    instance-of p1, p1, Landroid/view/ViewGroup;

    if-eqz p1, :cond_36

    iget-object p1, p0, Lmod/netmirror/StartupTransition;->layer:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->layer:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_36
    sget-object p1, Lmod/netmirror/StartupTransition;->current:Lmod/netmirror/StartupTransition;

    if-ne p1, p0, :cond_3c

    sput-object v1, Lmod/netmirror/StartupTransition;->current:Lmod/netmirror/StartupTransition;

    :cond_3c
    return-void
.end method

.method private releaseMedia()V
    .registers 4

    .line 34
    const/4 v0, 0x0

    iput-boolean v0, p0, Lmod/netmirror/StartupTransition;->prepared:Z

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    iput-object v1, p0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    :try_start_c
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_f} :catch_10

    goto :goto_11

    :catch_10
    move-exception v2

    :goto_11
    :try_start_11
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_14} :catch_15

    goto :goto_16

    :catch_15
    move-exception v0

    :cond_16
    :goto_16
    iget-object v0, p0, Lmod/netmirror/StartupTransition;->surface:Landroid/view/Surface;

    if-eqz v0, :cond_21

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->surface:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    iput-object v1, p0, Lmod/netmirror/StartupTransition;->surface:Landroid/view/Surface;

    :cond_21
    return-void
.end method

.method private restoreWindow()V
    .registers 4

    .line 33
    :try_start_0
    iget-object v0, p0, Lmod/netmirror/StartupTransition;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    iget v1, p0, Lmod/netmirror/StartupTransition;->previousFlags:I

    const v2, 0xc000480

    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setFlags(II)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_1b

    iget-object v1, p0, Lmod/netmirror/StartupTransition;->activity:Landroid/app/Activity;

    instance-of v1, v1, Lmod/netmirror/OfflineActivity;

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    :cond_1b
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v1, v2, :cond_2c

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    iget v2, p0, Lmod/netmirror/StartupTransition;->previousCutout:I

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_2c
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    iget v1, p0, Lmod/netmirror/StartupTransition;->previousUi:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->activity:Landroid/app/Activity;

    iget v1, p0, Lmod/netmirror/StartupTransition;->previousOrientation:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setRequestedOrientation(I)V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3c} :catch_3d

    goto :goto_3e

    :catch_3d
    move-exception v0

    :goto_3e
    return-void
.end method

.method public static resume(Landroid/app/Activity;)V
    .registers 9

    .line 16
    invoke-static {p0}, Lmod/netmirror/StartupTransition;->showing(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    sget-object v0, Lmod/netmirror/StartupTransition;->current:Lmod/netmirror/StartupTransition;

    iget-boolean v1, v0, Lmod/netmirror/StartupTransition;->foreground:Z

    const-wide/16 v2, 0x0

    if-nez v1, :cond_2c

    iget-wide v4, v0, Lmod/netmirror/StartupTransition;->pausedAt:J

    cmp-long v1, v4, v2

    if-lez v1, :cond_2c

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iget-wide v6, v0, Lmod/netmirror/StartupTransition;->pausedAt:J

    sub-long/2addr v4, v6

    iget-wide v6, v0, Lmod/netmirror/StartupTransition;->started:J

    add-long/2addr v6, v4

    iput-wide v6, v0, Lmod/netmirror/StartupTransition;->started:J

    iget-wide v6, v0, Lmod/netmirror/StartupTransition;->finishAt:J

    cmp-long v1, v6, v2

    if-lez v1, :cond_2c

    iget-wide v6, v0, Lmod/netmirror/StartupTransition;->finishAt:J

    add-long/2addr v6, v4

    iput-wide v6, v0, Lmod/netmirror/StartupTransition;->finishAt:J

    :cond_2c
    const/4 v1, 0x1

    iput-boolean v1, v0, Lmod/netmirror/StartupTransition;->foreground:Z

    iput-wide v2, v0, Lmod/netmirror/StartupTransition;->pausedAt:J

    invoke-static {p0}, Lmod/netmirror/StartupTransition;->enforce(Landroid/app/Activity;)V

    iget-boolean p0, v0, Lmod/netmirror/StartupTransition;->videoFinished:Z

    if-nez p0, :cond_5d

    iget-object p0, v0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    if-eqz p0, :cond_4c

    iget-boolean p0, v0, Lmod/netmirror/StartupTransition;->prepared:Z

    if-eqz p0, :cond_4c

    iget-boolean p0, v0, Lmod/netmirror/StartupTransition;->held:Z

    if-nez p0, :cond_4c

    :try_start_44
    iget-object p0, v0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    invoke-virtual {p0}, Landroid/media/MediaPlayer;->start()V
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_44 .. :try_end_49} :catch_4a

    goto :goto_5d

    :catch_4a
    move-exception p0

    goto :goto_5d

    :cond_4c
    iget-object p0, v0, Lmod/netmirror/StartupTransition;->texture:Landroid/view/TextureView;

    invoke-virtual {p0}, Landroid/view/TextureView;->isAvailable()Z

    move-result p0

    if-eqz p0, :cond_5d

    iget-object p0, v0, Lmod/netmirror/StartupTransition;->texture:Landroid/view/TextureView;

    invoke-virtual {p0}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object p0

    invoke-direct {v0, p0}, Lmod/netmirror/StartupTransition;->prepare(Landroid/graphics/SurfaceTexture;)V

    :cond_5d
    :goto_5d
    iget-object p0, v0, Lmod/netmirror/StartupTransition;->handler:Landroid/os/Handler;

    iget-object v1, v0, Lmod/netmirror/StartupTransition;->tick:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p0, v0, Lmod/netmirror/StartupTransition;->handler:Landroid/os/Handler;

    iget-object v0, v0, Lmod/netmirror/StartupTransition;->tick:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static show(Landroid/app/Activity;Z)V
    .registers 4

    .line 13
    invoke-static {p0}, Lmod/netmirror/HomeCache;->show(Landroid/app/Activity;)V

    invoke-static {p0}, Lmod/netmirror/FriendlyPreferences;->fast(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_14

    sget-object p0, Lmod/netmirror/StartupTransition;->current:Lmod/netmirror/StartupTransition;

    if-eqz p0, :cond_13

    sget-object p0, Lmod/netmirror/StartupTransition;->current:Lmod/netmirror/StartupTransition;

    invoke-direct {p0, v1}, Lmod/netmirror/StartupTransition;->release(Z)V

    :cond_13
    return-void

    :cond_14
    invoke-static {p0}, Lmod/netmirror/StartupTransition;->showing(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_25

    sget-object v0, Lmod/netmirror/StartupTransition;->current:Lmod/netmirror/StartupTransition;

    iget-boolean v1, v0, Lmod/netmirror/StartupTransition;->pageReady:Z

    or-int/2addr p1, v1

    iput-boolean p1, v0, Lmod/netmirror/StartupTransition;->pageReady:Z

    invoke-static {p0}, Lmod/netmirror/StartupTransition;->resume(Landroid/app/Activity;)V

    return-void

    :cond_25
    sget-object v0, Lmod/netmirror/StartupTransition;->current:Lmod/netmirror/StartupTransition;

    if-eqz v0, :cond_2e

    sget-object v0, Lmod/netmirror/StartupTransition;->current:Lmod/netmirror/StartupTransition;

    invoke-direct {v0, v1}, Lmod/netmirror/StartupTransition;->release(Z)V

    :cond_2e
    new-instance v0, Lmod/netmirror/StartupTransition;

    invoke-direct {v0, p0, p1}, Lmod/netmirror/StartupTransition;-><init>(Landroid/app/Activity;Z)V

    sput-object v0, Lmod/netmirror/StartupTransition;->current:Lmod/netmirror/StartupTransition;

    sget-object p0, Lmod/netmirror/StartupTransition;->current:Lmod/netmirror/StartupTransition;

    invoke-direct {p0}, Lmod/netmirror/StartupTransition;->begin()V

    return-void
.end method

.method private showLoading()V
    .registers 4

    .line 31
    iget-boolean v0, p0, Lmod/netmirror/StartupTransition;->released:Z

    if-nez v0, :cond_40

    iget-boolean v0, p0, Lmod/netmirror/StartupTransition;->dismissing:Z

    if-eqz v0, :cond_9

    goto :goto_40

    :cond_9
    iget-object v0, p0, Lmod/netmirror/StartupTransition;->loading:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_32

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->loading:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->loading:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->loading:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xb4

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_32
    iget-boolean v0, p0, Lmod/netmirror/StartupTransition;->waitLogged:Z

    if-nez v0, :cond_40

    const/4 v0, 0x1

    iput-boolean v0, p0, Lmod/netmirror/StartupTransition;->waitLogged:Z

    const-string v0, "DRTStartup"

    const-string v1, "Loading on retained intro frame"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_40
    :goto_40
    return-void
.end method

.method public static showing(Landroid/app/Activity;)Z
    .registers 2

    .line 11
    sget-object v0, Lmod/netmirror/StartupTransition;->current:Lmod/netmirror/StartupTransition;

    if-eqz v0, :cond_12

    sget-object v0, Lmod/netmirror/StartupTransition;->current:Lmod/netmirror/StartupTransition;

    iget-boolean v0, v0, Lmod/netmirror/StartupTransition;->released:Z

    if-nez v0, :cond_12

    sget-object v0, Lmod/netmirror/StartupTransition;->current:Lmod/netmirror/StartupTransition;

    iget-object v0, v0, Lmod/netmirror/StartupTransition;->activity:Landroid/app/Activity;

    if-ne v0, p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method private transform()V
    .registers 7

    .line 28
    iget v0, p0, Lmod/netmirror/StartupTransition;->videoWidth:I

    if-lez v0, :cond_52

    iget v0, p0, Lmod/netmirror/StartupTransition;->videoHeight:I

    if-lez v0, :cond_52

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getWidth()I

    move-result v0

    if-eqz v0, :cond_52

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getHeight()I

    move-result v0

    if-nez v0, :cond_19

    goto :goto_52

    :cond_19
    iget-object v0, p0, Lmod/netmirror/StartupTransition;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getWidth()I

    move-result v0

    iget-object v1, p0, Lmod/netmirror/StartupTransition;->texture:Landroid/view/TextureView;

    invoke-virtual {v1}, Landroid/view/TextureView;->getHeight()I

    move-result v1

    iget v2, p0, Lmod/netmirror/StartupTransition;->videoWidth:I

    iget v3, p0, Lmod/netmirror/StartupTransition;->videoHeight:I

    invoke-static {v0, v1, v2, v3}, Lmod/netmirror/StartupMath;->cover(IIII)[F

    move-result-object v0

    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    const/4 v2, 0x0

    aget v2, v0, v2

    const/4 v3, 0x1

    aget v0, v0, v3

    iget-object v3, p0, Lmod/netmirror/StartupTransition;->texture:Landroid/view/TextureView;

    invoke-virtual {v3}, Landroid/view/TextureView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    iget-object v5, p0, Lmod/netmirror/StartupTransition;->texture:Landroid/view/TextureView;

    invoke-virtual {v5}, Landroid/view/TextureView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v4

    invoke-virtual {v1, v2, v0, v3, v5}, Landroid/graphics/Matrix;->setScale(FFFF)V

    iget-object v0, p0, Lmod/netmirror/StartupTransition;->texture:Landroid/view/TextureView;

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setTransform(Landroid/graphics/Matrix;)V

    :cond_52
    :goto_52
    return-void
.end method


# virtual methods
.method synthetic lambda$fade$7$mod-netmirror-StartupTransition()V
    .registers 3

    .line 32
    const-string v0, "DRTStartup"

    const-string v1, "Destination revealed"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lmod/netmirror/StartupTransition;->release(Z)V

    return-void
.end method

.method synthetic lambda$new$0$mod-netmirror-StartupTransition()V
    .registers 4

    .line 22
    iget-object v0, p0, Lmod/netmirror/StartupTransition;->activity:Landroid/app/Activity;

    new-instance v1, Landroid/content/Intent;

    const-class v2, Lmod/netmirror/OfflineActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    const/high16 v1, 0x10a0000

    const v2, 0x10a0001

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->overridePendingTransition(II)V

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lmod/netmirror/StartupTransition;->release(Z)V

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method synthetic lambda$prepare$2$mod-netmirror-StartupTransition(Landroid/media/MediaPlayer;)V
    .registers 4

    .line 27
    iget-boolean v0, p0, Lmod/netmirror/StartupTransition;->released:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lmod/netmirror/StartupTransition;->prepared:Z

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v0

    iput v0, p0, Lmod/netmirror/StartupTransition;->videoWidth:I

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result v0

    iput v0, p0, Lmod/netmirror/StartupTransition;->videoHeight:I

    invoke-direct {p0}, Lmod/netmirror/StartupTransition;->transform()V

    iget v0, p0, Lmod/netmirror/StartupTransition;->position:I

    if-lez v0, :cond_20

    iget v0, p0, Lmod/netmirror/StartupTransition;->position:I

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->seekTo(I)V

    :cond_20
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Intro prepared duration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DRTStartup"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean v0, p0, Lmod/netmirror/StartupTransition;->foreground:Z

    if-eqz v0, :cond_47

    iget-boolean v0, p0, Lmod/netmirror/StartupTransition;->held:Z

    if-nez v0, :cond_47

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    :cond_47
    return-void
.end method

.method synthetic lambda$prepare$3$mod-netmirror-StartupTransition()V
    .registers 3

    .line 27
    iget-object v0, p0, Lmod/netmirror/StartupTransition;->placeholder:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$prepare$4$mod-netmirror-StartupTransition(Landroid/media/MediaPlayer;II)Z
    .registers 5

    .line 27
    const/4 p1, 0x3

    if-ne p2, p1, :cond_3e

    iget-boolean p1, p0, Lmod/netmirror/StartupTransition;->released:Z

    if-nez p1, :cond_3e

    iget-object p1, p0, Lmod/netmirror/StartupTransition;->texture:Landroid/view/TextureView;

    invoke-virtual {p1}, Landroid/view/TextureView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 p2, 0xf0

    invoke-virtual {p1, p2, p3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    iget-object p1, p0, Lmod/netmirror/StartupTransition;->placeholder:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p2, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda1;-><init>(Lmod/netmirror/StartupTransition;)V

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    const-string p1, "DRTStartup"

    const-string p2, "Intro full-screen rendering"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3e
    const/4 p1, 0x0

    return p1
.end method

.method synthetic lambda$prepare$5$mod-netmirror-StartupTransition(Landroid/media/MediaPlayer;)V
    .registers 4

    .line 27
    iget-boolean p1, p0, Lmod/netmirror/StartupTransition;->released:Z

    if-eqz p1, :cond_5

    return-void

    :cond_5
    iget-boolean p1, p0, Lmod/netmirror/StartupTransition;->held:Z

    const/4 v0, 0x1

    if-nez p1, :cond_28

    iget-object p1, p0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_28

    :try_start_e
    iget-object p1, p0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getDuration()I

    move-result p1

    add-int/lit16 p1, p1, -0x44c

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lmod/netmirror/StartupTransition;->position:I

    iget-object p1, p0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    iget v1, p0, Lmod/netmirror/StartupTransition;->position:I

    invoke-virtual {p1, v1}, Landroid/media/MediaPlayer;->seekTo(I)V

    iput-boolean v0, p0, Lmod/netmirror/StartupTransition;->held:Z
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_26} :catch_27

    goto :goto_28

    :catch_27
    move-exception p1

    :cond_28
    :goto_28
    iput-boolean v0, p0, Lmod/netmirror/StartupTransition;->videoFinished:Z

    const-string p1, "DRTStartup"

    const-string v0, "Intro completed; retaining final frame"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean p1, p0, Lmod/netmirror/StartupTransition;->pageReady:Z

    if-nez p1, :cond_38

    invoke-direct {p0}, Lmod/netmirror/StartupTransition;->showLoading()V

    :cond_38
    return-void
.end method

.method synthetic lambda$prepare$6$mod-netmirror-StartupTransition(Landroid/media/MediaPlayer;II)Z
    .registers 4

    .line 27
    iget-boolean p1, p0, Lmod/netmirror/StartupTransition;->released:Z

    const/4 p2, 0x1

    if-nez p1, :cond_11

    iput-boolean p2, p0, Lmod/netmirror/StartupTransition;->videoFinished:Z

    invoke-direct {p0}, Lmod/netmirror/StartupTransition;->showLoading()V

    const-string p1, "DRTStartup"

    const-string p3, "Intro unavailable; loading destination"

    invoke-static {p1, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_11
    return p2
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .line 36
    invoke-direct {p0, p1}, Lmod/netmirror/StartupTransition;->prepare(Landroid/graphics/SurfaceTexture;)V

    invoke-direct {p0}, Lmod/netmirror/StartupTransition;->transform()V

    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .registers 2

    .line 38
    iget-object p1, p0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_16

    iget-boolean p1, p0, Lmod/netmirror/StartupTransition;->prepared:Z

    if-eqz p1, :cond_16

    iget-boolean p1, p0, Lmod/netmirror/StartupTransition;->videoFinished:Z

    if-nez p1, :cond_16

    :try_start_c
    iget-object p1, p0, Lmod/netmirror/StartupTransition;->media:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result p1

    iput p1, p0, Lmod/netmirror/StartupTransition;->position:I
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_14} :catch_15

    goto :goto_16

    :catch_15
    move-exception p1

    :cond_16
    :goto_16
    invoke-direct {p0}, Lmod/netmirror/StartupTransition;->releaseMedia()V

    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .line 37
    invoke-direct {p0}, Lmod/netmirror/StartupTransition;->transform()V

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .registers 2

    .line 39
    return-void
.end method

###### Class mod.netmirror.StartupTransition.AnonymousClass1 (mod.netmirror.StartupTransition$1)
.class Lmod/netmirror/StartupTransition$1;
.super Ljava/lang/Object;
.source "StartupTransition.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/StartupTransition;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmod/netmirror/StartupTransition;


# direct methods
.method constructor <init>(Lmod/netmirror/StartupTransition;)V
    .registers 2

    .line 10
    iput-object p1, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    .line 10
    iget-object v0, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v0}, Lmod/netmirror/StartupTransition;->access$000(Lmod/netmirror/StartupTransition;)Z

    move-result v0

    if-nez v0, :cond_17f

    iget-object v0, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v0}, Lmod/netmirror/StartupTransition;->access$100(Lmod/netmirror/StartupTransition;)Z

    move-result v0

    if-nez v0, :cond_12

    goto/16 :goto_17f

    :cond_12
    iget-object v0, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v0}, Lmod/netmirror/StartupTransition;->access$200(Lmod/netmirror/StartupTransition;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lmod/netmirror/StartupTransition;->enforce(Landroid/app/Activity;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v2}, Lmod/netmirror/StartupTransition;->access$300(Lmod/netmirror/StartupTransition;)Landroid/media/MediaPlayer;

    move-result-object v2

    if-eqz v2, :cond_6c

    iget-object v2, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v2}, Lmod/netmirror/StartupTransition;->access$400(Lmod/netmirror/StartupTransition;)Z

    move-result v2

    if-eqz v2, :cond_6c

    iget-object v2, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v2}, Lmod/netmirror/StartupTransition;->access$500(Lmod/netmirror/StartupTransition;)Z

    move-result v2

    if-nez v2, :cond_6c

    iget-object v2, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v2}, Lmod/netmirror/StartupTransition;->access$600(Lmod/netmirror/StartupTransition;)Z

    move-result v2

    if-nez v2, :cond_6c

    :try_start_3f
    iget-object v2, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v2}, Lmod/netmirror/StartupTransition;->access$300(Lmod/netmirror/StartupTransition;)Landroid/media/MediaPlayer;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v2

    const/16 v3, 0x7d0

    if-le v2, v3, :cond_6c

    iget-object v2, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v2}, Lmod/netmirror/StartupTransition;->access$300(Lmod/netmirror/StartupTransition;)Landroid/media/MediaPlayer;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v2

    iget-object v3, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v3}, Lmod/netmirror/StartupTransition;->access$300(Lmod/netmirror/StartupTransition;)Landroid/media/MediaPlayer;

    move-result-object v3

    invoke-virtual {v3}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v3

    add-int/lit16 v3, v3, -0x3e8

    if-lt v2, v3, :cond_6c

    iget-object v2, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v2}, Lmod/netmirror/StartupTransition;->access$700(Lmod/netmirror/StartupTransition;)V
    :try_end_6a
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_6a} :catch_6b

    goto :goto_6c

    :catch_6b
    move-exception v2

    :cond_6c
    :goto_6c
    iget-object v2, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v2}, Lmod/netmirror/StartupTransition;->access$500(Lmod/netmirror/StartupTransition;)Z

    move-result v2

    const-string v3, "DRTStartup"

    const/4 v4, 0x1

    if-nez v2, :cond_99

    iget-object v2, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v2}, Lmod/netmirror/StartupTransition;->access$800(Lmod/netmirror/StartupTransition;)J

    move-result-wide v5

    sub-long v5, v0, v5

    const-wide/16 v7, 0x2ee0

    cmp-long v2, v5, v7

    if-lez v2, :cond_99

    iget-object v2, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v2, v4}, Lmod/netmirror/StartupTransition;->access$502(Lmod/netmirror/StartupTransition;Z)Z

    iget-object v2, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v2}, Lmod/netmirror/StartupTransition;->access$900(Lmod/netmirror/StartupTransition;)V

    iget-object v2, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v2}, Lmod/netmirror/StartupTransition;->access$1000(Lmod/netmirror/StartupTransition;)V

    const-string v2, "Intro fallback"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_99
    iget-object v2, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v2}, Lmod/netmirror/StartupTransition;->access$600(Lmod/netmirror/StartupTransition;)Z

    move-result v2

    const-wide/16 v5, 0x0

    if-eqz v2, :cond_c9

    iget-object v2, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v2}, Lmod/netmirror/StartupTransition;->access$500(Lmod/netmirror/StartupTransition;)Z

    move-result v2

    if-nez v2, :cond_c9

    iget-object v2, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v2}, Lmod/netmirror/StartupTransition;->access$1100(Lmod/netmirror/StartupTransition;)J

    move-result-wide v7

    cmp-long v2, v7, v5

    if-lez v2, :cond_c9

    iget-object v2, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v2}, Lmod/netmirror/StartupTransition;->access$1100(Lmod/netmirror/StartupTransition;)J

    move-result-wide v7

    cmp-long v2, v0, v7

    if-ltz v2, :cond_c9

    iget-object v2, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v2, v4}, Lmod/netmirror/StartupTransition;->access$502(Lmod/netmirror/StartupTransition;Z)Z

    const-string v2, "Intro completed; retaining video frame"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c9
    iget-object v2, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    iget-object v3, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v3}, Lmod/netmirror/StartupTransition;->access$200(Lmod/netmirror/StartupTransition;)Landroid/app/Activity;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v3

    invoke-static {v2, v3}, Lmod/netmirror/StartupTransition;->access$1200(Lmod/netmirror/StartupTransition;Landroid/view/View;)Z

    move-result v2

    iget-object v3, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v3}, Lmod/netmirror/StartupTransition;->access$100(Lmod/netmirror/StartupTransition;)Z

    move-result v3

    iget-object v7, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v7}, Lmod/netmirror/StartupTransition;->access$500(Lmod/netmirror/StartupTransition;)Z

    move-result v7

    const/4 v8, 0x0

    if-nez v7, :cond_f6

    iget-object v7, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v7}, Lmod/netmirror/StartupTransition;->access$1300(Lmod/netmirror/StartupTransition;)Z

    move-result v7

    if-eqz v7, :cond_f5

    goto :goto_f6

    :cond_f5
    move v4, v8

    :cond_f6
    :goto_f6
    iget-object v7, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v7}, Lmod/netmirror/StartupTransition;->access$1300(Lmod/netmirror/StartupTransition;)Z

    move-result v7

    invoke-static {v3, v4, v7, v2}, Lmod/netmirror/StartupMath;->reveal(ZZZZ)Z

    move-result v3

    const-wide/16 v9, 0x64

    if-eqz v3, :cond_125

    iget-object v3, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v3}, Lmod/netmirror/StartupTransition;->access$1400(Lmod/netmirror/StartupTransition;)J

    move-result-wide v3

    cmp-long v3, v3, v5

    if-nez v3, :cond_113

    iget-object v3, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v3, v0, v1}, Lmod/netmirror/StartupTransition;->access$1402(Lmod/netmirror/StartupTransition;J)J

    :cond_113
    iget-object v3, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v3}, Lmod/netmirror/StartupTransition;->access$1400(Lmod/netmirror/StartupTransition;)J

    move-result-wide v3

    sub-long v3, v0, v3

    cmp-long v3, v3, v9

    if-ltz v3, :cond_12a

    iget-object v0, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v0}, Lmod/netmirror/StartupTransition;->access$1500(Lmod/netmirror/StartupTransition;)V

    return-void

    :cond_125
    iget-object v3, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v3, v5, v6}, Lmod/netmirror/StartupTransition;->access$1402(Lmod/netmirror/StartupTransition;J)J

    :cond_12a
    iget-object v3, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v3}, Lmod/netmirror/StartupTransition;->access$500(Lmod/netmirror/StartupTransition;)Z

    move-result v3

    if-eqz v3, :cond_141

    iget-object v3, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v3}, Lmod/netmirror/StartupTransition;->access$1300(Lmod/netmirror/StartupTransition;)Z

    move-result v3

    if-eqz v3, :cond_13c

    if-eqz v2, :cond_141

    :cond_13c
    iget-object v2, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v2}, Lmod/netmirror/StartupTransition;->access$1000(Lmod/netmirror/StartupTransition;)V

    :cond_141
    iget-object v2, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v2}, Lmod/netmirror/StartupTransition;->access$800(Lmod/netmirror/StartupTransition;)J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/16 v4, 0x2710

    cmp-long v2, v2, v4

    if-lez v2, :cond_176

    iget-object v2, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v2}, Lmod/netmirror/StartupTransition;->access$500(Lmod/netmirror/StartupTransition;)Z

    move-result v2

    if-eqz v2, :cond_176

    iget-object v2, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v2}, Lmod/netmirror/StartupTransition;->access$1600(Lmod/netmirror/StartupTransition;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {v2, v8}, Landroid/widget/Button;->setVisibility(I)V

    iget-object v2, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v2}, Lmod/netmirror/StartupTransition;->access$800(Lmod/netmirror/StartupTransition;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e80

    cmp-long v0, v0, v2

    if-lez v0, :cond_176

    iget-object v0, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v0}, Lmod/netmirror/StartupTransition;->access$1700(Lmod/netmirror/StartupTransition;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v8}, Landroid/widget/Button;->setVisibility(I)V

    :cond_176
    iget-object v0, p0, Lmod/netmirror/StartupTransition$1;->this$0:Lmod/netmirror/StartupTransition;

    invoke-static {v0}, Lmod/netmirror/StartupTransition;->access$1800(Lmod/netmirror/StartupTransition;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0, v9, v10}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_17f
    :goto_17f
    return-void
.end method

###### Class mod.netmirror.StartupTransition$$ExternalSyntheticLambda0 (mod.netmirror.StartupTransition$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Runnable;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Runnable;

    invoke-static {v0, p1}, Lmod/netmirror/StartupTransition;->lambda$button$1(Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method

###### Class mod.netmirror.StartupTransition$$ExternalSyntheticLambda1 (mod.netmirror.StartupTransition$$ExternalSyntheticLambda1)
.class public final synthetic Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/StartupTransition;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/StartupTransition;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda1;->f$0:Lmod/netmirror/StartupTransition;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda1;->f$0:Lmod/netmirror/StartupTransition;

    invoke-virtual {v0}, Lmod/netmirror/StartupTransition;->lambda$prepare$3$mod-netmirror-StartupTransition()V

    return-void
.end method

###### Class mod.netmirror.StartupTransition$$ExternalSyntheticLambda2 (mod.netmirror.StartupTransition$$ExternalSyntheticLambda2)
.class public final synthetic Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/StartupTransition;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/StartupTransition;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda2;->f$0:Lmod/netmirror/StartupTransition;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda2;->f$0:Lmod/netmirror/StartupTransition;

    invoke-virtual {v0}, Lmod/netmirror/StartupTransition;->lambda$new$0$mod-netmirror-StartupTransition()V

    return-void
.end method

###### Class mod.netmirror.StartupTransition$$ExternalSyntheticLambda3 (mod.netmirror.StartupTransition$$ExternalSyntheticLambda3)
.class public final synthetic Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/StartupTransition;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/StartupTransition;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda3;->f$0:Lmod/netmirror/StartupTransition;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda3;->f$0:Lmod/netmirror/StartupTransition;

    invoke-static {v0}, Lmod/netmirror/StartupTransition;->$r8$lambda$syEpGgh0uOqmgfo757ZcuWeJLRI(Lmod/netmirror/StartupTransition;)V

    return-void
.end method

###### Class mod.netmirror.StartupTransition$$ExternalSyntheticLambda4 (mod.netmirror.StartupTransition$$ExternalSyntheticLambda4)
.class public final synthetic Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/StartupTransition;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/StartupTransition;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda4;->f$0:Lmod/netmirror/StartupTransition;

    return-void
.end method


# virtual methods
.method public final onPrepared(Landroid/media/MediaPlayer;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda4;->f$0:Lmod/netmirror/StartupTransition;

    invoke-virtual {v0, p1}, Lmod/netmirror/StartupTransition;->lambda$prepare$2$mod-netmirror-StartupTransition(Landroid/media/MediaPlayer;)V

    return-void
.end method

###### Class mod.netmirror.StartupTransition$$ExternalSyntheticLambda5 (mod.netmirror.StartupTransition$$ExternalSyntheticLambda5)
.class public final synthetic Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnInfoListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/StartupTransition;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/StartupTransition;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda5;->f$0:Lmod/netmirror/StartupTransition;

    return-void
.end method


# virtual methods
.method public final onInfo(Landroid/media/MediaPlayer;II)Z
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda5;->f$0:Lmod/netmirror/StartupTransition;

    invoke-virtual {v0, p1, p2, p3}, Lmod/netmirror/StartupTransition;->lambda$prepare$4$mod-netmirror-StartupTransition(Landroid/media/MediaPlayer;II)Z

    move-result p1

    return p1
.end method

###### Class mod.netmirror.StartupTransition$$ExternalSyntheticLambda6 (mod.netmirror.StartupTransition$$ExternalSyntheticLambda6)
.class public final synthetic Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/StartupTransition;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/StartupTransition;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda6;->f$0:Lmod/netmirror/StartupTransition;

    return-void
.end method


# virtual methods
.method public final onCompletion(Landroid/media/MediaPlayer;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda6;->f$0:Lmod/netmirror/StartupTransition;

    invoke-virtual {v0, p1}, Lmod/netmirror/StartupTransition;->lambda$prepare$5$mod-netmirror-StartupTransition(Landroid/media/MediaPlayer;)V

    return-void
.end method

###### Class mod.netmirror.StartupTransition$$ExternalSyntheticLambda7 (mod.netmirror.StartupTransition$$ExternalSyntheticLambda7)
.class public final synthetic Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/StartupTransition;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/StartupTransition;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda7;->f$0:Lmod/netmirror/StartupTransition;

    return-void
.end method


# virtual methods
.method public final onError(Landroid/media/MediaPlayer;II)Z
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda7;->f$0:Lmod/netmirror/StartupTransition;

    invoke-virtual {v0, p1, p2, p3}, Lmod/netmirror/StartupTransition;->lambda$prepare$6$mod-netmirror-StartupTransition(Landroid/media/MediaPlayer;II)Z

    move-result p1

    return p1
.end method

###### Class mod.netmirror.StartupTransition$$ExternalSyntheticLambda8 (mod.netmirror.StartupTransition$$ExternalSyntheticLambda8)
.class public final synthetic Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/StartupTransition;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/StartupTransition;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda8;->f$0:Lmod/netmirror/StartupTransition;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/StartupTransition$$ExternalSyntheticLambda8;->f$0:Lmod/netmirror/StartupTransition;

    invoke-virtual {v0}, Lmod/netmirror/StartupTransition;->lambda$fade$7$mod-netmirror-StartupTransition()V

    return-void
.end method
