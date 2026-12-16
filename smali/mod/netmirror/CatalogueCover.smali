###### Class mod.netmirror.CatalogueCover (mod.netmirror.CatalogueCover)
.class final Lmod/netmirror/CatalogueCover;
.super Ljava/lang/Object;
.source "CatalogueCover.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .registers 2

    .line 12
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$show$0(Landroid/widget/LinearLayout;Landroid/content/Context;)V
    .registers 6

    .line 48
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1d

    new-instance v0, Landroid/widget/ProgressBar;

    invoke-direct {v0, p1}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x1a

    invoke-static {p1, v2}, Lmod/netmirror/CatalogueCover;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p1, v2}, Lmod/netmirror/CatalogueCover;->dp(Landroid/content/Context;I)I

    move-result p1

    invoke-direct {v1, v3, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 49
    :cond_1d
    return-void
.end method

.method static show(Landroid/webkit/WebView;Landroid/widget/FrameLayout;Ljava/lang/String;)V
    .registers 21

    .line 14
    invoke-virtual/range {p1 .. p1}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 15
    invoke-static/range {p0 .. p1}, Lmod/netmirror/CinemaMotion;->crossfade(Landroid/webkit/WebView;Landroid/widget/FrameLayout;)V

    .line 16
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 17
    const v3, -0xf4f4f3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/16 v3, 0x10

    invoke-static {v0, v3}, Lmod/netmirror/CatalogueCover;->dp(Landroid/content/Context;I)I

    move-result v3

    const/16 v4, 0xe

    invoke-static {v0, v4}, Lmod/netmirror/CatalogueCover;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v5, 0xc

    invoke-static {v0, v5}, Lmod/netmirror/CatalogueCover;->dp(Landroid/content/Context;I)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v1, v3, v4, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 18
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    .line 19
    iget v4, v3, Landroid/content/res/Configuration;->screenWidthDp:I

    const/16 v6, 0x384

    if-lt v4, v6, :cond_42

    iget v4, v3, Landroid/content/res/Configuration;->screenHeightDp:I

    const/16 v6, 0x258

    if-lt v4, v6, :cond_42

    move v4, v2

    goto :goto_43

    :cond_42
    move v4, v7

    .line 20
    :goto_43
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v6, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 21
    iget v9, v3, Landroid/content/res/Configuration;->screenHeightDp:I

    const/16 v10, 0x1f4

    if-ge v9, v10, :cond_52

    const/16 v9, 0x4a

    goto :goto_54

    :cond_52
    const/16 v9, 0x52

    :goto_54
    invoke-static {v0, v9}, Lmod/netmirror/CatalogueCover;->dp(Landroid/content/Context;I)I

    move-result v9

    iput v9, v6, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 22
    if-eqz v4, :cond_63

    const/16 v9, 0x6c

    invoke-static {v0, v9}, Lmod/netmirror/CatalogueCover;->dp(Landroid/content/Context;I)I

    move-result v9

    goto :goto_64

    :cond_63
    move v9, v7

    :goto_64
    iput v9, v6, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    if-eqz v4, :cond_6a

    move v4, v7

    goto :goto_70

    :cond_6a
    const/16 v4, 0x4c

    invoke-static {v0, v4}, Lmod/netmirror/CatalogueCover;->dp(Landroid/content/Context;I)I

    move-result v4

    :goto_70
    iput v4, v6, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 23
    move-object/from16 v4, p1

    invoke-virtual {v4, v1, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 24
    invoke-static {v0}, Lmod/netmirror/CinemaMotion;->enabled(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_90

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setAlpha(F)V

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v4, v6}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    const-wide/16 v9, 0x96

    invoke-virtual {v4, v9, v10}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    .line 25
    :cond_90
    move-object/from16 v4, p2

    invoke-static {v0, v4}, Lmod/netmirror/HomeCache;->snapshot(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    const-string v9, "rows"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 26
    nop

    .line 27
    move v9, v7

    move v10, v9

    :goto_9f
    if-eqz v6, :cond_1af

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v9, v11, :cond_1af

    const/4 v11, 0x3

    if-ge v10, v11, :cond_1af

    .line 28
    invoke-virtual {v6, v9}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    if-nez v11, :cond_b6

    move-object/from16 v17, v3

    move v3, v8

    move v8, v7

    goto/16 :goto_1a4

    .line 29
    :cond_b6
    const-string v12, "cards"

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v12

    .line 30
    if-eqz v12, :cond_1a0

    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-eqz v13, :cond_1a0

    invoke-virtual {v12, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    if-eqz v13, :cond_1a0

    invoke-virtual {v12, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    const-string v14, "resume"

    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_dc

    move-object/from16 v17, v3

    move v3, v8

    move v8, v7

    goto/16 :goto_1a4

    .line 31
    :cond_dc
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 32
    move v14, v7

    :goto_e2
    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v15

    iget v7, v3, Landroid/content/res/Configuration;->screenWidthDp:I

    div-int/lit8 v7, v7, 0x74

    add-int/2addr v7, v2

    invoke-static {v15, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    const-string v15, "title"

    if-ge v14, v7, :cond_166

    .line 33
    invoke-virtual {v12, v14}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_159

    const-string v8, "poster"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-eqz v16, :cond_108

    move-object/from16 v17, v3

    goto :goto_15b

    .line 34
    :cond_108
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v2, v15}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    sget-object v15, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v15}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 35
    new-instance v15, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v15}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object/from16 v17, v3

    const v3, -0xe6e5e0

    invoke-virtual {v15, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-static {v0, v5}, Lmod/netmirror/CatalogueCover;->dp(Landroid/content/Context;I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v15, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v2, v15}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 36
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x6a

    invoke-static {v0, v3}, Lmod/netmirror/CatalogueCover;->dp(Landroid/content/Context;I)I

    move-result v3

    const/16 v5, 0x9a

    invoke-static {v0, v5}, Lmod/netmirror/CatalogueCover;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-direct {v15, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lmod/netmirror/CatalogueCover;->dp(Landroid/content/Context;I)I

    move-result v3

    iput v3, v15, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 37
    invoke-virtual {v13, v2, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v2}, Lmod/netmirror/HomeCache;->bindImage(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    goto :goto_15b

    .line 33
    :cond_159
    move-object/from16 v17, v3

    .line 32
    :goto_15b
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v3, v17

    const/4 v2, 0x1

    const/16 v5, 0xc

    const/4 v7, 0x0

    const/4 v8, -0x1

    goto/16 :goto_e2

    .line 39
    :cond_166
    move-object/from16 v17, v3

    invoke-virtual {v13}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-nez v2, :cond_171

    const/4 v3, -0x1

    const/4 v8, 0x0

    goto :goto_1a4

    .line 40
    :cond_171
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v11, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v2}, Landroid/widget/TextView;->setSingleLine()V

    const/16 v5, 0xa

    invoke-static {v0, v5}, Lmod/netmirror/CatalogueCover;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {v0, v5}, Lmod/netmirror/CatalogueCover;->dp(Landroid/content/Context;I)I

    move-result v5

    const/4 v8, 0x0

    invoke-virtual {v2, v8, v7, v8, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 41
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_1a4

    .line 30
    :cond_1a0
    move-object/from16 v17, v3

    move v3, v8

    move v8, v7

    .line 27
    :goto_1a4
    add-int/lit8 v9, v9, 0x1

    move v7, v8

    const/4 v2, 0x1

    const/16 v5, 0xc

    move v8, v3

    move-object/from16 v3, v17

    goto/16 :goto_9f

    .line 43
    :cond_1af
    if-nez v10, :cond_1da

    .line 44
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 45
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-static/range {p2 .. p2}, Lmod/netmirror/HomeCache;->name(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41900000    # 18.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const v3, -0x202021

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 46
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 47
    new-instance v2, Lmod/netmirror/CatalogueCover$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, v0}, Lmod/netmirror/CatalogueCover$$ExternalSyntheticLambda0;-><init>(Landroid/widget/LinearLayout;Landroid/content/Context;)V

    const-wide/16 v3, 0x28a

    invoke-virtual {v1, v2, v3, v4}, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 51
    :cond_1da
    return-void
.end method

###### Class mod.netmirror.CatalogueCover$$ExternalSyntheticLambda0 (mod.netmirror.CatalogueCover$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/CatalogueCover$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/LinearLayout;

.field public final synthetic f$1:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/LinearLayout;Landroid/content/Context;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/CatalogueCover$$ExternalSyntheticLambda0;->f$0:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lmod/netmirror/CatalogueCover$$ExternalSyntheticLambda0;->f$1:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/CatalogueCover$$ExternalSyntheticLambda0;->f$0:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lmod/netmirror/CatalogueCover$$ExternalSyntheticLambda0;->f$1:Landroid/content/Context;

    invoke-static {v0, v1}, Lmod/netmirror/CatalogueCover;->lambda$show$0(Landroid/widget/LinearLayout;Landroid/content/Context;)V

    return-void
.end method
