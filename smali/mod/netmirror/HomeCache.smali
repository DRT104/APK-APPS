###### Class mod.netmirror.HomeCache (mod.netmirror.HomeCache)
.class final Lmod/netmirror/HomeCache;
.super Ljava/lang/Object;
.source "HomeCache.java"


# static fields
.field static final STORE:Ljava/lang/String; = "drt-home-cache"

.field private static current:Lmod/netmirror/HomeCache;

.field private static final fetching:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final images:Ljava/util/concurrent/ExecutorService;

.field private static final localImages:Ljava/util/concurrent/ExecutorService;

.field private static final main:Landroid/os/Handler;

.field private static final recent:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static selected:Lorg/json/JSONObject;


# instance fields
.field private final activity:Landroid/app/Activity;

.field private closed:Z

.field private final page:Landroid/widget/LinearLayout;

.field private revealing:Z

.field private final shown:J

.field private final status:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 6
    const/4 v0, 0x2

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lmod/netmirror/HomeCache;->images:Ljava/util/concurrent/ExecutorService;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lmod/netmirror/HomeCache;->localImages:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lmod/netmirror/HomeCache;->main:Landroid/os/Handler;

    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    sput-object v0, Lmod/netmirror/HomeCache;->fetching:Ljava/util/Set;

    .line 25
    new-instance v0, Lmod/netmirror/HomeCache$1;

    const/high16 v1, 0x400000

    invoke-direct {v0, v1}, Lmod/netmirror/HomeCache$1;-><init>(I)V

    sput-object v0, Lmod/netmirror/HomeCache;->recent:Landroid/util/LruCache;

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;)V
    .registers 21

    .line 21
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, v0, Lmod/netmirror/HomeCache;->shown:J

    .line 21
    iput-object v1, v0, Lmod/netmirror/HomeCache;->activity:Landroid/app/Activity;

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lmod/netmirror/HomeCache;->page:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lmod/netmirror/HomeCache;->page:Landroid/widget/LinearLayout;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v2, v0, Lmod/netmirror/HomeCache;->page:Landroid/widget/LinearLayout;

    const v4, -0xf4f4f1

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    iget-object v2, v0, Lmod/netmirror/HomeCache;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    iget-object v2, v0, Lmod/netmirror/HomeCache;->page:Landroid/widget/LinearLayout;

    const/16 v4, 0x16

    invoke-direct {v0, v4}, Lmod/netmirror/HomeCache;->dp(I)I

    move-result v4

    const/16 v5, 0xc

    invoke-direct {v0, v5}, Lmod/netmirror/HomeCache;->dp(I)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v2, v7, v4, v7, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v2, v0, Lmod/netmirror/HomeCache;->page:Landroid/widget/LinearLayout;

    const-string v4, "DRT"

    const/16 v6, 0x18

    const v8, -0x283c69

    invoke-direct {v0, v4, v6, v8}, Lmod/netmirror/HomeCache;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static/range {p1 .. p1}, Lmod/netmirror/FriendlyPreferences;->read(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "provider"

    const-string v6, "nf"

    invoke-virtual {v2, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lmod/netmirror/HomeCache;->snapshot(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v6, "rows"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_7b

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2}, Lmod/netmirror/HomeCache;->name(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " \u00b7 Saved Home \u00b7 Updating\u2026"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_7d

    :cond_7b
    const-string v9, "Opening DRT\u2026"

    :goto_7d
    const/16 v10, 0xd

    const v11, -0x4b463b

    invoke-direct {v0, v9, v10, v11}, Lmod/netmirror/HomeCache;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lmod/netmirror/HomeCache;->status:Landroid/widget/TextView;

    iget-object v9, v0, Lmod/netmirror/HomeCache;->page:Landroid/widget/LinearLayout;

    iget-object v10, v0, Lmod/netmirror/HomeCache;->status:Landroid/widget/TextView;

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v9, Landroid/widget/ScrollView;

    invoke-direct {v9, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v9, v10}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    iget-object v11, v0, Lmod/netmirror/HomeCache;->page:Landroid/widget/LinearLayout;

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v12, v13, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    const/16 v6, 0xa

    if-eqz v4, :cond_22e

    move v9, v7

    :goto_b5
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v9, v11, :cond_245

    invoke-virtual {v4, v9}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    if-nez v11, :cond_c6

    move-object/from16 v16, v4

    move v6, v8

    goto/16 :goto_21e

    :cond_c6
    const-string v12, "title"

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const/16 v14, 0x12

    invoke-direct {v0, v15, v14, v13}, Lmod/netmirror/HomeCache;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v14

    invoke-virtual {v10, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v14, Landroid/widget/HorizontalScrollView;

    invoke-direct {v14, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v14, v7}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v8, 0xe

    invoke-direct {v0, v8}, Lmod/netmirror/HomeCache;->dp(I)I

    move-result v5

    invoke-direct {v0, v8}, Lmod/netmirror/HomeCache;->dp(I)I

    move-result v8

    invoke-direct {v0, v6}, Lmod/netmirror/HomeCache;->dp(I)I

    move-result v13

    invoke-virtual {v15, v5, v7, v8, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const-string v5, "cards"

    invoke-virtual {v11, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    if-eqz v5, :cond_213

    move v8, v7

    :goto_fc
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v8, v11, :cond_213

    invoke-virtual {v5, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    if-nez v11, :cond_10f

    move-object/from16 v16, v4

    const v6, -0x283c69

    goto/16 :goto_209

    :cond_10f
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v3, 0x4

    invoke-direct {v0, v3}, Lmod/netmirror/HomeCache;->dp(I)I

    move-result v6

    move-object/from16 v16, v4

    invoke-direct {v0, v3}, Lmod/netmirror/HomeCache;->dp(I)I

    move-result v4

    invoke-virtual {v13, v6, v7, v4, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v6, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const v6, -0xdfdcd4

    invoke-virtual {v4, v6}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    const-string v6, "Open title"

    invoke-virtual {v11, v12, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x70

    invoke-direct {v0, v3}, Lmod/netmirror/HomeCache;->dp(I)I

    move-result v3

    const/16 v7, 0xa6

    invoke-direct {v0, v7}, Lmod/netmirror/HomeCache;->dp(I)I

    move-result v7

    invoke-direct {v6, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "poster"

    invoke-virtual {v11, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v4}, Lmod/netmirror/HomeCache;->bindImage(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    const-string v3, "Title"

    invoke-virtual {v11, v12, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, -0x1

    const/16 v6, 0xc

    invoke-direct {v0, v3, v6, v4}, Lmod/netmirror/HomeCache;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    const/4 v4, 0x7

    invoke-direct {v0, v4}, Lmod/netmirror/HomeCache;->dp(I)I

    move-result v4

    const/4 v6, 0x0

    invoke-virtual {v3, v6, v4, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v3, "resume"

    invoke-virtual {v11, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1d5

    const-string v3, "duration"

    invoke-virtual {v11, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v6

    const-string v4, "position"

    invoke-virtual {v11, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v17

    cmpl-double v6, v6, v17

    if-lez v6, :cond_1bd

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Resume \u00b7 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v11, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v17

    invoke-virtual {v11, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v3

    sub-double v17, v17, v3

    const-wide/high16 v3, 0x404e000000000000L    # 60.0

    div-double v17, v17, v3

    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " min left"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1bf

    :cond_1bd
    const-string v3, "Open saved title"

    :goto_1bf
    const/16 v4, 0xc

    const v6, -0x283c69

    invoke-direct {v0, v3, v4, v6}, Lmod/netmirror/HomeCache;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    const/4 v7, 0x4

    invoke-direct {v0, v7}, Lmod/netmirror/HomeCache;->dp(I)I

    move-result v7

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v7, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_1d8

    :cond_1d5
    const v6, -0x283c69

    :goto_1d8
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Open "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v11, v12, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v3, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda3;

    invoke-direct {v3, v0, v11, v2}, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda3;-><init>(Lmod/netmirror/HomeCache;Lorg/json/JSONObject;Ljava/lang/String;)V

    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x78

    invoke-direct {v0, v4}, Lmod/netmirror/HomeCache;->dp(I)I

    move-result v4

    const/4 v7, -0x2

    invoke-direct {v3, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_209
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v4, v16

    const/4 v3, 0x1

    const/16 v6, 0xa

    const/4 v7, 0x0

    goto/16 :goto_fc

    :cond_213
    move-object/from16 v16, v4

    const v6, -0x283c69

    invoke-virtual {v14, v15}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {v10, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_21e
    add-int/lit8 v9, v9, 0x1

    move v8, v6

    move-object/from16 v4, v16

    const/4 v3, 0x1

    const/16 v5, 0xc

    const/16 v6, 0xa

    const/4 v7, 0x0

    const/4 v13, -0x1

    const/high16 v14, 0x3f800000    # 1.0f

    goto/16 :goto_b5

    :cond_22e
    new-instance v2, Landroid/widget/ProgressBar;

    invoke-direct {v2, v1}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x20

    invoke-direct {v0, v4}, Lmod/netmirror/HomeCache;->dp(I)I

    move-result v5

    invoke-direct {v0, v4}, Lmod/netmirror/HomeCache;->dp(I)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 22
    :cond_245
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x10

    invoke-direct {v0, v3}, Lmod/netmirror/HomeCache;->dp(I)I

    move-result v4

    const/16 v5, 0xa

    invoke-direct {v0, v5}, Lmod/netmirror/HomeCache;->dp(I)I

    move-result v5

    invoke-direct {v0, v3}, Lmod/netmirror/HomeCache;->dp(I)I

    move-result v3

    const/4 v6, 0x0

    invoke-virtual {v2, v4, v5, v3, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v3, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda4;

    invoke-direct {v3, v0}, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda4;-><init>(Lmod/netmirror/HomeCache;)V

    const-string v4, "Downloads"

    invoke-direct {v0, v4, v3}, Lmod/netmirror/HomeCache;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x30

    invoke-direct {v0, v5}, Lmod/netmirror/HomeCache;->dp(I)I

    move-result v7

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v4, v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda5;

    invoke-direct {v3}, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda5;-><init>()V

    const-string v4, "Show page"

    invoke-direct {v0, v4, v3}, Lmod/netmirror/HomeCache;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v3

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setVisibility(I)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v5}, Lmod/netmirror/HomeCache;->dp(I)I

    move-result v5

    invoke-direct {v4, v6, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v4, v0, Lmod/netmirror/HomeCache;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual/range {p1 .. p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iget-object v2, v0, Lmod/netmirror/HomeCache;->page:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v1, Lmod/netmirror/HomeCache;->main:Landroid/os/Handler;

    new-instance v2, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda6;

    invoke-direct {v2, v0, v3}, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda6;-><init>(Lmod/netmirror/HomeCache;Landroid/widget/Button;)V

    const-wide/16 v3, 0x2710

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    sget-object v1, Lmod/netmirror/HomeCache;->main:Landroid/os/Handler;

    new-instance v2, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda7;

    invoke-direct {v2, v0}, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda7;-><init>(Lmod/netmirror/HomeCache;)V

    const-wide/16 v3, 0x3e80

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 23
    return-void
.end method

.method static synthetic access$000(Lmod/netmirror/HomeCache;)Z
    .registers 1

    .line 5
    iget-boolean p0, p0, Lmod/netmirror/HomeCache;->closed:Z

    return p0
.end method

.method static synthetic access$100()Lmod/netmirror/HomeCache;
    .registers 1

    .line 5
    sget-object v0, Lmod/netmirror/HomeCache;->current:Lmod/netmirror/HomeCache;

    return-object v0
.end method

.method static synthetic access$200(Lmod/netmirror/HomeCache;)Landroid/widget/LinearLayout;
    .registers 1

    .line 5
    iget-object p0, p0, Lmod/netmirror/HomeCache;->page:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static bindImage(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V
    .registers 5

    .line 29
    sget-object v0, Lmod/netmirror/HomeCache;->recent:Landroid/util/LruCache;

    invoke-virtual {v0, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_e

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void

    .line 30
    :cond_e
    sget-object v0, Lmod/netmirror/HomeCache;->localImages:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 37
    return-void
.end method

.method private button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;
    .registers 5

    .line 20
    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lmod/netmirror/HomeCache;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    const p1, -0xdbd7cd

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackgroundColor(I)V

    const/16 p1, 0x30

    invoke-direct {p0, p1}, Lmod/netmirror/HomeCache;->dp(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinHeight(I)V

    new-instance p1, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda1;

    invoke-direct {p1, p2}, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method static clear()V
    .registers 2

    .line 39
    const/4 v0, 0x0

    sput-object v0, Lmod/netmirror/HomeCache;->selected:Lorg/json/JSONObject;

    sget-object v1, Lmod/netmirror/HomeCache;->current:Lmod/netmirror/HomeCache;

    if-nez v1, :cond_8

    return-void

    :cond_8
    sget-object v1, Lmod/netmirror/HomeCache;->current:Lmod/netmirror/HomeCache;

    sput-object v0, Lmod/netmirror/HomeCache;->current:Lmod/netmirror/HomeCache;

    const/4 v0, 0x1

    iput-boolean v0, v1, Lmod/netmirror/HomeCache;->closed:Z

    iget-object v0, v1, Lmod/netmirror/HomeCache;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    iget-object v0, v1, Lmod/netmirror/HomeCache;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2f

    iget-object v0, v1, Lmod/netmirror/HomeCache;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, v1, Lmod/netmirror/HomeCache;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_2f
    return-void
.end method

.method private dp(I)I
    .registers 3

    .line 18
    int-to-float p1, p1

    iget-object v0, p0, Lmod/netmirror/HomeCache;->activity:Landroid/app/Activity;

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

.method private static fetch(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 15
    invoke-static {p1}, Lmod/netmirror/HomeCache;->poster(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    :try_start_7
    invoke-static {p0, p1}, Lmod/netmirror/HomeCache;->image(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_24

    sget-object v0, Lmod/netmirror/HomeCache;->fetching:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_17} :catch_25

    if-nez v0, :cond_1a

    goto :goto_24

    :cond_1a
    sget-object v0, Lmod/netmirror/HomeCache;->images:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2, p3}, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda2;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_24
    :goto_24
    return-void

    :catch_25
    move-exception p0

    return-void
.end method

.method static image(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 14
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "home-posters"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    const-string p0, "SHA-256"

    invoke-static {p0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p0

    const-string v1, "UTF-8"

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    array-length v1, p0

    const/4 v2, 0x0

    :goto_25
    if-ge v2, v1, :cond_41

    aget-byte v3, p0, v2

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "%02x"

    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_25

    :cond_41
    new-instance p0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ".jpg"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p0
.end method

.method static synthetic lambda$bindImage$8(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .registers 2

    .line 34
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic lambda$bindImage$9(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V
    .registers 4

    .line 32
    :try_start_0
    invoke-static {p0, p1}, Lmod/netmirror/HomeCache;->image(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 33
    :cond_b
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 34
    if-eqz p0, :cond_26

    sget-object v0, Lmod/netmirror/HomeCache;->recent:Landroid/util/LruCache;

    invoke-virtual {v0, p1, p0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lmod/netmirror/HomeCache;->main:Landroid/os/Handler;

    new-instance v0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda10;

    invoke-direct {v0, p2, p0}, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda10;-><init>(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_24} :catch_25

    goto :goto_26

    .line 35
    :catch_25
    move-exception p0

    :cond_26
    :goto_26
    nop

    .line 36
    return-void
.end method

.method static synthetic lambda$button$2(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 20
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$fetch$0(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12

    .line 15
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0, p1}, Lmod/netmirror/HomeCache;->image(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    const/4 v1, 0x0

    move-object v3, p1

    move v2, v1

    :goto_8
    const/4 v4, 0x4

    const/16 v5, 0xc8

    if-ge v2, v4, :cond_7e

    invoke-static {v3}, Lmod/netmirror/HomeCache;->poster(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_78

    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v4

    check-cast v4, Ljava/net/HttpURLConnection;
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1e} :catch_17e
    .catchall {:try_start_1 .. :try_end_1e} :catchall_16c

    :try_start_1e
    invoke-virtual {v4, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v6, 0x1388

    invoke-virtual {v4, v6}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v6, 0x1b58

    invoke-virtual {v4, v6}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_36

    const-string v6, "User-Agent"

    invoke-virtual {v4, v6, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_36
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_41

    const-string v6, "Referer"

    invoke-virtual {v4, v6, p3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_41
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v6

    const/16 v7, 0x12c

    if-lt v6, v7, :cond_6f

    const/16 v7, 0x190

    if-ge v6, v7, :cond_6f

    const-string v5, "Location"

    invoke-virtual {v4, v5}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_56} :catch_168
    .catchall {:try_start_1e .. :try_end_56} :catchall_164

    if-eqz v5, :cond_69

    :try_start_58
    new-instance v4, Ljava/net/URL;

    new-instance v6, Ljava/net/URL;

    invoke-direct {v6, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v6, v5}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_69
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    :goto_6e
    throw p0
    :try_end_6f
    .catch Ljava/lang/Exception; {:try_start_58 .. :try_end_6f} :catch_17e
    .catchall {:try_start_58 .. :try_end_6f} :catchall_16c

    :cond_6f
    if-ne v6, v5, :cond_72

    goto :goto_7f

    :cond_72
    :try_start_72
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    :cond_77
    :goto_77
    throw p0
    :try_end_78
    .catch Ljava/lang/Exception; {:try_start_72 .. :try_end_78} :catch_168
    .catchall {:try_start_72 .. :try_end_78} :catchall_164

    :cond_78
    :try_start_78
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0}, Ljava/io/IOException;-><init>()V
    :try_end_7d
    .catch Ljava/lang/Exception; {:try_start_78 .. :try_end_7d} :catch_17e
    .catchall {:try_start_78 .. :try_end_7d} :catchall_16c

    goto :goto_6e

    :cond_7e
    move-object v4, v0

    :goto_7f
    if-eqz v4, :cond_15d

    :try_start_81
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p2

    if-ne p2, v5, :cond_15d

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2
    :try_end_8b
    .catch Ljava/lang/Exception; {:try_start_81 .. :try_end_8b} :catch_168
    .catchall {:try_start_81 .. :try_end_8b} :catchall_164

    :try_start_8b
    new-instance p3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p3}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_90
    .catchall {:try_start_8b .. :try_end_90} :catchall_14f

    const/16 v2, 0x2000

    :try_start_92
    new-array v2, v2, [B

    :goto_94
    invoke-virtual {p2, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v5, -0x1

    if-eq v3, v5, :cond_ae

    invoke-virtual {p3, v2, v1, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    invoke-virtual {p3}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    const v5, 0x16e360

    if-gt v3, v5, :cond_a8

    goto :goto_94

    :cond_a8
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    throw p0

    :cond_ae
    invoke-virtual {p3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2
    :try_end_b2
    .catchall {:try_start_92 .. :try_end_b2} :catchall_145

    :try_start_b2
    invoke-virtual {p3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_b5
    .catchall {:try_start_b2 .. :try_end_b5} :catchall_14f

    if-eqz p2, :cond_ba

    :try_start_b7
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    :cond_ba
    new-instance p2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 p3, 0x1

    iput-boolean p3, p2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    array-length v3, v2

    invoke-static {v2, v1, v3, p2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    iput p3, p2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    :goto_c8
    iget p3, p2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v3, p2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    div-int/2addr p3, v3

    const/16 v3, 0x180

    if-gt p3, v3, :cond_13e

    iget p3, p2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iget v3, p2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    div-int/2addr p3, v3

    const/16 v3, 0x240

    if-le p3, v3, :cond_db

    goto :goto_13e

    :cond_db
    iput-boolean v1, p2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    array-length p3, v2

    invoke-static {v2, v1, p3, p2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_137

    new-instance p2, Ljava/io/File;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, ".part"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance p3, Ljava/io/FileOutputStream;

    invoke-direct {p3, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_105
    .catch Ljava/lang/Exception; {:try_start_b7 .. :try_end_105} :catch_168
    .catchall {:try_start_b7 .. :try_end_105} :catchall_164

    :try_start_105
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x50

    invoke-virtual {v0, v1, v2, p3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_10c
    .catchall {:try_start_105 .. :try_end_10c} :catchall_12b

    :try_start_10c
    invoke-virtual {p3}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {p2, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p3

    if-nez p3, :cond_118

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    :cond_118
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    invoke-static {p0}, Lmod/netmirror/HomeCache;->trim(Ljava/io/File;)V
    :try_end_11f
    .catch Ljava/lang/Exception; {:try_start_10c .. :try_end_11f} :catch_168
    .catchall {:try_start_10c .. :try_end_11f} :catchall_164

    if-eqz v4, :cond_124

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_124
    if-eqz v0, :cond_18a

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    goto/16 :goto_18a

    :catchall_12b
    move-exception p0

    :try_start_12c
    invoke-virtual {p3}, Ljava/io/FileOutputStream;->close()V
    :try_end_12f
    .catchall {:try_start_12c .. :try_end_12f} :catchall_131

    goto/16 :goto_77

    :catchall_131
    move-exception p2

    :try_start_132
    invoke-virtual {p0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto/16 :goto_77

    :cond_137
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    goto/16 :goto_77

    :cond_13e
    :goto_13e
    iget p3, p2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    mul-int/lit8 p3, p3, 0x2

    iput p3, p2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
    :try_end_144
    .catch Ljava/lang/Exception; {:try_start_132 .. :try_end_144} :catch_168
    .catchall {:try_start_132 .. :try_end_144} :catchall_164

    goto :goto_c8

    :catchall_145
    move-exception p0

    :try_start_146
    invoke-virtual {p3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_149
    .catchall {:try_start_146 .. :try_end_149} :catchall_14a

    goto :goto_14e

    :catchall_14a
    move-exception p3

    :try_start_14b
    invoke-virtual {p0, p3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_14e
    throw p0
    :try_end_14f
    .catchall {:try_start_14b .. :try_end_14f} :catchall_14f

    :catchall_14f
    move-exception p0

    if-eqz p2, :cond_77

    :try_start_152
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_155
    .catchall {:try_start_152 .. :try_end_155} :catchall_157

    goto/16 :goto_77

    :catchall_157
    move-exception p2

    :try_start_158
    invoke-virtual {p0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto/16 :goto_77

    :cond_15d
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0}, Ljava/io/IOException;-><init>()V
    :try_end_162
    .catch Ljava/lang/Exception; {:try_start_158 .. :try_end_162} :catch_168
    .catchall {:try_start_158 .. :try_end_162} :catchall_164

    goto/16 :goto_77

    :catchall_164
    move-exception p0

    move-object p2, v0

    move-object v0, v4

    goto :goto_16e

    :catch_168
    move-exception p0

    move-object p0, v0

    move-object v0, v4

    goto :goto_180

    :catchall_16c
    move-exception p0

    move-object p2, v0

    :goto_16e
    if-eqz v0, :cond_173

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_173
    if-eqz p2, :cond_178

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    :cond_178
    sget-object p2, Lmod/netmirror/HomeCache;->fetching:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    throw p0

    :catch_17e
    move-exception p0

    move-object p0, v0

    :goto_180
    if-eqz v0, :cond_185

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_185
    if-eqz p0, :cond_18a

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_18a
    :goto_18a
    sget-object p0, Lmod/netmirror/HomeCache;->fetching:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method static synthetic lambda$new$5()V
    .registers 1

    .line 22
    const/4 v0, 0x0

    sput-object v0, Lmod/netmirror/HomeCache;->selected:Lorg/json/JSONObject;

    invoke-static {}, Lmod/netmirror/HomeCache;->clear()V

    return-void
.end method

.method static synthetic lambda$trim$1(Ljava/io/File;Ljava/lang/String;)Z
    .registers 2

    .line 16
    const-string p0, ".jpg"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static name(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 24
    const-string v0, "pv"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "Prime Video"

    goto :goto_23

    :cond_b
    const-string v0, "hs"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string p0, "Hotstar"

    goto :goto_23

    :cond_16
    const-string v0, "dp"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    const-string p0, "Disney+"

    goto :goto_23

    :cond_21
    const-string p0, "Netflix"

    :goto_23
    return-object p0
.end method

.method static pending()Z
    .registers 1

    .line 9
    sget-object v0, Lmod/netmirror/HomeCache;->selected:Lorg/json/JSONObject;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method static poster(Ljava/lang/String;)Z
    .registers 5

    .line 13
    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/net/URI;

    invoke-direct {v1, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v3, 0x800

    if-ge p0, v3, :cond_3f

    const-string p0, "https"

    invoke-virtual {v1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3f

    if-eqz v2, :cond_3f

    const-string p0, "."

    invoke-virtual {v2, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3f

    const-string p0, "[0-9.]+"

    invoke-virtual {v2, p0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_3f

    const-string p0, ".local"

    invoke-virtual {v2, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_3f

    invoke-virtual {v1}, Ljava/net/URI;->getUserInfo()Ljava/lang/String;

    move-result-object p0
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_3c} :catch_40

    if-nez p0, :cond_3f

    const/4 v0, 0x1

    :cond_3f
    return v0

    :catch_40
    move-exception p0

    return v0
.end method

.method static ready(Landroid/app/Activity;Landroid/webkit/WebView;ZZ)V
    .registers 12

    .line 38
    sget-object v1, Lmod/netmirror/HomeCache;->current:Lmod/netmirror/HomeCache;

    if-eqz v1, :cond_31

    iget-object v0, v1, Lmod/netmirror/HomeCache;->activity:Landroid/app/Activity;

    if-ne v0, p0, :cond_31

    iget-boolean p0, v1, Lmod/netmirror/HomeCache;->closed:Z

    if-nez p0, :cond_31

    iget-boolean p0, v1, Lmod/netmirror/HomeCache;->revealing:Z

    if-nez p0, :cond_31

    if-nez p2, :cond_15

    if-nez p3, :cond_15

    goto :goto_31

    :cond_15
    const/4 p0, 0x1

    iput-boolean p0, v1, Lmod/netmirror/HomeCache;->revealing:Z

    const/4 p0, 0x0

    if-eqz p3, :cond_1d

    sput-object p0, Lmod/netmirror/HomeCache;->selected:Lorg/json/JSONObject;

    :cond_1d
    sget-object v2, Lmod/netmirror/HomeCache;->selected:Lorg/json/JSONObject;

    sput-object p0, Lmod/netmirror/HomeCache;->selected:Lorg/json/JSONObject;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    new-instance p0, Lmod/netmirror/HomeCache$2;

    move-object v0, p0

    move v3, p2

    move v4, p3

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lmod/netmirror/HomeCache$2;-><init>(Lmod/netmirror/HomeCache;Lorg/json/JSONObject;ZZLandroid/webkit/WebView;)V

    invoke-virtual {p1, v6, v7, p0}, Landroid/webkit/WebView;->postVisualStateCallback(JLandroid/webkit/WebView$VisualStateCallback;)V

    :cond_31
    :goto_31
    return-void
.end method

.method static safe(Ljava/lang/String;I)Ljava/lang/String;
    .registers 3

    .line 11
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_12

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :goto_12
    return-object p0
.end method

.method static declared-synchronized save(Landroid/content/Context;Lorg/json/JSONObject;)V
    .registers 22

    move-object/from16 v0, p1

    const-class v1, Lmod/netmirror/HomeCache;

    monitor-enter v1

    .line 12
    if-eqz v0, :cond_1e7

    :try_start_7
    const-string v2, "provider"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lmod/netmirror/FriendlyPreferences;->service(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_15

    goto/16 :goto_1e7

    :cond_15
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2
    :try_end_19
    .catchall {:try_start_7 .. :try_end_19} :catchall_21c

    :try_start_19
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "provider"

    const-string v5, "provider"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "saved"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v3

    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    const-string v5, "rows"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    if-eqz v5, :cond_1e3

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_43
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v9

    const/4 v10, 0x5

    invoke-static {v10, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    if-ge v7, v9, :cond_1e1

    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    if-nez v9, :cond_59

    move-object v6, v3

    move-object/from16 v16, v5

    goto/16 :goto_1da

    :cond_59
    new-instance v10, Lorg/json/JSONArray;

    invoke-direct {v10}, Lorg/json/JSONArray;-><init>()V

    const-string v11, "cards"

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    const/16 v12, 0x64

    if-eqz v11, :cond_1a8

    const/4 v13, 0x0

    :goto_69
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v14

    const/16 v15, 0x8

    invoke-static {v15, v14}, Ljava/lang/Math;->min(II)I

    move-result v14

    if-ge v13, v14, :cond_1a8

    invoke-virtual {v11, v13}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    if-eqz v14, :cond_192

    const-string v15, "id"

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_192

    const-string v15, "id"

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v15

    if-le v15, v12, :cond_9e

    move-object v6, v3

    move-object/from16 v18, v4

    move-object/from16 v16, v5

    move-object/from16 v17, v11

    move/from16 v19, v13

    goto/16 :goto_19b

    :cond_9e
    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "id"

    const-string v12, "id"

    invoke-virtual {v14, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v15, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    const-string v12, "title"

    const-string v15, "title"

    move-object/from16 v16, v5

    const-string v5, "Title"

    invoke-virtual {v14, v15, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/16 v15, 0xa0

    invoke-static {v5, v15}, Lmod/netmirror/HomeCache;->safe(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v12, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "poster"

    const-string v12, "poster"

    invoke-virtual {v14, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lmod/netmirror/HomeCache;->poster(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_da

    const-string v12, "poster"

    invoke-virtual {v14, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    goto :goto_dc

    :cond_da
    const-string v12, ""

    :goto_dc
    invoke-virtual {v5, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "resume"

    invoke-virtual {v14, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_164

    const-string v6, "resume"

    const/4 v12, 0x1

    invoke-virtual {v5, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v6

    const-string v12, "provider"

    const-string v15, "provider"

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Lmod/netmirror/FriendlyPreferences;->service(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_104

    const-string v15, "provider"

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    goto :goto_10a

    :cond_104
    const-string v15, "provider"

    invoke-virtual {v0, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    :goto_10a
    invoke-virtual {v6, v12, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    const-string v12, "detailId"

    const-string v15, "detailId"

    move-object/from16 v17, v11

    const-string v11, "id"

    invoke-virtual {v14, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v14, v15, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/16 v15, 0x64

    invoke-static {v11, v15}, Lmod/netmirror/HomeCache;->safe(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v12, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    const-string v11, "position"

    const-string v12, "position"

    move-object v15, v3

    move-object/from16 v18, v4

    invoke-virtual {v14, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v3

    move/from16 v19, v13

    const-wide v12, 0x412e848000000000L    # 1000000.0

    invoke-static {v12, v13, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    const-wide/16 v12, 0x0

    invoke-static {v12, v13, v3, v4}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    invoke-virtual {v6, v11, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "duration"

    const-string v6, "duration"

    invoke-virtual {v14, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v12

    move-object v6, v15

    const-wide v14, 0x412e848000000000L    # 1000000.0

    invoke-static {v14, v15, v12, v13}, Ljava/lang/Math;->min(DD)D

    move-result-wide v11

    const-wide/16 v13, 0x0

    invoke-static {v13, v14, v11, v12}, Ljava/lang/Math;->max(DD)D

    move-result-wide v11

    invoke-virtual {v3, v4, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    goto :goto_16b

    :cond_164
    move-object v6, v3

    move-object/from16 v18, v4

    move-object/from16 v17, v11

    move/from16 v19, v13

    :goto_16b
    invoke-virtual {v10, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v8, v8, 0x1

    const-string v3, "poster"

    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_19b

    const-string v3, "poster"

    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "_agent"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "_referer"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v3, v4, v5}, Lmod/netmirror/HomeCache;->fetch(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_19b

    :cond_192
    move-object v6, v3

    move-object/from16 v18, v4

    move-object/from16 v16, v5

    move-object/from16 v17, v11

    move/from16 v19, v13

    :cond_19b
    :goto_19b
    add-int/lit8 v13, v19, 0x1

    move-object v3, v6

    move-object/from16 v5, v16

    move-object/from16 v11, v17

    move-object/from16 v4, v18

    const/16 v12, 0x64

    goto/16 :goto_69

    :cond_1a8
    move-object v6, v3

    move-object/from16 v18, v4

    move-object/from16 v16, v5

    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_1d8

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "title"

    const-string v5, "title"

    const-string v11, "For you"

    invoke-virtual {v9, v5, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/16 v9, 0x64

    invoke-static {v5, v9}, Lmod/netmirror/HomeCache;->safe(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "cards"

    invoke-virtual {v3, v4, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    move-object/from16 v4, v18

    invoke-virtual {v4, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_1d7
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_1d7} :catch_21a
    .catchall {:try_start_19 .. :try_end_1d7} :catchall_21c

    goto :goto_1da

    :cond_1d8
    move-object/from16 v4, v18

    :goto_1da
    add-int/lit8 v7, v7, 0x1

    move-object v3, v6

    move-object/from16 v5, v16

    goto/16 :goto_43

    :cond_1e1
    move-object v6, v3

    goto :goto_1e5

    :cond_1e3
    move-object v6, v3

    const/4 v8, 0x0

    :goto_1e5
    if-nez v8, :cond_1e9

    :cond_1e7
    :goto_1e7
    monitor-exit v1

    return-void

    :cond_1e9
    :try_start_1e9
    const-string v0, "rows"

    move-object v3, v6

    invoke-virtual {v3, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const v4, 0xea60

    if-le v0, v4, :cond_1fd

    goto :goto_1e7

    :cond_1fd
    const-string v0, "drt-home-cache"

    const/4 v4, 0x0

    invoke-virtual {v2, v0, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "provider"

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_219
    .catch Ljava/lang/Exception; {:try_start_1e9 .. :try_end_219} :catch_21a
    .catchall {:try_start_1e9 .. :try_end_219} :catchall_21c

    goto :goto_1e7

    :catch_21a
    move-exception v0

    goto :goto_1e7

    .line 12
    :catchall_21c
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static show(Landroid/app/Activity;)V
    .registers 2

    .line 17
    instance-of v0, p0, Lmod/netmirror/OfflineActivity;

    if-eqz v0, :cond_5

    return-void

    :cond_5
    sget-object v0, Lmod/netmirror/HomeCache;->current:Lmod/netmirror/HomeCache;

    if-eqz v0, :cond_16

    sget-object v0, Lmod/netmirror/HomeCache;->current:Lmod/netmirror/HomeCache;

    iget-object v0, v0, Lmod/netmirror/HomeCache;->activity:Landroid/app/Activity;

    if-ne v0, p0, :cond_16

    sget-object v0, Lmod/netmirror/HomeCache;->current:Lmod/netmirror/HomeCache;

    iget-boolean v0, v0, Lmod/netmirror/HomeCache;->closed:Z

    if-nez v0, :cond_16

    return-void

    :cond_16
    invoke-static {}, Lmod/netmirror/HomeCache;->clear()V

    const/4 v0, 0x0

    sput-object v0, Lmod/netmirror/HomeCache;->selected:Lorg/json/JSONObject;

    new-instance v0, Lmod/netmirror/HomeCache;

    invoke-direct {v0, p0}, Lmod/netmirror/HomeCache;-><init>(Landroid/app/Activity;)V

    sput-object v0, Lmod/netmirror/HomeCache;->current:Lmod/netmirror/HomeCache;

    return-void
.end method

.method static showing(Landroid/app/Activity;)Z
    .registers 2

    .line 8
    sget-object v0, Lmod/netmirror/HomeCache;->current:Lmod/netmirror/HomeCache;

    if-eqz v0, :cond_12

    sget-object v0, Lmod/netmirror/HomeCache;->current:Lmod/netmirror/HomeCache;

    iget-object v0, v0, Lmod/netmirror/HomeCache;->activity:Landroid/app/Activity;

    if-ne v0, p0, :cond_12

    sget-object p0, Lmod/netmirror/HomeCache;->current:Lmod/netmirror/HomeCache;

    iget-boolean p0, p0, Lmod/netmirror/HomeCache;->closed:Z

    if-nez p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method static snapshot(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 5

    .line 10
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    const-string v1, "drt-home-cache"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "{}"

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    const-string v1, "saved"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v1

    sub-long/2addr p0, v1

    const-wide/32 v1, 0x240c8400

    cmp-long p0, p0, v1

    if-gez p0, :cond_25

    :goto_24
    goto :goto_2b

    :cond_25
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2a} :catch_2c

    goto :goto_24

    :goto_2b
    return-object v0

    :catch_2c
    move-exception p0

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0
.end method

.method private text(Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 6

    .line 19
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lmod/netmirror/HomeCache;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0x12

    invoke-direct {p0, p1}, Lmod/netmirror/HomeCache;->dp(I)I

    move-result p2

    const/16 p3, 0xa

    invoke-direct {p0, p3}, Lmod/netmirror/HomeCache;->dp(I)I

    move-result v1

    invoke-direct {p0, p1}, Lmod/netmirror/HomeCache;->dp(I)I

    move-result p1

    invoke-direct {p0, p3}, Lmod/netmirror/HomeCache;->dp(I)I

    move-result p3

    invoke-virtual {v0, p2, v1, p1, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private static declared-synchronized trim(Ljava/io/File;)V
    .registers 9

    const-class v0, Lmod/netmirror/HomeCache;

    monitor-enter v0

    .line 16
    :try_start_3
    new-instance v1, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda8;

    invoke-direct {v1}, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda8;-><init>()V

    invoke-virtual {p0, v1}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object p0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_47

    if-nez p0, :cond_10

    :cond_e
    monitor-exit v0

    return-void

    :cond_10
    :try_start_10
    new-instance v1, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda9;

    invoke-direct {v1}, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda9;-><init>()V

    invoke-static {v1}, Ljava/util/Comparator;->comparingLong(Ljava/util/function/ToLongFunction;)Ljava/util/Comparator;

    move-result-object v1

    invoke-static {p0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    array-length v1, p0

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    move v5, v2

    :goto_21
    if-ge v5, v1, :cond_2d

    aget-object v6, p0, v5

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v6

    add-long/2addr v3, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_21

    :cond_2d
    array-length v1, p0

    :goto_2e
    if-ge v2, v1, :cond_e

    aget-object v5, p0, v2

    const-wide/32 v6, 0xc00000

    cmp-long v6, v3, v6

    if-lez v6, :cond_44

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v6

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    move-result v5
    :try_end_41
    .catchall {:try_start_10 .. :try_end_41} :catchall_47

    if-eqz v5, :cond_44

    sub-long/2addr v3, v6

    :cond_44
    add-int/lit8 v2, v2, 0x1

    goto :goto_2e

    .line 16
    :catchall_47
    move-exception p0

    monitor-exit v0

    throw p0
.end method


# virtual methods
.method synthetic lambda$new$3$mod-netmirror-HomeCache(Lorg/json/JSONObject;Ljava/lang/String;Landroid/view/View;)V
    .registers 6

    .line 21
    const-string p3, "provider"

    :try_start_2
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    sput-object p1, Lmod/netmirror/HomeCache;->selected:Lorg/json/JSONObject;

    iget-object p1, p0, Lmod/netmirror/HomeCache;->status:Landroid/widget/TextView;

    const-string p2, "Opening selected title when the catalogue is ready\u2026"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_1c} :catch_1d

    goto :goto_1e

    :catch_1d
    move-exception p1

    :goto_1e
    return-void
.end method

.method synthetic lambda$new$4$mod-netmirror-HomeCache()V
    .registers 5

    .line 22
    invoke-static {}, Lmod/netmirror/HomeCache;->clear()V

    iget-object v0, p0, Lmod/netmirror/HomeCache;->activity:Landroid/app/Activity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lmod/netmirror/HomeCache;->activity:Landroid/app/Activity;

    const-class v3, Lmod/netmirror/OfflineActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$new$6$mod-netmirror-HomeCache(Landroid/widget/Button;)V
    .registers 3

    .line 22
    iget-boolean v0, p0, Lmod/netmirror/HomeCache;->closed:Z

    if-nez v0, :cond_8

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    :cond_8
    return-void
.end method

.method synthetic lambda$new$7$mod-netmirror-HomeCache()V
    .registers 3

    .line 22
    iget-boolean v0, p0, Lmod/netmirror/HomeCache;->closed:Z

    if-nez v0, :cond_b

    iget-object v0, p0, Lmod/netmirror/HomeCache;->status:Landroid/widget/TextView;

    const-string v1, "Still updating \u00b7 Downloads remain available"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_b
    return-void
.end method

###### Class mod.netmirror.HomeCache.AnonymousClass1 (mod.netmirror.HomeCache$1)
.class Lmod/netmirror/HomeCache$1;
.super Landroid/util/LruCache;
.source "HomeCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/HomeCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/LruCache<",
        "Ljava/lang/String;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(I)V
    .registers 2

    .line 25
    invoke-direct {p0, p1}, Landroid/util/LruCache;-><init>(I)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic sizeOf(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 25
    check-cast p1, Ljava/lang/String;

    check-cast p2, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1, p2}, Lmod/netmirror/HomeCache$1;->sizeOf(Ljava/lang/String;Landroid/graphics/Bitmap;)I

    move-result p1

    return p1
.end method

.method protected sizeOf(Ljava/lang/String;Landroid/graphics/Bitmap;)I
    .registers 3

    .line 26
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getByteCount()I

    move-result p1

    return p1
.end method

###### Class mod.netmirror.HomeCache.AnonymousClass2 (mod.netmirror.HomeCache$2)
.class Lmod/netmirror/HomeCache$2;
.super Landroid/webkit/WebView$VisualStateCallback;
.source "HomeCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmod/netmirror/HomeCache;->ready(Landroid/app/Activity;Landroid/webkit/WebView;ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Lmod/netmirror/HomeCache;

.field final synthetic val$catalogue:Z

.field final synthetic val$gate:Z

.field final synthetic val$request:Lorg/json/JSONObject;

.field final synthetic val$web:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Lmod/netmirror/HomeCache;Lorg/json/JSONObject;ZZLandroid/webkit/WebView;)V
    .registers 6

    .line 38
    iput-object p1, p0, Lmod/netmirror/HomeCache$2;->val$c:Lmod/netmirror/HomeCache;

    iput-object p2, p0, Lmod/netmirror/HomeCache$2;->val$request:Lorg/json/JSONObject;

    iput-boolean p3, p0, Lmod/netmirror/HomeCache$2;->val$catalogue:Z

    iput-boolean p4, p0, Lmod/netmirror/HomeCache$2;->val$gate:Z

    iput-object p5, p0, Lmod/netmirror/HomeCache$2;->val$web:Landroid/webkit/WebView;

    invoke-direct {p0}, Landroid/webkit/WebView$VisualStateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(J)V
    .registers 5

    .line 38
    iget-object p1, p0, Lmod/netmirror/HomeCache$2;->val$c:Lmod/netmirror/HomeCache;

    invoke-static {p1}, Lmod/netmirror/HomeCache;->access$000(Lmod/netmirror/HomeCache;)Z

    move-result p1

    if-nez p1, :cond_5f

    invoke-static {}, Lmod/netmirror/HomeCache;->access$100()Lmod/netmirror/HomeCache;

    move-result-object p1

    iget-object p2, p0, Lmod/netmirror/HomeCache$2;->val$c:Lmod/netmirror/HomeCache;

    if-eq p1, p2, :cond_11

    goto :goto_5f

    :cond_11
    iget-object p1, p0, Lmod/netmirror/HomeCache$2;->val$c:Lmod/netmirror/HomeCache;

    invoke-static {p1}, Lmod/netmirror/HomeCache;->access$200(Lmod/netmirror/HomeCache;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xa0

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p2, Lmod/netmirror/HomeCache$2$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lmod/netmirror/HomeCache$2$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    iget-object p1, p0, Lmod/netmirror/HomeCache$2;->val$request:Lorg/json/JSONObject;

    if-eqz p1, :cond_5f

    iget-boolean p1, p0, Lmod/netmirror/HomeCache$2;->val$catalogue:Z

    if-eqz p1, :cond_5f

    iget-boolean p1, p0, Lmod/netmirror/HomeCache$2;->val$gate:Z

    if-nez p1, :cond_5f

    iget-object p1, p0, Lmod/netmirror/HomeCache$2;->val$web:Landroid/webkit/WebView;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "window.nmFriendly?.openCached("

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, p0, Lmod/netmirror/HomeCache$2;->val$request:Lorg/json/JSONObject;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ")"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_5f
    :goto_5f
    return-void
.end method

###### Class mod.netmirror.HomeCache$2$$ExternalSyntheticLambda0 (mod.netmirror.HomeCache$2$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/HomeCache$2$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    invoke-static {}, Lmod/netmirror/HomeCache;->clear()V

    return-void
.end method

###### Class mod.netmirror.HomeCache$$ExternalSyntheticLambda0 (mod.netmirror.HomeCache$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/HomeCache$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/widget/ImageView;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda0;->f$2:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda0;->f$2:Landroid/widget/ImageView;

    invoke-static {v0, v1, v2}, Lmod/netmirror/HomeCache;->lambda$bindImage$9(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    return-void
.end method

###### Class mod.netmirror.HomeCache$$ExternalSyntheticLambda1 (mod.netmirror.HomeCache$$ExternalSyntheticLambda1)
.class public final synthetic Lmod/netmirror/HomeCache$$ExternalSyntheticLambda1;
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

    iput-object p1, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Runnable;

    invoke-static {v0, p1}, Lmod/netmirror/HomeCache;->lambda$button$2(Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method

###### Class mod.netmirror.HomeCache$$ExternalSyntheticLambda10 (mod.netmirror.HomeCache$$ExternalSyntheticLambda10)
.class public final synthetic Lmod/netmirror/HomeCache$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/ImageView;

.field public final synthetic f$1:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda10;->f$0:Landroid/widget/ImageView;

    iput-object p2, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda10;->f$1:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda10;->f$0:Landroid/widget/ImageView;

    iget-object v1, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda10;->f$1:Landroid/graphics/Bitmap;

    invoke-static {v0, v1}, Lmod/netmirror/HomeCache;->lambda$bindImage$8(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    return-void
.end method

###### Class mod.netmirror.HomeCache$$ExternalSyntheticLambda2 (mod.netmirror.HomeCache$$ExternalSyntheticLambda2)
.class public final synthetic Lmod/netmirror/HomeCache$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda2;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda2;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lmod/netmirror/HomeCache;->lambda$fetch$0(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class mod.netmirror.HomeCache$$ExternalSyntheticLambda3 (mod.netmirror.HomeCache$$ExternalSyntheticLambda3)
.class public final synthetic Lmod/netmirror/HomeCache$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/HomeCache;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/HomeCache;Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda3;->f$0:Lmod/netmirror/HomeCache;

    iput-object p2, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda3;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda3;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda3;->f$0:Lmod/netmirror/HomeCache;

    iget-object v1, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda3;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda3;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Lmod/netmirror/HomeCache;->lambda$new$3$mod-netmirror-HomeCache(Lorg/json/JSONObject;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

###### Class mod.netmirror.HomeCache$$ExternalSyntheticLambda4 (mod.netmirror.HomeCache$$ExternalSyntheticLambda4)
.class public final synthetic Lmod/netmirror/HomeCache$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/HomeCache;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/HomeCache;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda4;->f$0:Lmod/netmirror/HomeCache;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda4;->f$0:Lmod/netmirror/HomeCache;

    invoke-virtual {v0}, Lmod/netmirror/HomeCache;->lambda$new$4$mod-netmirror-HomeCache()V

    return-void
.end method

###### Class mod.netmirror.HomeCache$$ExternalSyntheticLambda5 (mod.netmirror.HomeCache$$ExternalSyntheticLambda5)
.class public final synthetic Lmod/netmirror/HomeCache$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    invoke-static {}, Lmod/netmirror/HomeCache;->lambda$new$5()V

    return-void
.end method

###### Class mod.netmirror.HomeCache$$ExternalSyntheticLambda6 (mod.netmirror.HomeCache$$ExternalSyntheticLambda6)
.class public final synthetic Lmod/netmirror/HomeCache$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/HomeCache;

.field public final synthetic f$1:Landroid/widget/Button;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/HomeCache;Landroid/widget/Button;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda6;->f$0:Lmod/netmirror/HomeCache;

    iput-object p2, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda6;->f$1:Landroid/widget/Button;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda6;->f$0:Lmod/netmirror/HomeCache;

    iget-object v1, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda6;->f$1:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Lmod/netmirror/HomeCache;->lambda$new$6$mod-netmirror-HomeCache(Landroid/widget/Button;)V

    return-void
.end method

###### Class mod.netmirror.HomeCache$$ExternalSyntheticLambda7 (mod.netmirror.HomeCache$$ExternalSyntheticLambda7)
.class public final synthetic Lmod/netmirror/HomeCache$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/HomeCache;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/HomeCache;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda7;->f$0:Lmod/netmirror/HomeCache;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/HomeCache$$ExternalSyntheticLambda7;->f$0:Lmod/netmirror/HomeCache;

    invoke-virtual {v0}, Lmod/netmirror/HomeCache;->lambda$new$7$mod-netmirror-HomeCache()V

    return-void
.end method

###### Class mod.netmirror.HomeCache$$ExternalSyntheticLambda8 (mod.netmirror.HomeCache$$ExternalSyntheticLambda8)
.class public final synthetic Lmod/netmirror/HomeCache$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/io/FilenameFilter;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/io/File;Ljava/lang/String;)Z
    .registers 3

    .line 0
    invoke-static {p1, p2}, Lmod/netmirror/HomeCache;->lambda$trim$1(Ljava/io/File;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

###### Class mod.netmirror.HomeCache$$ExternalSyntheticLambda9 (mod.netmirror.HomeCache$$ExternalSyntheticLambda9)
.class public final synthetic Lmod/netmirror/HomeCache$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/ToLongFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsLong(Ljava/lang/Object;)J
    .registers 4

    .line 0
    check-cast p1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    return-wide v0
.end method
