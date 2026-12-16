###### Class mod.netmirror.PageTransition (mod.netmirror.PageTransition)
.class public final Lmod/netmirror/PageTransition;
.super Ljava/lang/Object;
.source "PageTransition.java"


# static fields
.field private static current:Lmod/netmirror/PageTransition;

.field private static final main:Landroid/os/Handler;

.field private static sequence:J


# instance fields
.field private checking:Z

.field private content:Landroid/widget/LinearLayout;

.field private destination:Ljava/lang/String;

.field private finished:Z

.field private frameReady:Z

.field private id:J

.field private label:Landroid/widget/TextView;

.field private layer:Landroid/widget/FrameLayout;

.field private released:Z

.field private revealing:Z

.field private shown:J

.field private switching:Z

.field private final web:Landroid/webkit/WebView;


# direct methods
.method public static synthetic $r8$lambda$nS4GFCsdY447qyPviMbwR5Zd97w(Lmod/netmirror/PageTransition;)V
    .registers 1

    invoke-direct {p0}, Lmod/netmirror/PageTransition;->remove()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 7
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lmod/netmirror/PageTransition;->main:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>(Landroid/webkit/WebView;)V
    .registers 6

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    const-string v0, ""

    iput-object v0, p0, Lmod/netmirror/PageTransition;->destination:Ljava/lang/String;

    sget-wide v0, Lmod/netmirror/PageTransition;->sequence:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lmod/netmirror/PageTransition;->sequence:J

    iput-wide v0, p0, Lmod/netmirror/PageTransition;->id:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lmod/netmirror/PageTransition;->shown:J

    .line 9
    iput-object p1, p0, Lmod/netmirror/PageTransition;->web:Landroid/webkit/WebView;

    return-void
.end method

.method static synthetic access$000()Lmod/netmirror/PageTransition;
    .registers 1

    .line 6
    sget-object v0, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    return-object v0
.end method

.method static synthetic access$100(Lmod/netmirror/PageTransition;)J
    .registers 3

    .line 6
    iget-wide v0, p0, Lmod/netmirror/PageTransition;->id:J

    return-wide v0
.end method

.method static synthetic access$200(Lmod/netmirror/PageTransition;)Z
    .registers 1

    .line 6
    iget-boolean p0, p0, Lmod/netmirror/PageTransition;->released:Z

    return p0
.end method

.method static synthetic access$302(Lmod/netmirror/PageTransition;Z)Z
    .registers 2

    .line 6
    iput-boolean p1, p0, Lmod/netmirror/PageTransition;->checking:Z

    return p1
.end method

.method static synthetic access$402(Lmod/netmirror/PageTransition;Z)Z
    .registers 2

    .line 6
    iput-boolean p1, p0, Lmod/netmirror/PageTransition;->frameReady:Z

    return p1
.end method

.method static synthetic access$500(Lmod/netmirror/PageTransition;)V
    .registers 1

    .line 6
    invoke-direct {p0}, Lmod/netmirror/PageTransition;->reveal()V

    return-void
.end method

.method private attach()V
    .registers 8

    .line 18
    iget-object v0, p0, Lmod/netmirror/PageTransition;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lmod/netmirror/PageTransition;->owner(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_f7

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_f7

    invoke-static {v0}, Lmod/netmirror/StartupTransition;->showing(Landroid/app/Activity;)Z

    move-result v1

    if-nez v1, :cond_f7

    invoke-static {v0}, Lmod/netmirror/HomeCache;->showing(Landroid/app/Activity;)Z

    move-result v1

    if-eqz v1, :cond_20

    goto/16 :goto_f7

    :cond_20
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lmod/netmirror/PageTransition;->layer:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lmod/netmirror/PageTransition;->layer:Landroid/widget/FrameLayout;

    iget-boolean v2, p0, Lmod/netmirror/PageTransition;->switching:Z

    if-eqz v2, :cond_31

    const v2, -0xfaeeda

    goto :goto_34

    :cond_31
    const v2, -0xf4f4f1

    :goto_34
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    iget-object v1, p0, Lmod/netmirror/PageTransition;->layer:Landroid/widget/FrameLayout;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setClickable(Z)V

    iget-object v1, p0, Lmod/netmirror/PageTransition;->layer:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    iget-object v1, p0, Lmod/netmirror/PageTransition;->layer:Landroid/widget/FrameLayout;

    iget-boolean v3, p0, Lmod/netmirror/PageTransition;->switching:Z

    if-eqz v3, :cond_4b

    const-string v3, "Switching service"

    goto :goto_4d

    :cond_4b
    const-string v3, "Loading catalogue"

    :goto_4d
    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lmod/netmirror/PageTransition;->content:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lmod/netmirror/PageTransition;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v1, p0, Lmod/netmirror/PageTransition;->content:Landroid/widget/LinearLayout;

    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v1, Landroid/widget/ProgressBar;

    invoke-direct {v1, v0}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41f00000    # 30.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget-object v3, p0, Lmod/netmirror/PageTransition;->content:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lmod/netmirror/PageTransition;->label:Landroid/widget/TextView;

    iget-object v1, p0, Lmod/netmirror/PageTransition;->label:Landroid/widget/TextView;

    const-string v2, "Loading\u2026"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lmod/netmirror/PageTransition;->label:Landroid/widget/TextView;

    const v2, -0x111112

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v1, p0, Lmod/netmirror/PageTransition;->label:Landroid/widget/TextView;

    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v1, p0, Lmod/netmirror/PageTransition;->label:Landroid/widget/TextView;

    const/16 v2, 0x18

    const/16 v3, 0x10

    const/16 v4, 0x14

    invoke-virtual {v1, v4, v2, v4, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v1, p0, Lmod/netmirror/PageTransition;->content:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lmod/netmirror/PageTransition;->label:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, p0, Lmod/netmirror/PageTransition;->layer:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lmod/netmirror/PageTransition;->content:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 19
    iget-object v1, p0, Lmod/netmirror/PageTransition;->content:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 20
    iget-boolean v1, p0, Lmod/netmirror/PageTransition;->switching:Z

    if-eqz v1, :cond_d4

    iget-object v1, p0, Lmod/netmirror/PageTransition;->web:Landroid/webkit/WebView;

    iget-object v2, p0, Lmod/netmirror/PageTransition;->layer:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lmod/netmirror/PageTransition;->destination:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lmod/netmirror/CatalogueCover;->show(Landroid/webkit/WebView;Landroid/widget/FrameLayout;Ljava/lang/String;)V

    goto :goto_e0

    .line 21
    :cond_d4
    sget-object v1, Lmod/netmirror/PageTransition;->main:Landroid/os/Handler;

    new-instance v2, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda3;-><init>(Lmod/netmirror/PageTransition;)V

    const-wide/16 v5, 0x226

    invoke-virtual {v1, v2, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 22
    :goto_e0
    iget-object v1, p0, Lmod/netmirror/PageTransition;->layer:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 23
    sget-object v1, Lmod/netmirror/PageTransition;->main:Landroid/os/Handler;

    new-instance v2, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0}, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda4;-><init>(Lmod/netmirror/PageTransition;Landroid/app/Activity;)V

    const-wide/16 v3, 0x2ee0

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 24
    return-void

    .line 18
    :cond_f7
    :goto_f7
    return-void
.end method

.method public static clear()V
    .registers 1

    .line 30
    sget-object v0, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    if-eqz v0, :cond_9

    sget-object v0, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    invoke-direct {v0}, Lmod/netmirror/PageTransition;->remove()V

    :cond_9
    return-void
.end method

.method public static finished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 3

    .line 26
    sget-object v0, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    if-eqz v0, :cond_1b

    sget-object v0, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    iget-object v0, v0, Lmod/netmirror/PageTransition;->web:Landroid/webkit/WebView;

    if-ne v0, p0, :cond_1b

    if-eqz p1, :cond_1b

    invoke-virtual {p0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1b

    sget-object p1, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lmod/netmirror/PageTransition;->finished:Z

    :cond_1b
    invoke-static {p0}, Lmod/netmirror/PlayerControls;->style(Landroid/webkit/WebView;)V

    return-void
.end method

.method public static generation(Landroid/webkit/WebView;)J
    .registers 3

    .line 25
    sget-object v0, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    if-eqz v0, :cond_f

    sget-object v0, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    iget-object v0, v0, Lmod/netmirror/PageTransition;->web:Landroid/webkit/WebView;

    if-ne v0, p0, :cond_f

    sget-object p0, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    iget-wide v0, p0, Lmod/netmirror/PageTransition;->id:J

    goto :goto_11

    :cond_f
    const-wide/16 v0, 0x0

    :goto_11
    return-wide v0
.end method

.method private static owner(Landroid/content/Context;)Landroid/app/Activity;
    .registers 5

    .line 10
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getCurrentActivity"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Landroid/app/Activity;

    if-eqz v2, :cond_1b

    check-cast v1, Landroid/app/Activity;
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_19} :catch_1a

    return-object v1

    :catch_1a
    move-exception v1

    :cond_1b
    :goto_1b
    const/16 v1, 0xa

    if-ge v0, v1, :cond_36

    if-eqz p0, :cond_36

    instance-of v1, p0, Landroid/app/Activity;

    if-eqz v1, :cond_28

    check-cast p0, Landroid/app/Activity;

    return-object p0

    :cond_28
    instance-of v1, p0, Landroid/content/ContextWrapper;

    if-nez v1, :cond_2d

    goto :goto_36

    :cond_2d
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    :cond_36
    :goto_36
    const/4 p0, 0x0

    return-object p0
.end method

.method public static ready(Landroid/webkit/WebView;JZ)V
    .registers 7

    .line 27
    sget-object v0, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    if-eqz v0, :cond_31

    iget-object v1, v0, Lmod/netmirror/PageTransition;->web:Landroid/webkit/WebView;

    if-ne v1, p0, :cond_31

    iget-wide v1, v0, Lmod/netmirror/PageTransition;->id:J

    cmp-long v1, v1, p1

    if-nez v1, :cond_31

    iget-boolean v1, v0, Lmod/netmirror/PageTransition;->finished:Z

    if-eqz v1, :cond_31

    if-eqz p3, :cond_31

    iget-boolean p3, v0, Lmod/netmirror/PageTransition;->revealing:Z

    if-nez p3, :cond_31

    iget-boolean p3, v0, Lmod/netmirror/PageTransition;->checking:Z

    if-nez p3, :cond_31

    iget-boolean p3, v0, Lmod/netmirror/PageTransition;->frameReady:Z

    if-eqz p3, :cond_21

    goto :goto_31

    :cond_21
    const/4 p3, 0x1

    iput-boolean p3, v0, Lmod/netmirror/PageTransition;->checking:Z

    :try_start_24
    new-instance p3, Lmod/netmirror/PageTransition$1;

    invoke-direct {p3, v0}, Lmod/netmirror/PageTransition$1;-><init>(Lmod/netmirror/PageTransition;)V

    invoke-virtual {p0, p1, p2, p3}, Landroid/webkit/WebView;->postVisualStateCallback(JLandroid/webkit/WebView$VisualStateCallback;)V
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_2c} :catch_2d

    goto :goto_31

    :catch_2d
    move-exception p0

    const/4 p0, 0x0

    iput-boolean p0, v0, Lmod/netmirror/PageTransition;->checking:Z

    :cond_31
    :goto_31
    return-void
.end method

.method private remove()V
    .registers 4

    .line 29
    iget-boolean v0, p0, Lmod/netmirror/PageTransition;->released:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lmod/netmirror/PageTransition;->released:Z

    iget-object v0, p0, Lmod/netmirror/PageTransition;->layer:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lmod/netmirror/PageTransition;->layer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    iget-object v0, p0, Lmod/netmirror/PageTransition;->layer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lmod/netmirror/PageTransition;->layer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v2, p0, Lmod/netmirror/PageTransition;->layer:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_2d
    iput-object v1, p0, Lmod/netmirror/PageTransition;->layer:Landroid/widget/FrameLayout;

    :cond_2f
    sget-object v0, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    if-ne v0, p0, :cond_35

    sput-object v1, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    :cond_35
    return-void
.end method

.method private reveal()V
    .registers 5

    .line 28
    sget-object v0, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    if-ne v0, p0, :cond_26

    iget-boolean v0, p0, Lmod/netmirror/PageTransition;->released:Z

    if-nez v0, :cond_26

    iget-boolean v0, p0, Lmod/netmirror/PageTransition;->finished:Z

    if-eqz v0, :cond_26

    iget-boolean v0, p0, Lmod/netmirror/PageTransition;->frameReady:Z

    if-eqz v0, :cond_26

    iget-boolean v0, p0, Lmod/netmirror/PageTransition;->revealing:Z

    if-eqz v0, :cond_15

    goto :goto_26

    :cond_15
    const/4 v0, 0x1

    iput-boolean v0, p0, Lmod/netmirror/PageTransition;->revealing:Z

    iget-wide v0, p0, Lmod/netmirror/PageTransition;->id:J

    sget-object v2, Lmod/netmirror/PageTransition;->main:Landroid/os/Handler;

    new-instance v3, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v0, v1}, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda0;-><init>(Lmod/netmirror/PageTransition;J)V

    const-wide/16 v0, 0x0

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_26
    :goto_26
    return-void
.end method

.method public static route(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .registers 5

    .line 13
    if-eqz p1, :cond_96

    const-string v0, "drt-switch://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c

    goto/16 :goto_96

    :cond_c
    const/4 v0, 0x1

    if-eqz p0, :cond_95

    invoke-virtual {p0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lmod/netmirror/PageTransition;->supported(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1b

    goto/16 :goto_95

    :cond_1b
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v1

    const-string v2, "begin"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_79

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string v1, "provider"

    invoke-virtual {p1, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 14
    if-eqz p1, :cond_78

    invoke-static {p1}, Lmod/netmirror/FriendlyPreferences;->service(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3e

    goto :goto_78

    .line 15
    :cond_3e
    sget-object v1, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    if-eqz v1, :cond_5f

    sget-object v1, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    iget-object v1, v1, Lmod/netmirror/PageTransition;->web:Landroid/webkit/WebView;

    if-ne v1, p0, :cond_5f

    sget-object v1, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    iget-boolean v1, v1, Lmod/netmirror/PageTransition;->switching:Z

    if-eqz v1, :cond_5f

    sget-object v1, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    iget-boolean v1, v1, Lmod/netmirror/PageTransition;->released:Z

    if-nez v1, :cond_5f

    sget-object v1, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    iget-object v1, v1, Lmod/netmirror/PageTransition;->destination:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5f

    return v0

    .line 16
    :cond_5f
    invoke-static {}, Lmod/netmirror/PageTransition;->clear()V

    new-instance v1, Lmod/netmirror/PageTransition;

    invoke-direct {v1, p0}, Lmod/netmirror/PageTransition;-><init>(Landroid/webkit/WebView;)V

    sput-object v1, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    iput-boolean v0, v1, Lmod/netmirror/PageTransition;->switching:Z

    iput-object p1, v1, Lmod/netmirror/PageTransition;->destination:Ljava/lang/String;

    invoke-direct {v1}, Lmod/netmirror/PageTransition;->attach()V

    const-string p0, "DRTPage"

    const-string p1, "Catalogue switch started"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_94

    .line 14
    :cond_78
    :goto_78
    return v0

    .line 16
    :cond_79
    const-string p1, "cancel"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_94

    sget-object p1, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    if-eqz p1, :cond_94

    sget-object p1, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    iget-object p1, p1, Lmod/netmirror/PageTransition;->web:Landroid/webkit/WebView;

    if-ne p1, p0, :cond_94

    sget-object p0, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    iget-boolean p0, p0, Lmod/netmirror/PageTransition;->switching:Z

    if-eqz p0, :cond_94

    invoke-static {}, Lmod/netmirror/PageTransition;->clear()V

    :cond_94
    :goto_94
    return v0

    .line 13
    :cond_95
    :goto_95
    return v0

    :cond_96
    :goto_96
    const/4 p0, 0x0

    return p0
.end method

.method public static start(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 6

    .line 17
    if-eqz p0, :cond_66

    invoke-static {p1}, Lmod/netmirror/PageTransition;->supported(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_9

    goto :goto_66

    :cond_9
    sget-object p1, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    if-eqz p1, :cond_58

    sget-object p1, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    iget-object p1, p1, Lmod/netmirror/PageTransition;->web:Landroid/webkit/WebView;

    if-ne p1, p0, :cond_58

    sget-object p1, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    iget-boolean p1, p1, Lmod/netmirror/PageTransition;->switching:Z

    if-eqz p1, :cond_58

    sget-object p1, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    iget-boolean p1, p1, Lmod/netmirror/PageTransition;->released:Z

    if-nez p1, :cond_58

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-object p1, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    iget-wide v2, p1, Lmod/netmirror/PageTransition;->shown:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0xea60

    cmp-long p1, v0, v2

    if-gez p1, :cond_58

    sget-object p0, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    sget-wide v0, Lmod/netmirror/PageTransition;->sequence:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lmod/netmirror/PageTransition;->sequence:J

    iput-wide v0, p0, Lmod/netmirror/PageTransition;->id:J

    const/4 p1, 0x0

    iput-boolean p1, p0, Lmod/netmirror/PageTransition;->finished:Z

    iput-boolean p1, p0, Lmod/netmirror/PageTransition;->checking:Z

    iput-boolean p1, p0, Lmod/netmirror/PageTransition;->frameReady:Z

    iput-boolean p1, p0, Lmod/netmirror/PageTransition;->revealing:Z

    iget-object p1, p0, Lmod/netmirror/PageTransition;->layer:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_57

    iget-object p1, p0, Lmod/netmirror/PageTransition;->layer:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    iget-object p0, p0, Lmod/netmirror/PageTransition;->layer:Landroid/widget/FrameLayout;

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    :cond_57
    return-void

    :cond_58
    invoke-static {}, Lmod/netmirror/PageTransition;->clear()V

    new-instance p1, Lmod/netmirror/PageTransition;

    invoke-direct {p1, p0}, Lmod/netmirror/PageTransition;-><init>(Landroid/webkit/WebView;)V

    sput-object p1, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    invoke-direct {p1}, Lmod/netmirror/PageTransition;->attach()V

    return-void

    :cond_66
    :goto_66
    invoke-static {}, Lmod/netmirror/PageTransition;->clear()V

    return-void
.end method

.method private static supported(Ljava/lang/String;)Z
    .registers 3

    .line 12
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lmod/netmirror/PageTransition;->trusted(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1a

    if-eqz v1, :cond_1a

    const-string p0, "/mobile/(?:home|movies|series)/?"

    invoke-virtual {v1, p0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_17} :catch_1b

    if-eqz p0, :cond_1a

    const/4 v0, 0x1

    :cond_1a
    return v0

    :catch_1b
    move-exception p0

    return v0
.end method

.method private static trusted(Ljava/lang/String;)Z
    .registers 3

    .line 11
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_14

    const-string v1, "(?i)(net[0-9]+\\.cc|(?:[a-z0-9-]+\\.)*netmirror\\.(?:app|gg))"

    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_11} :catch_15

    if-eqz p0, :cond_14

    const/4 v0, 0x1

    :cond_14
    return v0

    :catch_15
    move-exception p0

    return v0
.end method


# virtual methods
.method synthetic lambda$attach$0$mod-netmirror-PageTransition()V
    .registers 3

    .line 21
    iget-boolean v0, p0, Lmod/netmirror/PageTransition;->released:Z

    if-nez v0, :cond_12

    iget-boolean v0, p0, Lmod/netmirror/PageTransition;->revealing:Z

    if-nez v0, :cond_12

    sget-object v0, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    if-ne v0, p0, :cond_12

    iget-object v0, p0, Lmod/netmirror/PageTransition;->content:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_12
    return-void
.end method

.method synthetic lambda$attach$1$mod-netmirror-PageTransition(Landroid/view/View;)V
    .registers 2

    .line 23
    invoke-direct {p0}, Lmod/netmirror/PageTransition;->remove()V

    return-void
.end method

.method synthetic lambda$attach$2$mod-netmirror-PageTransition(Landroid/app/Activity;Landroid/view/View;)V
    .registers 4

    .line 23
    invoke-direct {p0}, Lmod/netmirror/PageTransition;->remove()V

    new-instance p2, Landroid/content/Intent;

    const-class v0, Lmod/netmirror/OfflineActivity;

    invoke-direct {p2, p1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$attach$3$mod-netmirror-PageTransition(Landroid/app/Activity;)V
    .registers 6

    .line 23
    sget-object v0, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    if-ne v0, p0, :cond_6f

    iget-boolean v0, p0, Lmod/netmirror/PageTransition;->released:Z

    if-nez v0, :cond_6f

    iget-object v0, p0, Lmod/netmirror/PageTransition;->layer:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_6f

    iget-boolean v0, p0, Lmod/netmirror/PageTransition;->revealing:Z

    if-eqz v0, :cond_11

    goto :goto_6f

    :cond_11
    iget-object v0, p0, Lmod/netmirror/PageTransition;->content:Landroid/widget/LinearLayout;

    const v1, -0x11efeeea

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    iget-object v0, p0, Lmod/netmirror/PageTransition;->content:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lmod/netmirror/PageTransition;->content:Landroid/widget/LinearLayout;

    const/16 v2, 0x51

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v0, p0, Lmod/netmirror/PageTransition;->content:Landroid/widget/LinearLayout;

    const/16 v2, 0x30

    const/16 v3, 0x18

    invoke-virtual {v0, v3, v3, v3, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v0, p0, Lmod/netmirror/PageTransition;->label:Landroid/widget/TextView;

    const-string v2, "Still loading. Check your connection."

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v2, "Show page"

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    new-instance v2, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda1;-><init>(Lmod/netmirror/PageTransition;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, p0, Lmod/netmirror/PageTransition;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v2, "Offline downloads"

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    new-instance v1, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda2;-><init>(Lmod/netmirror/PageTransition;Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lmod/netmirror/PageTransition;->content:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lmod/netmirror/PageTransition;->content:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->bringToFront()V

    :cond_6f
    :goto_6f
    return-void
.end method

.method synthetic lambda$reveal$4$mod-netmirror-PageTransition(J)V
    .registers 5

    .line 28
    sget-object v0, Lmod/netmirror/PageTransition;->current:Lmod/netmirror/PageTransition;

    if-ne v0, p0, :cond_51

    iget-boolean v0, p0, Lmod/netmirror/PageTransition;->released:Z

    if-nez v0, :cond_51

    iget-wide v0, p0, Lmod/netmirror/PageTransition;->id:J

    cmp-long p1, v0, p1

    if-eqz p1, :cond_f

    goto :goto_51

    :cond_f
    iget-object p1, p0, Lmod/netmirror/PageTransition;->layer:Landroid/widget/FrameLayout;

    if-nez p1, :cond_17

    invoke-direct {p0}, Lmod/netmirror/PageTransition;->remove()V

    return-void

    :cond_17
    iget-object p1, p0, Lmod/netmirror/PageTransition;->layer:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    iget-object p2, p0, Lmod/netmirror/PageTransition;->web:Landroid/webkit/WebView;

    invoke-virtual {p2}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lmod/netmirror/CinemaMotion;->enabled(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_31

    const-wide/16 v0, 0x96

    goto :goto_33

    :cond_31
    const-wide/16 v0, 0x0

    :goto_33
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p2, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda5;

    invoke-direct {p2, p0}, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda5;-><init>(Lmod/netmirror/PageTransition;)V

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    iget-boolean p1, p0, Lmod/netmirror/PageTransition;->switching:Z

    if-eqz p1, :cond_4a

    const-string p1, "Styled service revealed"

    goto :goto_4c

    :cond_4a
    const-string p1, "Styled catalogue revealed"

    :goto_4c
    const-string p2, "DRTPage"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_51
    :goto_51
    return-void
.end method

###### Class mod.netmirror.PageTransition.AnonymousClass1 (mod.netmirror.PageTransition$1)
.class Lmod/netmirror/PageTransition$1;
.super Landroid/webkit/WebView$VisualStateCallback;
.source "PageTransition.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmod/netmirror/PageTransition;->ready(Landroid/webkit/WebView;JZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$p:Lmod/netmirror/PageTransition;


# direct methods
.method constructor <init>(Lmod/netmirror/PageTransition;)V
    .registers 2

    .line 27
    iput-object p1, p0, Lmod/netmirror/PageTransition$1;->val$p:Lmod/netmirror/PageTransition;

    invoke-direct {p0}, Landroid/webkit/WebView$VisualStateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(J)V
    .registers 5

    .line 27
    invoke-static {}, Lmod/netmirror/PageTransition;->access$000()Lmod/netmirror/PageTransition;

    move-result-object v0

    iget-object v1, p0, Lmod/netmirror/PageTransition$1;->val$p:Lmod/netmirror/PageTransition;

    if-ne v0, v1, :cond_2c

    iget-object v0, p0, Lmod/netmirror/PageTransition$1;->val$p:Lmod/netmirror/PageTransition;

    invoke-static {v0}, Lmod/netmirror/PageTransition;->access$100(Lmod/netmirror/PageTransition;)J

    move-result-wide v0

    cmp-long p1, v0, p1

    if-nez p1, :cond_2c

    iget-object p1, p0, Lmod/netmirror/PageTransition$1;->val$p:Lmod/netmirror/PageTransition;

    invoke-static {p1}, Lmod/netmirror/PageTransition;->access$200(Lmod/netmirror/PageTransition;)Z

    move-result p1

    if-eqz p1, :cond_1b

    goto :goto_2c

    :cond_1b
    iget-object p1, p0, Lmod/netmirror/PageTransition$1;->val$p:Lmod/netmirror/PageTransition;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lmod/netmirror/PageTransition;->access$302(Lmod/netmirror/PageTransition;Z)Z

    iget-object p1, p0, Lmod/netmirror/PageTransition$1;->val$p:Lmod/netmirror/PageTransition;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lmod/netmirror/PageTransition;->access$402(Lmod/netmirror/PageTransition;Z)Z

    iget-object p1, p0, Lmod/netmirror/PageTransition$1;->val$p:Lmod/netmirror/PageTransition;

    invoke-static {p1}, Lmod/netmirror/PageTransition;->access$500(Lmod/netmirror/PageTransition;)V

    :cond_2c
    :goto_2c
    return-void
.end method

###### Class mod.netmirror.PageTransition$$ExternalSyntheticLambda0 (mod.netmirror.PageTransition$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/PageTransition$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/PageTransition;

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/PageTransition;J)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/PageTransition;

    iput-wide p2, p0, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda0;->f$1:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/PageTransition;

    iget-wide v1, p0, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda0;->f$1:J

    invoke-virtual {v0, v1, v2}, Lmod/netmirror/PageTransition;->lambda$reveal$4$mod-netmirror-PageTransition(J)V

    return-void
.end method

###### Class mod.netmirror.PageTransition$$ExternalSyntheticLambda1 (mod.netmirror.PageTransition$$ExternalSyntheticLambda1)
.class public final synthetic Lmod/netmirror/PageTransition$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/PageTransition;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/PageTransition;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda1;->f$0:Lmod/netmirror/PageTransition;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda1;->f$0:Lmod/netmirror/PageTransition;

    invoke-virtual {v0, p1}, Lmod/netmirror/PageTransition;->lambda$attach$1$mod-netmirror-PageTransition(Landroid/view/View;)V

    return-void
.end method

###### Class mod.netmirror.PageTransition$$ExternalSyntheticLambda2 (mod.netmirror.PageTransition$$ExternalSyntheticLambda2)
.class public final synthetic Lmod/netmirror/PageTransition$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/PageTransition;

.field public final synthetic f$1:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/PageTransition;Landroid/app/Activity;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda2;->f$0:Lmod/netmirror/PageTransition;

    iput-object p2, p0, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda2;->f$1:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda2;->f$0:Lmod/netmirror/PageTransition;

    iget-object v1, p0, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda2;->f$1:Landroid/app/Activity;

    invoke-virtual {v0, v1, p1}, Lmod/netmirror/PageTransition;->lambda$attach$2$mod-netmirror-PageTransition(Landroid/app/Activity;Landroid/view/View;)V

    return-void
.end method

###### Class mod.netmirror.PageTransition$$ExternalSyntheticLambda3 (mod.netmirror.PageTransition$$ExternalSyntheticLambda3)
.class public final synthetic Lmod/netmirror/PageTransition$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/PageTransition;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/PageTransition;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda3;->f$0:Lmod/netmirror/PageTransition;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda3;->f$0:Lmod/netmirror/PageTransition;

    invoke-virtual {v0}, Lmod/netmirror/PageTransition;->lambda$attach$0$mod-netmirror-PageTransition()V

    return-void
.end method

###### Class mod.netmirror.PageTransition$$ExternalSyntheticLambda4 (mod.netmirror.PageTransition$$ExternalSyntheticLambda4)
.class public final synthetic Lmod/netmirror/PageTransition$$ExternalSyntheticLambda4;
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

    iput-object p1, p0, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda4;->f$0:Lmod/netmirror/PageTransition;

    iput-object p2, p0, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda4;->f$1:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda4;->f$0:Lmod/netmirror/PageTransition;

    iget-object v1, p0, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda4;->f$1:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lmod/netmirror/PageTransition;->lambda$attach$3$mod-netmirror-PageTransition(Landroid/app/Activity;)V

    return-void
.end method

###### Class mod.netmirror.PageTransition$$ExternalSyntheticLambda5 (mod.netmirror.PageTransition$$ExternalSyntheticLambda5)
.class public final synthetic Lmod/netmirror/PageTransition$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/PageTransition;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/PageTransition;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda5;->f$0:Lmod/netmirror/PageTransition;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/PageTransition$$ExternalSyntheticLambda5;->f$0:Lmod/netmirror/PageTransition;

    invoke-static {v0}, Lmod/netmirror/PageTransition;->$r8$lambda$nS4GFCsdY447qyPviMbwR5Zd97w(Lmod/netmirror/PageTransition;)V

    return-void
.end method
