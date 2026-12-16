###### Class mod.netmirror.SideLevelBar (mod.netmirror.SideLevelBar)
.class final Lmod/netmirror/SideLevelBar;
.super Landroid/view/View;
.source "SideLevelBar.java"


# instance fields
.field private final dismiss:Ljava/lang/Runnable;

.field private final paint:Landroid/graphics/Paint;

.field private percent:I


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 13
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 10
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lmod/netmirror/SideLevelBar;->paint:Landroid/graphics/Paint;

    .line 12
    new-instance p1, Lmod/netmirror/SideLevelBar$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lmod/netmirror/SideLevelBar$$ExternalSyntheticLambda0;-><init>(Lmod/netmirror/SideLevelBar;)V

    iput-object p1, p0, Lmod/netmirror/SideLevelBar;->dismiss:Ljava/lang/Runnable;

    .line 13
    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lmod/netmirror/SideLevelBar;->setImportantForAccessibility(I)V

    return-void
.end method

.method static show(Landroid/app/Activity;ZI)V
    .registers 10

    .line 15
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 16
    nop

    .line 17
    const/4 v1, 0x0

    const/4 v2, 0x0

    move v3, v2

    :goto_e
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_25

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    instance-of v4, v4, Lmod/netmirror/SideLevelBar;

    if-eqz v4, :cond_22

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lmod/netmirror/SideLevelBar;

    :cond_22
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 18
    :cond_25
    if-nez v1, :cond_2f

    new-instance v1, Lmod/netmirror/SideLevelBar;

    invoke-direct {v1, p0}, Lmod/netmirror/SideLevelBar;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 19
    :cond_2f
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 20
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v4, 0x40c00000    # 6.0f

    mul-float/2addr v4, p0

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/high16 v5, 0x42dc0000    # 110.0f

    mul-float/2addr v5, p0

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    if-eqz p1, :cond_4d

    const/4 p1, 0x3

    goto :goto_4e

    :cond_4d
    const/4 p1, 0x5

    :goto_4e
    or-int/lit8 p1, p1, 0x10

    invoke-direct {v3, v4, v5, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 21
    nop

    .line 22
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object p1

    .line 23
    if-eqz p1, :cond_87

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v4

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1c

    if-lt v5, v6, :cond_89

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v5

    if-eqz v5, :cond_89

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v5

    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result p1

    invoke-static {v4, p1}, Ljava/lang/Math;->max(II)I

    move-result v4

    goto :goto_89

    :cond_87
    move v0, v2

    move v4, v0

    .line 24
    :cond_89
    :goto_89
    const/high16 p1, 0x41c00000    # 24.0f

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p1

    add-int/2addr v0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    add-int/2addr v4, p0

    invoke-virtual {v3, v0, v2, v4, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 25
    invoke-virtual {v1, v3}, Lmod/netmirror/SideLevelBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 p0, 0x64

    invoke-static {p0, p2}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    iput p0, v1, Lmod/netmirror/SideLevelBar;->percent:I

    invoke-virtual {v1}, Lmod/netmirror/SideLevelBar;->invalidate()V

    invoke-virtual {v1}, Lmod/netmirror/SideLevelBar;->bringToFront()V

    .line 26
    iget-object p0, v1, Lmod/netmirror/SideLevelBar;->dismiss:Ljava/lang/Runnable;

    invoke-virtual {v1, p0}, Lmod/netmirror/SideLevelBar;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-object p0, v1, Lmod/netmirror/SideLevelBar;->dismiss:Ljava/lang/Runnable;

    const-wide/16 p1, 0x2bc

    invoke-virtual {v1, p0, p1, p2}, Lmod/netmirror/SideLevelBar;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 27
    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$mod-netmirror-SideLevelBar()V
    .registers 2

    .line 12
    invoke-virtual {p0}, Lmod/netmirror/SideLevelBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_11

    invoke-virtual {p0}, Lmod/netmirror/SideLevelBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_11
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .line 33
    iget-object v0, p0, Lmod/netmirror/SideLevelBar;->dismiss:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lmod/netmirror/SideLevelBar;->removeCallbacks(Ljava/lang/Runnable;)Z

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 13

    .line 29
    invoke-virtual {p0}, Lmod/netmirror/SideLevelBar;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lmod/netmirror/SideLevelBar;->getHeight()I

    move-result v1

    int-to-float v9, v1

    .line 30
    iget-object v1, p0, Lmod/netmirror/SideLevelBar;->paint:Landroid/graphics/Paint;

    const v2, 0x70ffffff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x40000000    # 2.0f

    div-float v10, v0, v1

    iget-object v8, p0, Lmod/netmirror/SideLevelBar;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    move v4, v0

    move v5, v9

    move v6, v10

    move v7, v10

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 31
    iget-object v1, p0, Lmod/netmirror/SideLevelBar;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget v1, p0, Lmod/netmirror/SideLevelBar;->percent:I

    if-lez v1, :cond_42

    iget v1, p0, Lmod/netmirror/SideLevelBar;->percent:I

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, v1

    mul-float v3, v9, v2

    iget-object v8, p0, Lmod/netmirror/SideLevelBar;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object v1, p1

    move v4, v0

    move v5, v9

    move v6, v10

    move v7, v10

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 32
    :cond_42
    return-void
.end method

###### Class mod.netmirror.SideLevelBar$$ExternalSyntheticLambda0 (mod.netmirror.SideLevelBar$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/SideLevelBar$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/SideLevelBar;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/SideLevelBar;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/SideLevelBar$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/SideLevelBar;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/SideLevelBar$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/SideLevelBar;

    invoke-virtual {v0}, Lmod/netmirror/SideLevelBar;->lambda$new$0$mod-netmirror-SideLevelBar()V

    return-void
.end method
