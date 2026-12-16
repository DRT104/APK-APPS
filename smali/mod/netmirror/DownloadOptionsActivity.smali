###### Class mod.netmirror.DownloadOptionsActivity (mod.netmirror.DownloadOptionsActivity)
.class public Lmod/netmirror/DownloadOptionsActivity;
.super Landroid/app/Activity;
.source "DownloadOptionsActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmod/netmirror/DownloadOptionsActivity$ChoiceSpinner;
    }
.end annotation


# static fields
.field private static final ALERT_PERMISSION:I = 0x6f


# instance fields
.field private actions:Landroid/widget/LinearLayout;

.field private audio:Landroid/widget/Spinner;

.field private audioBlock:Landroid/widget/LinearLayout;

.field private audioNote:Landroid/widget/TextView;

.field private command:Lorg/json/JSONObject;

.field private embeddedAudio:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private estimate:Landroid/widget/TextView;

.field private estimateToken:I

.field private files:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private heading:Landroid/widget/TextView;

.field private hls:Z

.field private final main:Landroid/os/Handler;

.field private pickers:Landroid/widget/LinearLayout;

.field private quality:Landroid/widget/Spinner;

.field private qualityBlock:Landroid/widget/LinearLayout;

.field private ready:Z

.field private rememberedDownload:Z

.field private save:Landroid/widget/Button;

.field private status:Landroid/widget/TextView;

.field private submitted:Z

.field private tracks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lmod/netmirror/HlsManifest$Audio;",
            ">;"
        }
    .end annotation
.end field

.field private variants:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lmod/netmirror/HlsManifest$Choice;",
            ">;"
        }
    .end annotation
.end field

.field private wifi:Landroid/widget/CheckBox;

.field private final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public static synthetic $r8$lambda$Rsxkh6IKp2BzBbMaSLfxYtoLdV4(Lmod/netmirror/DownloadOptionsActivity;)V
    .registers 1

    invoke-direct {p0}, Lmod/netmirror/DownloadOptionsActivity;->confirm()V

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 11
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 13
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->variants:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->tracks:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->files:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->embeddedAudio:Ljava/util/List;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->main:Landroid/os/Handler;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->worker:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method static synthetic access$000(Lmod/netmirror/DownloadOptionsActivity;I)I
    .registers 2

    .line 11
    invoke-direct {p0, p1}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lmod/netmirror/DownloadOptionsActivity;I)V
    .registers 2

    .line 11
    invoke-direct {p0, p1}, Lmod/netmirror/DownloadOptionsActivity;->updateAudio(I)V

    return-void
.end method

.method static synthetic access$200(Lmod/netmirror/DownloadOptionsActivity;I)V
    .registers 2

    .line 11
    invoke-direct {p0, p1}, Lmod/netmirror/DownloadOptionsActivity;->estimateHls(I)V

    return-void
.end method

.method static synthetic access$300(Lmod/netmirror/DownloadOptionsActivity;I)V
    .registers 2

    .line 11
    invoke-direct {p0, p1}, Lmod/netmirror/DownloadOptionsActivity;->estimateFile(I)V

    return-void
.end method

.method private build()V
    .registers 17

    .line 33
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static/range {p0 .. p0}, Lmod/netmirror/CinemaPalette;->bg(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const-string v3, "Download options"

    const/16 v4, 0x17

    const/4 v5, -0x1

    invoke-direct {v0, v3, v4, v5}, Lmod/netmirror/DownloadOptionsActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lmod/netmirror/DownloadOptionsActivity;->heading:Landroid/widget/TextView;

    iget-object v3, v0, Lmod/netmirror/DownloadOptionsActivity;->heading:Landroid/widget/TextView;

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    iget-object v3, v0, Lmod/netmirror/DownloadOptionsActivity;->heading:Landroid/widget/TextView;

    const/16 v6, 0x14

    invoke-direct {v0, v6}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v7

    const/16 v8, 0xc

    invoke-direct {v0, v8}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v9

    invoke-direct {v0, v6}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v8}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v11

    invoke-virtual {v3, v7, v9, v10, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v3, v0, Lmod/netmirror/DownloadOptionsActivity;->heading:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 35
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x0

    invoke-virtual {v3, v7}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-direct {v0, v6}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v6}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v11

    const/16 v12, 0x10

    invoke-direct {v0, v12}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v13

    invoke-virtual {v9, v10, v7, v11, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    const-string v13, "title"

    const-string v14, "Video"

    invoke-virtual {v11, v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v11, v0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    const-string v13, "batchCount"

    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v11

    const-string v14, ""

    if-le v11, v2, :cond_a2

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, " \u00b7 "

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-object v15, v0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    invoke-virtual {v15, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, " episodes"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    goto :goto_a3

    :cond_a2
    move-object v11, v14

    :goto_a3
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/16 v11, 0x12

    invoke-direct {v0, v10, v11, v5}, Lmod/netmirror/DownloadOptionsActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v10, v4, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-boolean v4, v0, Lmod/netmirror/DownloadOptionsActivity;->hls:Z

    if-eqz v4, :cond_be

    const-string v4, "Loading available quality and audio\u2026"

    goto :goto_c0

    :cond_be
    const-string v4, "Choose your download settings"

    :goto_c0
    const/16 v10, 0xe

    const v11, -0x424239

    invoke-direct {v0, v4, v10, v11}, Lmod/netmirror/DownloadOptionsActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lmod/netmirror/DownloadOptionsActivity;->status:Landroid/widget/TextView;

    iget-object v4, v0, Lmod/netmirror/DownloadOptionsActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 37
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lmod/netmirror/DownloadOptionsActivity;->pickers:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lmod/netmirror/DownloadOptionsActivity;->qualityBlock:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lmod/netmirror/DownloadOptionsActivity;->qualityBlock:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lmod/netmirror/DownloadOptionsActivity;->audioBlock:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lmod/netmirror/DownloadOptionsActivity;->audioBlock:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v4, v0, Lmod/netmirror/DownloadOptionsActivity;->qualityBlock:Landroid/widget/LinearLayout;

    const-string v13, "Video quality"

    invoke-direct {v0, v13, v10, v5}, Lmod/netmirror/DownloadOptionsActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v15

    invoke-virtual {v4, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {v0, v13}, Lmod/netmirror/DownloadOptionsActivity;->picker(Ljava/lang/String;)Landroid/widget/Spinner;

    move-result-object v4

    iput-object v4, v0, Lmod/netmirror/DownloadOptionsActivity;->quality:Landroid/widget/Spinner;

    iget-object v4, v0, Lmod/netmirror/DownloadOptionsActivity;->qualityBlock:Landroid/widget/LinearLayout;

    iget-object v13, v0, Lmod/netmirror/DownloadOptionsActivity;->quality:Landroid/widget/Spinner;

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v15, v5, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v13, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v4, v0, Lmod/netmirror/DownloadOptionsActivity;->audioBlock:Landroid/widget/LinearLayout;

    const-string v13, "Audio language"

    invoke-direct {v0, v13, v10, v5}, Lmod/netmirror/DownloadOptionsActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {v0, v13}, Lmod/netmirror/DownloadOptionsActivity;->picker(Ljava/lang/String;)Landroid/widget/Spinner;

    move-result-object v4

    iput-object v4, v0, Lmod/netmirror/DownloadOptionsActivity;->audio:Landroid/widget/Spinner;

    iget-object v4, v0, Lmod/netmirror/DownloadOptionsActivity;->audioBlock:Landroid/widget/LinearLayout;

    iget-object v10, v0, Lmod/netmirror/DownloadOptionsActivity;->audio:Landroid/widget/Spinner;

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v5, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v4, v0, Lmod/netmirror/DownloadOptionsActivity;->pickers:Landroid/widget/LinearLayout;

    iget-object v10, v0, Lmod/netmirror/DownloadOptionsActivity;->qualityBlock:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v4, v0, Lmod/netmirror/DownloadOptionsActivity;->pickers:Landroid/widget/LinearLayout;

    iget-object v10, v0, Lmod/netmirror/DownloadOptionsActivity;->audioBlock:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v4, v0, Lmod/netmirror/DownloadOptionsActivity;->pickers:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v4, -0x545446

    invoke-direct {v0, v14, v8, v4}, Lmod/netmirror/DownloadOptionsActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v10

    iput-object v10, v0, Lmod/netmirror/DownloadOptionsActivity;->audioNote:Landroid/widget/TextView;

    iget-object v10, v0, Lmod/netmirror/DownloadOptionsActivity;->audioNote:Landroid/widget/TextView;

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v10, Landroid/widget/CheckBox;

    invoke-direct {v10, v0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    iput-object v10, v0, Lmod/netmirror/DownloadOptionsActivity;->wifi:Landroid/widget/CheckBox;

    iget-object v10, v0, Lmod/netmirror/DownloadOptionsActivity;->wifi:Landroid/widget/CheckBox;

    const-string v12, "Download on Wi-Fi only"

    invoke-virtual {v10, v12}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    iget-object v10, v0, Lmod/netmirror/DownloadOptionsActivity;->wifi:Landroid/widget/CheckBox;

    invoke-virtual {v10, v5}, Landroid/widget/CheckBox;->setTextColor(I)V

    iget-object v10, v0, Lmod/netmirror/DownloadOptionsActivity;->wifi:Landroid/widget/CheckBox;

    const/high16 v12, 0x41600000    # 14.0f

    invoke-virtual {v10, v12}, Landroid/widget/CheckBox;->setTextSize(F)V

    iget-object v10, v0, Lmod/netmirror/DownloadOptionsActivity;->wifi:Landroid/widget/CheckBox;

    invoke-virtual {v10, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    iget-object v2, v0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    const-string v10, "smart"

    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_180

    iget-object v2, v0, Lmod/netmirror/DownloadOptionsActivity;->wifi:Landroid/widget/CheckBox;

    invoke-virtual {v2, v7}, Landroid/widget/CheckBox;->setEnabled(Z)V

    iget-object v2, v0, Lmod/netmirror/DownloadOptionsActivity;->wifi:Landroid/widget/CheckBox;

    const-string v10, "Smart downloads use Wi-Fi only"

    invoke-virtual {v2, v10}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    :cond_180
    iget-object v2, v0, Lmod/netmirror/DownloadOptionsActivity;->wifi:Landroid/widget/CheckBox;

    const/16 v10, 0x30

    invoke-direct {v0, v10}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v12

    invoke-virtual {v2, v12}, Landroid/widget/CheckBox;->setMinHeight(I)V

    iget-object v2, v0, Lmod/netmirror/DownloadOptionsActivity;->wifi:Landroid/widget/CheckBox;

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "Size estimate loads after quality selection."

    const/16 v12, 0xd

    invoke-direct {v0, v2, v12, v11}, Lmod/netmirror/DownloadOptionsActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lmod/netmirror/DownloadOptionsActivity;->estimate:Landroid/widget/TextView;

    iget-object v2, v0, Lmod/netmirror/DownloadOptionsActivity;->estimate:Landroid/widget/TextView;

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "This saves the selected video on this phone and uses storage and data."

    invoke-direct {v0, v2, v12, v4}, Lmod/netmirror/DownloadOptionsActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v9}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v5, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 39
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lmod/netmirror/DownloadOptionsActivity;->actions:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lmod/netmirror/DownloadOptionsActivity;->actions:Landroid/widget/LinearLayout;

    invoke-direct {v0, v6}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v8}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v6}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v6

    const/16 v9, 0x10

    invoke-direct {v0, v9}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v11

    invoke-virtual {v2, v3, v5, v6, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v2, v0, Lmod/netmirror/DownloadOptionsActivity;->actions:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v2, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda6;

    invoke-direct {v2, v0}, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda6;-><init>(Lmod/netmirror/DownloadOptionsActivity;)V

    const-string v3, "Cancel"

    invoke-direct {v0, v3, v2}, Lmod/netmirror/DownloadOptionsActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v2

    iget-object v3, v0, Lmod/netmirror/DownloadOptionsActivity;->actions:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v10}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v6

    invoke-direct {v5, v7, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda7;

    invoke-direct {v2, v0}, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda7;-><init>(Lmod/netmirror/DownloadOptionsActivity;)V

    const-string v3, "Download"

    invoke-direct {v0, v3, v2}, Lmod/netmirror/DownloadOptionsActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v2

    iput-object v2, v0, Lmod/netmirror/DownloadOptionsActivity;->save:Landroid/widget/Button;

    iget-object v2, v0, Lmod/netmirror/DownloadOptionsActivity;->save:Landroid/widget/Button;

    invoke-virtual {v2, v7}, Landroid/widget/Button;->setEnabled(Z)V

    iget-object v2, v0, Lmod/netmirror/DownloadOptionsActivity;->save:Landroid/widget/Button;

    const v3, 0x3ee66666    # 0.45f

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setAlpha(F)V

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iget-object v3, v0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    const-string v5, "provider"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v6, "pv"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_224

    const v3, -0xff571f

    goto :goto_239

    :cond_224
    iget-object v3, v0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "hs"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_236

    const v3, -0x19d559

    goto :goto_239

    :cond_236
    const v3, -0x1af6ec

    :goto_239
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-direct {v0, v8}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    iget-object v3, v0, Lmod/netmirror/DownloadOptionsActivity;->save:Landroid/widget/Button;

    invoke-virtual {v3, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v10}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v3

    invoke-direct {v2, v7, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-direct {v0, v8}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iget-object v3, v0, Lmod/netmirror/DownloadOptionsActivity;->actions:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lmod/netmirror/DownloadOptionsActivity;->save:Landroid/widget/Button;

    invoke-virtual {v3, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, v0, Lmod/netmirror/DownloadOptionsActivity;->actions:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Lmod/netmirror/DownloadOptionsActivity;->setContentView(Landroid/view/View;)V

    invoke-direct/range {p0 .. p0}, Lmod/netmirror/DownloadOptionsActivity;->responsive()V

    .line 41
    return-void
.end method

.method private button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;
    .registers 6

    .line 27
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextSize(F)V

    const/16 p1, 0x30

    invoke-direct {p0, p1}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinHeight(I)V

    invoke-direct {p0, p1}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinimumHeight(I)V

    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->raised(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v1, 0xc

    invoke-direct {p0, v1}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v1

    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->line(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p1, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda9;

    invoke-direct {p1, p2}, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda9;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private choices(Landroid/widget/Spinner;Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/Spinner;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 47
    new-instance v0, Lmod/netmirror/DownloadOptionsActivity$1;

    const v1, 0x1090008

    invoke-direct {v0, p0, p0, v1, p2}, Lmod/netmirror/DownloadOptionsActivity$1;-><init>(Lmod/netmirror/DownloadOptionsActivity;Landroid/content/Context;ILjava/util/List;)V

    const v1, 0x1090009

    invoke-virtual {v0, v1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    const/4 v0, 0x1

    if-le p2, v0, :cond_19

    goto :goto_1a

    :cond_19
    const/4 v0, 0x0

    :goto_1a
    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setEnabled(Z)V

    return-void
.end method

.method private confirm()V
    .registers 11

    .line 68
    const-string v0, "url"

    iget-boolean v1, p0, Lmod/netmirror/DownloadOptionsActivity;->ready:Z

    if-eqz v1, :cond_16f

    iget-boolean v1, p0, Lmod/netmirror/DownloadOptionsActivity;->submitted:Z

    if-eqz v1, :cond_c

    goto/16 :goto_16f

    .line 69
    :cond_c
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lt v1, v2, :cond_41

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v1}, Lmod/netmirror/DownloadOptionsActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_41

    invoke-virtual {p0, v4}, Lmod/netmirror/DownloadOptionsActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v5, "askedForAlerts"

    invoke-interface {v2, v5, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_41

    .line 70
    invoke-virtual {p0, v4}, Lmod/netmirror/DownloadOptionsActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 71
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x6f

    invoke-virtual {p0, v0, v1}, Lmod/netmirror/DownloadOptionsActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void

    .line 73
    :cond_41
    :try_start_41
    new-instance v1, Lorg/json/JSONObject;

    iget-object v2, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lmod/netmirror/DownloadOptionsActivity;->quality:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v2

    iget-object v5, p0, Lmod/netmirror/DownloadOptionsActivity;->audio:Landroid/widget/Spinner;

    invoke-virtual {v5}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v5

    iget-boolean v6, p0, Lmod/netmirror/DownloadOptionsActivity;->hls:Z
    :try_end_5a
    .catch Ljava/lang/Exception; {:try_start_41 .. :try_end_5a} :catch_14d

    const-string v7, "qualityLabel"

    const-string v8, "quality"

    if-eqz v6, :cond_f4

    if-ltz v2, :cond_f3

    :try_start_62
    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->variants:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt v2, v0, :cond_6c

    goto/16 :goto_f3

    :cond_6c
    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->variants:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmod/netmirror/HlsManifest$Choice;

    const-string v6, "explicitChoice"

    invoke-virtual {v1, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v6, "variantKey"

    iget-object v9, v0, Lmod/netmirror/HlsManifest$Choice;->key:Ljava/lang/String;

    invoke-virtual {v1, v6, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget v6, v0, Lmod/netmirror/HlsManifest$Choice;->height:I

    invoke-virtual {v1, v8, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-static {v0}, Lmod/netmirror/DownloadOptionsActivity;->qualityLabel(Lmod/netmirror/HlsManifest$Choice;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v6, v0, Lmod/netmirror/HlsManifest$Choice;->audios:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6
    :try_end_92
    .catch Ljava/lang/Exception; {:try_start_62 .. :try_end_92} :catch_14d

    const-string v7, "audioKey"

    if-nez v6, :cond_ea

    if-ltz v5, :cond_e9

    :try_start_98
    iget-object v6, p0, Lmod/netmirror/DownloadOptionsActivity;->tracks:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-lt v5, v6, :cond_a1

    goto :goto_e9

    :cond_a1
    iget-object v6, p0, Lmod/netmirror/DownloadOptionsActivity;->tracks:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lmod/netmirror/HlsManifest$Audio;

    iget-object v0, v0, Lmod/netmirror/HlsManifest$Choice;->audios:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v6, v4

    :cond_b0
    :goto_b0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_c8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lmod/netmirror/HlsManifest$Audio;

    iget-object v8, v8, Lmod/netmirror/HlsManifest$Audio;->key:Ljava/lang/String;

    iget-object v9, v5, Lmod/netmirror/HlsManifest$Audio;->key:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_b0

    move v6, v3

    goto :goto_b0

    :cond_c8
    if-nez v6, :cond_d5

    invoke-direct {p0, v2}, Lmod/netmirror/DownloadOptionsActivity;->updateAudio(I)V

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->status:Landroid/widget/TextView;

    const-string v1, "Choose an audio language for this quality."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_d5
    iget-object v0, v5, Lmod/netmirror/HlsManifest$Audio;->key:Ljava/lang/String;

    invoke-virtual {v1, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "audio"

    iget-object v2, v5, Lmod/netmirror/HlsManifest$Audio;->name:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "audioLanguage"

    iget-object v2, v5, Lmod/netmirror/HlsManifest$Audio;->language:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_12f

    :cond_e9
    :goto_e9
    return-void

    :cond_ea
    const-string v0, ""

    invoke-virtual {v1, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-direct {p0, v1, v5}, Lmod/netmirror/DownloadOptionsActivity;->setDefaultAudio(Lorg/json/JSONObject;I)V

    goto :goto_12f

    :cond_f3
    :goto_f3
    return-void

    :cond_f4
    if-ltz v2, :cond_14c

    iget-object v6, p0, Lmod/netmirror/DownloadOptionsActivity;->files:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-lt v2, v6, :cond_ff

    goto :goto_14c

    :cond_ff
    iget-object v6, p0, Lmod/netmirror/DownloadOptionsActivity;->files:Ljava/util/List;

    invoke-interface {v6, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/json/JSONObject;

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->files:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    const-string v2, "height"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->quality:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-direct {p0, v1, v5}, Lmod/netmirror/DownloadOptionsActivity;->setDefaultAudio(Lorg/json/JSONObject;I)V

    :goto_12f
    iput-boolean v3, p0, Lmod/netmirror/DownloadOptionsActivity;->submitted:Z

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->save:Landroid/widget/Button;

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setEnabled(Z)V

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->wifi:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    invoke-static {p0, v1, v0}, Lmod/netmirror/DownloadBatch;->selected(Landroid/content/Context;Lorg/json/JSONObject;Z)V

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->wifi:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    invoke-static {p0, v1, v0}, Lmod/netmirror/FriendlyPreferences;->rememberDownload(Landroid/content/Context;Lorg/json/JSONObject;Z)V

    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity;->finish()V
    :try_end_14b
    .catch Ljava/lang/Exception; {:try_start_98 .. :try_end_14b} :catch_14d

    goto :goto_16e

    :cond_14c
    :goto_14c
    return-void

    :catch_14d
    move-exception v0

    const-string v1, "CONFIRM"

    invoke-static {p0, v1, v0}, Lmod/netmirror/DownloadIssue;->failure(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Exception;)V

    iput-boolean v4, p0, Lmod/netmirror/DownloadOptionsActivity;->submitted:Z

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->save:Landroid/widget/Button;

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setEnabled(Z)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_163

    const-string v0, "Could not prepare this download"

    goto :goto_167

    :cond_163
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_167
    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_16e
    return-void

    .line 68
    :cond_16f
    :goto_16f
    return-void
.end method

.method private dp(I)I
    .registers 3

    .line 23
    int-to-float p1, p1

    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private estimateFile(I)V
    .registers 5

    .line 77
    iget v0, p0, Lmod/netmirror/DownloadOptionsActivity;->estimateToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lmod/netmirror/DownloadOptionsActivity;->estimateToken:I

    if-ltz p1, :cond_2a

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->files:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt p1, v1, :cond_11

    goto :goto_2a

    :cond_11
    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->files:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/json/JSONObject;

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->estimate:Landroid/widget/TextView;

    const-string v2, "Checking file size\u2026"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, p1, v0}, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda5;-><init>(Lmod/netmirror/DownloadOptionsActivity;Lorg/json/JSONObject;I)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_2a
    :goto_2a
    return-void
.end method

.method private estimateHls(I)V
    .registers 5

    .line 78
    iget v0, p0, Lmod/netmirror/DownloadOptionsActivity;->estimateToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lmod/netmirror/DownloadOptionsActivity;->estimateToken:I

    if-ltz p1, :cond_2a

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->variants:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt p1, v1, :cond_11

    goto :goto_2a

    :cond_11
    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->variants:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lmod/netmirror/HlsManifest$Choice;

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->estimate:Landroid/widget/TextView;

    const-string v2, "Estimating size\u2026"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0, p1}, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda4;-><init>(Lmod/netmirror/DownloadOptionsActivity;ILmod/netmirror/HlsManifest$Choice;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_2a
    :goto_2a
    return-void
.end method

.method private includedAudio()V
    .registers 8

    .line 57
    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->embeddedAudio:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    const-string v1, "audioTracks"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    const-string v2, "name"

    const/4 v3, 0x0

    if-eqz v0, :cond_46

    move v4, v3

    :goto_18
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/16 v6, 0x32

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    if-ge v4, v5, :cond_46

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_43

    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_43

    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_43

    iget-object v6, p0, Lmod/netmirror/DownloadOptionsActivity;->embeddedAudio:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_43
    add-int/lit8 v4, v4, 0x1

    goto :goto_18

    :cond_46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move v1, v3

    :goto_4c
    iget-object v4, p0, Lmod/netmirror/DownloadOptionsActivity;->embeddedAudio:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_9d

    iget-object v4, p0, Lmod/netmirror/DownloadOptionsActivity;->embeddedAudio:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/json/JSONObject;

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v5, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    const-string v6, "audio"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_99

    iget-object v4, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    const-string v5, "audioLanguage"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_9a

    iget-object v4, p0, Lmod/netmirror/DownloadOptionsActivity;->embeddedAudio:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/json/JSONObject;

    const-string v6, "language"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v6, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    invoke-virtual {v6, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_9a

    :cond_99
    move v1, v3

    :cond_9a
    add-int/lit8 v3, v3, 0x1

    goto :goto_4c

    :cond_9d
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_a8

    const-string v2, "Included audio"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a8
    iget-object v2, p0, Lmod/netmirror/DownloadOptionsActivity;->audio:Landroid/widget/Spinner;

    invoke-direct {p0, v2, v0}, Lmod/netmirror/DownloadOptionsActivity;->choices(Landroid/widget/Spinner;Ljava/util/List;)V

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->audio:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->audioNote:Landroid/widget/TextView;

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->embeddedAudio:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_c0

    const-string v1, "All audio tracks bundled in this video are saved. This selects the default for offline playback."

    goto :goto_c2

    :cond_c0
    const-string v1, "The audio included with this video will be saved."

    :goto_c2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$button$3(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 27
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private picker(Ljava/lang/String;)Landroid/widget/Spinner;
    .registers 5

    .line 31
    new-instance v0, Lmod/netmirror/DownloadOptionsActivity$ChoiceSpinner;

    invoke-direct {v0, p0}, Lmod/netmirror/DownloadOptionsActivity$ChoiceSpinner;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/Spinner;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p1}, Landroid/widget/Spinner;->setPrompt(Ljava/lang/CharSequence;)V

    const/16 p1, 0x34

    invoke-direct {p0, p1}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/Spinner;->setMinimumHeight(I)V

    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->raised(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v1, 0xc

    invoke-direct {p0, v1}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v1

    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->line(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, p1}, Landroid/widget/Spinner;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private static qualityLabel(Lmod/netmirror/HlsManifest$Choice;)Ljava/lang/String;
    .registers 2

    .line 49
    iget v0, p0, Lmod/netmirror/HlsManifest$Choice;->height:I

    if-lez v0, :cond_1a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget p0, p0, Lmod/netmirror/HlsManifest$Choice;->height:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "p"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1c

    :cond_1a
    const-string p0, "Original quality"

    :goto_1c
    return-object p0
.end method

.method private renderFiles()V
    .registers 11

    .line 61
    const-string v0, "Original file"

    const-string v1, "label"

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    iget-object v3, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    const-string v4, "files"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    const/4 v4, 0x0

    const-string v5, "url"

    if-eqz v3, :cond_45

    move v6, v4

    :goto_17
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v7

    const/16 v8, 0x64

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    if-ge v6, v7, :cond_45

    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_42

    invoke-virtual {v7, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lmod/netmirror/DownloadFile;->supported(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_42

    invoke-virtual {v7, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v2, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_42

    iget-object v8, p0, Lmod/netmirror/DownloadOptionsActivity;->files:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_42
    add-int/lit8 v6, v6, 0x1

    goto :goto_17

    :cond_45
    :try_start_45
    iget-object v2, p0, Lmod/netmirror/DownloadOptionsActivity;->files:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_67

    iget-object v2, p0, Lmod/netmirror/DownloadOptionsActivity;->files:Ljava/util/List;

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    iget-object v6, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    invoke-virtual {v6, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_65
    .catch Ljava/lang/Exception; {:try_start_45 .. :try_end_65} :catch_66

    goto :goto_67

    :catch_66
    move-exception v2

    :cond_67
    :goto_67
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move v3, v4

    move v6, v3

    :goto_6e
    iget-object v7, p0, Lmod/netmirror/DownloadOptionsActivity;->files:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    const-string v8, "height"

    if-ge v3, v7, :cond_c5

    iget-object v7, p0, Lmod/netmirror/DownloadOptionsActivity;->files:Ljava/util/List;

    invoke-interface {v7, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/json/JSONObject;

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    if-lez v9, :cond_9e

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "p"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_ae

    :cond_9e
    invoke-virtual {v7, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_aa

    move-object v8, v0

    goto :goto_ae

    :cond_aa
    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :goto_ae
    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v7, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c2

    move v6, v3

    :cond_c2
    add-int/lit8 v3, v3, 0x1

    goto :goto_6e

    :cond_c5
    iget-boolean v0, p0, Lmod/netmirror/DownloadOptionsActivity;->rememberedDownload:Z

    if-eqz v0, :cond_f4

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    const-string v1, "quality"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_f4

    :goto_d3
    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->files:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v4, v0, :cond_f4

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->files:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    iget-object v3, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    if-ne v0, v3, :cond_f1

    move v6, v4

    goto :goto_f4

    :cond_f1
    add-int/lit8 v4, v4, 0x1

    goto :goto_d3

    :cond_f4
    :goto_f4
    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->quality:Landroid/widget/Spinner;

    invoke-direct {p0, v0, v2}, Lmod/netmirror/DownloadOptionsActivity;->choices(Landroid/widget/Spinner;Ljava/util/List;)V

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->quality:Landroid/widget/Spinner;

    invoke-virtual {v0, v6}, Landroid/widget/Spinner;->setSelection(I)V

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->quality:Landroid/widget/Spinner;

    new-instance v1, Lmod/netmirror/DownloadOptionsActivity$3;

    invoke-direct {v1, p0}, Lmod/netmirror/DownloadOptionsActivity$3;-><init>(Lmod/netmirror/DownloadOptionsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    invoke-direct {p0}, Lmod/netmirror/DownloadOptionsActivity;->includedAudio()V

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->status:Landroid/widget/TextView;

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    const-string v2, "reselect"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_122

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    const-string v2, "qualityReason"

    const-string v3, "Choose an available quality to continue."

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_124

    :cond_122
    const-string v1, "Choose from the files and audio supplied by this video."

    :goto_124
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->files:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lmod/netmirror/DownloadOptionsActivity;->ready:Z

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->save:Landroid/widget/Button;

    iget-boolean v1, p0, Lmod/netmirror/DownloadOptionsActivity;->ready:Z

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->save:Landroid/widget/Button;

    iget-boolean v1, p0, Lmod/netmirror/DownloadOptionsActivity;->ready:Z

    if-eqz v1, :cond_141

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_144

    :cond_141
    const v1, 0x3ee66666    # 0.45f

    :goto_144
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAlpha(F)V

    return-void
.end method

.method private renderHls()V
    .registers 15

    .line 51
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    const-string v2, "quality"

    const/16 v3, 0x2d0

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iget-object v3, p0, Lmod/netmirror/DownloadOptionsActivity;->variants:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v4, :cond_4b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lmod/netmirror/HlsManifest$Choice;

    iget v7, v4, Lmod/netmirror/HlsManifest$Choice;->height:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget v4, v4, Lmod/netmirror/HlsManifest$Choice;->height:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v4, v6}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    add-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v7, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1a

    :cond_4b
    const/4 v3, -0x1

    move v4, v6

    :goto_4d
    iget-object v7, p0, Lmod/netmirror/DownloadOptionsActivity;->variants:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_b4

    iget-object v7, p0, Lmod/netmirror/DownloadOptionsActivity;->variants:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lmod/netmirror/HlsManifest$Choice;

    invoke-static {v7}, Lmod/netmirror/DownloadOptionsActivity;->qualityLabel(Lmod/netmirror/HlsManifest$Choice;)Ljava/lang/String;

    move-result-object v8

    iget v9, v7, Lmod/netmirror/HlsManifest$Choice;->height:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v2, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    if-le v9, v5, :cond_a3

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u00b7 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-wide v10, v7, Lmod/netmirror/HlsManifest$Choice;->bandwidth:J

    long-to-double v10, v10

    const-wide v12, 0x412e848000000000L    # 1000000.0

    div-double/2addr v10, v12

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    const-string v11, "%.1f Mbps"

    invoke-static {v9, v11, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :cond_a3
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v8, v7, Lmod/netmirror/HlsManifest$Choice;->height:I

    if-gt v8, v1, :cond_b1

    iget v8, v7, Lmod/netmirror/HlsManifest$Choice;->height:I

    if-le v8, v3, :cond_b1

    iget v3, v7, Lmod/netmirror/HlsManifest$Choice;->height:I

    move v4, v6

    :cond_b1
    add-int/lit8 v6, v6, 0x1

    goto :goto_4d

    :cond_b4
    if-gez v3, :cond_d9

    move v1, v5

    :goto_b7
    iget-object v2, p0, Lmod/netmirror/DownloadOptionsActivity;->variants:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_d9

    iget-object v2, p0, Lmod/netmirror/DownloadOptionsActivity;->variants:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmod/netmirror/HlsManifest$Choice;

    iget v2, v2, Lmod/netmirror/HlsManifest$Choice;->height:I

    iget-object v3, p0, Lmod/netmirror/DownloadOptionsActivity;->variants:Ljava/util/List;

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lmod/netmirror/HlsManifest$Choice;

    iget v3, v3, Lmod/netmirror/HlsManifest$Choice;->height:I

    if-ge v2, v3, :cond_d6

    move v4, v1

    :cond_d6
    add-int/lit8 v1, v1, 0x1

    goto :goto_b7

    .line 53
    :cond_d9
    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->quality:Landroid/widget/Spinner;

    invoke-direct {p0, v1, v0}, Lmod/netmirror/DownloadOptionsActivity;->choices(Landroid/widget/Spinner;Ljava/util/List;)V

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->quality:Landroid/widget/Spinner;

    new-instance v1, Lmod/netmirror/DownloadOptionsActivity$2;

    invoke-direct {v1, p0}, Lmod/netmirror/DownloadOptionsActivity$2;-><init>(Lmod/netmirror/DownloadOptionsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->quality:Landroid/widget/Spinner;

    invoke-virtual {v0, v4}, Landroid/widget/Spinner;->setSelection(I)V

    invoke-direct {p0, v4}, Lmod/netmirror/DownloadOptionsActivity;->updateAudio(I)V

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->status:Landroid/widget/TextView;

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    const-string v2, "reselect"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_107

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    const-string v2, "qualityReason"

    const-string v3, "Choose an available quality to continue."

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_109

    :cond_107
    const-string v1, "Choose the quality and audio language to save."

    :goto_109
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->variants:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    xor-int/2addr v0, v5

    iput-boolean v0, p0, Lmod/netmirror/DownloadOptionsActivity;->ready:Z

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->save:Landroid/widget/Button;

    iget-boolean v1, p0, Lmod/netmirror/DownloadOptionsActivity;->ready:Z

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->save:Landroid/widget/Button;

    iget-boolean v1, p0, Lmod/netmirror/DownloadOptionsActivity;->ready:Z

    if-eqz v1, :cond_125

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_128

    :cond_125
    const v1, 0x3ee66666    # 0.45f

    :goto_128
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAlpha(F)V

    .line 55
    return-void
.end method

.method private responsive()V
    .registers 10

    .line 43
    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->pickers:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ne v0, v1, :cond_15

    const/4 v0, 0x1

    goto :goto_16

    :cond_15
    move v0, v2

    :goto_16
    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->pickers:Landroid/widget/LinearLayout;

    xor-int/lit8 v3, v0, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    if-eqz v0, :cond_24

    move v4, v2

    goto :goto_25

    :cond_24
    move v4, v3

    :goto_25
    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    if-eqz v0, :cond_2c

    move v7, v5

    goto :goto_2d

    :cond_2c
    move v7, v6

    :goto_2d
    const/4 v8, -0x2

    invoke-direct {v1, v4, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v0, :cond_36

    move v3, v2

    :cond_36
    if-eqz v0, :cond_39

    goto :goto_3a

    :cond_39
    move v5, v6

    :goto_3a
    invoke-direct {v4, v3, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-eqz v0, :cond_46

    const/16 v3, 0xe

    invoke-direct {p0, v3}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v3

    goto :goto_47

    :cond_46
    move v3, v2

    :goto_47
    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/16 v3, 0x8

    if-eqz v0, :cond_4e

    goto :goto_52

    :cond_4e
    invoke-direct {p0, v3}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v2

    :goto_52
    iput v2, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iget-object v2, p0, Lmod/netmirror/DownloadOptionsActivity;->qualityBlock:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->audioBlock:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->heading:Landroid/widget/TextView;

    if-eqz v0, :cond_65

    const/high16 v2, 0x41a00000    # 20.0f

    goto :goto_67

    :cond_65
    const/high16 v2, 0x41b80000    # 23.0f

    :goto_67
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->heading:Landroid/widget/TextView;

    const/16 v2, 0x14

    invoke-direct {p0, v2}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xc

    if-eqz v0, :cond_78

    move v6, v3

    goto :goto_79

    :cond_78
    move v6, v5

    :goto_79
    invoke-direct {p0, v6}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v2}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v7

    if-eqz v0, :cond_85

    move v8, v3

    goto :goto_86

    :cond_85
    move v8, v5

    :goto_86
    invoke-direct {p0, v8}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v8

    invoke-virtual {v1, v4, v6, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->actions:Landroid/widget/LinearLayout;

    invoke-direct {p0, v2}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v4

    if-eqz v0, :cond_96

    move v5, v3

    :cond_96
    invoke-direct {p0, v5}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v2

    if-eqz v0, :cond_a1

    goto :goto_a3

    :cond_a1
    const/16 v3, 0x10

    :goto_a3
    invoke-direct {p0, v3}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result v0

    invoke-virtual {v1, v4, v5, v2, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-void
.end method

.method private setDefaultAudio(Lorg/json/JSONObject;I)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 75
    const-string v0, "name"

    const-string v1, ""

    if-ltz p2, :cond_1b

    iget-object v2, p0, Lmod/netmirror/DownloadOptionsActivity;->embeddedAudio:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge p2, v2, :cond_1b

    iget-object v2, p0, Lmod/netmirror/DownloadOptionsActivity;->embeddedAudio:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1c

    :cond_1b
    move-object v2, v1

    :goto_1c
    const-string v3, "audioDefault"

    invoke-virtual {p1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-ltz p2, :cond_39

    iget-object v2, p0, Lmod/netmirror/DownloadOptionsActivity;->embeddedAudio:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge p2, v2, :cond_39

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->embeddedAudio:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    const-string v2, "language"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_39
    const-string v2, "audioLanguage"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-ltz p2, :cond_55

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->embeddedAudio:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge p2, v1, :cond_55

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->embeddedAudio:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/json/JSONObject;

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_57

    :cond_55
    const-string p2, "Included audio"

    :goto_57
    const-string v0, "audio"

    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-void
.end method

.method private text(Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 5

    .line 25
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0x8

    invoke-direct {p0, p1}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result p2

    invoke-direct {p0, p1}, Lmod/netmirror/DownloadOptionsActivity;->dp(I)I

    move-result p1

    const/4 p3, 0x0

    invoke-virtual {v0, p3, p2, p3, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private updateAudio(I)V
    .registers 9

    .line 59
    if-ltz p1, :cond_105

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->variants:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_c

    goto/16 :goto_105

    :cond_c
    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->audio:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "audio"

    if-nez v0, :cond_1d

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_27

    :cond_1d
    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->audio:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_27
    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, p0, Lmod/netmirror/DownloadOptionsActivity;->variants:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lmod/netmirror/HlsManifest$Choice;

    iget-object p1, p1, Lmod/netmirror/HlsManifest$Choice;->audios:Ljava/util/List;

    invoke-direct {v2, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v2, p0, Lmod/netmirror/DownloadOptionsActivity;->tracks:Ljava/util/List;

    iget-object p1, p0, Lmod/netmirror/DownloadOptionsActivity;->tracks:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_44

    invoke-direct {p0}, Lmod/netmirror/DownloadOptionsActivity;->includedAudio()V

    return-void

    :cond_44
    iget-object p1, p0, Lmod/netmirror/DownloadOptionsActivity;->embeddedAudio:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_51
    iget-object v5, p0, Lmod/netmirror/DownloadOptionsActivity;->tracks:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_6e

    iget-object v5, p0, Lmod/netmirror/DownloadOptionsActivity;->tracks:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lmod/netmirror/HlsManifest$Audio;

    iget-object v6, v5, Lmod/netmirror/HlsManifest$Audio;->name:Ljava/lang/String;

    invoke-interface {p1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-boolean v5, v5, Lmod/netmirror/HlsManifest$Audio;->preferred:Z

    if-eqz v5, :cond_6b

    move v4, v3

    :cond_6b
    add-int/lit8 v3, v3, 0x1

    goto :goto_51

    :cond_6e
    move v3, v2

    :goto_6f
    iget-object v5, p0, Lmod/netmirror/DownloadOptionsActivity;->tracks:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x1

    if-ge v3, v5, :cond_9f

    iget-object v5, p0, Lmod/netmirror/DownloadOptionsActivity;->tracks:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lmod/netmirror/HlsManifest$Audio;

    iget-object v5, v5, Lmod/netmirror/HlsManifest$Audio;->name:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_9c

    iget-object v5, p0, Lmod/netmirror/DownloadOptionsActivity;->tracks:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lmod/netmirror/HlsManifest$Audio;

    iget-object v5, v5, Lmod/netmirror/HlsManifest$Audio;->language:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_99

    goto :goto_9c

    :cond_99
    add-int/lit8 v3, v3, 0x1

    goto :goto_6f

    :cond_9c
    :goto_9c
    move v4, v3

    move v0, v6

    goto :goto_a0

    :cond_9f
    move v0, v2

    :goto_a0
    if-nez v0, :cond_e9

    :goto_a2
    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->tracks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_e9

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->tracks:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmod/netmirror/HlsManifest$Audio;

    iget-object v0, v0, Lmod/netmirror/HlsManifest$Audio;->name:Ljava/lang/String;

    iget-object v3, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_e8

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    const-string v3, "audioLanguage"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e5

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->tracks:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmod/netmirror/HlsManifest$Audio;

    iget-object v0, v0, Lmod/netmirror/HlsManifest$Audio;->language:Ljava/lang/String;

    iget-object v5, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e5

    goto :goto_e8

    :cond_e5
    add-int/lit8 v2, v2, 0x1

    goto :goto_a2

    :cond_e8
    :goto_e8
    move v4, v2

    :cond_e9
    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->audio:Landroid/widget/Spinner;

    invoke-direct {p0, v0, p1}, Lmod/netmirror/DownloadOptionsActivity;->choices(Landroid/widget/Spinner;Ljava/util/List;)V

    iget-object p1, p0, Lmod/netmirror/DownloadOptionsActivity;->audio:Landroid/widget/Spinner;

    invoke-virtual {p1, v4}, Landroid/widget/Spinner;->setSelection(I)V

    iget-object p1, p0, Lmod/netmirror/DownloadOptionsActivity;->audioNote:Landroid/widget/TextView;

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->tracks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v6, :cond_100

    const-string v0, "Only the audio language you choose will be saved."

    goto :goto_102

    :cond_100
    const-string v0, "This quality offers one audio language."

    :goto_102
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_105
    :goto_105
    return-void
.end method


# virtual methods
.method synthetic lambda$build$4$mod-netmirror-DownloadOptionsActivity()V
    .registers 1

    .line 39
    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity;->finish()V

    return-void
.end method

.method synthetic lambda$estimateFile$5$mod-netmirror-DownloadOptionsActivity(IJ)V
    .registers 6

    .line 77
    iget v0, p0, Lmod/netmirror/DownloadOptionsActivity;->estimateToken:I

    if-ne p1, v0, :cond_2f

    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_2f

    iget-object p1, p0, Lmod/netmirror/DownloadOptionsActivity;->estimate:Landroid/widget/TextView;

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-lez v0, :cond_2a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "File size: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p2, p3}, Lmod/netmirror/DownloadEstimate;->size(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_2c

    :cond_2a
    const-string p2, "Size unavailable from this video server."

    :goto_2c
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2f
    return-void
.end method

.method synthetic lambda$estimateFile$6$mod-netmirror-DownloadOptionsActivity(Lorg/json/JSONObject;I)V
    .registers 7

    .line 77
    const-string v0, "size"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_1a

    :try_start_c
    const-string v2, "url"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    invoke-static {p1, v2}, Lmod/netmirror/DownloadManifests;->size(Ljava/lang/String;Lorg/json/JSONObject;)J

    move-result-wide v0
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_18} :catch_19

    goto :goto_1a

    :catch_19
    move-exception p1

    :cond_1a
    :goto_1a
    iget-object p1, p0, Lmod/netmirror/DownloadOptionsActivity;->main:Landroid/os/Handler;

    new-instance v2, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p2, v0, v1}, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda3;-><init>(Lmod/netmirror/DownloadOptionsActivity;IJ)V

    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$estimateHls$7$mod-netmirror-DownloadOptionsActivity(IJ)V
    .registers 8

    .line 78
    iget v0, p0, Lmod/netmirror/DownloadOptionsActivity;->estimateToken:I

    if-ne p1, v0, :cond_7d

    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_7d

    iget-object p1, p0, Lmod/netmirror/DownloadOptionsActivity;->estimate:Landroid/widget/TextView;

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-lez v0, :cond_78

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Approx. "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p2, p3}, Lmod/netmirror/DownloadEstimate;->size(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    const-string v2, "seriesId"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_36

    const-string v1, " \u00b7 actual size varies"

    goto :goto_38

    :cond_36
    const-string v1, " per episode \u00b7 actual size varies"

    :goto_38
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    const-string v2, "batchCount"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    const/4 v3, 0x1

    if-le v1, v3, :cond_6d

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\nApprox. "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    int-to-long v2, v2

    mul-long/2addr p2, v2

    invoke-static {p2, p3}, Lmod/netmirror/DownloadEstimate;->size(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " for selection"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_6f

    :cond_6d
    const-string p2, ""

    :goto_6f
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_7a

    :cond_78
    const-string p2, "Size unavailable from this video server."

    :goto_7a
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_7d
    return-void
.end method

.method synthetic lambda$estimateHls$8$mod-netmirror-DownloadOptionsActivity(ILmod/netmirror/HlsManifest$Choice;)V
    .registers 9

    .line 78
    iget v0, p0, Lmod/netmirror/DownloadOptionsActivity;->estimateToken:I

    if-eq p1, v0, :cond_5

    return-void

    :cond_5
    const-wide/16 v0, 0x0

    :try_start_7
    iget-object v2, p2, Lmod/netmirror/HlsManifest$Choice;->video:Ljava/lang/String;

    iget-object v3, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    invoke-static {v2, v3}, Lmod/netmirror/DownloadManifests;->load(Ljava/lang/String;Lorg/json/JSONObject;)Lmod/netmirror/DownloadManifests$Result;

    move-result-object v2

    iget-object v2, v2, Lmod/netmirror/DownloadManifests$Result;->text:Ljava/lang/String;

    invoke-static {v2}, Lmod/netmirror/DownloadEstimate;->seconds(Ljava/lang/String;)D

    move-result-wide v2

    iget v4, p2, Lmod/netmirror/HlsManifest$Choice;->height:I

    if-lez v4, :cond_21

    iget-wide v4, p2, Lmod/netmirror/HlsManifest$Choice;->bandwidth:J

    invoke-static {v2, v3, v4, v5}, Lmod/netmirror/DownloadEstimate;->bytes(DJ)J

    move-result-wide v0
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_1f} :catch_20

    goto :goto_21

    :catch_20
    move-exception p2

    :cond_21
    :goto_21
    iget-object p2, p0, Lmod/netmirror/DownloadOptionsActivity;->main:Landroid/os/Handler;

    new-instance v2, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0, p1, v0, v1}, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda8;-><init>(Lmod/netmirror/DownloadOptionsActivity;IJ)V

    invoke-virtual {p2, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$onCreate$0$mod-netmirror-DownloadOptionsActivity(Lmod/netmirror/DownloadManifests$Result;Ljava/util/List;)V
    .registers 5

    .line 19
    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1d

    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_1d

    :cond_d
    :try_start_d
    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    const-string v1, "url"

    iget-object p1, p1, Lmod/netmirror/DownloadManifests$Result;->address:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_16} :catch_17

    goto :goto_18

    :catch_17
    move-exception p1

    :goto_18
    iput-object p2, p0, Lmod/netmirror/DownloadOptionsActivity;->variants:Ljava/util/List;

    invoke-direct {p0}, Lmod/netmirror/DownloadOptionsActivity;->renderHls()V

    :cond_1d
    :goto_1d
    return-void
.end method

.method synthetic lambda$onCreate$1$mod-netmirror-DownloadOptionsActivity(Ljava/lang/Exception;)V
    .registers 4

    .line 19
    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_26

    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_26

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->status:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_17

    const-string p1, "Could not load download options. Reopen Download to try again."

    goto :goto_1b

    :cond_17
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    :goto_1b
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lmod/netmirror/DownloadOptionsActivity;->ready:Z

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->save:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    :cond_26
    return-void
.end method

.method synthetic lambda$onCreate$2$mod-netmirror-DownloadOptionsActivity()V
    .registers 5

    .line 19
    :try_start_0
    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    const-string v1, "url"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    invoke-static {v0, v1}, Lmod/netmirror/DownloadManifests;->load(Ljava/lang/String;Lorg/json/JSONObject;)Lmod/netmirror/DownloadManifests$Result;

    move-result-object v0

    iget-object v1, v0, Lmod/netmirror/DownloadManifests$Result;->address:Ljava/lang/String;

    iget-object v2, v0, Lmod/netmirror/DownloadManifests$Result;->text:Ljava/lang/String;

    invoke-static {v1, v2}, Lmod/netmirror/HlsManifest;->options(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Lmod/netmirror/DownloadOptionsActivity;->main:Landroid/os/Handler;

    new-instance v3, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, v0, v1}, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda1;-><init>(Lmod/netmirror/DownloadOptionsActivity;Lmod/netmirror/DownloadManifests$Result;Ljava/util/List;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_20} :catch_21

    goto :goto_2c

    :catch_21
    move-exception v0

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity;->main:Landroid/os/Handler;

    new-instance v2, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda2;-><init>(Lmod/netmirror/DownloadOptionsActivity;Ljava/lang/Exception;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_2c
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    .line 45
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-direct {p0}, Lmod/netmirror/DownloadOptionsActivity;->responsive()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 8

    .line 15
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lmod/netmirror/DownloadManifests;->context(Landroid/content/Context;)V

    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->bg(Landroid/content/Context;)I

    move-result v1

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/high16 v0, 0xc000000

    invoke-virtual {p1, v0}, Landroid/view/Window;->clearFlags(I)V

    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/high16 v0, -0x80000000

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->bg(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->bg(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    const/4 v1, 0x1

    if-lt p1, v0, :cond_4c

    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    :cond_4c
    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 17
    :try_start_58
    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v2, "download"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_115

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const v3, 0x249f0

    if-gt v2, v3, :cond_115

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    const-string p1, "hls"

    iget-object v2, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    const-string v3, "format"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lmod/netmirror/DownloadOptionsActivity;->hls:Z

    iget-boolean p1, p0, Lmod/netmirror/DownloadOptionsActivity;->hls:Z
    :try_end_86
    .catch Ljava/lang/Exception; {:try_start_58 .. :try_end_86} :catch_11b

    const-string v2, "url"

    if-eqz p1, :cond_97

    :try_start_8a
    iget-object p1, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lmod/netmirror/HlsManifest;->remote(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_10f

    goto :goto_a3

    :cond_97
    iget-object p1, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lmod/netmirror/DownloadFile;->supported(Ljava/lang/String;)Z

    move-result p1
    :try_end_a1
    .catch Ljava/lang/Exception; {:try_start_8a .. :try_end_a1} :catch_11b

    if-eqz p1, :cond_10f

    .line 19
    :goto_a3
    iget-object p1, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    const-string v2, "provider"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lmod/netmirror/FriendlyPreferences;->download(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_e2

    iget-object v2, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    const-string v3, "reselect"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_e2

    iput-boolean v1, p0, Lmod/netmirror/DownloadOptionsActivity;->rememberedDownload:Z

    const-string v2, "audioLanguage"

    const-string v3, "audioDefault"

    const-string v4, "quality"

    const-string v5, "audio"

    filled-new-array {v4, v5, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    :goto_c9
    const/4 v3, 0x4

    if-ge v0, v3, :cond_e2

    aget-object v3, v2, v0

    :try_start_ce
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_df

    iget-object v4, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_dd
    .catch Ljava/lang/Exception; {:try_start_ce .. :try_end_dd} :catch_de

    goto :goto_df

    :catch_de
    move-exception v3

    :cond_df
    :goto_df
    add-int/lit8 v0, v0, 0x1

    goto :goto_c9

    :cond_e2
    invoke-direct {p0}, Lmod/netmirror/DownloadOptionsActivity;->build()V

    if-eqz p1, :cond_fc

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    const-string v2, "smart"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_fc

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->wifi:Landroid/widget/CheckBox;

    const-string v2, "wifi"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setChecked(Z)V

    :cond_fc
    iget-boolean p1, p0, Lmod/netmirror/DownloadOptionsActivity;->hls:Z

    if-eqz p1, :cond_10b

    iget-object p1, p0, Lmod/netmirror/DownloadOptionsActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda0;-><init>(Lmod/netmirror/DownloadOptionsActivity;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_10e

    :cond_10b
    invoke-direct {p0}, Lmod/netmirror/DownloadOptionsActivity;->renderFiles()V

    .line 21
    :goto_10e
    return-void

    .line 17
    :cond_10f
    :try_start_10f
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1}, Ljava/lang/Exception;-><init>()V

    :goto_114
    throw p1

    :cond_115
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1}, Ljava/lang/Exception;-><init>()V
    :try_end_11a
    .catch Ljava/lang/Exception; {:try_start_10f .. :try_end_11a} :catch_11b

    goto :goto_114

    :catch_11b
    move-exception p1

    const-string p1, "Open Download from a video"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity;->finish()V

    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .line 80
    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_13

    iget-boolean v0, p0, Lmod/netmirror/DownloadOptionsActivity;->submitted:Z

    if-nez v0, :cond_13

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->command:Lorg/json/JSONObject;

    invoke-static {v0}, Lmod/netmirror/DownloadBatch;->cancelled(Lorg/json/JSONObject;)V

    :cond_13
    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity;->main:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 4

    .line 65
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 66
    const/16 p2, 0x6f

    if-ne p1, p2, :cond_16

    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_16

    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_16

    invoke-direct {p0}, Lmod/netmirror/DownloadOptionsActivity;->confirm()V

    .line 67
    :cond_16
    return-void
.end method

###### Class mod.netmirror.DownloadOptionsActivity.AnonymousClass1 (mod.netmirror.DownloadOptionsActivity$1)
.class Lmod/netmirror/DownloadOptionsActivity$1;
.super Landroid/widget/ArrayAdapter;
.source "DownloadOptionsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmod/netmirror/DownloadOptionsActivity;->choices(Landroid/widget/Spinner;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lmod/netmirror/DownloadOptionsActivity;


# direct methods
.method constructor <init>(Lmod/netmirror/DownloadOptionsActivity;Landroid/content/Context;ILjava/util/List;)V
    .registers 5

    .line 47
    iput-object p1, p0, Lmod/netmirror/DownloadOptionsActivity$1;->this$0:Lmod/netmirror/DownloadOptionsActivity;

    invoke-direct {p0, p2, p3, p4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    return-void
.end method


# virtual methods
.method public getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 7

    .line 47
    invoke-super {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;->getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p2, p0, Lmod/netmirror/DownloadOptionsActivity$1;->this$0:Lmod/netmirror/DownloadOptionsActivity;

    invoke-static {p2}, Lmod/netmirror/CinemaPalette;->raised(Landroid/content/Context;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    iget-object p2, p0, Lmod/netmirror/DownloadOptionsActivity$1;->this$0:Lmod/netmirror/DownloadOptionsActivity;

    const/16 p3, 0x30

    invoke-static {p2, p3}, Lmod/netmirror/DownloadOptionsActivity;->access$000(Lmod/netmirror/DownloadOptionsActivity;I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMinHeight(I)V

    iget-object p2, p0, Lmod/netmirror/DownloadOptionsActivity$1;->this$0:Lmod/netmirror/DownloadOptionsActivity;

    const/16 p3, 0x10

    invoke-static {p2, p3}, Lmod/netmirror/DownloadOptionsActivity;->access$000(Lmod/netmirror/DownloadOptionsActivity;I)I

    move-result p2

    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity$1;->this$0:Lmod/netmirror/DownloadOptionsActivity;

    const/16 v1, 0xa

    invoke-static {v0, v1}, Lmod/netmirror/DownloadOptionsActivity;->access$000(Lmod/netmirror/DownloadOptionsActivity;I)I

    move-result v0

    iget-object v2, p0, Lmod/netmirror/DownloadOptionsActivity$1;->this$0:Lmod/netmirror/DownloadOptionsActivity;

    invoke-static {v2, p3}, Lmod/netmirror/DownloadOptionsActivity;->access$000(Lmod/netmirror/DownloadOptionsActivity;I)I

    move-result p3

    iget-object v2, p0, Lmod/netmirror/DownloadOptionsActivity$1;->this$0:Lmod/netmirror/DownloadOptionsActivity;

    invoke-static {v2, v1}, Lmod/netmirror/DownloadOptionsActivity;->access$000(Lmod/netmirror/DownloadOptionsActivity;I)I

    move-result v1

    invoke-virtual {p1, p2, v0, p3, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 7

    .line 47
    invoke-super {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41700000    # 15.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMaxLines(I)V

    iget-object p2, p0, Lmod/netmirror/DownloadOptionsActivity$1;->this$0:Lmod/netmirror/DownloadOptionsActivity;

    const/16 p3, 0xe

    invoke-static {p2, p3}, Lmod/netmirror/DownloadOptionsActivity;->access$000(Lmod/netmirror/DownloadOptionsActivity;I)I

    move-result p2

    iget-object p3, p0, Lmod/netmirror/DownloadOptionsActivity$1;->this$0:Lmod/netmirror/DownloadOptionsActivity;

    const/16 v0, 0x8

    invoke-static {p3, v0}, Lmod/netmirror/DownloadOptionsActivity;->access$000(Lmod/netmirror/DownloadOptionsActivity;I)I

    move-result p3

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity$1;->this$0:Lmod/netmirror/DownloadOptionsActivity;

    const/16 v2, 0x24

    invoke-static {v1, v2}, Lmod/netmirror/DownloadOptionsActivity;->access$000(Lmod/netmirror/DownloadOptionsActivity;I)I

    move-result v1

    iget-object v2, p0, Lmod/netmirror/DownloadOptionsActivity$1;->this$0:Lmod/netmirror/DownloadOptionsActivity;

    invoke-static {v2, v0}, Lmod/netmirror/DownloadOptionsActivity;->access$000(Lmod/netmirror/DownloadOptionsActivity;I)I

    move-result v0

    invoke-virtual {p1, p2, p3, v1, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

###### Class mod.netmirror.DownloadOptionsActivity.AnonymousClass2 (mod.netmirror.DownloadOptionsActivity$2)
.class Lmod/netmirror/DownloadOptionsActivity$2;
.super Ljava/lang/Object;
.source "DownloadOptionsActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmod/netmirror/DownloadOptionsActivity;->renderHls()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmod/netmirror/DownloadOptionsActivity;


# direct methods
.method constructor <init>(Lmod/netmirror/DownloadOptionsActivity;)V
    .registers 2

    .line 53
    iput-object p1, p0, Lmod/netmirror/DownloadOptionsActivity$2;->this$0:Lmod/netmirror/DownloadOptionsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 53
    iget-object p1, p0, Lmod/netmirror/DownloadOptionsActivity$2;->this$0:Lmod/netmirror/DownloadOptionsActivity;

    invoke-static {p1, p3}, Lmod/netmirror/DownloadOptionsActivity;->access$100(Lmod/netmirror/DownloadOptionsActivity;I)V

    iget-object p1, p0, Lmod/netmirror/DownloadOptionsActivity$2;->this$0:Lmod/netmirror/DownloadOptionsActivity;

    invoke-static {p1, p3}, Lmod/netmirror/DownloadOptionsActivity;->access$200(Lmod/netmirror/DownloadOptionsActivity;I)V

    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    .line 53
    return-void
.end method

###### Class mod.netmirror.DownloadOptionsActivity.AnonymousClass3 (mod.netmirror.DownloadOptionsActivity$3)
.class Lmod/netmirror/DownloadOptionsActivity$3;
.super Ljava/lang/Object;
.source "DownloadOptionsActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmod/netmirror/DownloadOptionsActivity;->renderFiles()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmod/netmirror/DownloadOptionsActivity;


# direct methods
.method constructor <init>(Lmod/netmirror/DownloadOptionsActivity;)V
    .registers 2

    .line 61
    iput-object p1, p0, Lmod/netmirror/DownloadOptionsActivity$3;->this$0:Lmod/netmirror/DownloadOptionsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 61
    iget-object p1, p0, Lmod/netmirror/DownloadOptionsActivity$3;->this$0:Lmod/netmirror/DownloadOptionsActivity;

    invoke-static {p1, p3}, Lmod/netmirror/DownloadOptionsActivity;->access$300(Lmod/netmirror/DownloadOptionsActivity;I)V

    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    .line 61
    return-void
.end method

###### Class mod.netmirror.DownloadOptionsActivity.ChoiceSpinner (mod.netmirror.DownloadOptionsActivity$ChoiceSpinner)
.class final Lmod/netmirror/DownloadOptionsActivity$ChoiceSpinner;
.super Landroid/widget/Spinner;
.source "DownloadOptionsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/DownloadOptionsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ChoiceSpinner"
.end annotation


# instance fields
.field private final arrow:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 29
    invoke-direct {p0, p1}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lmod/netmirror/DownloadOptionsActivity$ChoiceSpinner;->arrow:Landroid/graphics/Paint;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lmod/netmirror/DownloadOptionsActivity$ChoiceSpinner;->setWillNotDraw(Z)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 12

    .line 29
    invoke-super {p0, p1}, Landroid/widget/Spinner;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity$ChoiceSpinner;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    :cond_a
    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity$ChoiceSpinner;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity$ChoiceSpinner;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x41a00000    # 20.0f

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    invoke-virtual {p0}, Lmod/netmirror/DownloadOptionsActivity$ChoiceSpinner;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    iget-object v4, p0, Lmod/netmirror/DownloadOptionsActivity$ChoiceSpinner;->arrow:Landroid/graphics/Paint;

    const v5, -0x2a2a21

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, p0, Lmod/netmirror/DownloadOptionsActivity$ChoiceSpinner;->arrow:Landroid/graphics/Paint;

    mul-float/2addr v3, v0

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v4, p0, Lmod/netmirror/DownloadOptionsActivity$ChoiceSpinner;->arrow:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    const/high16 v4, 0x40800000    # 4.0f

    mul-float/2addr v0, v4

    sub-float v4, v1, v0

    sub-float v9, v2, v3

    add-float/2addr v2, v3

    iget-object v8, p0, Lmod/netmirror/DownloadOptionsActivity$ChoiceSpinner;->arrow:Landroid/graphics/Paint;

    move-object v3, p1

    move v5, v9

    move v6, v1

    move v7, v2

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v6, v1, v0

    iget-object v8, p0, Lmod/netmirror/DownloadOptionsActivity$ChoiceSpinner;->arrow:Landroid/graphics/Paint;

    move v4, v1

    move v5, v2

    move v7, v9

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

###### Class mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda0 (mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/DownloadOptionsActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/DownloadOptionsActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/DownloadOptionsActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/DownloadOptionsActivity;

    invoke-virtual {v0}, Lmod/netmirror/DownloadOptionsActivity;->lambda$onCreate$2$mod-netmirror-DownloadOptionsActivity()V

    return-void
.end method

###### Class mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda1 (mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda1)
.class public final synthetic Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/DownloadOptionsActivity;

.field public final synthetic f$1:Lmod/netmirror/DownloadManifests$Result;

.field public final synthetic f$2:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/DownloadOptionsActivity;Lmod/netmirror/DownloadManifests$Result;Ljava/util/List;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda1;->f$0:Lmod/netmirror/DownloadOptionsActivity;

    iput-object p2, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda1;->f$1:Lmod/netmirror/DownloadManifests$Result;

    iput-object p3, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda1;->f$2:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda1;->f$0:Lmod/netmirror/DownloadOptionsActivity;

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda1;->f$1:Lmod/netmirror/DownloadManifests$Result;

    iget-object v2, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda1;->f$2:Ljava/util/List;

    invoke-virtual {v0, v1, v2}, Lmod/netmirror/DownloadOptionsActivity;->lambda$onCreate$0$mod-netmirror-DownloadOptionsActivity(Lmod/netmirror/DownloadManifests$Result;Ljava/util/List;)V

    return-void
.end method

###### Class mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda2 (mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda2)
.class public final synthetic Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/DownloadOptionsActivity;

.field public final synthetic f$1:Ljava/lang/Exception;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/DownloadOptionsActivity;Ljava/lang/Exception;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda2;->f$0:Lmod/netmirror/DownloadOptionsActivity;

    iput-object p2, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda2;->f$1:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda2;->f$0:Lmod/netmirror/DownloadOptionsActivity;

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda2;->f$1:Ljava/lang/Exception;

    invoke-virtual {v0, v1}, Lmod/netmirror/DownloadOptionsActivity;->lambda$onCreate$1$mod-netmirror-DownloadOptionsActivity(Ljava/lang/Exception;)V

    return-void
.end method

###### Class mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda3 (mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda3)
.class public final synthetic Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/DownloadOptionsActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/DownloadOptionsActivity;IJ)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda3;->f$0:Lmod/netmirror/DownloadOptionsActivity;

    iput p2, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda3;->f$1:I

    iput-wide p3, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda3;->f$2:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda3;->f$0:Lmod/netmirror/DownloadOptionsActivity;

    iget v1, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda3;->f$1:I

    iget-wide v2, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda3;->f$2:J

    invoke-virtual {v0, v1, v2, v3}, Lmod/netmirror/DownloadOptionsActivity;->lambda$estimateFile$5$mod-netmirror-DownloadOptionsActivity(IJ)V

    return-void
.end method

###### Class mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda4 (mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda4)
.class public final synthetic Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/DownloadOptionsActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lmod/netmirror/HlsManifest$Choice;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/DownloadOptionsActivity;ILmod/netmirror/HlsManifest$Choice;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda4;->f$0:Lmod/netmirror/DownloadOptionsActivity;

    iput p2, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda4;->f$1:I

    iput-object p3, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda4;->f$2:Lmod/netmirror/HlsManifest$Choice;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda4;->f$0:Lmod/netmirror/DownloadOptionsActivity;

    iget v1, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda4;->f$1:I

    iget-object v2, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda4;->f$2:Lmod/netmirror/HlsManifest$Choice;

    invoke-virtual {v0, v1, v2}, Lmod/netmirror/DownloadOptionsActivity;->lambda$estimateHls$8$mod-netmirror-DownloadOptionsActivity(ILmod/netmirror/HlsManifest$Choice;)V

    return-void
.end method

###### Class mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda5 (mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda5)
.class public final synthetic Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/DownloadOptionsActivity;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/DownloadOptionsActivity;Lorg/json/JSONObject;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda5;->f$0:Lmod/netmirror/DownloadOptionsActivity;

    iput-object p2, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda5;->f$1:Lorg/json/JSONObject;

    iput p3, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda5;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda5;->f$0:Lmod/netmirror/DownloadOptionsActivity;

    iget-object v1, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda5;->f$1:Lorg/json/JSONObject;

    iget v2, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda5;->f$2:I

    invoke-virtual {v0, v1, v2}, Lmod/netmirror/DownloadOptionsActivity;->lambda$estimateFile$6$mod-netmirror-DownloadOptionsActivity(Lorg/json/JSONObject;I)V

    return-void
.end method

###### Class mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda6 (mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda6)
.class public final synthetic Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/DownloadOptionsActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/DownloadOptionsActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda6;->f$0:Lmod/netmirror/DownloadOptionsActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda6;->f$0:Lmod/netmirror/DownloadOptionsActivity;

    invoke-virtual {v0}, Lmod/netmirror/DownloadOptionsActivity;->lambda$build$4$mod-netmirror-DownloadOptionsActivity()V

    return-void
.end method

###### Class mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda7 (mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda7)
.class public final synthetic Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/DownloadOptionsActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/DownloadOptionsActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda7;->f$0:Lmod/netmirror/DownloadOptionsActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda7;->f$0:Lmod/netmirror/DownloadOptionsActivity;

    invoke-static {v0}, Lmod/netmirror/DownloadOptionsActivity;->$r8$lambda$Rsxkh6IKp2BzBbMaSLfxYtoLdV4(Lmod/netmirror/DownloadOptionsActivity;)V

    return-void
.end method

###### Class mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda8 (mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda8)
.class public final synthetic Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/DownloadOptionsActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/DownloadOptionsActivity;IJ)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda8;->f$0:Lmod/netmirror/DownloadOptionsActivity;

    iput p2, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda8;->f$1:I

    iput-wide p3, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda8;->f$2:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda8;->f$0:Lmod/netmirror/DownloadOptionsActivity;

    iget v1, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda8;->f$1:I

    iget-wide v2, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda8;->f$2:J

    invoke-virtual {v0, v1, v2, v3}, Lmod/netmirror/DownloadOptionsActivity;->lambda$estimateHls$7$mod-netmirror-DownloadOptionsActivity(IJ)V

    return-void
.end method

###### Class mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda9 (mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda9)
.class public final synthetic Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda9;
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

    iput-object p1, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda9;->f$0:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/DownloadOptionsActivity$$ExternalSyntheticLambda9;->f$0:Ljava/lang/Runnable;

    invoke-static {v0, p1}, Lmod/netmirror/DownloadOptionsActivity;->lambda$button$3(Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method
