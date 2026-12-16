###### Class mod.netmirror.OfflinePlayer (mod.netmirror.OfflinePlayer)
.class public final Lmod/netmirror/OfflinePlayer;
.super Landroid/widget/FrameLayout;
.source "OfflinePlayer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmod/netmirror/OfflinePlayer$Listener;,
        Lmod/netmirror/OfflinePlayer$Icon;
    }
.end annotation


# instance fields
.field private activeBadges:Landroid/widget/TextView;

.field private final activity:Landroid/app/Activity;

.field private badgeSignature:Ljava/lang/String;

.field private cancelledNext:Z

.field private captionTrack:I

.field private captions:Landroid/widget/TextView;

.field private final clearHud:Ljava/lang/Runnable;

.field private controls:Landroid/widget/FrameLayout;

.field private countdown:Landroid/widget/TextView;

.field private desiredPlay:Z

.field private downloadAudio:Ljava/lang/String;

.field private downloadQuality:Ljava/lang/String;

.field private final elapsed:Landroid/widget/TextView;

.field private embeddedIntro:Lorg/json/JSONObject;

.field private episodeActions:Landroid/widget/LinearLayout;

.field private episodeBar:Landroid/widget/LinearLayout;

.field private fill:Z

.field private finished:Z

.field private frameRequest:Ljava/lang/Runnable;

.field private final frames:Ljava/util/concurrent/ExecutorService;

.field private generation:I

.field private final handler:Landroid/os/Handler;

.field private final hide:Ljava/lang/Runnable;

.field private hud:Landroid/widget/TextView;

.field private inPip:Z

.field private initialPosition:I

.field private introSeason:Ljava/lang/String;

.field private introTitle:Ljava/lang/String;

.field private languageAvailable:Z

.field private final listener:Lmod/netmirror/OfflinePlayer$Listener;

.field private locked:Z

.field private media:Landroid/media/MediaPlayer;

.field private nextEpisodeAction:Ljava/lang/Runnable;

.field private nextName:Ljava/lang/String;

.field private nightShade:Landroid/view/View;

.field private final originalBrightness:F

.field private preferredAudio:Ljava/lang/String;

.field private preferredLanguage:Ljava/lang/String;

.field private prepared:Z

.field private previewUri:Landroid/net/Uri;

.field private primary:Landroid/widget/LinearLayout;

.field private provider:Ljava/lang/String;

.field private released:Z

.field private final remaining:Landroid/widget/TextView;

.field private final seek:Landroid/widget/SeekBar;

.field private seekTime:Landroid/widget/TextView;

.field private seeking:Z

.field private skipIntro:Landroid/widget/Button;

.field private sleepAt:J

.field private speed:F

.field private still:Landroid/widget/ImageView;

.field private final toolbar:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/widget/Button;",
            ">;"
        }
    .end annotation
.end field

.field private toolbarSignature:Ljava/lang/String;

.field private final transport:Lmod/netmirror/OfflinePlayer$Icon;

.field private final unlock:Landroid/widget/Button;

.field private upNext:Landroid/widget/LinearLayout;

.field private final update:Ljava/lang/Runnable;

.field private final video:Landroid/widget/VideoView;


# direct methods
.method public static synthetic $r8$lambda$8BPEY4xS0B6Vj465V4PG3tV3i5Q(Lmod/netmirror/OfflinePlayer;)V
    .registers 1

    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->applySize()V

    return-void
.end method

.method public static synthetic $r8$lambda$S6QCHtGUDkD1IFMUGi_kdl_sP0A(Lmod/netmirror/OfflinePlayer;)V
    .registers 1

    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->optionsMenu()V

    return-void
.end method

.method public static synthetic $r8$lambda$T9BRg1Tnx2QBOghR_jTmWV-TAlA(Lmod/netmirror/OfflinePlayer;)V
    .registers 1

    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->introMenu()V

    return-void
.end method

.method public static synthetic $r8$lambda$o0EYmynckd2LqKuriNHh7-M2MO0(Lmod/netmirror/OfflinePlayer;)V
    .registers 1

    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->toggle()V

    return-void
.end method

.method public static synthetic $r8$lambda$qgZc5VwZG3k3NGri8sBfFEKsv5c(Lmod/netmirror/OfflinePlayer;)V
    .registers 1

    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->applyCaptionStyle()V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;Landroid/net/Uri;IZLmod/netmirror/OfflinePlayer$Listener;)V
    .registers 23

    .line 23
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move/from16 v3, p5

    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 17
    new-instance v4, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v4, v0, Lmod/netmirror/OfflinePlayer;->handler:Landroid/os/Handler;

    .line 18
    const-string v4, ""

    iput-object v4, v0, Lmod/netmirror/OfflinePlayer;->introTitle:Ljava/lang/String;

    iput-object v4, v0, Lmod/netmirror/OfflinePlayer;->introSeason:Ljava/lang/String;

    .line 19
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v5, v0, Lmod/netmirror/OfflinePlayer;->toolbar:Ljava/util/Map;

    iput-object v4, v0, Lmod/netmirror/OfflinePlayer;->toolbarSignature:Ljava/lang/String;

    iput-object v4, v0, Lmod/netmirror/OfflinePlayer;->badgeSignature:Ljava/lang/String;

    const-string v5, "Original file"

    iput-object v5, v0, Lmod/netmirror/OfflinePlayer;->downloadQuality:Ljava/lang/String;

    iput-object v4, v0, Lmod/netmirror/OfflinePlayer;->downloadAudio:Ljava/lang/String;

    const-string v5, "nf"

    iput-object v5, v0, Lmod/netmirror/OfflinePlayer;->provider:Ljava/lang/String;

    const/4 v5, -0x1

    iput v5, v0, Lmod/netmirror/OfflinePlayer;->captionTrack:I

    .line 20
    iput-object v4, v0, Lmod/netmirror/OfflinePlayer;->preferredLanguage:Ljava/lang/String;

    iput-object v4, v0, Lmod/netmirror/OfflinePlayer;->preferredAudio:Ljava/lang/String;

    const/high16 v6, 0x3f800000    # 1.0f

    iput v6, v0, Lmod/netmirror/OfflinePlayer;->speed:F

    .line 21
    new-instance v7, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda1;

    invoke-direct {v7, v0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda1;-><init>(Lmod/netmirror/OfflinePlayer;)V

    iput-object v7, v0, Lmod/netmirror/OfflinePlayer;->hide:Ljava/lang/Runnable;

    .line 22
    new-instance v7, Lmod/netmirror/OfflinePlayer$1;

    invoke-direct {v7, v0}, Lmod/netmirror/OfflinePlayer$1;-><init>(Lmod/netmirror/OfflinePlayer;)V

    iput-object v7, v0, Lmod/netmirror/OfflinePlayer;->update:Ljava/lang/Runnable;

    .line 77
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v7

    iput-object v7, v0, Lmod/netmirror/OfflinePlayer;->frames:Ljava/util/concurrent/ExecutorService;

    .line 134
    new-instance v7, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda6;

    invoke-direct {v7, v0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda6;-><init>(Lmod/netmirror/OfflinePlayer;)V

    iput-object v7, v0, Lmod/netmirror/OfflinePlayer;->clearHud:Ljava/lang/Runnable;

    .line 23
    iput-object v1, v0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    move-object/from16 v7, p6

    iput-object v7, v0, Lmod/netmirror/OfflinePlayer;->listener:Lmod/netmirror/OfflinePlayer$Listener;

    const/4 v7, 0x0

    move/from16 v8, p4

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    iput v8, v0, Lmod/netmirror/OfflinePlayer;->initialPosition:I

    iput-boolean v3, v0, Lmod/netmirror/OfflinePlayer;->desiredPlay:Z

    invoke-virtual/range {p1 .. p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v8

    invoke-virtual {v8}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v8

    iget v8, v8, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    iput v8, v0, Lmod/netmirror/OfflinePlayer;->originalBrightness:F

    const/high16 v8, -0x1000000

    invoke-virtual {v0, v8}, Lmod/netmirror/OfflinePlayer;->setBackgroundColor(I)V

    .line 24
    new-instance v9, Landroid/widget/VideoView;

    invoke-direct {v9, v1}, Landroid/widget/VideoView;-><init>(Landroid/content/Context;)V

    iput-object v9, v0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    iget-object v9, v0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v11, 0x11

    invoke-direct {v10, v5, v5, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v9, v10}, Lmod/netmirror/OfflinePlayer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 25
    new-instance v9, Landroid/view/View;

    invoke-direct {v9, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v9, v0, Lmod/netmirror/OfflinePlayer;->nightShade:Landroid/view/View;

    iget-object v9, v0, Lmod/netmirror/OfflinePlayer;->nightShade:Landroid/view/View;

    invoke-virtual {v9, v8}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v9, v0, Lmod/netmirror/OfflinePlayer;->nightShade:Landroid/view/View;

    invoke-static/range {p1 .. p1}, Lmod/netmirror/NightDim;->level(Landroid/content/Context;)I

    move-result v10

    int-to-float v10, v10

    const/high16 v12, 0x42c80000    # 100.0f

    div-float/2addr v10, v12

    invoke-virtual {v9, v10}, Landroid/view/View;->setAlpha(F)V

    iget-object v9, v0, Lmod/netmirror/OfflinePlayer;->nightShade:Landroid/view/View;

    invoke-virtual {v9, v7}, Landroid/view/View;->setClickable(Z)V

    iget-object v9, v0, Lmod/netmirror/OfflinePlayer;->nightShade:Landroid/view/View;

    invoke-virtual {v9, v7}, Landroid/view/View;->setFocusable(Z)V

    iget-object v9, v0, Lmod/netmirror/OfflinePlayer;->nightShade:Landroid/view/View;

    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v9, v10}, Lmod/netmirror/OfflinePlayer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 26
    new-instance v9, Landroid/view/View;

    invoke-direct {v9, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v9, v10}, Lmod/netmirror/OfflinePlayer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {v0, v9}, Lmod/netmirror/OfflinePlayer;->wireGestures(Landroid/view/View;)V

    .line 27
    const/16 v9, 0x16

    invoke-direct {v0, v4, v9}, Lmod/netmirror/OfflinePlayer;->label(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lmod/netmirror/OfflinePlayer;->captions:Landroid/widget/TextView;

    iget-object v9, v0, Lmod/netmirror/OfflinePlayer;->captions:Landroid/widget/TextView;

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v9, v0, Lmod/netmirror/OfflinePlayer;->captions:Landroid/widget/TextView;

    const/16 v10, 0x8

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setVisibility(I)V

    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v12, -0x2

    const/16 v13, 0x51

    invoke-direct {v9, v12, v12, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/16 v14, 0x18

    invoke-direct {v0, v14}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v15

    invoke-direct {v0, v14}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v8

    const/16 v13, 0x69

    invoke-direct {v0, v13}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v13

    invoke-virtual {v9, v15, v7, v8, v13}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    iget-object v8, v0, Lmod/netmirror/OfflinePlayer;->captions:Landroid/widget/TextView;

    invoke-virtual {v0, v8, v9}, Lmod/netmirror/OfflinePlayer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 28
    new-instance v8, Landroid/widget/FrameLayout;

    invoke-direct {v8, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Lmod/netmirror/OfflinePlayer;->controls:Landroid/widget/FrameLayout;

    iget-object v8, v0, Lmod/netmirror/OfflinePlayer;->controls:Landroid/widget/FrameLayout;

    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    sget-object v13, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v15, 0x8000000

    const/high16 v12, -0x31000000

    const/high16 v14, -0x48000000

    filled-new-array {v14, v15, v12}, [I

    move-result-object v12

    invoke-direct {v9, v13, v12}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v8, v9}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v8, v0, Lmod/netmirror/OfflinePlayer;->controls:Landroid/widget/FrameLayout;

    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v9, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v8, v9}, Lmod/netmirror/OfflinePlayer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 29
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v9, 0x10

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-direct {v0, v10}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v12

    const/16 v13, 0xc

    invoke-direct {v0, v13}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v14

    invoke-virtual {v8, v12, v7, v14, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v12, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda7;

    invoke-direct {v12, v0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda7;-><init>(Lmod/netmirror/OfflinePlayer;)V

    const-string v14, "back"

    const-string v15, "Back to downloads"

    invoke-direct {v0, v14, v15, v12}, Lmod/netmirror/OfflinePlayer;->icon(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Lmod/netmirror/OfflinePlayer$Icon;

    move-result-object v12

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v15, 0x30

    invoke-direct {v0, v15}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v10

    invoke-direct {v0, v15}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v13

    invoke-direct {v14, v10, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v12, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v12, 0x1

    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v13, 0xf

    move-object/from16 v14, p2

    invoke-direct {v0, v14, v13}, Lmod/netmirror/OfflinePlayer;->label(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v14

    invoke-virtual {v14, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v14, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v10, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v13, 0xb

    invoke-direct {v0, v4, v13}, Lmod/netmirror/OfflinePlayer;->label(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v13

    iput-object v13, v0, Lmod/netmirror/OfflinePlayer;->activeBadges:Landroid/widget/TextView;

    iget-object v13, v0, Lmod/netmirror/OfflinePlayer;->activeBadges:Landroid/widget/TextView;

    const v14, -0x1f3973

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v13, v0, Lmod/netmirror/OfflinePlayer;->activeBadges:Landroid/widget/TextView;

    invoke-virtual {v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v14, 0x38

    invoke-direct {v0, v14}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v14

    invoke-direct {v13, v7, v14, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v10, v0, Lmod/netmirror/OfflinePlayer;->primary:Landroid/widget/LinearLayout;

    iget-object v10, v0, Lmod/netmirror/OfflinePlayer;->primary:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v10, v0, Lmod/netmirror/OfflinePlayer;->primary:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v13, 0x40

    invoke-direct {v0, v13}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v13

    invoke-direct {v10, v5, v13, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    iget-object v13, v0, Lmod/netmirror/OfflinePlayer;->controls:Landroid/widget/FrameLayout;

    invoke-virtual {v13, v8, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 31
    new-instance v8, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda8;

    invoke-direct {v8, v0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda8;-><init>(Lmod/netmirror/OfflinePlayer;)V

    const-string v10, "play"

    const-string v13, "Play"

    invoke-direct {v0, v10, v13, v8}, Lmod/netmirror/OfflinePlayer;->icon(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Lmod/netmirror/OfflinePlayer$Icon;

    move-result-object v8

    iput-object v8, v0, Lmod/netmirror/OfflinePlayer;->transport:Lmod/netmirror/OfflinePlayer$Icon;

    .line 32
    iget-object v8, v0, Lmod/netmirror/OfflinePlayer;->controls:Landroid/widget/FrameLayout;

    iget-object v10, v0, Lmod/netmirror/OfflinePlayer;->transport:Lmod/netmirror/OfflinePlayer$Icon;

    new-instance v13, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v14, 0x48

    invoke-direct {v0, v14}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v5

    invoke-direct {v0, v14}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v14

    invoke-direct {v13, v5, v14, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v8, v10, v13}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 33
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v8, 0x18

    invoke-direct {v0, v8}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v10

    invoke-direct {v0, v8}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v12

    const/16 v8, 0xa

    invoke-direct {v0, v8}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v8

    invoke-virtual {v5, v10, v7, v12, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-string v10, "0:00"

    const/16 v12, 0xc

    invoke-direct {v0, v10, v12}, Lmod/netmirror/OfflinePlayer;->label(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v10

    iput-object v10, v0, Lmod/netmirror/OfflinePlayer;->elapsed:Landroid/widget/TextView;

    const-string v10, "\u22120:00"

    invoke-direct {v0, v10, v12}, Lmod/netmirror/OfflinePlayer;->label(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v10

    iput-object v10, v0, Lmod/netmirror/OfflinePlayer;->remaining:Landroid/widget/TextView;

    iget-object v10, v0, Lmod/netmirror/OfflinePlayer;->elapsed:Landroid/widget/TextView;

    invoke-direct {v0, v15}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v12

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setMinWidth(I)V

    iget-object v10, v0, Lmod/netmirror/OfflinePlayer;->remaining:Landroid/widget/TextView;

    const/16 v12, 0x37

    invoke-direct {v0, v12}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v12

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setMinWidth(I)V

    iget-object v10, v0, Lmod/netmirror/OfflinePlayer;->remaining:Landroid/widget/TextView;

    const/16 v12, 0x15

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v10, Landroid/widget/SeekBar;

    invoke-direct {v10, v1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    iput-object v10, v0, Lmod/netmirror/OfflinePlayer;->seek:Landroid/widget/SeekBar;

    iget-object v10, v0, Lmod/netmirror/OfflinePlayer;->seek:Landroid/widget/SeekBar;

    const/16 v12, 0x3e8

    invoke-virtual {v10, v12}, Landroid/widget/SeekBar;->setMax(I)V

    iget-object v10, v0, Lmod/netmirror/OfflinePlayer;->seek:Landroid/widget/SeekBar;

    const v12, -0x1af6ec

    invoke-static {v12}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v13

    invoke-virtual {v10, v13}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    iget-object v10, v0, Lmod/netmirror/OfflinePlayer;->seek:Landroid/widget/SeekBar;

    invoke-static {v12}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    iget-object v10, v0, Lmod/netmirror/OfflinePlayer;->seek:Landroid/widget/SeekBar;

    const v12, -0x949490

    invoke-static {v12}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/SeekBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    iget-object v10, v0, Lmod/netmirror/OfflinePlayer;->seek:Landroid/widget/SeekBar;

    const-string v12, "Playback position"

    invoke-virtual {v10, v12}, Landroid/widget/SeekBar;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v10, v0, Lmod/netmirror/OfflinePlayer;->elapsed:Landroid/widget/TextView;

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x28

    invoke-direct {v0, v13}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v14

    const/4 v15, -0x2

    invoke-direct {v12, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v10, v0, Lmod/netmirror/OfflinePlayer;->seek:Landroid/widget/SeekBar;

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v13}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v14

    invoke-direct {v12, v7, v14, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v10, v0, Lmod/netmirror/OfflinePlayer;->remaining:Landroid/widget/TextView;

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v13}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v13

    invoke-direct {v12, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 34
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Lmod/netmirror/OfflinePlayer;->episodeActions:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v10, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda9;

    invoke-direct {v10, v0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda9;-><init>(Lmod/netmirror/OfflinePlayer;)V

    const-string v12, "Playback"

    invoke-direct {v0, v12, v10}, Lmod/netmirror/OfflinePlayer;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v10, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda10;

    invoke-direct {v10, v0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda10;-><init>(Lmod/netmirror/OfflinePlayer;)V

    const-string v12, "Cast"

    invoke-direct {v0, v12, v10}, Lmod/netmirror/OfflinePlayer;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v10, v0, Lmod/netmirror/OfflinePlayer;->episodeBar:Landroid/widget/LinearLayout;

    iget-object v10, v0, Lmod/netmirror/OfflinePlayer;->episodeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 35
    iget-object v9, v0, Lmod/netmirror/OfflinePlayer;->episodeBar:Landroid/widget/LinearLayout;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v12, 0x2c

    invoke-direct {v0, v12}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v13

    invoke-direct {v10, v7, v13, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 36
    iget-object v6, v0, Lmod/netmirror/OfflinePlayer;->episodeBar:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v12}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v9

    const/4 v10, -0x1

    invoke-direct {v8, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v6, v0, Lmod/netmirror/OfflinePlayer;->controls:Landroid/widget/FrameLayout;

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v9, 0x50

    const/4 v12, -0x2

    invoke-direct {v8, v10, v12, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v6, v5, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct/range {p0 .. p0}, Lmod/netmirror/OfflinePlayer;->refreshToolbar()V

    .line 37
    iput-object v2, v0, Lmod/netmirror/OfflinePlayer;->previewUri:Landroid/net/Uri;

    .line 38
    const/16 v5, 0xd

    invoke-direct {v0, v4, v5}, Lmod/netmirror/OfflinePlayer;->label(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lmod/netmirror/OfflinePlayer;->seekTime:Landroid/widget/TextView;

    iget-object v5, v0, Lmod/netmirror/OfflinePlayer;->seekTime:Landroid/widget/TextView;

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v5, v0, Lmod/netmirror/OfflinePlayer;->seekTime:Landroid/widget/TextView;

    invoke-direct/range {p0 .. p0}, Lmod/netmirror/OfflinePlayer;->pane()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v5, v0, Lmod/netmirror/OfflinePlayer;->seekTime:Landroid/widget/TextView;

    const/16 v6, 0x8

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 39
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v6, 0x5c

    invoke-direct {v0, v6}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v6

    const/16 v8, 0x22

    invoke-direct {v0, v8}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v8

    const/16 v9, 0x51

    invoke-direct {v5, v6, v8, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/16 v6, 0x62

    invoke-direct {v0, v6}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v6

    iput v6, v5, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object v6, v0, Lmod/netmirror/OfflinePlayer;->controls:Landroid/widget/FrameLayout;

    iget-object v8, v0, Lmod/netmirror/OfflinePlayer;->seekTime:Landroid/widget/TextView;

    invoke-virtual {v6, v8, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 40
    new-instance v5, Landroid/widget/ImageView;

    invoke-direct {v5, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lmod/netmirror/OfflinePlayer;->still:Landroid/widget/ImageView;

    iget-object v1, v0, Lmod/netmirror/OfflinePlayer;->still:Landroid/widget/ImageView;

    const/16 v5, 0x8

    invoke-virtual {v1, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v5, 0x90

    invoke-direct {v0, v5}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v5

    const/16 v6, 0x51

    invoke-direct {v0, v6}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v8

    invoke-direct {v1, v5, v8, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/16 v5, 0x86

    invoke-direct {v0, v5}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v5

    iput v5, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object v5, v0, Lmod/netmirror/OfflinePlayer;->controls:Landroid/widget/FrameLayout;

    iget-object v6, v0, Lmod/netmirror/OfflinePlayer;->still:Landroid/widget/ImageView;

    invoke-virtual {v5, v6, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 41
    iget-object v1, v0, Lmod/netmirror/OfflinePlayer;->transport:Lmod/netmirror/OfflinePlayer$Icon;

    invoke-direct/range {p0 .. p0}, Lmod/netmirror/OfflinePlayer;->pane()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v1, v5}, Lmod/netmirror/OfflinePlayer$Icon;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 42
    iget-object v1, v0, Lmod/netmirror/OfflinePlayer;->seek:Landroid/widget/SeekBar;

    new-instance v5, Lmod/netmirror/OfflinePlayer$2;

    invoke-direct {v5, v0}, Lmod/netmirror/OfflinePlayer$2;-><init>(Lmod/netmirror/OfflinePlayer;)V

    invoke-virtual {v1, v5}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 43
    const/16 v1, 0xf

    invoke-direct {v0, v4, v1}, Lmod/netmirror/OfflinePlayer;->label(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lmod/netmirror/OfflinePlayer;->hud:Landroid/widget/TextView;

    iget-object v1, v0, Lmod/netmirror/OfflinePlayer;->hud:Landroid/widget/TextView;

    invoke-virtual {v1, v11}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v1, v0, Lmod/netmirror/OfflinePlayer;->hud:Landroid/widget/TextView;

    const v4, -0x3fdfdfe0

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setBackgroundColor(I)V

    iget-object v1, v0, Lmod/netmirror/OfflinePlayer;->hud:Landroid/widget/TextView;

    const/16 v4, 0x8

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v4, 0xc8

    invoke-direct {v0, v4}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v4

    const/16 v5, 0x30

    invoke-direct {v0, v5}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v6

    const/16 v5, 0x31

    invoke-direct {v1, v4, v6, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/16 v4, 0x3e

    invoke-direct {v0, v4}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v4

    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget-object v4, v0, Lmod/netmirror/OfflinePlayer;->hud:Landroid/widget/TextView;

    invoke-virtual {v0, v4, v1}, Lmod/netmirror/OfflinePlayer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 44
    new-instance v1, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda11;

    invoke-direct {v1, v0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda11;-><init>(Lmod/netmirror/OfflinePlayer;)V

    const-string v4, "Skip Intro"

    invoke-direct {v0, v4, v1}, Lmod/netmirror/OfflinePlayer;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v1

    iput-object v1, v0, Lmod/netmirror/OfflinePlayer;->skipIntro:Landroid/widget/Button;

    iget-object v1, v0, Lmod/netmirror/OfflinePlayer;->skipIntro:Landroid/widget/Button;

    const v4, -0x111112

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setBackgroundColor(I)V

    iget-object v1, v0, Lmod/netmirror/OfflinePlayer;->skipIntro:Landroid/widget/Button;

    const/high16 v4, -0x1000000

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setTextColor(I)V

    iget-object v1, v0, Lmod/netmirror/OfflinePlayer;->skipIntro:Landroid/widget/Button;

    const/16 v4, 0x8

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setVisibility(I)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v4, 0x2e

    invoke-direct {v0, v4}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v4

    const/16 v5, 0x55

    const/4 v6, -0x2

    invoke-direct {v1, v6, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/16 v4, 0x18

    invoke-direct {v0, v4}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v5

    invoke-direct {v0, v4}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v6

    const/16 v4, 0x7a

    invoke-direct {v0, v4}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v4

    invoke-virtual {v1, v5, v7, v6, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    iget-object v4, v0, Lmod/netmirror/OfflinePlayer;->skipIntro:Landroid/widget/Button;

    invoke-virtual {v0, v4, v1}, Lmod/netmirror/OfflinePlayer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 45
    new-instance v1, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda12;

    invoke-direct {v1, v0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda12;-><init>(Lmod/netmirror/OfflinePlayer;)V

    const-string v4, "Unlock"

    invoke-direct {v0, v4, v1}, Lmod/netmirror/OfflinePlayer;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v1

    iput-object v1, v0, Lmod/netmirror/OfflinePlayer;->unlock:Landroid/widget/Button;

    iget-object v1, v0, Lmod/netmirror/OfflinePlayer;->unlock:Landroid/widget/Button;

    const/16 v4, 0x8

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setVisibility(I)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v4, 0x30

    invoke-direct {v0, v4}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v4

    const/16 v5, 0x53

    const/4 v6, -0x2

    invoke-direct {v1, v6, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/16 v4, 0x18

    invoke-direct {v0, v4}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v5

    invoke-direct {v0, v4}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v4

    invoke-virtual {v1, v5, v7, v7, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    iget-object v4, v0, Lmod/netmirror/OfflinePlayer;->unlock:Landroid/widget/Button;

    invoke-virtual {v0, v4, v1}, Lmod/netmirror/OfflinePlayer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 46
    new-instance v1, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda13;

    invoke-direct {v1, v0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda13;-><init>(Lmod/netmirror/OfflinePlayer;)V

    invoke-virtual {v0, v1}, Lmod/netmirror/OfflinePlayer;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 47
    iget-object v1, v0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    new-instance v4, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda14;

    invoke-direct {v4, v0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda14;-><init>(Lmod/netmirror/OfflinePlayer;)V

    invoke-virtual {v1, v4}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 48
    iget-object v1, v0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    new-instance v4, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda2;

    invoke-direct {v4, v0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda2;-><init>(Lmod/netmirror/OfflinePlayer;)V

    invoke-virtual {v1, v4}, Landroid/widget/VideoView;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 49
    iget-object v1, v0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    new-instance v4, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda3;

    invoke-direct {v4, v0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda3;-><init>(Lmod/netmirror/OfflinePlayer;)V

    invoke-virtual {v1, v4}, Landroid/widget/VideoView;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 50
    iget-object v1, v0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    new-instance v4, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda4;

    invoke-direct {v4, v0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda4;-><init>(Lmod/netmirror/OfflinePlayer;)V

    invoke-virtual {v1, v4}, Landroid/widget/VideoView;->setOnInfoListener(Landroid/media/MediaPlayer$OnInfoListener;)V

    .line 56
    iget-object v1, v0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    invoke-virtual {v1, v2}, Landroid/widget/VideoView;->setVideoURI(Landroid/net/Uri;)V

    if-eqz v3, :cond_470

    new-instance v1, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda5;

    invoke-direct {v1, v0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda5;-><init>(Lmod/netmirror/OfflinePlayer;)V

    invoke-virtual {v0, v1}, Lmod/netmirror/OfflinePlayer;->post(Ljava/lang/Runnable;)Z

    :cond_470
    iget-object v1, v0, Lmod/netmirror/OfflinePlayer;->handler:Landroid/os/Handler;

    iget-object v2, v0, Lmod/netmirror/OfflinePlayer;->update:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 57
    return-void
.end method

.method static synthetic access$000(Lmod/netmirror/OfflinePlayer;)Z
    .registers 1

    .line 15
    iget-boolean p0, p0, Lmod/netmirror/OfflinePlayer;->released:Z

    return p0
.end method

.method static synthetic access$100(Lmod/netmirror/OfflinePlayer;)V
    .registers 1

    .line 15
    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->refreshToolbar()V

    return-void
.end method

.method static synthetic access$1000(Lmod/netmirror/OfflinePlayer;)Lmod/netmirror/OfflinePlayer$Icon;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/OfflinePlayer;->transport:Lmod/netmirror/OfflinePlayer$Icon;

    return-object p0
.end method

.method static synthetic access$1100(Lmod/netmirror/OfflinePlayer;)Z
    .registers 1

    .line 15
    iget-boolean p0, p0, Lmod/netmirror/OfflinePlayer;->finished:Z

    return p0
.end method

.method static synthetic access$1102(Lmod/netmirror/OfflinePlayer;Z)Z
    .registers 2

    .line 15
    iput-boolean p1, p0, Lmod/netmirror/OfflinePlayer;->finished:Z

    return p1
.end method

.method static synthetic access$1200(Lmod/netmirror/OfflinePlayer;)Lmod/netmirror/OfflinePlayer$Listener;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/OfflinePlayer;->listener:Lmod/netmirror/OfflinePlayer$Listener;

    return-object p0
.end method

.method static synthetic access$1300(Lmod/netmirror/OfflinePlayer;)J
    .registers 3

    .line 15
    iget-wide v0, p0, Lmod/netmirror/OfflinePlayer;->sleepAt:J

    return-wide v0
.end method

.method static synthetic access$1302(Lmod/netmirror/OfflinePlayer;J)J
    .registers 3

    .line 15
    iput-wide p1, p0, Lmod/netmirror/OfflinePlayer;->sleepAt:J

    return-wide p1
.end method

.method static synthetic access$1400(Lmod/netmirror/OfflinePlayer;)V
    .registers 1

    .line 15
    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->show()V

    return-void
.end method

.method static synthetic access$1500(Lmod/netmirror/OfflinePlayer;)Landroid/app/Activity;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$1600(Lmod/netmirror/OfflinePlayer;)Landroid/os/Handler;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/OfflinePlayer;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1700(Lmod/netmirror/OfflinePlayer;)Ljava/lang/Runnable;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/OfflinePlayer;->hide:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1800(Lmod/netmirror/OfflinePlayer;I)V
    .registers 2

    .line 15
    invoke-direct {p0, p1}, Lmod/netmirror/OfflinePlayer;->preview(I)V

    return-void
.end method

.method static synthetic access$1908(Lmod/netmirror/OfflinePlayer;)I
    .registers 3

    .line 15
    iget v0, p0, Lmod/netmirror/OfflinePlayer;->generation:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lmod/netmirror/OfflinePlayer;->generation:I

    return v0
.end method

.method static synthetic access$200(Lmod/netmirror/OfflinePlayer;)V
    .registers 1

    .line 15
    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->refreshBadges()V

    return-void
.end method

.method static synthetic access$2000(Lmod/netmirror/OfflinePlayer;)Ljava/lang/Runnable;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/OfflinePlayer;->frameRequest:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$2100(Lmod/netmirror/OfflinePlayer;)Landroid/widget/TextView;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/OfflinePlayer;->seekTime:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$2200(Lmod/netmirror/OfflinePlayer;)Landroid/widget/ImageView;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/OfflinePlayer;->still:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$2300(Lmod/netmirror/OfflinePlayer;)Landroid/widget/VideoView;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    return-object p0
.end method

.method static synthetic access$2400(Lmod/netmirror/OfflinePlayer;)Z
    .registers 1

    .line 15
    iget-boolean p0, p0, Lmod/netmirror/OfflinePlayer;->locked:Z

    return p0
.end method

.method static synthetic access$2500(Lmod/netmirror/OfflinePlayer;)Landroid/widget/Button;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/OfflinePlayer;->unlock:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$2600(Lmod/netmirror/OfflinePlayer;)Landroid/widget/FrameLayout;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/OfflinePlayer;->controls:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$2700(Lmod/netmirror/OfflinePlayer;I)V
    .registers 2

    .line 15
    invoke-direct {p0, p1}, Lmod/netmirror/OfflinePlayer;->skip(I)V

    return-void
.end method

.method static synthetic access$300(Lmod/netmirror/OfflinePlayer;)V
    .registers 1

    .line 15
    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->refreshIntro()V

    return-void
.end method

.method static synthetic access$400(Lmod/netmirror/OfflinePlayer;)Z
    .registers 1

    .line 15
    iget-boolean p0, p0, Lmod/netmirror/OfflinePlayer;->prepared:Z

    return p0
.end method

.method static synthetic access$500(Lmod/netmirror/OfflinePlayer;I)V
    .registers 2

    .line 15
    invoke-direct {p0, p1}, Lmod/netmirror/OfflinePlayer;->nextStatus(I)V

    return-void
.end method

.method static synthetic access$600(Lmod/netmirror/OfflinePlayer;)Z
    .registers 1

    .line 15
    iget-boolean p0, p0, Lmod/netmirror/OfflinePlayer;->seeking:Z

    return p0
.end method

.method static synthetic access$602(Lmod/netmirror/OfflinePlayer;Z)Z
    .registers 2

    .line 15
    iput-boolean p1, p0, Lmod/netmirror/OfflinePlayer;->seeking:Z

    return p1
.end method

.method static synthetic access$700(Lmod/netmirror/OfflinePlayer;)Landroid/widget/SeekBar;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/OfflinePlayer;->seek:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static synthetic access$800(Lmod/netmirror/OfflinePlayer;)Landroid/widget/TextView;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/OfflinePlayer;->elapsed:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$900(Lmod/netmirror/OfflinePlayer;)Landroid/widget/TextView;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/OfflinePlayer;->remaining:Landroid/widget/TextView;

    return-object p0
.end method

.method private action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;
    .registers 9

    .line 60
    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextSize(F)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    const/16 v1, 0x40

    invoke-direct {p0, v1}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setMinWidth(I)V

    invoke-direct {p0, v1}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinimumWidth(I)V

    const/16 v1, 0x2c

    invoke-direct {p0, v1}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinHeight(I)V

    const/16 v1, 0xe

    invoke-direct {p0, v1}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, p1, v3, p1}, Landroid/widget/Button;->setPadding(IIII)V

    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v3, 0x33282c35

    const v4, 0x444b5363

    const v5, 0x55ffffff    # 3.518437E13f

    filled-new-array {v5, v3, v4}, [I

    move-result-object v3

    invoke-direct {p1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-direct {p0, v1}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v1

    invoke-virtual {p1, v1, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v0}, Lmod/netmirror/CinemaMotion;->press(Landroid/view/View;)V

    new-instance p1, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda32;

    invoke-direct {p1, p0, p2}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda32;-><init>(Lmod/netmirror/OfflinePlayer;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private applyCaptionStyle()V
    .registers 6

    .line 167
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->captions:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lmod/netmirror/PlayerSheet;->captions(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->captions:Landroid/widget/TextView;

    const-string v2, "size"

    const/16 v3, 0x16

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->captions:Landroid/widget/TextView;

    const-string v2, "color"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "#ffff00"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2c

    const/16 v2, -0x100

    goto :goto_2d

    :cond_2c
    const/4 v2, -0x1

    :goto_2d
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->captions:Landroid/widget/TextView;

    const-string v2, "background"

    const/16 v3, 0x4b

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    const v2, 0x40233333    # 2.55f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    shl-int/lit8 v0, v0, 0x18

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->captions:Landroid/widget/TextView;

    const/4 v1, 0x6

    invoke-direct {p0, v1}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v2

    const/4 v3, 0x3

    invoke-direct {p0, v3}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    return-void
.end method

.method private applyPreferredAudio()V
    .registers 8

    .line 178
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->media:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_9b

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->preferredLanguage:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->preferredAudio:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16

    goto/16 :goto_9b

    :cond_16
    :try_start_16
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->media:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getTrackInfo()[Landroid/media/MediaPlayer$TrackInfo;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_1e
    array-length v3, v0

    if-ge v2, v3, :cond_9b

    aget-object v3, v0, v2

    invoke-virtual {v3}, Landroid/media/MediaPlayer$TrackInfo;->getTrackType()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_97

    aget-object v3, v0, v2

    invoke-virtual {v3}, Landroid/media/MediaPlayer$TrackInfo;->getLanguage()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_97

    const-string v4, "und"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3b

    goto :goto_97

    :cond_3b
    new-instance v4, Ljava/util/Locale;

    invoke-direct {v4, v3}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    sget-object v5, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/util/Locale;->getDisplayLanguage(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lmod/netmirror/OfflinePlayer;->preferredLanguage:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_7e

    iget-object v6, p0, Lmod/netmirror/OfflinePlayer;->preferredLanguage:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_7c

    invoke-virtual {v4}, Ljava/util/Locale;->getISO3Language()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lmod/netmirror/OfflinePlayer;->preferredLanguage:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_7c

    iget-object v3, p0, Lmod/netmirror/OfflinePlayer;->preferredLanguage:Ljava/lang/String;

    const/16 v4, 0x5f

    const/16 v6, 0x2d

    invoke-virtual {v3, v4, v6}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/util/Locale;->getDisplayLanguage(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7e

    :cond_7c
    const/4 v3, 0x1

    goto :goto_7f

    :cond_7e
    move v3, v1

    :goto_7f
    if-nez v3, :cond_91

    iget-object v3, p0, Lmod/netmirror/OfflinePlayer;->preferredAudio:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_97

    iget-object v3, p0, Lmod/netmirror/OfflinePlayer;->preferredAudio:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_97

    :cond_91
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->media:Landroid/media/MediaPlayer;

    invoke-virtual {v0, v2}, Landroid/media/MediaPlayer;->selectTrack(I)V
    :try_end_96
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_96} :catch_9a

    goto :goto_9b

    :cond_97
    :goto_97
    add-int/lit8 v2, v2, 0x1

    goto :goto_1e

    :catch_9a
    move-exception v0

    :cond_9b
    :goto_9b
    return-void
.end method

.method private applySize()V
    .registers 4

    .line 153
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->getWidth()I

    move-result v0

    if-eqz v0, :cond_40

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->getHeight()I

    move-result v0

    if-nez v0, :cond_11

    goto :goto_40

    :cond_11
    iget-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->fill:Z

    if-eqz v0, :cond_34

    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    invoke-virtual {v1}, Landroid/widget/VideoView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    invoke-virtual {v2}, Landroid/widget/VideoView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_36

    :cond_34
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_36
    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    invoke-virtual {v1, v0}, Landroid/widget/VideoView;->setScaleX(F)V

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    invoke-virtual {v1, v0}, Landroid/widget/VideoView;->setScaleY(F)V

    :cond_40
    :goto_40
    return-void
.end method

.method private audioMenu()V
    .registers 2

    .line 161
    const-string v0, "Audio & subtitles"

    invoke-direct {p0, v0}, Lmod/netmirror/OfflinePlayer;->panel(Ljava/lang/String;)Lmod/netmirror/PlayerSheet$Panel;

    move-result-object v0

    iget-object v0, v0, Lmod/netmirror/PlayerSheet$Panel;->body:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Lmod/netmirror/OfflinePlayer;->languageSection(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method public static bounded(III)I
    .registers 3

    .line 63
    invoke-static {p0, p1, p2}, Lmod/netmirror/OfflineMath;->seek(III)I

    move-result p0

    return p0
.end method

.method private dp(I)I
    .registers 3

    .line 58
    int-to-float p1, p1

    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private episodeButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Lmod/netmirror/OfflinePlayer$Icon;
    .registers 5

    .line 88
    new-instance v0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda16;

    invoke-direct {v0, p3}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda16;-><init>(Ljava/lang/Runnable;)V

    invoke-direct {p0, p1, p2, v0}, Lmod/netmirror/OfflinePlayer;->icon(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Lmod/netmirror/OfflinePlayer$Icon;

    move-result-object p1

    .line 89
    if-eqz p3, :cond_d

    const/4 p2, 0x1

    goto :goto_e

    :cond_d
    const/4 p2, 0x0

    :goto_e
    invoke-virtual {p1, p2}, Lmod/netmirror/OfflinePlayer$Icon;->setEnabled(Z)V

    if-nez p3, :cond_17

    const p2, 0x3ee66666    # 0.45f

    goto :goto_19

    :cond_17
    const/high16 p2, 0x3f800000    # 1.0f

    :goto_19
    invoke-virtual {p1, p2}, Lmod/netmirror/OfflinePlayer$Icon;->setAlpha(F)V

    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->pane()Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Lmod/netmirror/OfflinePlayer$Icon;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 90
    return-object p1
.end method

.method private hasTrackChoice()Z
    .registers 9

    .line 137
    iget-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->prepared:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_32

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->media:Landroid/media/MediaPlayer;

    if-nez v0, :cond_a

    goto :goto_32

    .line 138
    :cond_a
    :try_start_a
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->media:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getTrackInfo()[Landroid/media/MediaPlayer$TrackInfo;

    move-result-object v0

    array-length v2, v0

    move v3, v1

    move v4, v3

    :goto_13
    if-ge v3, v2, :cond_30

    aget-object v5, v0, v3

    .line 139
    invoke-virtual {v5}, Landroid/media/MediaPlayer$TrackInfo;->getTrackType()I

    move-result v5
    :try_end_1b
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_1b} :catch_2f

    .line 140
    const/4 v6, 0x2

    const/4 v7, 0x1

    if-ne v5, v6, :cond_24

    add-int/lit8 v4, v4, 0x1

    if-le v4, v7, :cond_24

    return v7

    .line 141
    :cond_24
    const/4 v6, 0x4

    if-eq v5, v6, :cond_2e

    const/4 v6, 0x3

    if-ne v5, v6, :cond_2b

    goto :goto_2e

    .line 138
    :cond_2b
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    .line 141
    :cond_2e
    :goto_2e
    return v7

    .line 142
    :catch_2f
    move-exception v0

    :cond_30
    nop

    .line 143
    return v1

    .line 137
    :cond_32
    :goto_32
    return v1
.end method

.method private icon(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Lmod/netmirror/OfflinePlayer$Icon;
    .registers 6

    .line 61
    new-instance v0, Lmod/netmirror/OfflinePlayer$Icon;

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1, p1}, Lmod/netmirror/OfflinePlayer$Icon;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Lmod/netmirror/OfflinePlayer$Icon;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance p1, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda15;

    invoke-direct {p1, p0, p3}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda15;-><init>(Lmod/netmirror/OfflinePlayer;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Lmod/netmirror/OfflinePlayer$Icon;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private introMenu()V
    .registers 13

    .line 173
    const-string v0, "Intro timing"

    invoke-direct {p0, v0}, Lmod/netmirror/OfflinePlayer;->panel(Ljava/lang/String;)Lmod/netmirror/PlayerSheet$Panel;

    move-result-object v0

    iget-object v0, v0, Lmod/netmirror/PlayerSheet$Panel;->body:Landroid/widget/LinearLayout;

    const-string v1, "Save an opening range for this title. Skip Intro appears only inside that range."

    invoke-static {v0, v1}, Lmod/netmirror/PlayerSheet;->note(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->introRange()Lorg/json/JSONObject;

    move-result-object v1

    const/4 v2, 0x2

    new-array v3, v2, [Landroid/widget/EditText;

    const/4 v4, 0x0

    move v5, v4

    :goto_16
    const/4 v6, -0x1

    if-ge v5, v2, :cond_77

    if-nez v5, :cond_1e

    const-string v7, "Start (m:ss)"

    goto :goto_20

    :cond_1e
    const-string v7, "End (m:ss)"

    :goto_20
    invoke-static {v0, v7}, Lmod/netmirror/PlayerSheet;->heading(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    new-instance v7, Landroid/widget/EditText;

    iget-object v8, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-direct {v7, v8}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setSingleLine(Z)V

    invoke-virtual {v7, v6}, Landroid/widget/EditText;->setTextColor(I)V

    if-nez v1, :cond_3d

    if-nez v5, :cond_37

    move v8, v4

    goto :goto_3b

    :cond_37
    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer;->position()I

    move-result v8

    :goto_3b
    int-to-double v8, v8

    goto :goto_4e

    :cond_3d
    if-nez v5, :cond_42

    const-string v8, "start"

    goto :goto_44

    :cond_42
    const-string v8, "end"

    :goto_44
    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v8

    const-wide v10, 0x408f400000000000L    # 1000.0

    mul-double/2addr v8, v10

    :goto_4e
    double-to-int v8, v8

    invoke-static {v8}, Lmod/netmirror/OfflinePlayer;->time(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x30

    invoke-direct {p0, v9}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v9

    invoke-direct {v8, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda19;

    invoke-direct {v6, p0, v3, v5}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda19;-><init>(Lmod/netmirror/OfflinePlayer;[Landroid/widget/EditText;I)V

    const-string v8, "Use current position"

    invoke-direct {p0, v8, v6}, Lmod/netmirror/OfflinePlayer;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    aput-object v7, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_16

    :cond_77
    new-instance v1, Landroid/widget/CheckBox;

    iget-object v2, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    const-string v2, "Also use for this season"

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v6}, Landroid/widget/CheckBox;->setTextColor(I)V

    iget-object v2, p0, Lmod/netmirror/OfflinePlayer;->introSeason:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_91

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_91
    const-string v2, ""

    invoke-static {v0, v2}, Lmod/netmirror/PlayerSheet;->note(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    new-instance v4, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda20;

    invoke-direct {v4, p0, v3, v2, v1}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda20;-><init>(Lmod/netmirror/OfflinePlayer;[Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/CheckBox;)V

    const-string v1, "Save timing"

    invoke-direct {p0, v1, v4}, Lmod/netmirror/OfflinePlayer;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda21;-><init>(Lmod/netmirror/OfflinePlayer;)V

    const-string v2, "Clear this title timing"

    invoke-direct {p0, v2, v1}, Lmod/netmirror/OfflinePlayer;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->introSeason:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_c9

    new-instance v1, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda22;

    invoke-direct {v1, p0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda22;-><init>(Lmod/netmirror/OfflinePlayer;)V

    const-string v2, "Clear season timing"

    invoke-direct {p0, v2, v1}, Lmod/netmirror/OfflinePlayer;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_c9
    return-void
.end method

.method private introRange()Lorg/json/JSONObject;
    .registers 9

    .line 170
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->introTitle:Ljava/lang/String;

    iget-object v2, p0, Lmod/netmirror/OfflinePlayer;->introSeason:Ljava/lang/String;

    iget-object v3, p0, Lmod/netmirror/OfflinePlayer;->embeddedIntro:Lorg/json/JSONObject;

    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer;->duration()I

    move-result v4

    int-to-double v4, v4

    const-wide v6, 0x408f400000000000L    # 1000.0

    div-double/2addr v4, v6

    invoke-static/range {v0 .. v5}, Lmod/netmirror/IntroTimings;->range(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;D)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method private introSeconds(Ljava/lang/String;)D
    .registers 6

    .line 172
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    :try_start_2
    const-string v2, "[0-9]{1,3}:[0-5][0-9]"

    invoke-virtual {p1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_b

    return-wide v0

    :cond_b
    const-string v2, ":"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    aget-object v2, p1, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    mul-int/lit8 v2, v2, 0x3c

    const/4 v3, 0x1

    aget-object p1, p1, v3

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_21} :catch_24

    add-int/2addr v2, p1

    int-to-double v0, v2

    return-wide v0

    :catch_24
    move-exception p1

    return-wide v0
.end method

.method private label(Ljava/lang/String;I)Landroid/widget/TextView;
    .registers 5

    .line 59
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p1, 0x10

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    return-object v0
.end method

.method static synthetic lambda$episodeButton$17(Ljava/lang/Runnable;)V
    .registers 1

    .line 88
    if-eqz p0, :cond_5

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_5
    return-void
.end method

.method private languageSection(Landroid/widget/LinearLayout;)V
    .registers 19

    .line 163
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-boolean v0, v1, Lmod/netmirror/OfflinePlayer;->prepared:Z

    if-eqz v0, :cond_11e

    iget-object v0, v1, Lmod/netmirror/OfflinePlayer;->media:Landroid/media/MediaPlayer;

    if-nez v0, :cond_e

    goto/16 :goto_11e

    :cond_e
    :try_start_e
    iget-object v0, v1, Lmod/netmirror/OfflinePlayer;->media:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getTrackInfo()[Landroid/media/MediaPlayer$TrackInfo;

    move-result-object v0

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const-string v7, "Off"

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v7, v1, Lmod/netmirror/OfflinePlayer;->media:Landroid/media/MediaPlayer;

    const/4 v8, 0x2

    invoke-virtual {v7, v8}, Landroid/media/MediaPlayer;->getSelectedTrack(I)I

    move-result v7

    const/4 v10, -0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_37
    array-length v13, v0

    const/4 v14, 0x3

    const/4 v15, 0x1

    if-ge v11, v13, :cond_b3

    aget-object v13, v0, v11

    invoke-virtual {v13}, Landroid/media/MediaPlayer$TrackInfo;->getTrackType()I

    move-result v13

    if-ne v13, v8, :cond_89

    if-ne v11, v7, :cond_4a

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v10

    :cond_4a
    aget-object v16, v0, v11

    invoke-virtual/range {v16 .. v16}, Landroid/media/MediaPlayer$TrackInfo;->getLanguage()Ljava/lang/String;

    move-result-object v16

    if-eqz v16, :cond_60

    aget-object v16, v0, v11

    invoke-virtual/range {v16 .. v16}, Landroid/media/MediaPlayer$TrackInfo;->getLanguage()Ljava/lang/String;

    move-result-object v8

    const-string v9, "und"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_71

    :cond_60
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_71

    iget-object v8, v1, Lmod/netmirror/OfflinePlayer;->downloadAudio:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_71

    iget-object v8, v1, Lmod/netmirror/OfflinePlayer;->downloadAudio:Ljava/lang/String;

    goto :goto_7f

    :cond_71
    aget-object v8, v0, v11

    invoke-virtual {v8}, Landroid/media/MediaPlayer$TrackInfo;->getLanguage()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v9

    invoke-direct {v1, v8, v9}, Lmod/netmirror/OfflinePlayer;->trackName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    :goto_7f
    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_89
    const/4 v8, 0x4

    if-eq v13, v8, :cond_8e

    if-ne v13, v14, :cond_af

    :cond_8e
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    aget-object v8, v0, v11

    invoke-virtual {v8}, Landroid/media/MediaPlayer$TrackInfo;->getLanguage()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v9

    sub-int/2addr v9, v15

    invoke-direct {v1, v8, v9}, Lmod/netmirror/OfflinePlayer;->trackName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v8, v1, Lmod/netmirror/OfflinePlayer;->captionTrack:I

    if-ne v11, v8, :cond_af

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v12

    :cond_af
    add-int/lit8 v11, v11, 0x1

    const/4 v8, 0x2

    goto :goto_37

    .line 164
    :cond_b3
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    if-le v7, v15, :cond_cc

    const-string v7, "Audio language"

    const/4 v8, 0x0

    new-array v9, v8, [Ljava/lang/String;

    invoke-interface {v5, v9}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    new-instance v8, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda33;

    invoke-direct {v8, v1, v3}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda33;-><init>(Lmod/netmirror/OfflinePlayer;Ljava/util/List;)V

    invoke-static {v2, v7, v5, v10, v8}, Lmod/netmirror/PlayerSheet;->choices(Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;ILmod/netmirror/PlayerSheet$Pick;)V

    .line 165
    :cond_cc
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_116

    const-string v3, "Subtitle language"

    const/4 v5, 0x0

    new-array v7, v5, [Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    new-instance v7, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda34;

    invoke-direct {v7, v1, v4}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda34;-><init>(Lmod/netmirror/OfflinePlayer;Ljava/util/List;)V

    invoke-static {v2, v3, v6, v12, v7}, Lmod/netmirror/PlayerSheet;->choices(Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;ILmod/netmirror/PlayerSheet$Pick;)V

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v9, v5

    :cond_ea
    :goto_ea
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_104

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aget-object v4, v0, v4

    invoke-virtual {v4}, Landroid/media/MediaPlayer$TrackInfo;->getTrackType()I

    move-result v4

    if-ne v4, v14, :cond_ea

    move v9, v15

    goto :goto_ea

    :cond_104
    if-eqz v9, :cond_111

    iget-object v0, v1, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    new-instance v3, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda35;

    invoke-direct {v3, v1}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda35;-><init>(Lmod/netmirror/OfflinePlayer;)V

    invoke-static {v0, v2, v3}, Lmod/netmirror/PlayerSheet;->captionChoices(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    goto :goto_116

    :cond_111
    const-string v0, "Subtitle appearance for this track follows Android\'s caption settings."

    invoke-static {v2, v0}, Lmod/netmirror/PlayerSheet;->note(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
    :try_end_116
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_116} :catch_117

    .line 166
    :cond_116
    :goto_116
    goto :goto_11d

    :catch_117
    move-exception v0

    const-string v0, "Track information is unavailable for this saved video."

    invoke-static {v2, v0}, Lmod/netmirror/PlayerSheet;->note(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    :goto_11d
    return-void

    .line 163
    :cond_11e
    :goto_11e
    const-string v0, "Tracks are loading. Open Audio again when playback starts."

    invoke-static {v2, v0}, Lmod/netmirror/PlayerSheet;->note(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    return-void
.end method

.method private message(Ljava/lang/String;)V
    .registers 5

    .line 135
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->hud:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->hud:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->clearHud:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->clearHud:Ljava/lang/Runnable;

    const-wide/16 v1, 0x3e8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private nextStatus(I)V
    .registers 5

    .line 106
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->upNext:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    return-void

    .line 107
    :cond_5
    iget-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->finished:Z

    const/4 v1, 0x0

    if-nez v0, :cond_22

    iget-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->cancelledNext:Z

    if-nez v0, :cond_22

    iget-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->inPip:Z

    if-nez v0, :cond_22

    iget-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->locked:Z

    if-nez v0, :cond_22

    iget-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->seeking:Z

    if-nez v0, :cond_22

    if-lez p1, :cond_22

    const/16 v0, 0x4e20

    if-gt p1, v0, :cond_22

    const/4 v0, 0x1

    goto :goto_23

    :cond_22
    move v0, v1

    .line 108
    :goto_23
    iget-object v2, p0, Lmod/netmirror/OfflinePlayer;->upNext:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_28

    goto :goto_2a

    :cond_28
    const/16 v1, 0x8

    :goto_2a
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 109
    if-eqz v0, :cond_51

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->countdown:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit16 p1, p1, 0x3e7

    div-int/lit16 p1, p1, 0x3e8

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "s \u00b7 "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->nextName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    :cond_51
    return-void
.end method

.method private optionsMenu()V
    .registers 11

    .line 168
    const-string v0, "Playback options"

    invoke-direct {p0, v0}, Lmod/netmirror/OfflinePlayer;->panel(Ljava/lang/String;)Lmod/netmirror/PlayerSheet$Panel;

    move-result-object v0

    iget-object v0, v0, Lmod/netmirror/PlayerSheet$Panel;->body:Landroid/widget/LinearLayout;

    new-instance v1, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda38;

    invoke-direct {v1, p0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda38;-><init>(Lmod/netmirror/OfflinePlayer;)V

    const-string v2, "Intro timing"

    invoke-direct {p0, v2, v1}, Lmod/netmirror/OfflinePlayer;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Ljava/util/HashSet;

    iget-object v2, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lmod/netmirror/PlayerSheet;->pins(Landroid/content/Context;Z)[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    const-string v8, "timer"

    const-string v9, "lock"

    const-string v4, "language"

    const-string v5, "speed"

    const-string v6, "size"

    const-string v7, "night"

    filled-new-array/range {v4 .. v9}, [Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    move v5, v4

    :goto_38
    const/4 v6, 0x6

    if-ge v5, v6, :cond_d2

    aget-object v7, v2, v5

    invoke-interface {v1, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_ce

    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v8

    const/4 v9, -0x1

    sparse-switch v8, :sswitch_data_d4

    :cond_4b
    goto :goto_91

    :sswitch_4c
    const-string v6, "quality"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4b

    move v6, v4

    goto :goto_92

    :sswitch_56
    const-string v6, "timer"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4b

    const/4 v6, 0x5

    goto :goto_92

    :sswitch_60
    const-string v6, "speed"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4b

    const/4 v6, 0x2

    goto :goto_92

    :sswitch_6a
    const-string v6, "night"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4b

    const/4 v6, 0x4

    goto :goto_92

    :sswitch_74
    const-string v6, "size"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4b

    const/4 v6, 0x3

    goto :goto_92

    :sswitch_7e
    const-string v8, "lock"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4b

    goto :goto_92

    :sswitch_87
    const-string v6, "language"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4b

    move v6, v3

    goto :goto_92

    :goto_91
    move v6, v9

    :goto_92
    packed-switch v6, :pswitch_data_f2

    goto :goto_ce

    :pswitch_96
    const-string v6, "Lock screen"

    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda40;

    invoke-direct {v7, p0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda40;-><init>(Lmod/netmirror/OfflinePlayer;)V

    const-string v8, "Screen lock"

    invoke-static {v0, v8, v6, v9, v7}, Lmod/netmirror/PlayerSheet;->choices(Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;ILmod/netmirror/PlayerSheet$Pick;)V

    goto :goto_ce

    :pswitch_a7
    invoke-direct {p0, v0}, Lmod/netmirror/OfflinePlayer;->timerSection(Landroid/widget/LinearLayout;)V

    goto :goto_ce

    :pswitch_ab
    const-string v6, "Night Dim"

    invoke-static {v0, v6}, Lmod/netmirror/PlayerSheet;->heading(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    iget-object v6, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    new-instance v7, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda39;

    invoke-direct {v7, p0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda39;-><init>(Lmod/netmirror/OfflinePlayer;)V

    invoke-static {v6, v0, v7}, Lmod/netmirror/NightDim;->append(Landroid/app/Activity;Landroid/widget/LinearLayout;Lmod/netmirror/NightDim$Changed;)V

    goto :goto_ce

    :pswitch_bb
    invoke-direct {p0, v0}, Lmod/netmirror/OfflinePlayer;->screenSection(Landroid/widget/LinearLayout;)V

    goto :goto_ce

    :pswitch_bf
    invoke-direct {p0, v0}, Lmod/netmirror/OfflinePlayer;->speedSection(Landroid/widget/LinearLayout;)V

    goto :goto_ce

    :pswitch_c3
    iget-boolean v6, p0, Lmod/netmirror/OfflinePlayer;->languageAvailable:Z

    if-eqz v6, :cond_ce

    invoke-direct {p0, v0}, Lmod/netmirror/OfflinePlayer;->languageSection(Landroid/widget/LinearLayout;)V

    goto :goto_ce

    :pswitch_cb
    invoke-direct {p0, v0}, Lmod/netmirror/OfflinePlayer;->qualitySection(Landroid/widget/LinearLayout;)V

    :cond_ce
    :goto_ce
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_38

    :cond_d2
    return-void

    nop

    :sswitch_data_d4
    .sparse-switch
        -0x602d6ca8 -> :sswitch_87
        0x32c52b -> :sswitch_7e
        0x35e001 -> :sswitch_74
        0x63f6418 -> :sswitch_6a
        0x6890047 -> :sswitch_60
        0x6940745 -> :sswitch_56
        0x26d0c0ff -> :sswitch_4c
    .end sparse-switch

    :pswitch_data_f2
    .packed-switch 0x0
        :pswitch_cb
        :pswitch_c3
        :pswitch_bf
        :pswitch_bb
        :pswitch_ab
        :pswitch_a7
        :pswitch_96
    .end packed-switch
.end method

.method private pane()Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .line 80
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v2, -0x25cbc9bf

    const v3, -0x19eaeae5

    filled-new-array {v2, v3}, [I

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 81
    const/16 v1, 0x14

    invoke-direct {p0, v1}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v1

    const v2, 0x50ffffff

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method private panel(Ljava/lang/String;)Lmod/netmirror/PlayerSheet$Panel;
    .registers 4

    .line 149
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    new-instance v1, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda42;

    invoke-direct {v1, p0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda42;-><init>(Lmod/netmirror/OfflinePlayer;)V

    invoke-static {v0, p1, v1}, Lmod/netmirror/PlayerSheet;->open(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)Lmod/netmirror/PlayerSheet$Panel;

    move-result-object p1

    return-object p1
.end method

.method private perform(Ljava/lang/String;)V
    .registers 4

    .line 147
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x1

    sparse-switch v0, :sswitch_data_80

    :cond_8
    goto :goto_4f

    :sswitch_9
    const-string v0, "quality"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    move p1, v1

    goto :goto_50

    :sswitch_13
    const-string v0, "timer"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    const/4 p1, 0x6

    goto :goto_50

    :sswitch_1d
    const-string v0, "speed"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    const/4 p1, 0x4

    goto :goto_50

    :sswitch_27
    const-string v0, "night"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    const/4 p1, 0x2

    goto :goto_50

    :sswitch_31
    const-string v0, "size"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    const/4 p1, 0x5

    goto :goto_50

    :sswitch_3b
    const-string v0, "lock"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    const/4 p1, 0x3

    goto :goto_50

    :sswitch_45
    const-string v0, "language"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    const/4 p1, 0x0

    goto :goto_50

    :goto_4f
    const/4 p1, -0x1

    :goto_50
    packed-switch p1, :pswitch_data_9e

    goto :goto_7e

    :pswitch_54
    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->sleepMenu()V

    goto :goto_7e

    :pswitch_58
    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->sizeMenu()V

    goto :goto_7e

    :pswitch_5c
    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->speedMenu()V

    goto :goto_7e

    :pswitch_60
    invoke-direct {p0, v1}, Lmod/netmirror/OfflinePlayer;->setLocked(Z)V

    goto :goto_7e

    :pswitch_64
    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    const-string v0, "Night Dim"

    invoke-direct {p0, v0}, Lmod/netmirror/OfflinePlayer;->panel(Ljava/lang/String;)Lmod/netmirror/PlayerSheet$Panel;

    move-result-object v0

    iget-object v0, v0, Lmod/netmirror/PlayerSheet$Panel;->body:Landroid/widget/LinearLayout;

    new-instance v1, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda27;

    invoke-direct {v1, p0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda27;-><init>(Lmod/netmirror/OfflinePlayer;)V

    invoke-static {p1, v0, v1}, Lmod/netmirror/NightDim;->append(Landroid/app/Activity;Landroid/widget/LinearLayout;Lmod/netmirror/NightDim$Changed;)V

    goto :goto_7e

    :pswitch_77
    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->qualityMenu()V

    goto :goto_7e

    :pswitch_7b
    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->audioMenu()V

    :goto_7e
    return-void

    nop

    :sswitch_data_80
    .sparse-switch
        -0x602d6ca8 -> :sswitch_45
        0x32c52b -> :sswitch_3b
        0x35e001 -> :sswitch_31
        0x63f6418 -> :sswitch_27
        0x6890047 -> :sswitch_1d
        0x6940745 -> :sswitch_13
        0x26d0c0ff -> :sswitch_9
    .end sparse-switch

    :pswitch_data_9e
    .packed-switch 0x0
        :pswitch_7b
        :pswitch_77
        :pswitch_64
        :pswitch_60
        :pswitch_5c
        :pswitch_58
        :pswitch_54
    .end packed-switch
.end method

.method private preview(I)V
    .registers 5

    .line 112
    iget v0, p0, Lmod/netmirror/OfflinePlayer;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lmod/netmirror/OfflinePlayer;->generation:I

    .line 113
    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->frameRequest:Ljava/lang/Runnable;

    if-eqz v1, :cond_11

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lmod/netmirror/OfflinePlayer;->frameRequest:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 114
    :cond_11
    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->seekTime:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->seekTime:Landroid/widget/TextView;

    invoke-static {p1}, Lmod/netmirror/OfflinePlayer;->time(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->still:Landroid/widget/ImageView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 115
    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->previewUri:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    const-string v2, "file"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_44

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->previewUri:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    const-string v2, "content"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_44

    return-void

    .line 116
    :cond_44
    new-instance v1, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda24;

    invoke-direct {v1, p0, p1, v0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda24;-><init>(Lmod/netmirror/OfflinePlayer;II)V

    iput-object v1, p0, Lmod/netmirror/OfflinePlayer;->frameRequest:Ljava/lang/Runnable;

    .line 124
    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->frameRequest:Ljava/lang/Runnable;

    const-wide/16 v1, 0xa0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 125
    return-void
.end method

.method private qualityMenu()V
    .registers 2

    .line 150
    const-string v0, "Video quality"

    invoke-direct {p0, v0}, Lmod/netmirror/OfflinePlayer;->panel(Ljava/lang/String;)Lmod/netmirror/PlayerSheet$Panel;

    move-result-object v0

    iget-object v0, v0, Lmod/netmirror/PlayerSheet$Panel;->body:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Lmod/netmirror/OfflinePlayer;->qualitySection(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method private qualitySection(Landroid/widget/LinearLayout;)V
    .registers 4

    .line 151
    const-string v0, "Downloaded video"

    invoke-static {p1, v0}, Lmod/netmirror/PlayerSheet;->heading(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Saved quality: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->downloadQuality:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lmod/netmirror/PlayerSheet;->note(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    const-string v0, "Choose another quality when downloading this title."

    invoke-static {p1, v0}, Lmod/netmirror/PlayerSheet;->note(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    return-void
.end method

.method private refreshBadges()V
    .registers 7

    .line 148
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->activeBadges:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    :cond_5
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lmod/netmirror/NightDim;->level(Landroid/content/Context;)I

    move-result v1

    if-lez v1, :cond_2e

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Night "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2e
    iget v1, p0, Lmod/netmirror/OfflinePlayer;->speed:F

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    float-to-double v1, v1

    const-wide v3, 0x3f847ae147ae147bL    # 0.01

    cmpl-double v1, v1, v3

    if-lez v1, :cond_59

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lmod/netmirror/OfflinePlayer;->speed:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u00d7"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_59
    iget-wide v1, p0, Lmod/netmirror/OfflinePlayer;->sleepAt:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-lez v1, :cond_92

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Timer "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lmod/netmirror/OfflinePlayer;->sleepAt:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v2, v4

    long-to-double v2, v2

    const-wide v4, 0x40ed4c0000000000L    # 60000.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " min"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_92
    const-string v1, " \u00b7 "

    invoke-static {v1, v0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->badgeSignature:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b6

    iput-object v0, p0, Lmod/netmirror/OfflinePlayer;->badgeSignature:Ljava/lang/String;

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->activeBadges:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->activeBadges:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b2

    const/16 v0, 0x8

    goto :goto_b3

    :cond_b2
    const/4 v0, 0x0

    :goto_b3
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_b6
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->captions:Landroid/widget/TextView;

    if-eqz v0, :cond_e2

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->captions:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->controls:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_d1

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->controls:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v1

    if-nez v1, :cond_d1

    const/16 v1, 0x69

    goto :goto_d3

    :cond_d1
    const/16 v1, 0x20

    :goto_d3
    invoke-direct {p0, v1}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v1

    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    if-eq v2, v1, :cond_e2

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->captions:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_e2
    return-void
.end method

.method private refreshIntro()V
    .registers 7

    .line 171
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->skipIntro:Landroid/widget/Button;

    if-eqz v0, :cond_46

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->skipIntro:Landroid/widget/Button;

    iget-boolean v1, p0, Lmod/netmirror/OfflinePlayer;->prepared:Z

    if-eqz v1, :cond_41

    iget-boolean v1, p0, Lmod/netmirror/OfflinePlayer;->released:Z

    if-nez v1, :cond_41

    iget-boolean v1, p0, Lmod/netmirror/OfflinePlayer;->locked:Z

    if-nez v1, :cond_41

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lmod/netmirror/PlayerPip;->active(Landroid/app/Activity;)Z

    move-result v1

    if-nez v1, :cond_41

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->introTitle:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_41

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lmod/netmirror/PlayerSheet;->showing(Landroid/app/Activity;)Z

    move-result v1

    if-nez v1, :cond_41

    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->introRange()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer;->position()I

    move-result v2

    int-to-double v2, v2

    const-wide v4, 0x408f400000000000L    # 1000.0

    div-double/2addr v2, v4

    invoke-static {v1, v2, v3}, Lmod/netmirror/IntroTimings;->inside(Lorg/json/JSONObject;D)Z

    move-result v1

    if-eqz v1, :cond_41

    const/4 v1, 0x0

    goto :goto_43

    :cond_41
    const/16 v1, 0x8

    :goto_43
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    :cond_46
    return-void
.end method

.method private refreshToolbar()V
    .registers 11

    .line 146
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->primary:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lmod/netmirror/PlayerSheet;->pins(Landroid/content/Context;Z)[Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lmod/netmirror/OfflinePlayer;->provider:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lmod/netmirror/OfflinePlayer;->toolbarSignature:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2c

    return-void

    :cond_2c
    iput-object v1, p0, Lmod/netmirror/OfflinePlayer;->toolbarSignature:Ljava/lang/String;

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->toolbar:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_38
    :goto_38
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_56

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    invoke-virtual {v2}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/ViewGroup;

    if-eqz v3, :cond_38

    invoke-virtual {v2}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_38

    :cond_56
    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->toolbar:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5e
    if-ge v3, v1, :cond_e8

    aget-object v4, v0, v3

    const-string v5, "quality"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_e4

    const-string v5, "language"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_77

    iget-boolean v6, p0, Lmod/netmirror/OfflinePlayer;->languageAvailable:Z

    if-nez v6, :cond_77

    goto :goto_e4

    :cond_77
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_80

    const-string v6, "Audio & subtitles"

    goto :goto_84

    :cond_80
    invoke-static {v4}, Lmod/netmirror/PlayerSheet;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :goto_84
    new-instance v7, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda25;

    invoke-direct {v7, p0, v4}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda25;-><init>(Lmod/netmirror/OfflinePlayer;Ljava/lang/String;)V

    invoke-direct {p0, v6, v7}, Lmod/netmirror/OfflinePlayer;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v6

    const/high16 v7, 0x41300000    # 11.0f

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setTextSize(F)V

    const/16 v7, 0x40

    invoke-direct {p0, v7}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/widget/Button;->setMinWidth(I)V

    invoke-direct {p0, v7}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setMinimumWidth(I)V

    const/16 v7, 0x8

    invoke-direct {p0, v7}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v8

    invoke-direct {p0, v7}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v7

    invoke-virtual {v6, v8, v2, v7, v2}, Landroid/widget/Button;->setPadding(IIII)V

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/16 v7, 0x30

    const/4 v8, -0x2

    if-eqz v5, :cond_d1

    iget-object v5, p0, Lmod/netmirror/OfflinePlayer;->provider:Ljava/lang/String;

    const-string v9, "pv"

    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_d1

    iget-object v5, p0, Lmod/netmirror/OfflinePlayer;->episodeActions:Landroid/widget/LinearLayout;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v7}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v7

    invoke-direct {v9, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_df

    :cond_d1
    iget-object v5, p0, Lmod/netmirror/OfflinePlayer;->primary:Landroid/widget/LinearLayout;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v7}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v7

    invoke-direct {v9, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_df
    iget-object v5, p0, Lmod/netmirror/OfflinePlayer;->toolbar:Ljava/util/Map;

    invoke-interface {v5, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_e4
    :goto_e4
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_5e

    :cond_e8
    return-void
.end method

.method private screenSection(Landroid/widget/LinearLayout;)V
    .registers 6

    .line 156
    const-string v0, "Fit"

    const-string v1, "Fill"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    iget-boolean v1, p0, Lmod/netmirror/OfflinePlayer;->fill:Z

    new-instance v2, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda31;

    invoke-direct {v2, p0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda31;-><init>(Lmod/netmirror/OfflinePlayer;)V

    const-string v3, "Screen size"

    invoke-static {p1, v3, v0, v1, v2}, Lmod/netmirror/PlayerSheet;->choices(Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;ILmod/netmirror/PlayerSheet$Pick;)V

    const-string v0, "Fit shows the whole picture. Fill covers the screen and crops the edges."

    invoke-static {p1, v0}, Lmod/netmirror/PlayerSheet;->note(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    return-void
.end method

.method private setLocked(Z)V
    .registers 6

    .line 133
    iput-boolean p1, p0, Lmod/netmirror/OfflinePlayer;->locked:Z

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->controls:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz p1, :cond_b

    move v3, v1

    goto :goto_c

    :cond_b
    move v3, v2

    :goto_c
    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->unlock:Landroid/widget/Button;

    if-eqz p1, :cond_14

    move v1, v2

    :cond_14
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    if-nez p1, :cond_1c

    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->show()V

    :cond_1c
    return-void
.end method

.method private show()V
    .registers 5

    .line 132
    iget-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->locked:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->controls:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->controls:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->controls:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lmod/netmirror/CinemaMotion;->enabled(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_2b

    const-wide/16 v1, 0x8c

    goto :goto_2d

    :cond_2b
    const-wide/16 v1, 0x0

    :goto_2d
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->hide:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer;->playing()Z

    move-result v0

    if-eqz v0, :cond_46

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->hide:Ljava/lang/Runnable;

    const-wide/16 v2, 0xdac

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_46
    return-void
.end method

.method private showLevel(ZI)V
    .registers 4

    .line 180
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-static {v0, p1, p2}, Lmod/netmirror/SideLevelBar;->show(Landroid/app/Activity;ZI)V

    .line 181
    return-void
.end method

.method private sizeMenu()V
    .registers 2

    .line 155
    const-string v0, "Screen size"

    invoke-direct {p0, v0}, Lmod/netmirror/OfflinePlayer;->panel(Ljava/lang/String;)Lmod/netmirror/PlayerSheet$Panel;

    move-result-object v0

    iget-object v0, v0, Lmod/netmirror/PlayerSheet$Panel;->body:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Lmod/netmirror/OfflinePlayer;->screenSection(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method private skip(I)V
    .registers 4

    .line 131
    iget-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->prepared:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    iput-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->finished:Z

    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer;->position()I

    move-result v0

    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer;->duration()I

    move-result v1

    invoke-static {v0, p1, v1}, Lmod/netmirror/OfflinePlayer;->bounded(III)I

    move-result v0

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    invoke-virtual {v1, v0}, Landroid/widget/VideoView;->seekTo(I)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-gez p1, :cond_23

    const-string v1, "\u2212"

    goto :goto_25

    :cond_23
    const-string v1, "+"

    :goto_25
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    div-int/lit16 p1, p1, 0x3e8

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " seconds"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lmod/netmirror/OfflinePlayer;->message(Ljava/lang/String;)V

    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->show()V

    return-void
.end method

.method private sleepMenu()V
    .registers 2

    .line 159
    const-string v0, "Sleep timer"

    invoke-direct {p0, v0}, Lmod/netmirror/OfflinePlayer;->panel(Ljava/lang/String;)Lmod/netmirror/PlayerSheet$Panel;

    move-result-object v0

    iget-object v0, v0, Lmod/netmirror/PlayerSheet$Panel;->body:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Lmod/netmirror/OfflinePlayer;->timerSection(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method private speedMenu()V
    .registers 2

    .line 157
    const-string v0, "Playback speed"

    invoke-direct {p0, v0}, Lmod/netmirror/OfflinePlayer;->panel(Ljava/lang/String;)Lmod/netmirror/PlayerSheet$Panel;

    move-result-object v0

    iget-object v0, v0, Lmod/netmirror/PlayerSheet$Panel;->body:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Lmod/netmirror/OfflinePlayer;->speedSection(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method private speedSection(Landroid/widget/LinearLayout;)V
    .registers 10

    .line 158
    const/4 v0, 0x5

    new-array v1, v0, [F

    fill-array-data v1, :array_3a

    const/4 v2, 0x1

    const/4 v3, 0x0

    :goto_8
    if-ge v3, v0, :cond_21

    aget v4, v1, v3

    iget v5, p0, Lmod/netmirror/OfflinePlayer;->speed:F

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    float-to-double v4, v4

    const-wide v6, 0x3f847ae147ae147bL    # 0.01

    cmpg-double v4, v4, v6

    if-gez v4, :cond_1e

    move v2, v3

    :cond_1e
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_21
    const-string v0, "1.5\u00d7"

    const-string v3, "2\u00d7"

    const-string v4, "0.75\u00d7"

    const-string v5, "1\u00d7 \u00b7 Normal"

    const-string v6, "1.25\u00d7"

    filled-new-array {v4, v5, v6, v0, v3}, [Ljava/lang/String;

    move-result-object v0

    new-instance v3, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda41;

    invoke-direct {v3, p0, v1}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda41;-><init>(Lmod/netmirror/OfflinePlayer;[F)V

    const-string v1, "Playback speed"

    invoke-static {p1, v1, v0, v2, v3}, Lmod/netmirror/PlayerSheet;->choices(Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;ILmod/netmirror/PlayerSheet$Pick;)V

    return-void

    :array_3a
    .array-data 4
        0x3f400000    # 0.75f
        0x3f800000    # 1.0f
        0x3fa00000    # 1.25f
        0x3fc00000    # 1.5f
        0x40000000    # 2.0f
    .end array-data
.end method

.method public static time(I)Ljava/lang/String;
    .registers 1

    .line 62
    invoke-static {p0}, Lmod/netmirror/OfflineMath;->time(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private timerSection(Landroid/widget/LinearLayout;)V
    .registers 7

    .line 160
    const-string v0, "30 minutes"

    const-string v1, "60 minutes"

    const-string v2, "Off"

    const-string v3, "15 minutes"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    iget-wide v1, p0, Lmod/netmirror/OfflinePlayer;->sleepAt:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_16

    const/4 v1, -0x1

    goto :goto_17

    :cond_16
    const/4 v1, 0x0

    :goto_17
    new-instance v2, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda18;

    invoke-direct {v2, p0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda18;-><init>(Lmod/netmirror/OfflinePlayer;)V

    const-string v3, "Sleep timer"

    invoke-static {p1, v3, v0, v1, v2}, Lmod/netmirror/PlayerSheet;->choices(Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;ILmod/netmirror/PlayerSheet$Pick;)V

    return-void
.end method

.method private toggle()V
    .registers 3

    .line 130
    iget-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->prepared:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer;->playing()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer;->pause()V

    goto :goto_23

    :cond_f
    iget-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->finished:Z

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->seekTo(I)V

    iput-boolean v1, p0, Lmod/netmirror/OfflinePlayer;->finished:Z

    :cond_1b
    const/4 v0, 0x1

    iput-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->desiredPlay:Z

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    :goto_23
    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->show()V

    return-void
.end method

.method private trackName(Ljava/lang/String;I)Ljava/lang/String;
    .registers 5

    .line 162
    const-string v0, "Saved track "

    if-eqz p1, :cond_36

    const-string v1, "und"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_36

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_13

    goto :goto_36

    :cond_13
    new-instance v1, Ljava/util/Locale;

    invoke-direct {v1, p1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_35

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_35
    return-object p1

    :cond_36
    :goto_36
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private wireGestures(Landroid/view/View;)V
    .registers 10

    .line 182
    const/4 v0, 0x2

    new-array v4, v0, [F

    new-array v6, v0, [F

    const/4 v0, 0x1

    new-array v5, v0, [Z

    const/4 v0, 0x0

    aput-boolean v0, v5, v0

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/media/AudioManager;

    new-instance v3, Landroid/view/GestureDetector;

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    new-instance v1, Lmod/netmirror/OfflinePlayer$3;

    invoke-direct {v1, p0}, Lmod/netmirror/OfflinePlayer$3;-><init>(Lmod/netmirror/OfflinePlayer;)V

    invoke-direct {v3, v0, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    .line 183
    new-instance v0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda0;

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v7}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda0;-><init>(Lmod/netmirror/OfflinePlayer;Landroid/view/GestureDetector;[F[Z[FLandroid/media/AudioManager;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 184
    return-void
.end method


# virtual methods
.method public back()Z
    .registers 3

    .line 128
    iget-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->locked:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    invoke-direct {p0, v1}, Lmod/netmirror/OfflinePlayer;->setLocked(Z)V

    const/4 v0, 0x1

    return v0

    :cond_a
    return v1
.end method

.method public completed()Z
    .registers 2

    .line 127
    iget-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->finished:Z

    return v0
.end method

.method public duration()I
    .registers 3

    .line 65
    const/4 v0, 0x0

    :try_start_1
    iget-boolean v1, p0, Lmod/netmirror/OfflinePlayer;->prepared:Z

    if-eqz v1, :cond_f

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    invoke-virtual {v1}, Landroid/widget/VideoView;->getDuration()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_f} :catch_10

    :cond_f
    return v0

    :catch_10
    move-exception v1

    return v0
.end method

.method public episodeNavigation(Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .registers 8

    .line 84
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->episodeBar:Landroid/widget/LinearLayout;

    const-string v1, "previous"

    const-string v2, "Previous episode"

    invoke-direct {p0, v1, v2, p1}, Lmod/netmirror/OfflinePlayer;->episodeButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Lmod/netmirror/OfflinePlayer$Icon;

    move-result-object p1

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x2c

    invoke-direct {p0, v2}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v4

    invoke-direct {v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v3, 0x0

    invoke-virtual {v0, p1, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 85
    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->episodeBar:Landroid/widget/LinearLayout;

    const-string v0, "next"

    const-string v1, "Next episode"

    invoke-direct {p0, v0, v1, p2}, Lmod/netmirror/OfflinePlayer;->episodeButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Lmod/netmirror/OfflinePlayer$Icon;

    move-result-object p2

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v2}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v1

    invoke-direct {p0, v2}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    return-void
.end method

.method synthetic lambda$action$15$mod-netmirror-OfflinePlayer(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 3

    .line 60
    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->show()V

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$icon$16$mod-netmirror-OfflinePlayer(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 3

    .line 61
    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->show()V

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$introMenu$33$mod-netmirror-OfflinePlayer([Landroid/widget/EditText;I)V
    .registers 3

    .line 173
    aget-object p1, p1, p2

    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer;->position()I

    move-result p2

    invoke-static {p2}, Lmod/netmirror/OfflinePlayer;->time(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$introMenu$34$mod-netmirror-OfflinePlayer([Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/CheckBox;)V
    .registers 16

    .line 173
    const/4 v0, 0x0

    aget-object v0, p1, v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lmod/netmirror/OfflinePlayer;->introSeconds(Ljava/lang/String;)D

    move-result-wide v8

    const/4 v0, 0x1

    aget-object p1, p1, v0

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lmod/netmirror/OfflinePlayer;->introSeconds(Ljava/lang/String;)D

    move-result-wide v10

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :try_start_23
    const-string v0, "start"

    invoke-virtual {p1, v0, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "end"

    invoke-virtual {v0, v1, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_2e} :catch_2f

    goto :goto_30

    :catch_2f
    move-exception v0

    :goto_30
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->introTitle:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_75

    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer;->duration()I

    move-result v0

    int-to-double v0, v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    invoke-static {p1, v0, v1}, Lmod/netmirror/IntroTimings;->valid(Lorg/json/JSONObject;D)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_4a

    goto :goto_75

    :cond_4a
    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    iget-object v2, p0, Lmod/netmirror/OfflinePlayer;->introTitle:Ljava/lang/String;

    const/4 v7, 0x0

    move-wide v3, v8

    move-wide v5, v10

    invoke-static/range {v1 .. v7}, Lmod/netmirror/IntroTimings;->save(Landroid/content/Context;Ljava/lang/String;DDZ)V

    invoke-virtual {p3}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_6c

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->introSeason:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_6c

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    iget-object v2, p0, Lmod/netmirror/OfflinePlayer;->introSeason:Ljava/lang/String;

    const/4 v7, 0x0

    move-wide v3, v8

    move-wide v5, v10

    invoke-static/range {v1 .. v7}, Lmod/netmirror/IntroTimings;->save(Landroid/content/Context;Ljava/lang/String;DDZ)V

    :cond_6c
    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-static {p1}, Lmod/netmirror/PlayerSheet;->dismiss(Landroid/app/Activity;)V

    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->refreshIntro()V

    return-void

    :cond_75
    :goto_75
    const-string p1, "Enter a valid range before the video ends (maximum 10 minutes)."

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$introMenu$35$mod-netmirror-OfflinePlayer()V
    .registers 8

    .line 173
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->introTitle:Ljava/lang/String;

    const-wide/16 v4, 0x0

    const/4 v6, 0x1

    const-wide/16 v2, 0x0

    invoke-static/range {v0 .. v6}, Lmod/netmirror/IntroTimings;->save(Landroid/content/Context;Ljava/lang/String;DDZ)V

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lmod/netmirror/PlayerSheet;->dismiss(Landroid/app/Activity;)V

    return-void
.end method

.method synthetic lambda$introMenu$36$mod-netmirror-OfflinePlayer()V
    .registers 8

    .line 173
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->introSeason:Ljava/lang/String;

    const-wide/16 v4, 0x0

    const/4 v6, 0x1

    const-wide/16 v2, 0x0

    invoke-static/range {v0 .. v6}, Lmod/netmirror/IntroTimings;->save(Landroid/content/Context;Ljava/lang/String;DDZ)V

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lmod/netmirror/PlayerSheet;->dismiss(Landroid/app/Activity;)V

    return-void
.end method

.method synthetic lambda$languageSection$29$mod-netmirror-OfflinePlayer(Ljava/util/List;I)Z
    .registers 4

    .line 164
    :try_start_0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->media:Landroid/media/MediaPlayer;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->selectTrack(I)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_11

    const/4 p1, 0x1

    return p1

    :catch_11
    move-exception p1

    const/4 p1, 0x0

    return p1
.end method

.method synthetic lambda$languageSection$30$mod-netmirror-OfflinePlayer(Ljava/util/List;I)Z
    .registers 5

    .line 165
    :try_start_0
    iget v0, p0, Lmod/netmirror/OfflinePlayer;->captionTrack:I

    if-ltz v0, :cond_b

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->media:Landroid/media/MediaPlayer;

    iget v1, p0, Lmod/netmirror/OfflinePlayer;->captionTrack:I

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->deselectTrack(I)V

    :cond_b
    const/4 v0, 0x1

    if-nez p2, :cond_10

    const/4 p1, -0x1

    goto :goto_1b

    :cond_10
    sub-int/2addr p2, v0

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    :goto_1b
    iput p1, p0, Lmod/netmirror/OfflinePlayer;->captionTrack:I

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->captions:Landroid/widget/TextView;

    const-string p2, ""

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->captions:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    iget p1, p0, Lmod/netmirror/OfflinePlayer;->captionTrack:I

    if-ltz p1, :cond_3f

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->media:Landroid/media/MediaPlayer;

    iget p2, p0, Lmod/netmirror/OfflinePlayer;->captionTrack:I

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->selectTrack(I)V

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer;->position()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/VideoView;->seekTo(I)V
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3f} :catch_40

    :cond_3f
    return v0

    :catch_40
    move-exception p1

    const/4 p1, 0x0

    return p1
.end method

.method synthetic lambda$new$0$mod-netmirror-OfflinePlayer()V
    .registers 3

    .line 21
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->controls:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$new$1$mod-netmirror-OfflinePlayer()V
    .registers 4

    .line 21
    iget-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->locked:Z

    if-nez v0, :cond_30

    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer;->playing()Z

    move-result v0

    if-eqz v0, :cond_30

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->controls:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lmod/netmirror/CinemaMotion;->enabled(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_22

    const-wide/16 v1, 0xaa

    goto :goto_24

    :cond_22
    const-wide/16 v1, 0x0

    :goto_24
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda36;

    invoke-direct {v1, p0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda36;-><init>(Lmod/netmirror/OfflinePlayer;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    :cond_30
    return-void
.end method

.method synthetic lambda$new$10$mod-netmirror-OfflinePlayer(Landroid/media/MediaPlayer;)V
    .registers 5

    .line 48
    const/4 p1, 0x1

    iput-boolean p1, p0, Lmod/netmirror/OfflinePlayer;->finished:Z

    const/4 p1, 0x0

    iput-boolean p1, p0, Lmod/netmirror/OfflinePlayer;->desiredPlay:Z

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->listener:Lmod/netmirror/OfflinePlayer$Listener;

    invoke-interface {p1}, Lmod/netmirror/OfflinePlayer$Listener;->completed()V

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->nextEpisodeAction:Ljava/lang/Runnable;

    if-eqz p1, :cond_20

    iget-boolean p1, p0, Lmod/netmirror/OfflinePlayer;->cancelledNext:Z

    if-nez p1, :cond_20

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->handler:Landroid/os/Handler;

    new-instance v0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda30;

    invoke-direct {v0, p0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda30;-><init>(Lmod/netmirror/OfflinePlayer;)V

    const-wide/16 v1, 0x12c

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_23

    :cond_20
    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->show()V

    :goto_23
    return-void
.end method

.method synthetic lambda$new$11$mod-netmirror-OfflinePlayer(Landroid/media/MediaPlayer;II)Z
    .registers 4

    .line 49
    const/4 p1, 0x0

    iput-boolean p1, p0, Lmod/netmirror/OfflinePlayer;->prepared:Z

    iget-object p2, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-static {p2, p1}, Lmod/netmirror/PlaybackLoading;->update(Landroid/app/Activity;Z)V

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->listener:Lmod/netmirror/OfflinePlayer$Listener;

    invoke-interface {p1}, Lmod/netmirror/OfflinePlayer$Listener;->error()V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$new$12$mod-netmirror-OfflinePlayer(Landroid/view/View;)V
    .registers 2

    .line 54
    invoke-virtual {p0, p1}, Lmod/netmirror/OfflinePlayer;->removeView(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$new$13$mod-netmirror-OfflinePlayer(Landroid/media/MediaPlayer;II)Z
    .registers 6

    .line 50
    const/4 p1, 0x3

    const/4 p3, 0x0

    if-ne p2, p1, :cond_4c

    .line 51
    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-static {p1, p3}, Lmod/netmirror/PlaybackLoading;->update(Landroid/app/Activity;Z)V

    .line 52
    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-static {p1}, Lmod/netmirror/CinemaMotion;->enabled(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_4c

    iget-boolean p1, p0, Lmod/netmirror/OfflinePlayer;->released:Z

    if-nez p1, :cond_4c

    iget-boolean p1, p0, Lmod/netmirror/OfflinePlayer;->inPip:Z

    if-nez p1, :cond_4c

    .line 53
    new-instance p1, Landroid/view/View;

    iget-object p2, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-direct {p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 p2, -0x1000000

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    const p2, 0x3f51eb85    # 0.82f

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    .line 54
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p2, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0, p2}, Lmod/netmirror/OfflinePlayer;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const-wide/16 v0, 0xeb

    invoke-virtual {p2, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    new-instance v0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda26;

    invoke-direct {v0, p0, p1}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda26;-><init>(Lmod/netmirror/OfflinePlayer;Landroid/view/View;)V

    invoke-virtual {p2, v0}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    .line 56
    :cond_4c
    return p3
.end method

.method synthetic lambda$new$14$mod-netmirror-OfflinePlayer()V
    .registers 3

    .line 56
    iget-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->released:Z

    if-nez v0, :cond_10

    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer;->playing()Z

    move-result v0

    if-nez v0, :cond_10

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lmod/netmirror/PlaybackLoading;->update(Landroid/app/Activity;Z)V

    :cond_10
    return-void
.end method

.method synthetic lambda$new$2$mod-netmirror-OfflinePlayer()V
    .registers 2

    .line 29
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->listener:Lmod/netmirror/OfflinePlayer$Listener;

    invoke-interface {v0}, Lmod/netmirror/OfflinePlayer$Listener;->back()V

    return-void
.end method

.method synthetic lambda$new$22$mod-netmirror-OfflinePlayer()V
    .registers 3

    .line 134
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->hud:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$new$3$mod-netmirror-OfflinePlayer()V
    .registers 2

    .line 34
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lmod/netmirror/CastMenu;->open(Landroid/app/Activity;)V

    return-void
.end method

.method synthetic lambda$new$4$mod-netmirror-OfflinePlayer()V
    .registers 8

    .line 44
    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->introRange()Lorg/json/JSONObject;

    move-result-object v0

    iget-boolean v1, p0, Lmod/netmirror/OfflinePlayer;->locked:Z

    if-nez v1, :cond_2a

    iget-boolean v1, p0, Lmod/netmirror/OfflinePlayer;->prepared:Z

    if-eqz v1, :cond_2a

    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer;->position()I

    move-result v1

    int-to-double v1, v1

    const-wide v3, 0x408f400000000000L    # 1000.0

    div-double/2addr v1, v3

    invoke-static {v0, v1, v2}, Lmod/netmirror/IntroTimings;->inside(Lorg/json/JSONObject;D)Z

    move-result v1

    if-eqz v1, :cond_2a

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    const-string v2, "end"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v5

    mul-double/2addr v5, v3

    double-to-int v0, v5

    invoke-virtual {v1, v0}, Landroid/widget/VideoView;->seekTo(I)V

    :cond_2a
    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->refreshIntro()V

    return-void
.end method

.method synthetic lambda$new$5$mod-netmirror-OfflinePlayer()V
    .registers 2

    .line 45
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lmod/netmirror/OfflinePlayer;->setLocked(Z)V

    return-void
.end method

.method synthetic lambda$new$6$mod-netmirror-OfflinePlayer(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 6

    .line 46
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result p1

    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v1, v2, :cond_2c

    invoke-virtual {p2}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v1

    if-eqz v1, :cond_2c

    invoke-virtual {p2}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {p2}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    :cond_2c
    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->controls:Landroid/widget/FrameLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2, v0, v2}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    return-object p2
.end method

.method synthetic lambda$new$7$mod-netmirror-OfflinePlayer(Landroid/media/MediaPlayer;Landroid/media/TimedText;)V
    .registers 4

    .line 47
    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->captions:Landroid/widget/TextView;

    if-nez p2, :cond_7

    const-string v0, ""

    goto :goto_b

    :cond_7
    invoke-virtual {p2}, Landroid/media/TimedText;->getText()Ljava/lang/String;

    move-result-object v0

    :goto_b
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->captions:Landroid/widget/TextView;

    if-eqz p2, :cond_25

    invoke-virtual {p2}, Landroid/media/TimedText;->getText()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_25

    invoke-virtual {p2}, Landroid/media/TimedText;->getText()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_23

    goto :goto_25

    :cond_23
    const/4 p2, 0x0

    goto :goto_27

    :cond_25
    :goto_25
    const/16 p2, 0x8

    :goto_27
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$new$8$mod-netmirror-OfflinePlayer(Landroid/media/MediaPlayer;)V
    .registers 4

    .line 47
    iget-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->released:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    iput-object p1, p0, Lmod/netmirror/OfflinePlayer;->media:Landroid/media/MediaPlayer;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->prepared:Z

    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->hasTrackChoice()Z

    move-result v0

    iput-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->languageAvailable:Z

    const-string v0, ""

    iput-object v0, p0, Lmod/netmirror/OfflinePlayer;->toolbarSignature:Ljava/lang/String;

    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->applyPreferredAudio()V

    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->applyCaptionStyle()V

    new-instance v0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda28;

    invoke-direct {v0, p0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda28;-><init>(Lmod/netmirror/OfflinePlayer;)V

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnTimedTextListener(Landroid/media/MediaPlayer$OnTimedTextListener;)V

    iget v0, p0, Lmod/netmirror/OfflinePlayer;->initialPosition:I

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getDuration()I

    move-result p1

    add-int/lit16 p1, p1, -0x3e8

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    if-lt v0, p1, :cond_32

    move v0, v1

    :cond_32
    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    invoke-virtual {p1, v0}, Landroid/widget/VideoView;->seekTo(I)V

    iget-boolean p1, p0, Lmod/netmirror/OfflinePlayer;->desiredPlay:Z

    if-eqz p1, :cond_40

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    invoke-virtual {p1}, Landroid/widget/VideoView;->start()V

    :cond_40
    new-instance p1, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda23;

    invoke-direct {p1, p0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda23;-><init>(Lmod/netmirror/OfflinePlayer;)V

    invoke-virtual {p0, p1}, Lmod/netmirror/OfflinePlayer;->post(Ljava/lang/Runnable;)Z

    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->show()V

    return-void
.end method

.method synthetic lambda$new$9$mod-netmirror-OfflinePlayer()V
    .registers 2

    .line 48
    iget-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->released:Z

    if-nez v0, :cond_15

    iget-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->finished:Z

    if-eqz v0, :cond_15

    iget-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->cancelledNext:Z

    if-nez v0, :cond_15

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->nextEpisodeAction:Ljava/lang/Runnable;

    if-eqz v0, :cond_15

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->nextEpisodeAction:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_15
    return-void
.end method

.method synthetic lambda$nextEpisode$18$mod-netmirror-OfflinePlayer()V
    .registers 3

    .line 101
    const/4 v0, 0x1

    iput-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->cancelledNext:Z

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->upNext:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$optionsMenu$31$mod-netmirror-OfflinePlayer(I)V
    .registers 4

    .line 168
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->nightShade:Landroid/view/View;

    int-to-float p1, p1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/view/View;->setAlpha(F)V

    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->refreshBadges()V

    return-void
.end method

.method synthetic lambda$optionsMenu$32$mod-netmirror-OfflinePlayer(I)Z
    .registers 2

    .line 168
    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-static {p1}, Lmod/netmirror/PlayerSheet;->dismiss(Landroid/app/Activity;)V

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lmod/netmirror/OfflinePlayer;->setLocked(Z)V

    return p1
.end method

.method synthetic lambda$panel$25$mod-netmirror-OfflinePlayer()V
    .registers 2

    .line 149
    iget-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->released:Z

    if-nez v0, :cond_7

    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->show()V

    :cond_7
    return-void
.end method

.method synthetic lambda$perform$24$mod-netmirror-OfflinePlayer(I)V
    .registers 4

    .line 147
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->nightShade:Landroid/view/View;

    int-to-float p1, p1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/view/View;->setAlpha(F)V

    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->refreshBadges()V

    return-void
.end method

.method synthetic lambda$preview$19$mod-netmirror-OfflinePlayer(ILandroid/graphics/Bitmap;)V
    .registers 4

    .line 121
    iget v0, p0, Lmod/netmirror/OfflinePlayer;->generation:I

    if-ne p1, v0, :cond_18

    iget-boolean p1, p0, Lmod/netmirror/OfflinePlayer;->seeking:Z

    if-eqz p1, :cond_18

    iget-boolean p1, p0, Lmod/netmirror/OfflinePlayer;->released:Z

    if-nez p1, :cond_18

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->still:Landroid/widget/ImageView;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->still:Landroid/widget/ImageView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1b

    :cond_18
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    :goto_1b
    return-void
.end method

.method synthetic lambda$preview$20$mod-netmirror-OfflinePlayer(II)V
    .registers 10

    .line 117
    new-instance v6, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v6}, Landroid/media/MediaMetadataRetriever;-><init>()V

    .line 119
    :try_start_5
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->previewUri:Landroid/net/Uri;

    invoke-virtual {v6, v0, v1}, Landroid/media/MediaMetadataRetriever;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 120
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1b

    const-wide/16 v2, 0x3e8

    if-lt v0, v1, :cond_22

    int-to-long v0, p1

    mul-long v1, v0, v2

    const/16 v4, 0x100

    const/16 v5, 0x90

    const/4 v3, 0x2

    move-object v0, v6

    invoke-virtual/range {v0 .. v5}, Landroid/media/MediaMetadataRetriever;->getScaledFrameAtTime(JIII)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_29

    :cond_22
    int-to-long v0, p1

    mul-long/2addr v0, v2

    const/4 p1, 0x2

    invoke-virtual {v6, v0, v1, p1}, Landroid/media/MediaMetadataRetriever;->getFrameAtTime(JI)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 121
    :goto_29
    if-eqz p1, :cond_35

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->handler:Landroid/os/Handler;

    new-instance v1, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda37;

    invoke-direct {v1, p0, p2, p1}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda37;-><init>(Lmod/netmirror/OfflinePlayer;ILandroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_35} :catch_42
    .catchall {:try_start_5 .. :try_end_35} :catchall_3b

    .line 122
    :cond_35
    :try_start_35
    invoke-virtual {v6}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_38} :catch_39

    goto :goto_46

    :catch_39
    move-exception p1

    goto :goto_46

    :catchall_3b
    move-exception p1

    :try_start_3c
    invoke-virtual {v6}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_3c .. :try_end_3f} :catch_40

    goto :goto_41

    :catch_40
    move-exception p2

    :goto_41
    throw p1

    :catch_42
    move-exception p1

    :try_start_43
    invoke-virtual {v6}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_46
    .catch Ljava/lang/Exception; {:try_start_43 .. :try_end_46} :catch_39

    .line 123
    :goto_46
    return-void
.end method

.method synthetic lambda$preview$21$mod-netmirror-OfflinePlayer(II)V
    .registers 5

    .line 116
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->frames:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda29;

    invoke-direct {v1, p0, p1, p2}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda29;-><init>(Lmod/netmirror/OfflinePlayer;II)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$refreshToolbar$23$mod-netmirror-OfflinePlayer(Ljava/lang/String;)V
    .registers 2

    .line 146
    invoke-direct {p0, p1}, Lmod/netmirror/OfflinePlayer;->perform(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$screenSection$26$mod-netmirror-OfflinePlayer(I)Z
    .registers 3

    .line 156
    const/4 v0, 0x1

    if-ne p1, v0, :cond_5

    move p1, v0

    goto :goto_6

    :cond_5
    const/4 p1, 0x0

    :goto_6
    iput-boolean p1, p0, Lmod/netmirror/OfflinePlayer;->fill:Z

    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->applySize()V

    return v0
.end method

.method synthetic lambda$speedSection$27$mod-netmirror-OfflinePlayer([FI)Z
    .registers 8

    .line 158
    iget-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->prepared:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_56

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->media:Landroid/media/MediaPlayer;

    if-nez v0, :cond_a

    goto :goto_56

    :cond_a
    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer;->playing()Z

    move-result v0

    :try_start_e
    iget-object v2, p0, Lmod/netmirror/OfflinePlayer;->media:Landroid/media/MediaPlayer;

    iget-object v3, p0, Lmod/netmirror/OfflinePlayer;->media:Landroid/media/MediaPlayer;

    invoke-virtual {v3}, Landroid/media/MediaPlayer;->getPlaybackParams()Landroid/media/PlaybackParams;

    move-result-object v3

    aget v4, p1, p2

    invoke-virtual {v3, v4}, Landroid/media/PlaybackParams;->setSpeed(F)Landroid/media/PlaybackParams;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/media/MediaPlayer;->setPlaybackParams(Landroid/media/PlaybackParams;)V

    iget-object v2, p0, Lmod/netmirror/OfflinePlayer;->media:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getPlaybackParams()Landroid/media/PlaybackParams;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/PlaybackParams;->getSpeed()F

    move-result v2

    aget p1, p1, p2

    sub-float p1, v2, p1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    float-to-double p1, p1

    const-wide v3, 0x3f847ae147ae147bL    # 0.01

    cmpl-double p1, p1, v3

    if-lez p1, :cond_3c

    return v1

    :cond_3c
    iput v2, p0, Lmod/netmirror/OfflinePlayer;->speed:F

    if-nez v0, :cond_45

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    invoke-virtual {p1}, Landroid/widget/VideoView;->pause()V

    :cond_45
    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->refreshBadges()V
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_48} :catch_4a

    const/4 p1, 0x1

    return p1

    :catch_4a
    move-exception p1

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    const-string p2, "Speed is unavailable for this video"

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_56
    :goto_56
    return v1
.end method

.method synthetic lambda$timerSection$28$mod-netmirror-OfflinePlayer(I)Z
    .registers 8

    .line 160
    if-nez p1, :cond_5

    const-wide/16 v0, 0x0

    goto :goto_1c

    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/16 v2, 0x1e

    const/16 v3, 0x3c

    const/4 v4, 0x0

    const/16 v5, 0xf

    filled-new-array {v4, v5, v2, v3}, [I

    move-result-object v2

    aget p1, v2, p1

    int-to-long v2, p1

    const-wide/32 v4, 0xea60

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    :goto_1c
    iput-wide v0, p0, Lmod/netmirror/OfflinePlayer;->sleepAt:J

    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->refreshBadges()V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$wireGestures$37$mod-netmirror-OfflinePlayer(Landroid/view/GestureDetector;[F[Z[FLandroid/media/AudioManager;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 23

    .line 183
    move-object v1, p0

    move-object/from16 v2, p1

    move-object/from16 v0, p5

    move-object/from16 v3, p7

    iget-boolean v4, v1, Lmod/netmirror/OfflinePlayer;->locked:Z

    if-eqz v4, :cond_10

    invoke-virtual {v2, v3}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0

    :cond_10
    invoke-virtual/range {p7 .. p7}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v4

    const/4 v5, 0x3

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-nez v4, :cond_57

    invoke-virtual/range {p7 .. p7}, Landroid/view/MotionEvent;->getX()F

    move-result v8

    aput v8, p2, v7

    invoke-virtual/range {p7 .. p7}, Landroid/view/MotionEvent;->getY()F

    move-result v8

    aput v8, p2, v6

    aput-boolean v7, p3, v7

    invoke-virtual {v0, v5}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0

    int-to-float v0, v0

    aput v0, p4, v7

    iget-object v0, v1, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    const/4 v8, 0x0

    cmpg-float v8, v0, v8

    if-gez v8, :cond_53

    :try_start_3f
    iget-object v0, v1, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v8, "screen_brightness"

    invoke-static {v0, v8}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v0
    :try_end_4b
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_4b} :catch_50

    int-to-float v0, v0

    const/high16 v8, 0x437f0000    # 255.0f

    div-float/2addr v0, v8

    goto :goto_53

    :catch_50
    move-exception v0

    const/high16 v0, 0x3f000000    # 0.5f

    :cond_53
    :goto_53
    aput v0, p4, v6

    goto/16 :goto_103

    :cond_57
    const/4 v8, 0x2

    if-ne v4, v8, :cond_103

    aget v8, p2, v6

    invoke-virtual/range {p7 .. p7}, Landroid/view/MotionEvent;->getY()F

    move-result v9

    sub-float/2addr v8, v9

    invoke-virtual/range {p7 .. p7}, Landroid/view/MotionEvent;->getX()F

    move-result v9

    aget v10, p2, v7

    sub-float/2addr v9, v10

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v10

    const/16 v11, 0x12

    invoke-direct {p0, v11}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v11

    int-to-float v11, v11

    cmpl-float v10, v10, v11

    if-lez v10, :cond_89

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v10

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    const v11, 0x3fb33333    # 1.4f

    mul-float/2addr v9, v11

    cmpl-float v9, v10, v9

    if-lez v9, :cond_89

    aput-boolean v6, p3, v7

    :cond_89
    aget-boolean v9, p3, v7

    if-eqz v9, :cond_103

    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer;->getHeight()I

    move-result v2

    invoke-static {v6, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v8, v2

    const/high16 v2, 0x3fc00000    # 1.5f

    mul-float/2addr v8, v2

    aget v2, p2, v7

    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    cmpg-float v2, v2, v3

    const/high16 v3, 0x42c80000    # 100.0f

    if-gez v2, :cond_d8

    aget v0, p4, v6

    add-float/2addr v0, v8

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v2, 0x3cf5c28f    # 0.03f

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v2, v1, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    iput v0, v2, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    iget-object v4, v1, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    mul-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-direct {p0, v6, v0}, Lmod/netmirror/OfflinePlayer;->showLevel(ZI)V

    goto :goto_102

    :cond_d8
    invoke-virtual {v0, v5}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v2

    aget v4, p4, v7

    int-to-float v9, v2

    mul-float/2addr v8, v9

    add-float/2addr v4, v8

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v7, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {v0, v5, v4, v7}, Landroid/media/AudioManager;->setStreamVolume(III)V

    if-nez v2, :cond_f4

    move v0, v7

    goto :goto_ff

    :cond_f4
    invoke-virtual {v0, v5}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v3

    div-float/2addr v0, v9

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    :goto_ff
    invoke-direct {p0, v7, v0}, Lmod/netmirror/OfflinePlayer;->showLevel(ZI)V

    :goto_102
    return v6

    :cond_103
    :goto_103
    aget-boolean v0, p3, v7

    if-eqz v0, :cond_128

    if-eq v4, v6, :cond_10b

    if-ne v4, v5, :cond_128

    :cond_10b
    invoke-virtual/range {p7 .. p7}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v7

    invoke-virtual/range {p7 .. p7}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v9

    invoke-virtual/range {p7 .. p7}, Landroid/view/MotionEvent;->getX()F

    move-result v12

    invoke-virtual/range {p7 .. p7}, Landroid/view/MotionEvent;->getY()F

    move-result v13

    const/4 v14, 0x0

    const/4 v11, 0x3

    invoke-static/range {v7 .. v14}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    return v6

    :cond_128
    invoke-virtual {v2, v3}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public nextEpisode(JLjava/lang/String;Ljava/lang/Runnable;)V
    .registers 11

    .line 93
    iput-object p4, p0, Lmod/netmirror/OfflinePlayer;->nextEpisodeAction:Ljava/lang/Runnable;

    iput-object p3, p0, Lmod/netmirror/OfflinePlayer;->nextName:Ljava/lang/String;

    .line 95
    new-instance p3, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-direct {p3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lmod/netmirror/OfflinePlayer;->upNext:Landroid/widget/LinearLayout;

    iget-object p3, p0, Lmod/netmirror/OfflinePlayer;->upNext:Landroid/widget/LinearLayout;

    const/4 v0, 0x1

    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object p3, p0, Lmod/netmirror/OfflinePlayer;->upNext:Landroid/widget/LinearLayout;

    const/16 v1, 0xa

    invoke-direct {p0, v1}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v2

    const/16 v3, 0x8

    invoke-direct {p0, v3}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v5

    invoke-virtual {p3, v2, v4, v1, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object p3, p0, Lmod/netmirror/OfflinePlayer;->upNext:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->pane()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 96
    new-instance p3, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-direct {p3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    invoke-virtual {p3, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 97
    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v2, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-static {v2, p1, p2, v1, v0}, Lmod/netmirror/OfflineThumbnails;->bind(Landroid/content/Context;JLandroid/widget/ImageView;Z)V

    .line 98
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 p2, 0x44

    invoke-direct {p0, p2}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result p2

    const/16 v0, 0x26

    invoke-direct {p0, v0}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v0

    invoke-direct {p1, p2, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p3, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    const-string p1, ""

    const/16 p2, 0xd

    invoke-direct {p0, p1, p2}, Lmod/netmirror/OfflinePlayer;->label(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer;->countdown:Landroid/widget/TextView;

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->countdown:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->setSingleLine()V

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->countdown:Landroid/widget/TextView;

    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->countdown:Landroid/widget/TextView;

    invoke-direct {p0, v3}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result p2

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0, v0, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->countdown:Landroid/widget/TextView;

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p2, v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p3, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->upNext:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 100
    new-instance p1, Landroid/widget/LinearLayout;

    iget-object p2, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-direct {p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p2, 0x6

    invoke-direct {p0, p2}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result p2

    invoke-virtual {p1, v0, p2, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 101
    new-instance p2, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda17;

    invoke-direct {p2, p0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda17;-><init>(Lmod/netmirror/OfflinePlayer;)V

    const-string p3, "Cancel"

    invoke-direct {p0, p3, p2}, Lmod/netmirror/OfflinePlayer;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object p2

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x2c

    invoke-direct {p0, v4}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result v5

    invoke-direct {p3, v0, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 102
    const-string p2, "Play now"

    invoke-direct {p0, p2, p4}, Lmod/netmirror/OfflinePlayer;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object p2

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v4}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result p4

    invoke-direct {p3, v0, p4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p2, p0, Lmod/netmirror/OfflinePlayer;->upNext:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 103
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 p2, 0x100

    invoke-direct {p0, p2}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result p2

    const/16 p3, 0x55

    invoke-direct {p1, p2, v1, p3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/16 p2, 0x14

    invoke-direct {p0, p2}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result p2

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    const/16 p2, 0x6c

    invoke-direct {p0, p2}, Lmod/netmirror/OfflinePlayer;->dp(I)I

    move-result p2

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object p2, p0, Lmod/netmirror/OfflinePlayer;->upNext:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object p2, p0, Lmod/netmirror/OfflinePlayer;->upNext:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p2, p1}, Lmod/netmirror/OfflinePlayer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 104
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 154
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    new-instance p1, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda23;

    invoke-direct {p1, p0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda23;-><init>(Lmod/netmirror/OfflinePlayer;)V

    invoke-virtual {p0, p1}, Lmod/netmirror/OfflinePlayer;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public pause()V
    .registers 2

    .line 68
    const/4 v0, 0x0

    iput-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->desiredPlay:Z

    iget-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->prepared:Z

    if-eqz v0, :cond_c

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->pause()V

    :cond_c
    return-void
.end method

.method public pip(Z)V
    .registers 5

    .line 67
    iput-boolean p1, p0, Lmod/netmirror/OfflinePlayer;->inPip:Z

    const/16 v0, 0x8

    if-eqz p1, :cond_f

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->upNext:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_f

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->upNext:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_f
    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->controls:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_15

    move v2, v0

    goto :goto_16

    :cond_15
    const/4 v2, 0x0

    :goto_16
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->skipIntro:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setVisibility(I)V

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->unlock:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setVisibility(I)V

    if-nez p1, :cond_28

    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->show()V

    :cond_28
    return-void
.end method

.method public playing()Z
    .registers 3

    .line 66
    const/4 v0, 0x0

    :try_start_1
    iget-boolean v1, p0, Lmod/netmirror/OfflinePlayer;->prepared:Z

    if-eqz v1, :cond_e

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    invoke-virtual {v1}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v1
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_b} :catch_f

    if-eqz v1, :cond_e

    const/4 v0, 0x1

    :cond_e
    return v0

    :catch_f
    move-exception v1

    return v0
.end method

.method public position()I
    .registers 2

    .line 64
    :try_start_0
    iget-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->prepared:Z

    if-eqz v0, :cond_b

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->getCurrentPosition()I

    move-result v0

    goto :goto_d

    :cond_b
    iget v0, p0, Lmod/netmirror/OfflinePlayer;->initialPosition:I
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_e

    :goto_d
    return v0

    :catch_e
    move-exception v0

    iget v0, p0, Lmod/netmirror/OfflinePlayer;->initialPosition:I

    return v0
.end method

.method public preferAudio(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 177
    const-string v0, ""

    if-nez p1, :cond_5

    move-object p1, v0

    :cond_5
    iput-object p1, p0, Lmod/netmirror/OfflinePlayer;->preferredLanguage:Ljava/lang/String;

    if-nez p2, :cond_a

    move-object p2, v0

    :cond_a
    iput-object p2, p0, Lmod/netmirror/OfflinePlayer;->preferredAudio:Ljava/lang/String;

    iget-boolean p1, p0, Lmod/netmirror/OfflinePlayer;->prepared:Z

    if-eqz p1, :cond_13

    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->applyPreferredAudio()V

    :cond_13
    return-void
.end method

.method public release()V
    .registers 3

    .line 129
    const/4 v0, 0x1

    iput-boolean v0, p0, Lmod/netmirror/OfflinePlayer;->released:Z

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->frames:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lmod/netmirror/PlaybackLoading;->update(Landroid/app/Activity;Z)V

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lmod/netmirror/PlayerSheet;->dismiss(Landroid/app/Activity;)V

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->stopPlayback()V

    iput-object v1, p0, Lmod/netmirror/OfflinePlayer;->media:Landroid/media/MediaPlayer;

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v1, p0, Lmod/netmirror/OfflinePlayer;->originalBrightness:F

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method public resume(Z)V
    .registers 2

    .line 69
    iput-boolean p1, p0, Lmod/netmirror/OfflinePlayer;->desiredPlay:Z

    if-eqz p1, :cond_14

    iget-boolean p1, p0, Lmod/netmirror/OfflinePlayer;->prepared:Z

    if-eqz p1, :cond_14

    iget-boolean p1, p0, Lmod/netmirror/OfflinePlayer;->finished:Z

    if-nez p1, :cond_14

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    invoke-virtual {p1}, Landroid/widget/VideoView;->start()V

    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->show()V

    :cond_14
    return-void
.end method

.method public setDownloadInfo(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 174
    const-string v0, "nf"

    invoke-virtual {p0, p1, p2, v0}, Lmod/netmirror/OfflinePlayer;->setDownloadInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setDownloadInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 175
    if-nez p3, :cond_4

    const-string p3, "nf"

    :cond_4
    iput-object p3, p0, Lmod/netmirror/OfflinePlayer;->provider:Ljava/lang/String;

    invoke-direct {p0}, Lmod/netmirror/OfflinePlayer;->refreshToolbar()V

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_13

    :cond_11
    const-string p1, "Original file"

    :cond_13
    iput-object p1, p0, Lmod/netmirror/OfflinePlayer;->downloadQuality:Ljava/lang/String;

    if-nez p2, :cond_19

    const-string p2, ""

    :cond_19
    iput-object p2, p0, Lmod/netmirror/OfflinePlayer;->downloadAudio:Ljava/lang/String;

    return-void
.end method

.method public setIntroInfo(Lorg/json/JSONObject;J)V
    .registers 4

    .line 169
    invoke-static {p1, p2, p3}, Lmod/netmirror/IntroTimings;->title(Lorg/json/JSONObject;J)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lmod/netmirror/OfflinePlayer;->introTitle:Ljava/lang/String;

    invoke-static {p1}, Lmod/netmirror/IntroTimings;->season(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lmod/netmirror/OfflinePlayer;->introSeason:Ljava/lang/String;

    const-string p2, "intro"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer;->embeddedIntro:Lorg/json/JSONObject;

    return-void
.end method

.method public viewportChanged()V
    .registers 2

    .line 152
    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer;->requestLayout()V

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->requestLayout()V

    new-instance v0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda23;

    invoke-direct {v0, p0}, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda23;-><init>(Lmod/netmirror/OfflinePlayer;)V

    invoke-virtual {p0, v0}, Lmod/netmirror/OfflinePlayer;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer.AnonymousClass1 (mod.netmirror.OfflinePlayer$1)
.class Lmod/netmirror/OfflinePlayer$1;
.super Ljava/lang/Object;
.source "OfflinePlayer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/OfflinePlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 22
    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 22
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->access$000(Lmod/netmirror/OfflinePlayer;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->access$100(Lmod/netmirror/OfflinePlayer;)V

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->access$200(Lmod/netmirror/OfflinePlayer;)V

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->access$300(Lmod/netmirror/OfflinePlayer;)V

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->access$400(Lmod/netmirror/OfflinePlayer;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c6

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->position()I

    move-result v0

    iget-object v2, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v2}, Lmod/netmirror/OfflinePlayer;->duration()I

    move-result v2

    iget-object v3, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    sub-int v4, v2, v0

    invoke-static {v3, v4}, Lmod/netmirror/OfflinePlayer;->access$500(Lmod/netmirror/OfflinePlayer;I)V

    iget-object v3, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v3}, Lmod/netmirror/OfflinePlayer;->access$600(Lmod/netmirror/OfflinePlayer;)Z

    move-result v3

    if-nez v3, :cond_5d

    iget-object v3, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v3}, Lmod/netmirror/OfflinePlayer;->access$700(Lmod/netmirror/OfflinePlayer;)Landroid/widget/SeekBar;

    move-result-object v3

    if-lez v2, :cond_4c

    int-to-long v5, v0

    const-wide/16 v7, 0x3e8

    mul-long/2addr v5, v7

    int-to-long v7, v2

    div-long/2addr v5, v7

    long-to-int v5, v5

    goto :goto_4d

    :cond_4c
    move v5, v1

    :goto_4d
    invoke-virtual {v3, v5}, Landroid/widget/SeekBar;->setProgress(I)V

    iget-object v3, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v3}, Lmod/netmirror/OfflinePlayer;->access$800(Lmod/netmirror/OfflinePlayer;)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->time(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_5d
    iget-object v3, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v3}, Lmod/netmirror/OfflinePlayer;->access$900(Lmod/netmirror/OfflinePlayer;)Landroid/widget/TextView;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u2212"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v4}, Lmod/netmirror/OfflinePlayer;->time(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v3, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v3}, Lmod/netmirror/OfflinePlayer;->access$1000(Lmod/netmirror/OfflinePlayer;)Lmod/netmirror/OfflinePlayer$Icon;

    move-result-object v3

    iget-object v4, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v4}, Lmod/netmirror/OfflinePlayer;->playing()Z

    move-result v4

    if-eqz v4, :cond_92

    const-string v4, "pause"

    goto :goto_94

    :cond_92
    const-string v4, "play"

    :goto_94
    iput-object v4, v3, Lmod/netmirror/OfflinePlayer$Icon;->type:Ljava/lang/String;

    iget-object v3, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v3}, Lmod/netmirror/OfflinePlayer;->access$1000(Lmod/netmirror/OfflinePlayer;)Lmod/netmirror/OfflinePlayer$Icon;

    move-result-object v3

    iget-object v4, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v4}, Lmod/netmirror/OfflinePlayer;->playing()Z

    move-result v4

    if-eqz v4, :cond_a7

    const-string v4, "Pause"

    goto :goto_a9

    :cond_a7
    const-string v4, "Play"

    :goto_a9
    invoke-virtual {v3, v4}, Lmod/netmirror/OfflinePlayer$Icon;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v3, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v3}, Lmod/netmirror/OfflinePlayer;->access$1000(Lmod/netmirror/OfflinePlayer;)Lmod/netmirror/OfflinePlayer$Icon;

    move-result-object v3

    invoke-virtual {v3}, Lmod/netmirror/OfflinePlayer$Icon;->invalidate()V

    iget-object v3, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v3}, Lmod/netmirror/OfflinePlayer;->access$1100(Lmod/netmirror/OfflinePlayer;)Z

    move-result v3

    if-nez v3, :cond_c6

    iget-object v3, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v3}, Lmod/netmirror/OfflinePlayer;->access$1200(Lmod/netmirror/OfflinePlayer;)Lmod/netmirror/OfflinePlayer$Listener;

    move-result-object v3

    invoke-interface {v3, v0, v2}, Lmod/netmirror/OfflinePlayer$Listener;->progress(II)V

    :cond_c6
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->access$1300(Lmod/netmirror/OfflinePlayer;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_fe

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->access$1300(Lmod/netmirror/OfflinePlayer;)J

    move-result-wide v6

    cmp-long v0, v2, v6

    if-ltz v0, :cond_fe

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0, v4, v5}, Lmod/netmirror/OfflinePlayer;->access$1302(Lmod/netmirror/OfflinePlayer;J)J

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->pause()V

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->access$1400(Lmod/netmirror/OfflinePlayer;)V

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->access$1500(Lmod/netmirror/OfflinePlayer;)Landroid/app/Activity;

    move-result-object v0

    const-string v2, "Sleep timer finished"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_fe
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->access$1500(Lmod/netmirror/OfflinePlayer;)Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v1}, Lmod/netmirror/OfflinePlayer;->playing()Z

    move-result v1

    invoke-static {v0, v1}, Lmod/netmirror/PlayerPip;->prepare(Landroid/app/Activity;Z)V

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$1;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->access$1600(Lmod/netmirror/OfflinePlayer;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer.AnonymousClass2 (mod.netmirror.OfflinePlayer$2)
.class Lmod/netmirror/OfflinePlayer$2;
.super Ljava/lang/Object;
.source "OfflinePlayer.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmod/netmirror/OfflinePlayer;-><init>(Landroid/app/Activity;Ljava/lang/String;Landroid/net/Uri;IZLmod/netmirror/OfflinePlayer$Listener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 42
    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$2;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 6

    .line 42
    if-eqz p3, :cond_21

    int-to-long p1, p2

    iget-object p3, p0, Lmod/netmirror/OfflinePlayer$2;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {p3}, Lmod/netmirror/OfflinePlayer;->duration()I

    move-result p3

    int-to-long v0, p3

    mul-long/2addr p1, v0

    const-wide/16 v0, 0x3e8

    div-long/2addr p1, v0

    long-to-int p1, p1

    iget-object p2, p0, Lmod/netmirror/OfflinePlayer$2;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {p2}, Lmod/netmirror/OfflinePlayer;->access$800(Lmod/netmirror/OfflinePlayer;)Landroid/widget/TextView;

    move-result-object p2

    invoke-static {p1}, Lmod/netmirror/OfflinePlayer;->time(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p2, p0, Lmod/netmirror/OfflinePlayer$2;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {p2, p1}, Lmod/netmirror/OfflinePlayer;->access$1800(Lmod/netmirror/OfflinePlayer;I)V

    :cond_21
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 3

    .line 42
    iget-object p1, p0, Lmod/netmirror/OfflinePlayer$2;->this$0:Lmod/netmirror/OfflinePlayer;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lmod/netmirror/OfflinePlayer;->access$602(Lmod/netmirror/OfflinePlayer;Z)Z

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer$2;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {p1}, Lmod/netmirror/OfflinePlayer;->access$1600(Lmod/netmirror/OfflinePlayer;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$2;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->access$1700(Lmod/netmirror/OfflinePlayer;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 8

    .line 42
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$2;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->access$1908(Lmod/netmirror/OfflinePlayer;)I

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$2;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->access$2000(Lmod/netmirror/OfflinePlayer;)Ljava/lang/Runnable;

    move-result-object v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$2;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->access$1600(Lmod/netmirror/OfflinePlayer;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer$2;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v1}, Lmod/netmirror/OfflinePlayer;->access$2000(Lmod/netmirror/OfflinePlayer;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_1c
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$2;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->access$2100(Lmod/netmirror/OfflinePlayer;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$2;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->access$2200(Lmod/netmirror/OfflinePlayer;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$2;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->access$400(Lmod/netmirror/OfflinePlayer;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_58

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$2;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0, v1}, Lmod/netmirror/OfflinePlayer;->access$1102(Lmod/netmirror/OfflinePlayer;Z)Z

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$2;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->access$2300(Lmod/netmirror/OfflinePlayer;)Landroid/widget/VideoView;

    move-result-object v0

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    int-to-long v2, p1

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer$2;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {p1}, Lmod/netmirror/OfflinePlayer;->duration()I

    move-result p1

    int-to-long v4, p1

    mul-long/2addr v2, v4

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    long-to-int p1, v2

    invoke-virtual {v0, p1}, Landroid/widget/VideoView;->seekTo(I)V

    :cond_58
    iget-object p1, p0, Lmod/netmirror/OfflinePlayer$2;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {p1, v1}, Lmod/netmirror/OfflinePlayer;->access$602(Lmod/netmirror/OfflinePlayer;Z)Z

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer$2;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {p1}, Lmod/netmirror/OfflinePlayer;->access$1400(Lmod/netmirror/OfflinePlayer;)V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer.AnonymousClass3 (mod.netmirror.OfflinePlayer$3)
.class Lmod/netmirror/OfflinePlayer$3;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "OfflinePlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmod/netmirror/OfflinePlayer;->wireGestures(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 182
    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$3;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onSingleTapConfirmed$0$mod-netmirror-OfflinePlayer$3()V
    .registers 3

    .line 182
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$3;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->access$2600(Lmod/netmirror/OfflinePlayer;)Landroid/widget/FrameLayout;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void
.end method

.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 182
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$3;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->access$2400(Lmod/netmirror/OfflinePlayer;)Z

    move-result v0

    if-nez v0, :cond_30

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$3;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-static {v0, v1, v2}, Lmod/netmirror/CinemaMotion;->pulse(Landroid/widget/FrameLayout;FF)V

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$3;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer$3;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v1}, Lmod/netmirror/OfflinePlayer;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    cmpg-float p1, p1, v1

    if-gez p1, :cond_2b

    const/16 p1, -0x2710

    goto :goto_2d

    :cond_2b
    const/16 p1, 0x2710

    :goto_2d
    invoke-static {v0, p1}, Lmod/netmirror/OfflinePlayer;->access$2700(Lmod/netmirror/OfflinePlayer;I)V

    :cond_30
    const/4 p1, 0x1

    return p1
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .registers 2

    .line 182
    const/4 p1, 0x1

    return p1
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 182
    iget-object p1, p0, Lmod/netmirror/OfflinePlayer$3;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {p1}, Lmod/netmirror/OfflinePlayer;->access$2400(Lmod/netmirror/OfflinePlayer;)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_14

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer$3;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {p1}, Lmod/netmirror/OfflinePlayer;->access$2500(Lmod/netmirror/OfflinePlayer;)Landroid/widget/Button;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    return v0

    :cond_14
    iget-object p1, p0, Lmod/netmirror/OfflinePlayer$3;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {p1}, Lmod/netmirror/OfflinePlayer;->access$2600(Lmod/netmirror/OfflinePlayer;)Landroid/widget/FrameLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_4d

    iget-object p1, p0, Lmod/netmirror/OfflinePlayer$3;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {p1}, Lmod/netmirror/OfflinePlayer;->access$2600(Lmod/netmirror/OfflinePlayer;)Landroid/widget/FrameLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer$3;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v1}, Lmod/netmirror/OfflinePlayer;->access$1500(Lmod/netmirror/OfflinePlayer;)Landroid/app/Activity;

    move-result-object v1

    invoke-static {v1}, Lmod/netmirror/CinemaMotion;->enabled(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_3e

    const-wide/16 v1, 0xa0

    goto :goto_40

    :cond_3e
    const-wide/16 v1, 0x0

    :goto_40
    invoke-virtual {p1, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v1, Lmod/netmirror/OfflinePlayer$3$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lmod/netmirror/OfflinePlayer$3$$ExternalSyntheticLambda0;-><init>(Lmod/netmirror/OfflinePlayer$3;)V

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    goto :goto_52

    :cond_4d
    iget-object p1, p0, Lmod/netmirror/OfflinePlayer$3;->this$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {p1}, Lmod/netmirror/OfflinePlayer;->access$1400(Lmod/netmirror/OfflinePlayer;)V

    :goto_52
    return v0
.end method

###### Class mod.netmirror.OfflinePlayer$3$$ExternalSyntheticLambda0 (mod.netmirror.OfflinePlayer$3$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/OfflinePlayer$3$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer$3;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer$3;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$3$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/OfflinePlayer$3;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$3$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/OfflinePlayer$3;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer$3;->lambda$onSingleTapConfirmed$0$mod-netmirror-OfflinePlayer$3()V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer.Icon (mod.netmirror.OfflinePlayer$Icon)
.class final Lmod/netmirror/OfflinePlayer$Icon;
.super Landroid/view/View;
.source "OfflinePlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/OfflinePlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Icon"
.end annotation


# instance fields
.field final p:Landroid/graphics/Paint;

.field type:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .line 186
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$Icon;->p:Landroid/graphics/Paint;

    iput-object p2, p0, Lmod/netmirror/OfflinePlayer$Icon;->type:Ljava/lang/String;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lmod/netmirror/OfflinePlayer$Icon;->setFocusable(Z)V

    invoke-virtual {p0, p1}, Lmod/netmirror/OfflinePlayer$Icon;->setClickable(Z)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 8

    .line 187
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer$Icon;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer$Icon;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x42800000    # 64.0f

    div-float v1, v0, v1

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer$Icon;->getWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v0

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer$Icon;->getHeight()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v4, v0

    div-float/2addr v4, v3

    invoke-virtual {p1, v2, v4}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {p1, v1, v1}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$Icon;->p:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$Icon;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x40200000    # 2.5f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$Icon;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$Icon;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$Icon;->type:Ljava/lang/String;

    const-string v1, "previous"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/high16 v2, 0x42000000    # 32.0f

    if-nez v0, :cond_e9

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$Icon;->type:Ljava/lang/String;

    const-string v3, "next"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_60

    goto/16 :goto_e9

    .line 190
    :cond_60
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$Icon;->type:Ljava/lang/String;

    const-string v1, "back"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_90

    const/high16 v4, 0x42000000    # 32.0f

    iget-object v5, p0, Lmod/netmirror/OfflinePlayer$Icon;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x42200000    # 40.0f

    const/high16 v2, 0x41900000    # 18.0f

    const/high16 v3, 0x41c00000    # 24.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/high16 v4, 0x42380000    # 46.0f

    iget-object v5, p0, Lmod/netmirror/OfflinePlayer$Icon;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x41c00000    # 24.0f

    const/high16 v2, 0x42000000    # 32.0f

    const/high16 v3, 0x42200000    # 40.0f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/high16 v4, 0x42000000    # 32.0f

    iget-object v5, p0, Lmod/netmirror/OfflinePlayer$Icon;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x42400000    # 48.0f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_11e

    :cond_90
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$Icon;->type:Ljava/lang/String;

    const-string v1, "play"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c0

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$Icon;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    const/high16 v1, 0x41880000    # 17.0f

    const/high16 v3, 0x41c80000    # 25.0f

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v1, 0x423c0000    # 47.0f

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v1, 0x42400000    # 48.0f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_11e

    :cond_c0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$Icon;->type:Ljava/lang/String;

    const-string v1, "pause"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11e

    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$Icon;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v4, 0x423c0000    # 47.0f

    iget-object v5, p0, Lmod/netmirror/OfflinePlayer$Icon;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x41b00000    # 22.0f

    const/high16 v2, 0x41880000    # 17.0f

    const/high16 v3, 0x41e80000    # 29.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v5, p0, Lmod/netmirror/OfflinePlayer$Icon;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x42100000    # 36.0f

    const/high16 v3, 0x422c0000    # 43.0f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_11e

    .line 188
    :cond_e9
    :goto_e9
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$Icon;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f8

    const/high16 v0, -0x40800000    # -1.0f

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0, v1, v2, v2}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 189
    :cond_f8
    const/high16 v4, 0x42000000    # 32.0f

    iget-object v5, p0, Lmod/netmirror/OfflinePlayer$Icon;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x41a80000    # 21.0f

    const/high16 v2, 0x41980000    # 19.0f

    const/high16 v3, 0x421c0000    # 39.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/high16 v4, 0x42340000    # 45.0f

    iget-object v5, p0, Lmod/netmirror/OfflinePlayer$Icon;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x421c0000    # 39.0f

    const/high16 v2, 0x42000000    # 32.0f

    const/high16 v3, 0x41a80000    # 21.0f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v5, p0, Lmod/netmirror/OfflinePlayer$Icon;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x42300000    # 44.0f

    const/high16 v2, 0x41980000    # 19.0f

    const/high16 v3, 0x42300000    # 44.0f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 190
    :cond_11e
    :goto_11e
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer.LevelMeter (mod.netmirror.OfflinePlayer$LevelMeter)
.class final Lmod/netmirror/OfflinePlayer$LevelMeter;
.super Landroid/view/View;
.source "OfflinePlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/OfflinePlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LevelMeter"
.end annotation


# instance fields
.field brightness:Z

.field private final paint:Landroid/graphics/Paint;

.field percent:I


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 121
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 119
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$LevelMeter;->paint:Landroid/graphics/Paint;

    .line 121
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 12

    .line 123
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 124
    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer$LevelMeter;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x42500000    # 52.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lmod/netmirror/OfflinePlayer$LevelMeter;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x43060000    # 134.0f

    div-float/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 125
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$LevelMeter;->paint:Landroid/graphics/Paint;

    const v1, -0x4fdfdfe0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 126
    const/high16 v8, 0x41b80000    # 23.0f

    iget-object v9, p0, Lmod/netmirror/OfflinePlayer$LevelMeter;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/high16 v5, 0x424c0000    # 51.0f

    const/high16 v6, 0x43060000    # 134.0f

    const/high16 v7, 0x41b80000    # 23.0f

    move-object v2, p1

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 127
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$LevelMeter;->paint:Landroid/graphics/Paint;

    const v1, 0x70ffffff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 128
    const/high16 v8, 0x40800000    # 4.0f

    iget-object v9, p0, Lmod/netmirror/OfflinePlayer$LevelMeter;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x41b00000    # 22.0f

    const/high16 v4, 0x41d00000    # 26.0f

    const/high16 v5, 0x41f00000    # 30.0f

    const/high16 v6, 0x42d20000    # 105.0f

    const/high16 v7, 0x40800000    # 4.0f

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 129
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$LevelMeter;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 130
    iget v0, p0, Lmod/netmirror/OfflinePlayer$LevelMeter;->percent:I

    if-lez v0, :cond_6e

    iget v0, p0, Lmod/netmirror/OfflinePlayer$LevelMeter;->percent:I

    mul-int/lit8 v0, v0, 0x4f

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x42d20000    # 105.0f

    sub-float v4, v1, v0

    const/high16 v8, 0x40800000    # 4.0f

    iget-object v9, p0, Lmod/netmirror/OfflinePlayer$LevelMeter;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x41b00000    # 22.0f

    const/high16 v5, 0x41f00000    # 30.0f

    const/high16 v6, 0x42d20000    # 105.0f

    const/high16 v7, 0x40800000    # 4.0f

    move-object v2, p1

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 131
    :cond_6e
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$LevelMeter;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 132
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$LevelMeter;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 133
    iget-boolean v0, p0, Lmod/netmirror/OfflinePlayer$LevelMeter;->brightness:Z

    if-eqz v0, :cond_83

    const-string v0, "Bright"

    goto :goto_85

    :cond_83
    const-string v0, "Volume"

    :goto_85
    const/high16 v1, 0x41880000    # 17.0f

    iget-object v2, p0, Lmod/netmirror/OfflinePlayer$LevelMeter;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x41d00000    # 26.0f

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 134
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$LevelMeter;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 135
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lmod/netmirror/OfflinePlayer$LevelMeter;->percent:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x42f80000    # 124.0f

    iget-object v2, p0, Lmod/netmirror/OfflinePlayer$LevelMeter;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 136
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 137
    return-void
.end method

###### Class mod.netmirror.OfflinePlayer.Listener (mod.netmirror.OfflinePlayer$Listener)
.class public interface abstract Lmod/netmirror/OfflinePlayer$Listener;
.super Ljava/lang/Object;
.source "OfflinePlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/OfflinePlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Listener"
.end annotation


# virtual methods
.method public abstract back()V
.end method

.method public abstract completed()V
.end method

.method public abstract error()V
.end method

.method public abstract progress(II)V
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda0 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;

.field public final synthetic f$1:Landroid/view/GestureDetector;

.field public final synthetic f$2:[F

.field public final synthetic f$3:[Z

.field public final synthetic f$4:[F

.field public final synthetic f$5:Landroid/media/AudioManager;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;Landroid/view/GestureDetector;[F[Z[FLandroid/media/AudioManager;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/OfflinePlayer;

    iput-object p2, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda0;->f$1:Landroid/view/GestureDetector;

    iput-object p3, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda0;->f$2:[F

    iput-object p4, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda0;->f$3:[Z

    iput-object p5, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda0;->f$4:[F

    iput-object p6, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda0;->f$5:Landroid/media/AudioManager;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 11

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/OfflinePlayer;

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda0;->f$1:Landroid/view/GestureDetector;

    iget-object v2, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda0;->f$2:[F

    iget-object v3, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda0;->f$3:[Z

    iget-object v4, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda0;->f$4:[F

    iget-object v5, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda0;->f$5:Landroid/media/AudioManager;

    move-object v6, p1

    move-object v7, p2

    invoke-virtual/range {v0 .. v7}, Lmod/netmirror/OfflinePlayer;->lambda$wireGestures$37$mod-netmirror-OfflinePlayer(Landroid/view/GestureDetector;[F[Z[FLandroid/media/AudioManager;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda1 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda1)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda1;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda1;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->lambda$new$1$mod-netmirror-OfflinePlayer()V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda10 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda10)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda10;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda10;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->lambda$new$3$mod-netmirror-OfflinePlayer()V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda11 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda11)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda11;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda11;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->lambda$new$4$mod-netmirror-OfflinePlayer()V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda12 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda12)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda12;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda12;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->lambda$new$5$mod-netmirror-OfflinePlayer()V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda13 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda13)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda13;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda13;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0, p1, p2}, Lmod/netmirror/OfflinePlayer;->lambda$new$6$mod-netmirror-OfflinePlayer(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda14 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda14)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda14;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final onPrepared(Landroid/media/MediaPlayer;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda14;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0, p1}, Lmod/netmirror/OfflinePlayer;->lambda$new$8$mod-netmirror-OfflinePlayer(Landroid/media/MediaPlayer;)V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda15 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda15)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;

.field public final synthetic f$1:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;Ljava/lang/Runnable;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda15;->f$0:Lmod/netmirror/OfflinePlayer;

    iput-object p2, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda15;->f$1:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda15;->f$0:Lmod/netmirror/OfflinePlayer;

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda15;->f$1:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p1}, Lmod/netmirror/OfflinePlayer;->lambda$icon$16$mod-netmirror-OfflinePlayer(Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda16 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda16)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Runnable;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda16;->f$0:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda16;->f$0:Ljava/lang/Runnable;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->lambda$episodeButton$17(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda17 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda17)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda17;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda17;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->lambda$nextEpisode$18$mod-netmirror-OfflinePlayer()V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda18 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda18)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lmod/netmirror/PlayerSheet$Pick;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda18;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final choose(I)Z
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda18;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0, p1}, Lmod/netmirror/OfflinePlayer;->lambda$timerSection$28$mod-netmirror-OfflinePlayer(I)Z

    move-result p1

    return p1
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda19 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda19)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;

.field public final synthetic f$1:[Landroid/widget/EditText;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;[Landroid/widget/EditText;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda19;->f$0:Lmod/netmirror/OfflinePlayer;

    iput-object p2, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda19;->f$1:[Landroid/widget/EditText;

    iput p3, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda19;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda19;->f$0:Lmod/netmirror/OfflinePlayer;

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda19;->f$1:[Landroid/widget/EditText;

    iget v2, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda19;->f$2:I

    invoke-virtual {v0, v1, v2}, Lmod/netmirror/OfflinePlayer;->lambda$introMenu$33$mod-netmirror-OfflinePlayer([Landroid/widget/EditText;I)V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda2 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda2)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda2;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final onCompletion(Landroid/media/MediaPlayer;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda2;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0, p1}, Lmod/netmirror/OfflinePlayer;->lambda$new$10$mod-netmirror-OfflinePlayer(Landroid/media/MediaPlayer;)V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda20 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda20)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;

.field public final synthetic f$1:[Landroid/widget/EditText;

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:Landroid/widget/CheckBox;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;[Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/CheckBox;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda20;->f$0:Lmod/netmirror/OfflinePlayer;

    iput-object p2, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda20;->f$1:[Landroid/widget/EditText;

    iput-object p3, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda20;->f$2:Landroid/widget/TextView;

    iput-object p4, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda20;->f$3:Landroid/widget/CheckBox;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda20;->f$0:Lmod/netmirror/OfflinePlayer;

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda20;->f$1:[Landroid/widget/EditText;

    iget-object v2, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda20;->f$2:Landroid/widget/TextView;

    iget-object v3, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda20;->f$3:Landroid/widget/CheckBox;

    invoke-virtual {v0, v1, v2, v3}, Lmod/netmirror/OfflinePlayer;->lambda$introMenu$34$mod-netmirror-OfflinePlayer([Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/CheckBox;)V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda21 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda21)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda21;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda21;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->lambda$introMenu$35$mod-netmirror-OfflinePlayer()V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda22 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda22)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda22;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda22;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->lambda$introMenu$36$mod-netmirror-OfflinePlayer()V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda24 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda24)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;

.field public final synthetic f$1:I

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;II)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda24;->f$0:Lmod/netmirror/OfflinePlayer;

    iput p2, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda24;->f$1:I

    iput p3, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda24;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda24;->f$0:Lmod/netmirror/OfflinePlayer;

    iget v1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda24;->f$1:I

    iget v2, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda24;->f$2:I

    invoke-virtual {v0, v1, v2}, Lmod/netmirror/OfflinePlayer;->lambda$preview$21$mod-netmirror-OfflinePlayer(II)V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda25 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda25)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda25;->f$0:Lmod/netmirror/OfflinePlayer;

    iput-object p2, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda25;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda25;->f$0:Lmod/netmirror/OfflinePlayer;

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda25;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lmod/netmirror/OfflinePlayer;->lambda$refreshToolbar$23$mod-netmirror-OfflinePlayer(Ljava/lang/String;)V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda26 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda26)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;

.field public final synthetic f$1:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;Landroid/view/View;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda26;->f$0:Lmod/netmirror/OfflinePlayer;

    iput-object p2, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda26;->f$1:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda26;->f$0:Lmod/netmirror/OfflinePlayer;

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda26;->f$1:Landroid/view/View;

    invoke-virtual {v0, v1}, Lmod/netmirror/OfflinePlayer;->lambda$new$12$mod-netmirror-OfflinePlayer(Landroid/view/View;)V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda27 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda27)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lmod/netmirror/NightDim$Changed;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda27;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final level(I)V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda27;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0, p1}, Lmod/netmirror/OfflinePlayer;->lambda$perform$24$mod-netmirror-OfflinePlayer(I)V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda28 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda28)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda28;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnTimedTextListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda28;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final onTimedText(Landroid/media/MediaPlayer;Landroid/media/TimedText;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda28;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0, p1, p2}, Lmod/netmirror/OfflinePlayer;->lambda$new$7$mod-netmirror-OfflinePlayer(Landroid/media/MediaPlayer;Landroid/media/TimedText;)V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda29 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda29)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda29;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;

.field public final synthetic f$1:I

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;II)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda29;->f$0:Lmod/netmirror/OfflinePlayer;

    iput p2, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda29;->f$1:I

    iput p3, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda29;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda29;->f$0:Lmod/netmirror/OfflinePlayer;

    iget v1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda29;->f$1:I

    iget v2, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda29;->f$2:I

    invoke-virtual {v0, v1, v2}, Lmod/netmirror/OfflinePlayer;->lambda$preview$20$mod-netmirror-OfflinePlayer(II)V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda3 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda3)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda3;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final onError(Landroid/media/MediaPlayer;II)Z
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda3;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0, p1, p2, p3}, Lmod/netmirror/OfflinePlayer;->lambda$new$11$mod-netmirror-OfflinePlayer(Landroid/media/MediaPlayer;II)Z

    move-result p1

    return p1
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda30 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda30)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda30;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda30;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda30;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->lambda$new$9$mod-netmirror-OfflinePlayer()V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda31 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda31)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda31;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lmod/netmirror/PlayerSheet$Pick;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda31;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final choose(I)Z
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda31;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0, p1}, Lmod/netmirror/OfflinePlayer;->lambda$screenSection$26$mod-netmirror-OfflinePlayer(I)Z

    move-result p1

    return p1
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda32 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda32)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda32;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;

.field public final synthetic f$1:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;Ljava/lang/Runnable;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda32;->f$0:Lmod/netmirror/OfflinePlayer;

    iput-object p2, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda32;->f$1:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda32;->f$0:Lmod/netmirror/OfflinePlayer;

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda32;->f$1:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p1}, Lmod/netmirror/OfflinePlayer;->lambda$action$15$mod-netmirror-OfflinePlayer(Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda33 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda33)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda33;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lmod/netmirror/PlayerSheet$Pick;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;Ljava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda33;->f$0:Lmod/netmirror/OfflinePlayer;

    iput-object p2, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda33;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final choose(I)Z
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda33;->f$0:Lmod/netmirror/OfflinePlayer;

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda33;->f$1:Ljava/util/List;

    invoke-virtual {v0, v1, p1}, Lmod/netmirror/OfflinePlayer;->lambda$languageSection$29$mod-netmirror-OfflinePlayer(Ljava/util/List;I)Z

    move-result p1

    return p1
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda34 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda34)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda34;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lmod/netmirror/PlayerSheet$Pick;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;Ljava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda34;->f$0:Lmod/netmirror/OfflinePlayer;

    iput-object p2, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda34;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final choose(I)Z
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda34;->f$0:Lmod/netmirror/OfflinePlayer;

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda34;->f$1:Ljava/util/List;

    invoke-virtual {v0, v1, p1}, Lmod/netmirror/OfflinePlayer;->lambda$languageSection$30$mod-netmirror-OfflinePlayer(Ljava/util/List;I)Z

    move-result p1

    return p1
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda35 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda35)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda35;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda35;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda35;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->$r8$lambda$qgZc5VwZG3k3NGri8sBfFEKsv5c(Lmod/netmirror/OfflinePlayer;)V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda36 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda36)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda36;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda36;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda36;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->lambda$new$0$mod-netmirror-OfflinePlayer()V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda37 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda37)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda37;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;ILandroid/graphics/Bitmap;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda37;->f$0:Lmod/netmirror/OfflinePlayer;

    iput p2, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda37;->f$1:I

    iput-object p3, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda37;->f$2:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda37;->f$0:Lmod/netmirror/OfflinePlayer;

    iget v1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda37;->f$1:I

    iget-object v2, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda37;->f$2:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, v2}, Lmod/netmirror/OfflinePlayer;->lambda$preview$19$mod-netmirror-OfflinePlayer(ILandroid/graphics/Bitmap;)V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda38 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda38)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda38;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda38;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda38;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->$r8$lambda$T9BRg1Tnx2QBOghR_jTmWV-TAlA(Lmod/netmirror/OfflinePlayer;)V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda39 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda39)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda39;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lmod/netmirror/NightDim$Changed;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda39;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final level(I)V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda39;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0, p1}, Lmod/netmirror/OfflinePlayer;->lambda$optionsMenu$31$mod-netmirror-OfflinePlayer(I)V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda4 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda4)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnInfoListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda4;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final onInfo(Landroid/media/MediaPlayer;II)Z
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda4;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0, p1, p2, p3}, Lmod/netmirror/OfflinePlayer;->lambda$new$13$mod-netmirror-OfflinePlayer(Landroid/media/MediaPlayer;II)Z

    move-result p1

    return p1
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda40 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda40)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda40;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lmod/netmirror/PlayerSheet$Pick;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda40;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final choose(I)Z
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda40;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0, p1}, Lmod/netmirror/OfflinePlayer;->lambda$optionsMenu$32$mod-netmirror-OfflinePlayer(I)Z

    move-result p1

    return p1
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda41 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda41)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda41;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lmod/netmirror/PlayerSheet$Pick;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;

.field public final synthetic f$1:[F


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;[F)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda41;->f$0:Lmod/netmirror/OfflinePlayer;

    iput-object p2, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda41;->f$1:[F

    return-void
.end method


# virtual methods
.method public final choose(I)Z
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda41;->f$0:Lmod/netmirror/OfflinePlayer;

    iget-object v1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda41;->f$1:[F

    invoke-virtual {v0, v1, p1}, Lmod/netmirror/OfflinePlayer;->lambda$speedSection$27$mod-netmirror-OfflinePlayer([FI)Z

    move-result p1

    return p1
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda42 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda42)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda42;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda42;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda42;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->lambda$panel$25$mod-netmirror-OfflinePlayer()V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda5 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda5)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda5;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda5;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->lambda$new$14$mod-netmirror-OfflinePlayer()V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda6 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda6)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda6;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda6;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->lambda$new$22$mod-netmirror-OfflinePlayer()V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda7 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda7)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda7;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda7;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->lambda$new$2$mod-netmirror-OfflinePlayer()V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda8 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda8)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda8;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda8;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->$r8$lambda$o0EYmynckd2LqKuriNHh7-M2MO0(Lmod/netmirror/OfflinePlayer;)V

    return-void
.end method

###### Class mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda9 (mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda9)
.class public final synthetic Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflinePlayer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflinePlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda9;->f$0:Lmod/netmirror/OfflinePlayer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflinePlayer$$ExternalSyntheticLambda9;->f$0:Lmod/netmirror/OfflinePlayer;

    invoke-static {v0}, Lmod/netmirror/OfflinePlayer;->$r8$lambda$S6QCHtGUDkD1IFMUGi_kdl_sP0A(Lmod/netmirror/OfflinePlayer;)V

    return-void
.end method
