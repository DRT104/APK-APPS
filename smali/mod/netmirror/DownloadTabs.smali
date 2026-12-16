###### Class mod.netmirror.DownloadTabs (mod.netmirror.DownloadTabs)
.class final Lmod/netmirror/DownloadTabs;
.super Ljava/lang/Object;
.source "DownloadTabs.java"


# static fields
.field private static final KEYS:[Ljava/lang/String;

.field private static final LABELS:[Ljava/lang/String;

.field private static accent:I

.field private static awaiting:Z

.field private static expires:J

.field private static owner:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/webkit/WebView;",
            ">;"
        }
    .end annotation
.end field

.field private static pending:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 15
    const-string v0, "list"

    const-string v1, "settings"

    const-string v2, "home"

    const-string v3, "search"

    const-string v4, "downloads"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lmod/netmirror/DownloadTabs;->KEYS:[Ljava/lang/String;

    .line 16
    const-string v0, "My List"

    const-string v1, "Settings"

    const-string v2, "Home"

    const-string v3, "Search"

    const-string v4, "Downloads"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lmod/netmirror/DownloadTabs;->LABELS:[Ljava/lang/String;

    .line 17
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lmod/netmirror/DownloadTabs;->owner:Ljava/lang/ref/WeakReference;

    .line 21
    const v0, -0x14377d

    sput v0, Lmod/netmirror/DownloadTabs;->accent:I

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()I
    .registers 1

    .line 14
    sget v0, Lmod/netmirror/DownloadTabs;->accent:I

    return v0
.end method

.method static deliver(Landroid/webkit/WebView;)V
    .registers 5

    .line 31
    sget-object v0, Lmod/netmirror/DownloadTabs;->pending:Ljava/lang/String;

    if-eqz v0, :cond_44

    sget-boolean v0, Lmod/netmirror/DownloadTabs;->awaiting:Z

    if-nez v0, :cond_44

    invoke-static {p0}, Lmod/netmirror/OfflineDownloads;->trusted(Landroid/webkit/WebView;)Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_44

    .line 32
    :cond_f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Lmod/netmirror/DownloadTabs;->expires:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_1d

    const/4 p0, 0x0

    sput-object p0, Lmod/netmirror/DownloadTabs;->pending:Ljava/lang/String;

    return-void

    .line 33
    :cond_1d
    sget-object v0, Lmod/netmirror/DownloadTabs;->pending:Ljava/lang/String;

    .line 34
    const/4 v1, 0x1

    sput-boolean v1, Lmod/netmirror/DownloadTabs;->awaiting:Z

    .line 35
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "window.nmCleanUI?.fromDownloads?.(\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\')"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lmod/netmirror/DownloadTabs$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0}, Lmod/netmirror/DownloadTabs$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 39
    return-void

    .line 31
    :cond_44
    :goto_44
    return-void
.end method

.method private static dp(Landroid/app/Activity;F)I
    .registers 2

    .line 52
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static go(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 8

    .line 41
    sget-object v0, Lmod/netmirror/DownloadTabs;->owner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    .line 42
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "drtTabs"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_25

    if-eqz v0, :cond_25

    invoke-virtual {v0}, Landroid/webkit/WebView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-virtual {p0}, Landroid/app/Activity;->isTaskRoot()Z

    move-result v0

    if-nez v0, :cond_25

    const/4 v0, 0x1

    goto :goto_26

    :cond_25
    move v0, v3

    .line 43
    :goto_26
    const-string v1, "back"

    if-nez v0, :cond_40

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_40

    invoke-static {p0}, Lmod/netmirror/OfflineStartup;->online(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_40

    .line 44
    const-string p1, "Connect to the internet to open this tab."

    invoke-static {p0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 46
    :cond_40
    if-nez v0, :cond_48

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5a

    .line 47
    :cond_48
    sput-object p1, Lmod/netmirror/DownloadTabs;->pending:Ljava/lang/String;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/16 v4, 0x7530

    add-long/2addr v1, v4

    sput-wide v1, Lmod/netmirror/DownloadTabs;->expires:J

    sput-boolean v3, Lmod/netmirror/DownloadTabs;->awaiting:Z

    .line 48
    if-nez v0, :cond_5a

    invoke-static {p0}, Lmod/netmirror/OfflineStartup;->browse(Landroid/app/Activity;)V

    .line 50
    :cond_5a
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    invoke-virtual {p0, v3, v3}, Landroid/app/Activity;->overridePendingTransition(II)V

    .line 51
    return-void
.end method

.method static synthetic lambda$deliver$0(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 36
    const/4 v0, 0x0

    sput-boolean v0, Lmod/netmirror/DownloadTabs;->awaiting:Z

    .line 37
    sget-object v0, Lmod/netmirror/DownloadTabs;->pending:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_16

    const-string p0, "true"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x0

    sput-object p0, Lmod/netmirror/DownloadTabs;->pending:Ljava/lang/String;

    .line 38
    :cond_16
    return-void
.end method

.method static synthetic lambda$wrap$1(ILandroid/widget/FrameLayout;Landroid/app/Activity;Landroid/view/View;)V
    .registers 4

    .line 109
    const/4 p3, 0x2

    if-ne p0, p3, :cond_14

    const-string p0, "drt-scroll"

    invoke-virtual {p1, p0}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    instance-of p1, p0, Landroid/widget/ScrollView;

    if-eqz p1, :cond_1b

    check-cast p0, Landroid/widget/ScrollView;

    const/4 p1, 0x0

    invoke-virtual {p0, p1, p1}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    goto :goto_1b

    :cond_14
    sget-object p1, Lmod/netmirror/DownloadTabs;->KEYS:[Ljava/lang/String;

    aget-object p0, p1, p0

    invoke-static {p2, p0}, Lmod/netmirror/DownloadTabs;->go(Landroid/app/Activity;Ljava/lang/String;)V

    :cond_1b
    :goto_1b
    return-void
.end method

.method static open(Landroid/app/Activity;Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 5

    .line 24
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lmod/netmirror/DownloadTabs;->owner:Ljava/lang/ref/WeakReference;

    .line 25
    const/4 p1, 0x0

    sput-object p1, Lmod/netmirror/DownloadTabs;->pending:Ljava/lang/String;

    const/4 p1, 0x0

    sput-boolean p1, Lmod/netmirror/DownloadTabs;->awaiting:Z

    .line 26
    const-string v0, "nf"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    const p2, -0xb8a8

    goto :goto_34

    :cond_19
    const-string v0, "pv"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    const p2, -0xc63506

    goto :goto_34

    :cond_25
    const-string v0, "hs"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_31

    const p2, -0x9f48

    goto :goto_34

    :cond_31
    const p2, -0x14377d

    :goto_34
    sput p2, Lmod/netmirror/DownloadTabs;->accent:I

    .line 27
    new-instance p2, Landroid/content/Intent;

    const-class v0, Lmod/netmirror/OfflineActivity;

    invoke-direct {p2, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "drtTabs"

    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p2

    const/high16 v0, 0x10000

    invoke-virtual {p2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 28
    invoke-virtual {p0, p1, p1}, Landroid/app/Activity;->overridePendingTransition(II)V

    .line 29
    return-void
.end method

.method static progress(Landroid/app/Activity;I)V
    .registers 4

    .line 54
    const v0, 0x102000d

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 55
    if-eqz p0, :cond_21

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 56
    :cond_21
    return-void
.end method

.method static wrap(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/widget/ScrollView;)Landroid/view/View;
    .registers 19

    .line 58
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    .line 59
    iget v2, v1, Landroid/content/res/Configuration;->screenWidthDp:I

    const/16 v3, 0x384

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-lt v2, v3, :cond_1a

    iget v2, v1, Landroid/content/res/Configuration;->screenHeightDp:I

    const/16 v3, 0x258

    if-lt v2, v3, :cond_1a

    move v2, v4

    goto :goto_1b

    :cond_1a
    move v2, v5

    .line 60
    :goto_1b
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-static/range {p0 .. p0}, Lmod/netmirror/CinemaPalette;->bg(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 61
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 62
    if-eqz v2, :cond_38

    const/high16 v8, 0x42d80000    # 108.0f

    invoke-static {v0, v8}, Lmod/netmirror/DownloadTabs;->dp(Landroid/app/Activity;F)I

    move-result v8

    iput v8, v6, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    goto :goto_4b

    .line 63
    :cond_38
    invoke-virtual/range {p2 .. p2}, Landroid/widget/ScrollView;->getPaddingLeft()I

    move-result v8

    invoke-virtual/range {p2 .. p2}, Landroid/widget/ScrollView;->getPaddingRight()I

    move-result v9

    const/high16 v10, 0x42b00000    # 88.0f

    invoke-static {v0, v10}, Lmod/netmirror/DownloadTabs;->dp(Landroid/app/Activity;F)I

    move-result v10

    move-object/from16 v11, p2

    invoke-virtual {v11, v8, v5, v9, v10}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 64
    :goto_4b
    move-object/from16 v8, p1

    invoke-virtual {v3, v8, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 65
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 66
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 67
    const/high16 v8, 0x40800000    # 4.0f

    invoke-static {v0, v8}, Lmod/netmirror/DownloadTabs;->dp(Landroid/app/Activity;F)I

    move-result v9

    invoke-static {v0, v8}, Lmod/netmirror/DownloadTabs;->dp(Landroid/app/Activity;F)I

    move-result v10

    invoke-static {v0, v8}, Lmod/netmirror/DownloadTabs;->dp(Landroid/app/Activity;F)I

    move-result v11

    invoke-static {v0, v8}, Lmod/netmirror/DownloadTabs;->dp(Landroid/app/Activity;F)I

    move-result v8

    invoke-virtual {v6, v9, v10, v11, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 68
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    sget-object v9, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v10, -0xce8e6e2

    const v11, -0xce2e1db

    const v12, -0xcd4d3cd

    filled-new-array {v12, v10, v11}, [I

    move-result-object v10

    invoke-direct {v8, v9, v10}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 69
    const/high16 v9, 0x41f80000    # 31.0f

    invoke-static {v0, v9}, Lmod/netmirror/DownloadTabs;->dp(Landroid/app/Activity;F)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v0, v9}, Lmod/netmirror/DownloadTabs;->dp(Landroid/app/Activity;F)I

    move-result v10

    const v11, 0x38ffffff

    invoke-virtual {v8, v10, v11}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v8, 0x41100000    # 9.0f

    invoke-static {v0, v8}, Lmod/netmirror/DownloadTabs;->dp(Landroid/app/Activity;F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 70
    move v8, v5

    :goto_a5
    sget-object v10, Lmod/netmirror/DownloadTabs;->KEYS:[Ljava/lang/String;

    array-length v10, v10

    if-ge v8, v10, :cond_161

    .line 71
    nop

    .line 72
    const/4 v10, 0x2

    if-ne v8, v10, :cond_b0

    move v11, v7

    goto :goto_b3

    :cond_b0
    const v11, -0x46463f

    .line 73
    :goto_b3
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v13, 0x11

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 74
    sget-object v14, Lmod/netmirror/DownloadTabs;->LABELS:[Ljava/lang/String;

    aget-object v14, v14, v8

    invoke-virtual {v12, v14}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    if-ne v8, v10, :cond_ce

    move v14, v4

    goto :goto_cf

    :cond_ce
    move v14, v5

    :goto_cf
    invoke-virtual {v12, v14}, Landroid/widget/LinearLayout;->setSelected(Z)V

    .line 75
    if-ne v8, v10, :cond_fc

    .line 76
    new-instance v14, Landroid/graphics/drawable/GradientDrawable;

    sget-object v15, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v4, 0x2bffffff

    const v5, 0xdffffff

    filled-new-array {v4, v5}, [I

    move-result-object v4

    invoke-direct {v14, v15, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 77
    const/high16 v4, 0x41d00000    # 26.0f

    invoke-static {v0, v4}, Lmod/netmirror/DownloadTabs;->dp(Landroid/app/Activity;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v14, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-static {v0, v9}, Lmod/netmirror/DownloadTabs;->dp(Landroid/app/Activity;F)I

    move-result v4

    const v5, 0x30ffffff

    invoke-virtual {v14, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v12, v14}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 79
    :cond_fc
    new-instance v4, Lmod/netmirror/DownloadTabs$1;

    invoke-direct {v4, v0, v8, v11}, Lmod/netmirror/DownloadTabs$1;-><init>(Landroid/content/Context;II)V

    .line 105
    if-ne v8, v10, :cond_109

    const v5, 0x102000d

    invoke-virtual {v4, v5}, Landroid/view/View;->setId(I)V

    .line 106
    :cond_109
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x41a00000    # 20.0f

    invoke-static {v0, v10}, Lmod/netmirror/DownloadTabs;->dp(Landroid/app/Activity;F)I

    move-result v14

    invoke-static {v0, v10}, Lmod/netmirror/DownloadTabs;->dp(Landroid/app/Activity;F)I

    move-result v10

    invoke-direct {v5, v14, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sget-object v5, Lmod/netmirror/DownloadTabs;->LABELS:[Ljava/lang/String;

    aget-object v5, v5, v8

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41200000    # 10.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v4}, Landroid/widget/TextView;->setSingleLine()V

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 108
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v5, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 109
    new-instance v4, Lmod/netmirror/DownloadTabs$$ExternalSyntheticLambda0;

    invoke-direct {v4, v8, v3, v0}, Lmod/netmirror/DownloadTabs$$ExternalSyntheticLambda0;-><init>(ILandroid/widget/FrameLayout;Landroid/app/Activity;)V

    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 110
    invoke-static {v12}, Lmod/netmirror/CinemaMotion;->press(Landroid/view/View;)V

    .line 111
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v2, :cond_14f

    move v5, v7

    goto :goto_150

    :cond_14f
    const/4 v5, 0x0

    :goto_150
    if-eqz v2, :cond_154

    const/4 v10, 0x0

    goto :goto_155

    :cond_154
    move v10, v7

    :goto_155
    invoke-direct {v4, v5, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v12, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 70
    add-int/lit8 v8, v8, 0x1

    const/4 v4, 0x1

    const/4 v5, 0x0

    goto/16 :goto_a5

    .line 113
    :cond_161
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v2, :cond_168

    const/high16 v1, 0x42ac0000    # 86.0f

    goto :goto_175

    :cond_168
    iget v1, v1, Landroid/content/res/Configuration;->screenWidthDp:I

    int-to-float v1, v1

    const v5, 0x3f75c28f    # 0.96f

    mul-float/2addr v1, v5

    const/high16 v5, 0x44070000    # 540.0f

    invoke-static {v5, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    :goto_175
    invoke-static {v0, v1}, Lmod/netmirror/DownloadTabs;->dp(Landroid/app/Activity;F)I

    move-result v1

    if-eqz v2, :cond_17e

    const/high16 v5, 0x43c30000    # 390.0f

    goto :goto_180

    :cond_17e
    const/high16 v5, 0x42700000    # 60.0f

    :goto_180
    invoke-static {v0, v5}, Lmod/netmirror/DownloadTabs;->dp(Landroid/app/Activity;F)I

    move-result v5

    if-eqz v2, :cond_189

    const/16 v7, 0x13

    goto :goto_18b

    :cond_189
    const/16 v7, 0x51

    :goto_18b
    invoke-direct {v4, v1, v5, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 114
    if-eqz v2, :cond_199

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {v0, v1}, Lmod/netmirror/DownloadTabs;->dp(Landroid/app/Activity;F)I

    move-result v0

    iput v0, v4, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    goto :goto_1a1

    :cond_199
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v0, v1}, Lmod/netmirror/DownloadTabs;->dp(Landroid/app/Activity;F)I

    move-result v0

    iput v0, v4, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 115
    :goto_1a1
    invoke-virtual {v3, v6, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v3
.end method

###### Class mod.netmirror.DownloadTabs.AnonymousClass1 (mod.netmirror.DownloadTabs$1)
.class Lmod/netmirror/DownloadTabs$1;
.super Landroid/view/View;
.source "DownloadTabs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmod/netmirror/DownloadTabs;->wrap(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/widget/ScrollView;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final paint:Landroid/graphics/Paint;

.field final path:Landroid/graphics/Path;

.field final synthetic val$color:I

.field final synthetic val$index:I


# direct methods
.method constructor <init>(Landroid/content/Context;II)V
    .registers 4

    .line 79
    iput p2, p0, Lmod/netmirror/DownloadTabs$1;->val$index:I

    iput p3, p0, Lmod/netmirror/DownloadTabs$1;->val$color:I

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 80
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lmod/netmirror/DownloadTabs$1;->paint:Landroid/graphics/Paint;

    .line 81
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 17

    .line 83
    move-object v0, p0

    move-object/from16 v7, p1

    invoke-virtual {p0}, Lmod/netmirror/DownloadTabs$1;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x41c00000    # 24.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lmod/netmirror/DownloadTabs$1;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    invoke-virtual {v7, v1, v3}, Landroid/graphics/Canvas;->scale(FF)V

    .line 84
    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->paint:Landroid/graphics/Paint;

    const v8, 0x3fe66666    # 1.8f

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 85
    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->paint:Landroid/graphics/Paint;

    iget v2, v0, Lmod/netmirror/DownloadTabs$1;->val$index:I

    const/4 v9, 0x2

    if-ne v2, v9, :cond_3d

    invoke-static {}, Lmod/netmirror/DownloadTabs;->access$000()I

    move-result v2

    goto :goto_3f

    :cond_3d
    iget v2, v0, Lmod/netmirror/DownloadTabs$1;->val$color:I

    :goto_3f
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 86
    iget v1, v0, Lmod/netmirror/DownloadTabs$1;->val$index:I

    const/high16 v10, 0x41400000    # 12.0f

    if-ne v1, v9, :cond_6a

    invoke-virtual {p0}, Lmod/netmirror/DownloadTabs$1;->getTag()Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Ljava/lang/Integer;

    if-eqz v1, :cond_6a

    invoke-virtual {p0}, Lmod/netmirror/DownloadTabs$1;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ltz v1, :cond_6a

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    const v1, 0x3f19999a    # 0.6f

    invoke-virtual {v7, v1, v1, v10, v10}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 87
    :cond_6a
    iget v1, v0, Lmod/netmirror/DownloadTabs$1;->val$index:I

    const/high16 v11, 0x41700000    # 15.0f

    const/high16 v12, 0x41880000    # 17.0f

    const/high16 v2, 0x40400000    # 3.0f

    const/high16 v13, 0x41200000    # 10.0f

    const/high16 v14, 0x41a80000    # 21.0f

    packed-switch v1, :pswitch_data_198

    goto/16 :goto_135

    .line 92
    :pswitch_7b
    const/16 v1, 0x10

    new-array v1, v1, [F

    fill-array-data v1, :array_1a6

    iget-object v2, v0, Lmod/netmirror/DownloadTabs$1;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawLines([FLandroid/graphics/Paint;)V

    goto/16 :goto_135

    .line 91
    :pswitch_89
    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {v1, v4, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v4, v14}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v10, v12}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v3, v14}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    goto/16 :goto_135

    .line 90
    :pswitch_ad
    const/high16 v5, 0x41700000    # 15.0f

    iget-object v6, v0, Lmod/netmirror/DownloadTabs$1;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41400000    # 12.0f

    const/high16 v3, 0x40400000    # 3.0f

    const/high16 v4, 0x41400000    # 12.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    const/high16 v2, 0x40e00000    # 7.0f

    invoke-virtual {v1, v2, v13}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v10, v11}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v12, v13}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    const/high16 v2, 0x40800000    # 4.0f

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v2, v14}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {v1, v2, v14}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_135

    .line 89
    :pswitch_e8
    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {v7, v13, v13, v2, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/high16 v5, 0x41a80000    # 21.0f

    iget-object v6, v0, Lmod/netmirror/DownloadTabs$1;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41800000    # 16.0f

    const/high16 v3, 0x41800000    # 16.0f

    const/high16 v4, 0x41a80000    # 21.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_135

    .line 88
    :pswitch_ff
    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v2, v13}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v10, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v14, v13}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v14, v14}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v11, v14}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v1, v11, v3}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    const/high16 v4, 0x41100000    # 9.0f

    invoke-virtual {v1, v4, v3}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v4, v14}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v2, v14}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 94
    :goto_135
    iget-object v1, v0, Lmod/netmirror/DownloadTabs$1;->path:Landroid/graphics/Path;

    iget-object v2, v0, Lmod/netmirror/DownloadTabs$1;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 95
    iget v1, v0, Lmod/netmirror/DownloadTabs$1;->val$index:I

    if-ne v1, v9, :cond_196

    invoke-virtual {p0}, Lmod/netmirror/DownloadTabs$1;->getTag()Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Ljava/lang/Integer;

    if-eqz v1, :cond_196

    .line 96
    invoke-virtual {p0}, Lmod/netmirror/DownloadTabs$1;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ltz v1, :cond_157

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 97
    :cond_157
    if-ltz v1, :cond_196

    .line 98
    iget-object v2, v0, Lmod/netmirror/DownloadTabs$1;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, v0, Lmod/netmirror/DownloadTabs$1;->paint:Landroid/graphics/Paint;

    const v3, 0x55ffffff    # 3.518437E13f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 99
    const v2, 0x412ccccd    # 10.8f

    iget-object v3, v0, Lmod/netmirror/DownloadTabs$1;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v10, v10, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 100
    iget-object v2, v0, Lmod/netmirror/DownloadTabs$1;->paint:Landroid/graphics/Paint;

    invoke-static {}, Lmod/netmirror/DownloadTabs;->access$000()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x40666666    # 3.6f

    int-to-float v1, v1

    mul-float v8, v1, v2

    const/4 v9, 0x0

    iget-object v10, v0, Lmod/netmirror/DownloadTabs$1;->paint:Landroid/graphics/Paint;

    const v2, 0x3f99999a    # 1.2f

    const v3, 0x3f99999a    # 1.2f

    const v4, 0x41b66666    # 22.8f

    const v5, 0x41b66666    # 22.8f

    const/high16 v6, -0x3d4c0000    # -90.0f

    move-object/from16 v1, p1

    move v7, v8

    move v8, v9

    move-object v9, v10

    invoke-virtual/range {v1 .. v9}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    .line 103
    :cond_196
    return-void

    nop

    :pswitch_data_198
    .packed-switch 0x0
        :pswitch_ff
        :pswitch_e8
        :pswitch_ad
        :pswitch_89
        :pswitch_7b
    .end packed-switch

    :array_1a6
    .array-data 4
        0x40800000    # 4.0f
        0x40e00000    # 7.0f
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x40800000    # 4.0f
        0x41880000    # 17.0f
        0x41a00000    # 20.0f
        0x41880000    # 17.0f
        0x41000000    # 8.0f
        0x40800000    # 4.0f
        0x41000000    # 8.0f
        0x41200000    # 10.0f
        0x41800000    # 16.0f
        0x41600000    # 14.0f
        0x41800000    # 16.0f
        0x41a00000    # 20.0f
    .end array-data
.end method

###### Class mod.netmirror.DownloadTabs$$ExternalSyntheticLambda0 (mod.netmirror.DownloadTabs$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/DownloadTabs$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Landroid/widget/FrameLayout;

.field public final synthetic f$2:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(ILandroid/widget/FrameLayout;Landroid/app/Activity;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lmod/netmirror/DownloadTabs$$ExternalSyntheticLambda0;->f$0:I

    iput-object p2, p0, Lmod/netmirror/DownloadTabs$$ExternalSyntheticLambda0;->f$1:Landroid/widget/FrameLayout;

    iput-object p3, p0, Lmod/netmirror/DownloadTabs$$ExternalSyntheticLambda0;->f$2:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 0
    iget v0, p0, Lmod/netmirror/DownloadTabs$$ExternalSyntheticLambda0;->f$0:I

    iget-object v1, p0, Lmod/netmirror/DownloadTabs$$ExternalSyntheticLambda0;->f$1:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lmod/netmirror/DownloadTabs$$ExternalSyntheticLambda0;->f$2:Landroid/app/Activity;

    invoke-static {v0, v1, v2, p1}, Lmod/netmirror/DownloadTabs;->lambda$wrap$1(ILandroid/widget/FrameLayout;Landroid/app/Activity;Landroid/view/View;)V

    return-void
.end method

###### Class mod.netmirror.DownloadTabs$$ExternalSyntheticLambda1 (mod.netmirror.DownloadTabs$$ExternalSyntheticLambda1)
.class public final synthetic Lmod/netmirror/DownloadTabs$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/DownloadTabs$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/DownloadTabs$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lmod/netmirror/DownloadTabs;->lambda$deliver$0(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
