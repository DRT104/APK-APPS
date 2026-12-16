###### Class mod.netmirror.OfflineActivity (mod.netmirror.OfflineActivity)
.class public final Lmod/netmirror/OfflineActivity;
.super Landroid/app/Activity;
.source "OfflineActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmod/netmirror/OfflineActivity$Item;,
        Lmod/netmirror/OfflineActivity$DownloadRow;,
        Lmod/netmirror/OfflineActivity$TransferRing;
    }
.end annotation


# static fields
.field private static current:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lmod/netmirror/OfflineActivity;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private volatile batchRemoving:Z

.field private checking:Z

.field private final checks:Ljava/util/concurrent/ExecutorService;

.field private final downloadRows:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lmod/netmirror/OfflineActivity$DownloadRow;",
            ">;"
        }
    .end annotation
.end field

.field private final expandedSeries:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final handler:Landroid/os/Handler;

.field private lastDownloadsPage:Landroid/widget/LinearLayout;

.field private lastSaved:J

.field private localServer:Lmod/netmirror/LocalHlsServer;

.field private openingGroup:Ljava/lang/String;

.field private final orientation:Lmod/netmirror/LandscapePlayback;

.field private player:Lmod/netmirror/OfflinePlayer;

.field private playing:J

.field private providerFilter:Ljava/lang/String;

.field private final refresh:Ljava/lang/Runnable;

.field private restorePosition:I

.field private resumePlayback:Z

.field private scroll:Landroid/widget/ScrollView;

.field private final seriesLabels:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private signature:Ljava/lang/String;

.field private storageCount:Landroid/widget/TextView;

.field private storageTitle:Landroid/widget/TextView;

.field private totalSummary:Landroid/widget/TextView;

.field private final transfers:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private visible:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 13
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lmod/netmirror/OfflineActivity;->current:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 9
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 11
    new-instance v0, Lmod/netmirror/LandscapePlayback;

    invoke-direct {v0}, Lmod/netmirror/LandscapePlayback;-><init>()V

    iput-object v0, p0, Lmod/netmirror/OfflineActivity;->orientation:Lmod/netmirror/LandscapePlayback;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lmod/netmirror/OfflineActivity;->handler:Landroid/os/Handler;

    .line 16
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lmod/netmirror/OfflineActivity;->downloadRows:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lmod/netmirror/OfflineActivity;->seriesLabels:Ljava/util/Map;

    .line 44
    const-string v0, ""

    iput-object v0, p0, Lmod/netmirror/OfflineActivity;->openingGroup:Ljava/lang/String;

    .line 45
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lmod/netmirror/OfflineActivity;->transfers:Ljava/util/Set;

    .line 47
    const-string v1, "all"

    iput-object v1, p0, Lmod/netmirror/OfflineActivity;->providerFilter:Ljava/lang/String;

    .line 48
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lmod/netmirror/OfflineActivity;->expandedSeries:Ljava/util/Set;

    .line 49
    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lmod/netmirror/OfflineActivity;->playing:J

    iput-object v0, p0, Lmod/netmirror/OfflineActivity;->signature:Ljava/lang/String;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lmod/netmirror/OfflineActivity;->checks:Ljava/util/concurrent/ExecutorService;

    .line 51
    new-instance v0, Lmod/netmirror/OfflineActivity$1;

    invoke-direct {v0, p0}, Lmod/netmirror/OfflineActivity$1;-><init>(Lmod/netmirror/OfflineActivity;)V

    iput-object v0, p0, Lmod/netmirror/OfflineActivity;->refresh:Ljava/lang/Runnable;

    return-void
.end method

.method private static accent(Lmod/netmirror/OfflineActivity$Item;)I
    .registers 2

    .line 125
    iget-object p0, p0, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v0, "provider"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "pv"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const p0, -0xff571f

    goto :goto_2f

    :cond_14
    const-string v0, "hs"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    const p0, -0xc747

    goto :goto_2f

    :cond_20
    const-string v0, "dp"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2c

    const p0, -0x965901

    goto :goto_2f

    :cond_2c
    const p0, -0x1af6ec

    :goto_2f
    return p0
.end method

.method static synthetic access$000(Lmod/netmirror/OfflineActivity$Item;)I
    .registers 1

    .line 9
    invoke-static {p0}, Lmod/netmirror/OfflineActivity;->accent(Lmod/netmirror/OfflineActivity$Item;)I

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lmod/netmirror/OfflineActivity;I)I
    .registers 2

    .line 9
    invoke-direct {p0, p1}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$1000(Lmod/netmirror/OfflineActivity;)J
    .registers 3

    .line 9
    iget-wide v0, p0, Lmod/netmirror/OfflineActivity;->lastSaved:J

    return-wide v0
.end method

.method static synthetic access$1002(Lmod/netmirror/OfflineActivity;J)J
    .registers 3

    .line 9
    iput-wide p1, p0, Lmod/netmirror/OfflineActivity;->lastSaved:J

    return-wide p1
.end method

.method static synthetic access$1100(Lmod/netmirror/OfflineActivity;I)V
    .registers 2

    .line 9
    invoke-direct {p0, p1}, Lmod/netmirror/OfflineActivity;->save(I)V

    return-void
.end method

.method static synthetic access$1200(Lmod/netmirror/OfflineActivity;)J
    .registers 3

    .line 9
    iget-wide v0, p0, Lmod/netmirror/OfflineActivity;->playing:J

    return-wide v0
.end method

.method static synthetic access$1302(Lmod/netmirror/OfflineActivity;I)I
    .registers 2

    .line 9
    iput p1, p0, Lmod/netmirror/OfflineActivity;->restorePosition:I

    return p1
.end method

.method static synthetic access$1402(Lmod/netmirror/OfflineActivity;Z)Z
    .registers 2

    .line 9
    iput-boolean p1, p0, Lmod/netmirror/OfflineActivity;->resumePlayback:Z

    return p1
.end method

.method static synthetic access$202(Lmod/netmirror/OfflineActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 9
    iput-object p1, p0, Lmod/netmirror/OfflineActivity;->signature:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$300(Lmod/netmirror/OfflineActivity;)V
    .registers 1

    .line 9
    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->render()V

    return-void
.end method

.method static synthetic access$400(Lmod/netmirror/OfflineActivity;)Z
    .registers 1

    .line 9
    iget-boolean p0, p0, Lmod/netmirror/OfflineActivity;->visible:Z

    return p0
.end method

.method static synthetic access$500(Lmod/netmirror/OfflineActivity;)Lmod/netmirror/OfflinePlayer;
    .registers 1

    .line 9
    iget-object p0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    return-object p0
.end method

.method static synthetic access$600(Lmod/netmirror/OfflineActivity;)Landroid/os/Handler;
    .registers 1

    .line 9
    iget-object p0, p0, Lmod/netmirror/OfflineActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$900(Lmod/netmirror/OfflineActivity;)V
    .registers 1

    .line 9
    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->leavePlayer()V

    return-void
.end method

.method private advanceTo(J)V
    .registers 8

    .line 206
    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->completed()Z

    move-result v0

    if-nez v0, :cond_16

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->position()I

    move-result v0

    invoke-direct {p0, v0}, Lmod/netmirror/OfflineActivity;->save(I)V

    :cond_16
    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->release()V

    iput-object v1, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    :cond_1d
    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->localServer:Lmod/netmirror/LocalHlsServer;

    if-eqz v0, :cond_28

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->localServer:Lmod/netmirror/LocalHlsServer;

    invoke-virtual {v0}, Lmod/netmirror/LocalHlsServer;->close()V

    iput-object v1, p0, Lmod/netmirror/OfflineActivity;->localServer:Lmod/netmirror/LocalHlsServer;

    :cond_28
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lmod/netmirror/OfflineActivity;->playing:J

    const/4 v0, 0x0

    iput v0, p0, Lmod/netmirror/OfflineActivity;->restorePosition:I

    const/4 v1, 0x1

    iput-boolean v1, p0, Lmod/netmirror/OfflineActivity;->resumePlayback:Z

    invoke-virtual {p0, v0}, Lmod/netmirror/OfflineActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "position-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-direct {p0, p1, p2, v0, v1}, Lmod/netmirror/OfflineActivity;->play(JIZ)V

    return-void
.end method

.method private button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;
    .registers 9

    .line 75
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextSize(F)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    const/16 v1, 0x2c

    invoke-direct {p0, v1}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setMinHeight(I)V

    invoke-direct {p0, v1}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinimumHeight(I)V

    const/16 v1, 0x40

    invoke-direct {p0, v1}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setMinWidth(I)V

    invoke-direct {p0, v1}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinimumWidth(I)V

    const/16 v1, 0xe

    invoke-direct {p0, v1}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, p1, v3, p1}, Landroid/widget/Button;->setPadding(IIII)V

    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v3, 0x44232930

    const v4, 0x663f4450

    const v5, 0x66515966

    filled-new-array {v5, v3, v4}, [I

    move-result-object v3

    invoke-direct {p1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-direct {p0, v1}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v1

    const v2, 0x55ffffff    # 3.518437E13f

    invoke-virtual {p1, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v0}, Lmod/netmirror/CinemaMotion;->press(Landroid/view/View;)V

    new-instance p1, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda6;

    invoke-direct {p1, p2}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda6;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private changed(Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 4

    .line 168
    if-eqz p1, :cond_f

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_f
    return-void
.end method

.method private confirmRemoveSeries(Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    .line 156
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 157
    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->items()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :cond_e
    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_34

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lmod/netmirror/OfflineActivity$Item;

    invoke-static {v3}, Lmod/netmirror/OfflineActivity;->group(Lmod/netmirror/OfflineActivity$Item;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    iget-wide v4, v3, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-boolean v3, v3, Lmod/netmirror/OfflineActivity$Item;->active:Z

    if-eqz v3, :cond_e

    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 158
    :cond_34
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const-string v3, ""

    if-eqz v1, :cond_42

    iput-object v3, p0, Lmod/netmirror/OfflineActivity;->signature:Ljava/lang/String;

    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->render()V

    return-void

    .line 159
    :cond_42
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Remove all "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " downloaded "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_65

    const-string v4, "episode"

    goto :goto_67

    :cond_65
    const-string v4, "episodes"

    :goto_67
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " of "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " from this phone?"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    if-lez v2, :cond_a7

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " This will also cancel "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " active "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-ne v2, v5, :cond_97

    const-string v2, "download"

    goto :goto_99

    :cond_97
    const-string v2, "downloads"

    :goto_99
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_a7
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 160
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Delete whole series?"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string v1, "Keep"

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v1, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0, v0, p1}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda21;-><init>(Lmod/netmirror/OfflineActivity;Ljava/util/List;Ljava/lang/String;)V

    const-string p1, "Delete"

    invoke-virtual {p2, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 165
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 166
    return-void
.end method

.method private downloadMeta(Lmod/netmirror/OfflineActivity$Item;)Ljava/lang/String;
    .registers 7

    .line 126
    iget-object v0, p1, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v1, "qualityLabel"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v2, "audio"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "^\\d+[.)]\\s*"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const-string v3, "all"

    iget-object v4, p0, Lmod/netmirror/OfflineActivity;->providerFilter:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_44

    iget-object v3, p1, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v4, "seriesId"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_44

    iget-object v3, p1, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v4, "provider"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lmod/netmirror/OfflineActivity;->providerName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_44
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4d

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4d
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_56

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_56
    iget-wide v0, p1, Lmod/netmirror/OfflineActivity$Item;->bytes:J

    invoke-static {v0, v1}, Lmod/netmirror/OfflineActivity;->size(J)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string p1, " \u00b7 "

    invoke-static {p1, v2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private dp(I)I
    .registers 3

    .line 71
    int-to-float p1, p1

    invoke-virtual {p0}, Lmod/netmirror/OfflineActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private entry(J)Lmod/netmirror/OfflineActivity$Item;
    .registers 7

    .line 83
    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->items()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmod/netmirror/OfflineActivity$Item;

    iget-wide v2, v1, Lmod/netmirror/OfflineActivity$Item;->id:J

    cmp-long v2, v2, p1

    if-nez v2, :cond_8

    return-object v1

    :cond_1b
    const/4 p1, 0x0

    return-object p1
.end method

.method private static group(Lmod/netmirror/OfflineActivity$Item;)Ljava/lang/String;
    .registers 6

    .line 141
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v1, "seriesId"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "1|"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v3, "provider"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "|"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3a
    iget-wide v0, p0, Lmod/netmirror/OfflineActivity$Item;->id:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-gez v0, :cond_5f

    const-string v0, "paused"

    const-string v1, "failed"

    const-string v2, "queued"

    const-string v3, "downloading"

    const-string v4, "wifi"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iget-object p0, p0, Lmod/netmirror/OfflineActivity$Item;->state:Ljava/lang/String;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5f

    const-string p0, "0|Download queue"

    return-object p0

    :cond_5f
    const-string p0, "2|Movies & videos"

    return-object p0
.end method

.method private immersive(Z)V
    .registers 4

    .line 209
    invoke-static {p0}, Lmod/netmirror/StartupTransition;->showing(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_c

    if-nez p1, :cond_c

    invoke-static {p0}, Lmod/netmirror/StartupTransition;->enforce(Landroid/app/Activity;)V

    return-void

    :cond_c
    invoke-virtual {p0}, Lmod/netmirror/OfflineActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, 0xc000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    invoke-virtual {p0}, Lmod/netmirror/OfflineActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, -0x80000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_2d

    invoke-virtual {p0}, Lmod/netmirror/OfflineActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    xor-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    :cond_2d
    invoke-virtual {p0}, Lmod/netmirror/OfflineActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->bg(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {p0}, Lmod/netmirror/OfflineActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    invoke-virtual {p0}, Lmod/netmirror/OfflineActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_4e

    const/16 p1, 0x1706

    goto :goto_4f

    :cond_4e
    const/4 p1, 0x0

    :goto_4f
    invoke-virtual {v0, p1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method private items()Ljava/util/List;
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lmod/netmirror/OfflineActivity$Item;",
            ">;"
        }
    .end annotation

    .line 79
    invoke-static/range {p0 .. p0}, Lmod/netmirror/OfflineDownloads;->entries(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v3, 0x1

    sub-int/2addr v0, v3

    move v4, v0

    :goto_10
    if-ltz v4, :cond_221

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_1c

    move-object/from16 v9, p0

    goto/16 :goto_21d

    :cond_1c
    new-instance v6, Lmod/netmirror/OfflineActivity$Item;

    const/4 v0, 0x0

    invoke-direct {v6, v0}, Lmod/netmirror/OfflineActivity$Item;-><init>(Lmod/netmirror/OfflineActivity$1;)V

    iput-object v5, v6, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v0, "id"

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v7

    iput-wide v7, v6, Lmod/netmirror/OfflineActivity$Item;->id:J

    iget-wide v7, v6, Lmod/netmirror/OfflineActivity$Item;->id:J

    const-wide/16 v9, -0x1

    cmp-long v0, v7, v9

    const-string v7, "status"

    const/4 v8, 0x0

    if-gez v0, :cond_dd

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lmod/netmirror/OfflineActivity$Item;->state:Ljava/lang/String;

    iget-wide v9, v6, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-static {v9, v10}, Lmod/netmirror/HlsDownloadService;->active(J)Z

    move-result v0

    const-string v7, "downloading"

    const-string v9, "wifi"

    if-nez v0, :cond_5b

    const-string v0, "queued"

    filled-new-array {v0, v9, v7}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iget-object v10, v6, Lmod/netmirror/OfflineActivity$Item;->state:Ljava/lang/String;

    invoke-interface {v0, v10}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5c

    :cond_5b
    move v8, v3

    :cond_5c
    iput-boolean v8, v6, Lmod/netmirror/OfflineActivity$Item;->active:Z

    iget-wide v10, v6, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-static {v10, v11}, Lmod/netmirror/HlsDownloadService;->active(J)Z

    move-result v0

    const-string v8, "total"

    const-string v10, "bytes"

    if-nez v0, :cond_a8

    filled-new-array {v7, v9}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iget-object v7, v6, Lmod/netmirror/OfflineActivity$Item;->state:Ljava/lang/String;

    invoke-interface {v0, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    const-string v0, "updated"

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v13

    sub-long/2addr v11, v13

    const-wide/16 v13, 0x1770

    cmp-long v0, v11, v13

    if-lez v0, :cond_a8

    iget-wide v12, v6, Lmod/netmirror/OfflineActivity$Item;->id:J

    const-string v0, "done"

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v16

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v17

    invoke-virtual {v5, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v18

    const-string v14, "paused"

    const-string v15, "Paused after app restart \u00b7 Resume to continue"

    move-object/from16 v11, p0

    invoke-static/range {v11 .. v19}, Lmod/netmirror/HlsDownloads;->update(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;IIJ)V

    const-string v0, "paused"

    iput-object v0, v6, Lmod/netmirror/OfflineActivity$Item;->state:Ljava/lang/String;

    :cond_a8
    iget-wide v11, v6, Lmod/netmirror/OfflineActivity$Item;->id:J

    move-object/from16 v9, p0

    invoke-static {v9, v11, v12}, Lmod/netmirror/HlsDownloads;->ready(Landroid/content/Context;J)Z

    move-result v0

    iput-boolean v0, v6, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    invoke-virtual {v5, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v10

    iput-wide v10, v6, Lmod/netmirror/OfflineActivity$Item;->bytes:J

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    int-to-long v7, v0

    iput-wide v7, v6, Lmod/netmirror/OfflineActivity$Item;->total:J

    invoke-static {v5}, Lmod/netmirror/HlsDownloads;->label(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lmod/netmirror/OfflineActivity$Item;->note:Ljava/lang/String;

    const-string v0, "ready"

    iget-object v5, v6, Lmod/netmirror/OfflineActivity$Item;->state:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21a

    iget-boolean v0, v6, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    if-nez v0, :cond_21a

    const-string v0, "File check failed \u00b7 Remove and download again"

    iput-object v0, v6, Lmod/netmirror/OfflineActivity$Item;->note:Ljava/lang/String;

    const-string v0, "damaged"

    iput-object v0, v6, Lmod/netmirror/OfflineActivity$Item;->state:Ljava/lang/String;

    goto/16 :goto_21a

    .line 81
    :cond_dd
    move-object/from16 v9, p0

    const/4 v10, -0x1

    :try_start_e0
    invoke-direct/range {p0 .. p0}, Lmod/netmirror/OfflineActivity;->manager()Landroid/app/DownloadManager;

    move-result-object v0

    new-instance v11, Landroid/app/DownloadManager$Query;

    invoke-direct {v11}, Landroid/app/DownloadManager$Query;-><init>()V

    iget-wide v12, v6, Lmod/netmirror/OfflineActivity$Item;->id:J

    new-array v14, v3, [J

    aput-wide v12, v14, v8

    invoke-virtual {v11, v14}, Landroid/app/DownloadManager$Query;->setFilterById([J)Landroid/app/DownloadManager$Query;

    move-result-object v11

    invoke-virtual {v0, v11}, Landroid/app/DownloadManager;->query(Landroid/app/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object v11
    :try_end_f7
    .catch Ljava/lang/Exception; {:try_start_e0 .. :try_end_f7} :catch_138

    if-eqz v11, :cond_132

    :try_start_f9
    invoke-interface {v11}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_132

    invoke-interface {v11, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v11, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v7
    :try_end_107
    .catchall {:try_start_f9 .. :try_end_107} :catchall_124

    :try_start_107
    const-string v0, "bytes_so_far"

    invoke-interface {v11, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v11, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    iput-wide v12, v6, Lmod/netmirror/OfflineActivity$Item;->bytes:J

    const-string v0, "total_size"

    invoke-interface {v11, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v11, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    iput-wide v12, v6, Lmod/netmirror/OfflineActivity$Item;->total:J
    :try_end_11f
    .catchall {:try_start_107 .. :try_end_11f} :catchall_121

    move v10, v7

    goto :goto_132

    :catchall_121
    move-exception v0

    move v10, v7

    goto :goto_125

    :catchall_124
    move-exception v0

    :goto_125
    move-object v7, v0

    if-eqz v11, :cond_131

    :try_start_128
    invoke-interface {v11}, Landroid/database/Cursor;->close()V
    :try_end_12b
    .catchall {:try_start_128 .. :try_end_12b} :catchall_12c

    goto :goto_131

    :catchall_12c
    move-exception v0

    move-object v11, v0

    :try_start_12e
    invoke-virtual {v7, v11}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_131
    :goto_131
    throw v7

    :cond_132
    :goto_132
    if-eqz v11, :cond_139

    invoke-interface {v11}, Landroid/database/Cursor;->close()V
    :try_end_137
    .catch Ljava/lang/Exception; {:try_start_12e .. :try_end_137} :catch_138

    goto :goto_139

    :catch_138
    move-exception v0

    :cond_139
    :goto_139
    const/16 v0, 0x8

    if-ne v10, v0, :cond_13f

    move v0, v3

    goto :goto_140

    :cond_13f
    move v0, v8

    :goto_140
    iput-boolean v0, v6, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    const/4 v0, 0x4

    const/4 v7, 0x2

    if-eq v10, v3, :cond_14d

    if-eq v10, v7, :cond_14d

    if-ne v10, v0, :cond_14b

    goto :goto_14d

    :cond_14b
    move v11, v8

    goto :goto_14e

    :cond_14d
    :goto_14d
    move v11, v3

    :goto_14e
    iput-boolean v11, v6, Lmod/netmirror/OfflineActivity$Item;->active:Z

    invoke-static {v10}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v6, Lmod/netmirror/OfflineActivity$Item;->state:Ljava/lang/String;

    iget-boolean v11, v6, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    const-string v12, "File is no longer available"

    const-string v13, ""

    const-string v14, " \u00b7 "

    if-eqz v11, :cond_1b1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Ready to watch offline"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, "qualityLabel"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_179

    move-object v7, v13

    goto :goto_18e

    :cond_179
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_18e
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, "audio"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_19f

    goto :goto_1e5

    :cond_19f
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    goto :goto_1e1

    :cond_1b1
    if-ne v10, v7, :cond_1ee

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Downloading"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v10, v6, Lmod/netmirror/OfflineActivity$Item;->total:J

    const-wide/16 v15, 0x0

    cmp-long v5, v10, v15

    if-lez v5, :cond_1e5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-wide v10, v6, Lmod/netmirror/OfflineActivity$Item;->bytes:J

    const-wide/16 v13, 0x64

    mul-long/2addr v10, v13

    iget-wide v13, v6, Lmod/netmirror/OfflineActivity$Item;->total:J

    div-long/2addr v10, v13

    invoke-virtual {v5, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "%"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    :goto_1e1
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    :cond_1e5
    :goto_1e5
    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_200

    :cond_1ee
    if-ne v10, v3, :cond_1f3

    const-string v0, "Waiting to download"

    goto :goto_200

    :cond_1f3
    if-ne v10, v0, :cond_1f8

    const-string v0, "Waiting for Wi-Fi or connection"

    goto :goto_200

    :cond_1f8
    const/16 v0, 0x10

    if-ne v10, v0, :cond_1ff

    const-string v0, "Download failed. Reopen the title to try again."

    goto :goto_200

    :cond_1ff
    move-object v0, v12

    :goto_200
    iput-object v0, v6, Lmod/netmirror/OfflineActivity$Item;->note:Ljava/lang/String;

    iget-boolean v0, v6, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    if-eqz v0, :cond_21a

    invoke-direct/range {p0 .. p0}, Lmod/netmirror/OfflineActivity;->manager()Landroid/app/DownloadManager;

    move-result-object v0

    iget-wide v10, v6, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-virtual {v0, v10, v11}, Landroid/app/DownloadManager;->getUriForDownloadedFile(J)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, v6, Lmod/netmirror/OfflineActivity$Item;->uri:Landroid/net/Uri;

    iget-object v0, v6, Lmod/netmirror/OfflineActivity$Item;->uri:Landroid/net/Uri;

    if-nez v0, :cond_21a

    iput-boolean v8, v6, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    iput-object v12, v6, Lmod/netmirror/OfflineActivity$Item;->note:Ljava/lang/String;

    :cond_21a
    :goto_21a
    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 79
    :goto_21d
    add-int/lit8 v4, v4, -0x1

    goto/16 :goto_10

    .line 81
    :cond_221
    move-object/from16 v9, p0

    new-instance v0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda5;-><init>()V

    invoke-interface {v2, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    return-object v2
.end method

.method static synthetic lambda$button$1(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 75
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$items$2(Lmod/netmirror/OfflineActivity$Item;Lmod/netmirror/OfflineActivity$Item;)I
    .registers 8

    .line 81
    invoke-static {p0}, Lmod/netmirror/OfflineActivity;->group(Lmod/netmirror/OfflineActivity$Item;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lmod/netmirror/OfflineActivity;->group(Lmod/netmirror/OfflineActivity$Item;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_f

    return v0

    :cond_f
    invoke-static {p0}, Lmod/netmirror/OfflineActivity;->group(Lmod/netmirror/OfflineActivity$Item;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "0|Download queue"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    iget-object v0, p0, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    iget-object p0, p0, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v1, "created"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    const-string p0, "queueOrder"

    invoke-virtual {v0, p0, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    iget-object v0, p1, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    iget-object p1, p1, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    invoke-virtual {v0, p0, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide p0

    invoke-static {v2, v3, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0

    :cond_3c
    invoke-static {p0}, Lmod/netmirror/OfflineActivity;->seasonNumber(Lmod/netmirror/OfflineActivity$Item;)I

    move-result v0

    invoke-static {p1}, Lmod/netmirror/OfflineActivity;->seasonNumber(Lmod/netmirror/OfflineActivity$Item;)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_4b

    goto :goto_5d

    :cond_4b
    iget-object p0, p0, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v0, "episode"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    iget-object p1, p1, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    :goto_5d
    return v0
.end method

.method static synthetic lambda$render$12()V
    .registers 0

    .line 112
    return-void
.end method

.method static synthetic lambda$render$14(Landroid/widget/ScrollView;I)V
    .registers 3

    .line 119
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Landroid/widget/ScrollView;->scrollTo(II)V

    return-void
.end method

.method static synthetic lambda$render$6(Lmod/netmirror/OfflineActivity$Item;)Z
    .registers 5

    .line 92
    iget-wide v0, p0, Lmod/netmirror/OfflineActivity$Item;->id:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-gez v0, :cond_18

    iget-boolean v0, p0, Lmod/netmirror/OfflineActivity$Item;->active:Z

    if-nez v0, :cond_16

    const-string v0, "paused"

    iget-object p0, p0, Lmod/netmirror/OfflineActivity$Item;->state:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_18

    :cond_16
    const/4 p0, 0x1

    goto :goto_19

    :cond_18
    const/4 p0, 0x0

    :goto_19
    return p0
.end method

.method static synthetic lambda$updateProgress$25(Ljava/lang/String;)Ljava/util/List;
    .registers 1

    .line 176
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method private leavePlayer()V
    .registers 5

    .line 207
    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->completed()Z

    move-result v0

    if-nez v0, :cond_16

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->position()I

    move-result v0

    invoke-direct {p0, v0}, Lmod/netmirror/OfflineActivity;->save(I)V

    :cond_16
    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->release()V

    iput-object v1, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    :cond_1d
    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->localServer:Lmod/netmirror/LocalHlsServer;

    if-eqz v0, :cond_28

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->localServer:Lmod/netmirror/LocalHlsServer;

    invoke-virtual {v0}, Lmod/netmirror/LocalHlsServer;->close()V

    iput-object v1, p0, Lmod/netmirror/OfflineActivity;->localServer:Lmod/netmirror/LocalHlsServer;

    :cond_28
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lmod/netmirror/OfflineActivity;->playing:J

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->orientation:Lmod/netmirror/LandscapePlayback;

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v2}, Lmod/netmirror/LandscapePlayback;->sync(Landroid/app/Activity;Z)V

    iput-object v1, p0, Lmod/netmirror/OfflineActivity;->scroll:Landroid/widget/ScrollView;

    const-string v0, ""

    iput-object v0, p0, Lmod/netmirror/OfflineActivity;->signature:Ljava/lang/String;

    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->render()V

    iget-boolean v0, p0, Lmod/netmirror/OfflineActivity;->visible:Z

    if-eqz v0, :cond_4f

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lmod/netmirror/OfflineActivity;->refresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lmod/netmirror/OfflineActivity;->refresh:Ljava/lang/Runnable;

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_4f
    return-void
.end method

.method private manager()Landroid/app/DownloadManager;
    .registers 2

    .line 77
    const-string v0, "download"

    invoke-virtual {p0, v0}, Lmod/netmirror/OfflineActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/DownloadManager;

    return-object v0
.end method

.method private options(Lmod/netmirror/OfflineActivity$Item;Landroid/view/View;)V
    .registers 11

    .line 139
    new-instance v0, Landroid/widget/PopupMenu;

    invoke-direct {v0, p0, p2}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    iget-object p2, p1, Lmod/netmirror/OfflineActivity$Item;->state:Ljava/lang/String;

    const-string v1, "failed"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const-string v2, "paused"

    const/4 v3, 0x0

    if-nez p2, :cond_1a

    iget-object p2, p1, Lmod/netmirror/OfflineActivity$Item;->state:Ljava/lang/String;

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_24

    :cond_1a
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p2

    const/4 v4, 0x6

    const-string v5, "Why did this fail?"

    invoke-interface {p2, v3, v4, v3, v5}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    :cond_24
    iget-wide v4, p1, Lmod/netmirror/OfflineActivity$Item;->id:J

    const-wide/16 v6, -0x1

    cmp-long p2, v4, v6

    if-gez p2, :cond_4e

    iget-wide v4, p1, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-static {v4, v5}, Lmod/netmirror/HlsDownloadService;->active(J)Z

    move-result p2

    if-nez p2, :cond_4e

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    iget-object v1, p1, Lmod/netmirror/OfflineActivity$Item;->state:Ljava/lang/String;

    invoke-interface {p2, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4e

    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p2

    const/4 v1, 0x4

    const-string v2, "Change quality / audio"

    invoke-interface {p2, v3, v1, v3, v2}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    :cond_4e
    iget-boolean p2, p1, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    const/4 v1, 0x1

    if-eqz p2, :cond_63

    iget-wide v4, p1, Lmod/netmirror/OfflineActivity$Item;->id:J

    cmp-long p2, v4, v6

    if-gez p2, :cond_63

    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p2

    const/4 v2, 0x5

    const-string v4, "Report wrong / error video"

    invoke-interface {p2, v3, v2, v1, v4}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    :cond_63
    iget-boolean p2, p1, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    if-eqz p2, :cond_8b

    iget-object p2, p1, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v2, "seriesId"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_8b

    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p2

    iget-object v2, p1, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v4, "watched"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_86

    const-string v2, "Mark unwatched"

    goto :goto_88

    :cond_86
    const-string v2, "Mark watched"

    :goto_88
    invoke-interface {p2, v3, v1, v3, v2}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    :cond_8b
    iget-wide v4, p1, Lmod/netmirror/OfflineActivity$Item;->id:J

    cmp-long p2, v4, v6

    const/4 v2, 0x2

    if-gez p2, :cond_a5

    const-string p2, "queued"

    iget-object v4, p1, Lmod/netmirror/OfflineActivity$Item;->state:Ljava/lang/String;

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_a5

    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p2

    const-string v4, "Download next"

    invoke-interface {p2, v3, v2, v1, v4}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    :cond_a5
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p2

    iget-boolean v1, p1, Lmod/netmirror/OfflineActivity$Item;->active:Z

    if-eqz v1, :cond_b0

    const-string v1, "Cancel download"

    goto :goto_b2

    :cond_b0
    const-string v1, "Remove download"

    :goto_b2
    const/4 v4, 0x3

    invoke-interface {p2, v3, v4, v2, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    new-instance p2, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda27;

    invoke-direct {p2, p0, p1}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda27;-><init>(Lmod/netmirror/OfflineActivity;Lmod/netmirror/OfflineActivity$Item;)V

    invoke-virtual {v0, p2}, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V

    invoke-virtual {v0}, Landroid/widget/PopupMenu;->show()V

    return-void
.end method

.method private play(JIZ)V
    .registers 13

    .line 182
    iget-boolean v0, p0, Lmod/netmirror/OfflineActivity;->checking:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->orientation:Lmod/netmirror/LandscapePlayback;

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Lmod/netmirror/LandscapePlayback;->sync(Landroid/app/Activity;Z)V

    const-wide/16 v2, -0x1

    cmp-long v0, p1, v2

    if-gez v0, :cond_2d

    iput-boolean v1, p0, Lmod/netmirror/OfflineActivity;->checking:Z

    const-string v0, "Checking saved video\u2026"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->checks:Ljava/util/concurrent/ExecutorService;

    new-instance v7, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda7;

    move-object v1, v7

    move-object v2, p0

    move-wide v3, p1

    move v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda7;-><init>(Lmod/netmirror/OfflineActivity;JIZ)V

    invoke-interface {v0, v7}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_30

    :cond_2d
    invoke-direct {p0, p1, p2, p3, p4}, Lmod/netmirror/OfflineActivity;->playChecked(JIZ)V

    :goto_30
    return-void
.end method

.method private playChecked(JIZ)V
    .registers 21

    .line 184
    move-object/from16 v8, p0

    move-wide/from16 v9, p1

    invoke-direct/range {p0 .. p2}, Lmod/netmirror/OfflineActivity;->entry(J)Lmod/netmirror/OfflineActivity$Item;

    move-result-object v0

    if-eqz v0, :cond_180

    iget-boolean v1, v0, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    if-nez v1, :cond_10

    goto/16 :goto_180

    :cond_10
    iget-object v1, v0, Lmod/netmirror/OfflineActivity$Item;->uri:Landroid/net/Uri;

    const-wide/16 v2, -0x1

    cmp-long v2, v9, v2

    const/4 v11, 0x1

    if-gez v2, :cond_45

    :try_start_19
    iget-object v1, v0, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v2, "hls"

    invoke-virtual {v1, v2, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_39

    new-instance v1, Lmod/netmirror/LocalHlsServer;

    invoke-static/range {p0 .. p2}, Lmod/netmirror/HlsDownloads;->directory(Landroid/content/Context;J)Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2}, Lmod/netmirror/LocalHlsServer;-><init>(Ljava/io/File;)V

    iput-object v1, v8, Lmod/netmirror/OfflineActivity;->localServer:Lmod/netmirror/LocalHlsServer;

    iget-object v1, v8, Lmod/netmirror/OfflineActivity;->localServer:Lmod/netmirror/LocalHlsServer;

    invoke-virtual {v1}, Lmod/netmirror/LocalHlsServer;->address()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    goto :goto_45

    :cond_39
    invoke-static/range {p0 .. p2}, Lmod/netmirror/HlsDownloads;->mediaFile(Landroid/content/Context;J)Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_41} :catch_42

    goto :goto_45

    :catch_42
    move-exception v0

    goto/16 :goto_175

    :cond_45
    :goto_45
    move-object v4, v1

    if-eqz v4, :cond_16f

    iget-object v1, v8, Lmod/netmirror/OfflineActivity;->handler:Landroid/os/Handler;

    iget-object v2, v8, Lmod/netmirror/OfflineActivity;->refresh:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-wide v9, v8, Lmod/netmirror/OfflineActivity;->playing:J

    move/from16 v5, p3

    iput v5, v8, Lmod/netmirror/OfflineActivity;->restorePosition:I

    move/from16 v6, p4

    iput-boolean v6, v8, Lmod/netmirror/OfflineActivity;->resumePlayback:Z

    iget-object v1, v8, Lmod/netmirror/OfflineActivity;->orientation:Lmod/netmirror/LandscapePlayback;

    invoke-virtual {v1, v8, v11}, Lmod/netmirror/LandscapePlayback;->sync(Landroid/app/Activity;Z)V

    invoke-direct {v8, v11}, Lmod/netmirror/OfflineActivity;->immersive(Z)V

    invoke-virtual/range {p0 .. p0}, Lmod/netmirror/OfflineActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x80

    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    new-instance v12, Lmod/netmirror/OfflinePlayer;

    iget-object v1, v0, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v2, "Downloaded video"

    const-string v13, "title"

    invoke-virtual {v1, v13, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lmod/netmirror/OfflineActivity$2;

    invoke-direct {v7, v8}, Lmod/netmirror/OfflineActivity$2;-><init>(Lmod/netmirror/OfflineActivity;)V

    move-object v1, v12

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Lmod/netmirror/OfflinePlayer;-><init>(Landroid/app/Activity;Ljava/lang/String;Landroid/net/Uri;IZLmod/netmirror/OfflinePlayer$Listener;)V

    iput-object v12, v8, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    iget-object v1, v8, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    iget-object v2, v0, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    invoke-virtual {v1, v2, v9, v10}, Lmod/netmirror/OfflinePlayer;->setIntroInfo(Lorg/json/JSONObject;J)V

    iget-object v1, v8, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    iget-object v2, v0, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v3, "audioLanguage"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v4, "audioDefault"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lmod/netmirror/OfflinePlayer;->preferAudio(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v8, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    iget-object v2, v0, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v3, "qualityLabel"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v4, "audio"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v5, "nf"

    const-string v6, "provider"

    invoke-virtual {v4, v6, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Lmod/netmirror/OfflinePlayer;->setDownloadInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 185
    iget-object v1, v0, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v2, "seriesId"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 186
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_15d

    .line 187
    nop

    .line 188
    iget-object v3, v0, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v5, "episode"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    .line 189
    if-lez v3, :cond_156

    invoke-direct/range {p0 .. p0}, Lmod/netmirror/OfflineActivity;->items()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_e1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_158

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lmod/netmirror/OfflineActivity$Item;

    .line 190
    iget-boolean v14, v12, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    if-eqz v14, :cond_154

    iget-object v14, v12, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    invoke-virtual {v14, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_154

    iget-object v14, v0, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    .line 191
    invoke-virtual {v14, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iget-object v15, v12, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    invoke-virtual {v15, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_154

    iget-object v14, v0, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    .line 192
    const-string v15, "season"

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iget-object v4, v12, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    invoke-virtual {v4, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_124

    goto :goto_154

    .line 193
    :cond_124
    iget-object v4, v12, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    .line 194
    if-le v3, v11, :cond_137

    add-int/lit8 v14, v3, -0x1

    if-ne v4, v14, :cond_137

    if-nez v9, :cond_137

    new-instance v9, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda0;

    invoke-direct {v9, v8, v12}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda0;-><init>(Lmod/netmirror/OfflineActivity;Lmod/netmirror/OfflineActivity$Item;)V

    .line 195
    :cond_137
    add-int/lit8 v14, v3, 0x1

    if-ne v4, v14, :cond_152

    if-nez v10, :cond_152

    .line 196
    new-instance v4, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda1;

    invoke-direct {v4, v8, v12}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda1;-><init>(Lmod/netmirror/OfflineActivity;Lmod/netmirror/OfflineActivity$Item;)V

    .line 197
    iget-object v10, v8, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    iget-wide v14, v12, Lmod/netmirror/OfflineActivity$Item;->id:J

    iget-object v12, v12, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v11, "Next episode"

    invoke-virtual {v12, v13, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v14, v15, v11, v4}, Lmod/netmirror/OfflinePlayer;->nextEpisode(JLjava/lang/String;Ljava/lang/Runnable;)V

    move-object v10, v4

    .line 199
    :cond_152
    const/4 v11, 0x1

    goto :goto_e1

    .line 189
    :cond_154
    :goto_154
    const/4 v11, 0x1

    goto :goto_e1

    :cond_156
    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 200
    :cond_158
    iget-object v0, v8, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0, v9, v10}, Lmod/netmirror/OfflinePlayer;->episodeNavigation(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    .line 202
    :cond_15d
    const/4 v0, 0x0

    iput-object v0, v8, Lmod/netmirror/OfflineActivity;->lastDownloadsPage:Landroid/widget/LinearLayout;

    iget-object v0, v8, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v8, v0}, Lmod/netmirror/OfflineActivity;->setContentView(Landroid/view/View;)V

    iget-object v0, v8, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->playing()Z

    move-result v0

    invoke-static {v8, v0}, Lmod/netmirror/PlayerPip;->prepare(Landroid/app/Activity;Z)V

    return-void

    .line 184
    :cond_16f
    :try_start_16f
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0
    :try_end_175
    .catch Ljava/lang/Exception; {:try_start_16f .. :try_end_175} :catch_42

    :goto_175
    const-string v0, "Downloaded file is unavailable"

    const/4 v1, 0x1

    :goto_178
    invoke-static {v8, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_180
    :goto_180
    const-string v0, "This download is not ready yet"

    const/4 v1, 0x0

    goto :goto_178
.end method

.method private static providerName(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 124
    const-string v0, "nf"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "Netflix"

    goto :goto_2e

    :cond_b
    const-string v0, "pv"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string p0, "Prime Video"

    goto :goto_2e

    :cond_16
    const-string v0, "hs"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    const-string p0, "Hotstar"

    goto :goto_2e

    :cond_21
    const-string v0, "dp"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2c

    const-string p0, "Disney+"

    goto :goto_2e

    :cond_2c
    const-string p0, "DRT"

    :goto_2e
    return-object p0
.end method

.method private providerTabs()Landroid/view/View;
    .registers 12

    .line 127
    new-instance v0, Landroid/widget/HorizontalScrollView;

    invoke-direct {v0, p0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-string v3, "pv"

    const-string v4, "hs"

    const-string v5, "all"

    const-string v6, "nf"

    filled-new-array {v5, v6, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    :goto_1f
    const/4 v4, 0x4

    if-ge v1, v4, :cond_c8

    aget-object v4, v3, v1

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2d

    const-string v6, "All"

    goto :goto_31

    :cond_2d
    invoke-static {v4}, Lmod/netmirror/OfflineActivity;->providerName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :goto_31
    new-instance v7, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda23;

    invoke-direct {v7, p0, v4}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda23;-><init>(Lmod/netmirror/OfflineActivity;Ljava/lang/String;)V

    invoke-direct {p0, v6, v7}, Lmod/netmirror/OfflineActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v6

    iget-object v7, p0, Lmod/netmirror/OfflineActivity;->providerFilter:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    if-eqz v7, :cond_4c

    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->accent(Landroid/content/Context;)I

    move-result v9

    goto :goto_50

    :cond_4c
    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->surface(Landroid/content/Context;)I

    move-result v9

    :goto_50
    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v9, 0xa

    invoke-direct {p0, v9}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-nez v7, :cond_6b

    const/4 v9, 0x1

    invoke-direct {p0, v9}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v9

    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->line(Landroid/content/Context;)I

    move-result v10

    invoke-virtual {v8, v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_6b
    invoke-virtual {v6, v8}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz v7, :cond_75

    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->ink(Landroid/content/Context;)I

    move-result v8

    goto :goto_79

    :cond_75
    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->text(Landroid/content/Context;)I

    move-result v8

    :goto_79
    invoke-virtual {v6, v8}, Landroid/widget/Button;->setTextColor(I)V

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setSelected(Z)V

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8d

    const-string v4, "All platforms"

    goto :goto_91

    :cond_8d
    invoke-static {v4}, Lmod/netmirror/OfflineActivity;->providerName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_91
    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, " downloads"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v7, :cond_a0

    const-string v7, ", selected"

    goto :goto_a2

    :cond_a0
    const-string v7, ""

    :goto_a2
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x28

    invoke-direct {p0, v7}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v7

    const/4 v8, -0x2

    invoke-direct {v4, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v7, 0x8

    invoke-direct {p0, v7}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v2, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_1f

    :cond_c8
    invoke-virtual {v0, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private remove(J)V
    .registers 10

    .line 180
    const-wide/16 v0, -0x1

    cmp-long v0, p1, v0

    const/4 v1, 0x0

    if-gez v0, :cond_b

    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->remove(Landroid/content/Context;J)V

    goto :goto_42

    :cond_b
    :try_start_b
    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->manager()Landroid/app/DownloadManager;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [J

    aput-wide p1, v2, v1

    invoke-virtual {v0, v2}, Landroid/app/DownloadManager;->remove([J)I
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_17} :catch_18

    goto :goto_19

    :catch_18
    move-exception v0

    :goto_19
    invoke-static {p0}, Lmod/netmirror/OfflineDownloads;->entries(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v0

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    move v3, v1

    :goto_23
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_3f

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_3c

    const-string v5, "id"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    cmp-long v5, v5, p1

    if-eqz v5, :cond_3c

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_3c
    add-int/lit8 v3, v3, 0x1

    goto :goto_23

    :cond_3f
    invoke-static {p0, v2}, Lmod/netmirror/OfflineDownloads;->write(Landroid/content/Context;Lorg/json/JSONArray;)V

    :goto_42
    invoke-static {p0, p1, p2}, Lmod/netmirror/OfflineThumbnails;->remove(Landroid/content/Context;J)V

    invoke-virtual {p0, v1}, Lmod/netmirror/OfflineActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "position-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string p1, ""

    iput-object p1, p0, Lmod/netmirror/OfflineActivity;->signature:Ljava/lang/String;

    iget-boolean p1, p0, Lmod/netmirror/OfflineActivity;->batchRemoving:Z

    if-nez p1, :cond_72

    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->render()V

    :cond_72
    return-void
.end method

.method private render()V
    .registers 31

    .line 85
    move-object/from16 v0, p0

    iget-object v1, v0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    if-nez v1, :cond_acd

    iget-boolean v1, v0, Lmod/netmirror/OfflineActivity;->batchRemoving:Z

    if-eqz v1, :cond_c

    goto/16 :goto_acd

    :cond_c
    invoke-direct/range {p0 .. p0}, Lmod/netmirror/OfflineActivity;->items()Ljava/util/List;

    move-result-object v1

    const-string v2, "all"

    iget-object v3, v0, Lmod/netmirror/OfflineActivity;->providerFilter:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_22

    new-instance v2, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda9;

    invoke-direct {v2, v0}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda9;-><init>(Lmod/netmirror/OfflineActivity;)V

    invoke-interface {v1, v2}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    :cond_22
    invoke-static/range {p0 .. p0}, Lmod/netmirror/OfflineStartup;->online(Landroid/content/Context;)Z

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v0, Lmod/netmirror/OfflineActivity;->providerFilter:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v2, :cond_38

    const-string v5, "on"

    goto :goto_3a

    :cond_38
    const-string v5, "off"

    :goto_3a
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_49
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-string v6, "season"

    if-eqz v5, :cond_fc

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lmod/netmirror/OfflineActivity$Item;

    const/16 v7, 0x7c

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-wide v8, v5, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const/16 v8, 0x3a

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v9, v5, Lmod/netmirror/OfflineActivity$Item;->state:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-boolean v9, v5, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-boolean v9, v5, Lmod/netmirror/OfflineActivity$Item;->active:Z

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v9, v5, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v10, "watched"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v9, v5, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    invoke-static {v9}, Lmod/netmirror/DownloadRecovery;->needsChoice(Lorg/json/JSONObject;)Z

    move-result v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static {v5}, Lmod/netmirror/OfflineActivity;->group(Lmod/netmirror/OfflineActivity$Item;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v9, v5, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    invoke-virtual {v9, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v5, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v9, "title"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v5, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v9, "episodeTitle"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v5, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v9, "qualityLabel"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v5, v5, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v7, "audio"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_49

    :cond_fc
    iget-object v4, v0, Lmod/netmirror/OfflineActivity;->scroll:Landroid/widget/ScrollView;

    if-eqz v4, :cond_110

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lmod/netmirror/OfflineActivity;->signature:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_110

    invoke-direct {v0, v1}, Lmod/netmirror/OfflineActivity;->updateProgress(Ljava/util/List;)V

    return-void

    :cond_110
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 86
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_119
    :goto_119
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_154

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lmod/netmirror/OfflineActivity$Item;

    iget-boolean v8, v7, Lmod/netmirror/OfflineActivity$Item;->active:Z

    if-eqz v8, :cond_138

    iget-boolean v8, v7, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    if-nez v8, :cond_138

    iget-object v8, v0, Lmod/netmirror/OfflineActivity;->transfers:Ljava/util/Set;

    iget-wide v9, v7, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_138
    iget-boolean v8, v7, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    if-eqz v8, :cond_119

    iget-object v8, v0, Lmod/netmirror/OfflineActivity;->transfers:Ljava/util/Set;

    iget-wide v9, v7, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_119

    iget-wide v7, v7, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_119

    .line 87
    :cond_154
    nop

    .line 88
    iget-object v5, v0, Lmod/netmirror/OfflineActivity;->downloadRows:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->clear()V

    iget-object v5, v0, Lmod/netmirror/OfflineActivity;->seriesLabels:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->clear()V

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lmod/netmirror/OfflineActivity;->signature:Ljava/lang/String;

    iget-object v3, v0, Lmod/netmirror/OfflineActivity;->scroll:Landroid/widget/ScrollView;

    const/4 v5, 0x0

    if-nez v3, :cond_181

    invoke-virtual/range {p0 .. p0}, Lmod/netmirror/OfflineActivity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    const-string v7, "drtTabs"

    invoke-virtual {v3, v7, v5}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_181

    invoke-virtual {v0, v5}, Lmod/netmirror/OfflineActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v7, "lastScroll"

    invoke-interface {v3, v7, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    goto :goto_18d

    :cond_181
    iget-object v3, v0, Lmod/netmirror/OfflineActivity;->scroll:Landroid/widget/ScrollView;

    if-nez v3, :cond_187

    move v3, v5

    goto :goto_18d

    :cond_187
    iget-object v3, v0, Lmod/netmirror/OfflineActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v3}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v3

    :goto_18d
    invoke-direct {v0, v5}, Lmod/netmirror/OfflineActivity;->immersive(Z)V

    invoke-virtual/range {p0 .. p0}, Lmod/netmirror/OfflineActivity;->getWindow()Landroid/view/Window;

    move-result-object v7

    const/16 v8, 0x80

    invoke-virtual {v7, v8}, Landroid/view/Window;->clearFlags(I)V

    .line 90
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static/range {p0 .. p0}, Lmod/netmirror/CinemaPalette;->bg(Landroid/content/Context;)I

    move-result v9

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x4

    invoke-direct {v0, v10}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v11

    const/4 v12, 0x6

    invoke-direct {v0, v12}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v12

    const/16 v13, 0xc

    invoke-direct {v0, v13}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v14

    invoke-direct {v0, v10}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v15

    invoke-virtual {v9, v11, v12, v14, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v11, 0x10

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v12, 0x14

    invoke-direct {v0, v12}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v14

    const/4 v15, 0x6

    invoke-direct {v0, v15}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v15

    invoke-direct {v0, v13}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v10}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v13

    invoke-virtual {v9, v14, v15, v11, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const-string v11, "Downloads"

    const/16 v13, 0x18

    const/4 v14, -0x1

    invoke-direct {v0, v11, v13, v14}, Lmod/netmirror/OfflineActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v11

    const/4 v15, 0x0

    invoke-virtual {v11, v15, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x30

    invoke-direct {v0, v13}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v10

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v15, v5, v10, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v11, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 92
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v9, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-direct {v0, v12}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v12}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v11

    const/16 v15, 0x8

    invoke-direct {v0, v15}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v13

    invoke-virtual {v9, v10, v5, v11, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    if-eqz v2, :cond_21e

    const-string v10, "Saved movies, series episodes, and active transfer queue"

    goto :goto_220

    :cond_21e
    const-string v10, "Offline mode active \u00b7 Saved videos ready without connection"

    :goto_220
    invoke-static/range {p0 .. p0}, Lmod/netmirror/CinemaPalette;->muted(Landroid/content/Context;)I

    move-result v11

    const/16 v13, 0xc

    invoke-direct {v0, v10, v13, v11}, Lmod/netmirror/OfflineActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-nez v2, :cond_23d

    invoke-virtual/range {p0 .. p0}, Lmod/netmirror/OfflineActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->screenHeightDp:I

    const/16 v11, 0x1e0

    if-ge v2, v11, :cond_240

    :cond_23d
    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_240
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const-wide/16 v10, 0x0

    move v13, v5

    :goto_247
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_26e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v8, v16

    check-cast v8, Lmod/netmirror/OfflineActivity$Item;

    move-object/from16 v16, v6

    const-wide/16 v5, 0x0

    iget-wide v14, v8, Lmod/netmirror/OfflineActivity$Item;->bytes:J

    invoke-static {v5, v6, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    add-long/2addr v10, v5

    iget-boolean v5, v8, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    if-eqz v5, :cond_266

    add-int/lit8 v13, v13, 0x1

    :cond_266
    move-object/from16 v6, v16

    const/4 v5, 0x0

    const/4 v8, 0x1

    const/4 v14, -0x1

    const/16 v15, 0x8

    goto :goto_247

    :cond_26e
    move-object/from16 v16, v6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " ready \u00b7 "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v10, v11}, Lmod/netmirror/OfflineActivity;->size(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " saved"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v5, -0x7a7a73

    const/16 v6, 0xc

    invoke-direct {v0, v2, v6, v5}, Lmod/netmirror/OfflineActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const/16 v5, 0x8

    invoke-direct {v0, v5}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v6

    const/16 v8, 0xe

    invoke-direct {v0, v8}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v8

    const/4 v14, 0x0

    invoke-virtual {v2, v14, v6, v14, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    iput-object v2, v0, Lmod/netmirror/OfflineActivity;->totalSummary:Landroid/widget/TextView;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setVisibility(I)V

    invoke-virtual/range {p0 .. p0}, Lmod/netmirror/OfflineActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    iget v6, v6, Landroid/content/res/Configuration;->screenHeightDp:I

    const/16 v8, 0x1e0

    if-ge v6, v8, :cond_2c0

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_2c0
    invoke-direct {v0, v1, v10, v11, v13}, Lmod/netmirror/OfflineActivity;->storageCard(Ljava/util/List;JI)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct/range {p0 .. p0}, Lmod/netmirror/OfflineActivity;->providerTabs()Landroid/view/View;

    move-result-object v2

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x38

    invoke-direct {v0, v6}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v6

    const/4 v8, -0x1

    invoke-direct {v5, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x4

    invoke-direct {v0, v5}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v6

    invoke-direct {v0, v5}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v8

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v6, v5, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v5, 0x800005

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v5, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda12;

    invoke-direct {v5, v0}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda12;-><init>(Lmod/netmirror/OfflineActivity;)V

    const-string v6, "Pause all"

    invoke-direct {v0, v6, v5}, Lmod/netmirror/OfflineActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v5

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x2c

    invoke-direct {v0, v8}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v9

    const/4 v10, -0x2

    invoke-direct {v6, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda13;

    invoke-direct {v5, v0}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda13;-><init>(Lmod/netmirror/OfflineActivity;)V

    const-string v6, "Resume paused"

    invoke-direct {v0, v6, v5}, Lmod/netmirror/OfflineActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v5

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v8}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v9

    invoke-direct {v6, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v5

    new-instance v6, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda14;

    invoke-direct {v6}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda14;-><init>()V

    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v5

    .line 94
    new-instance v6, Landroid/widget/ScrollView;

    invoke-direct {v6, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lmod/netmirror/OfflineActivity;->scroll:Landroid/widget/ScrollView;

    iget-object v6, v0, Lmod/netmirror/OfflineActivity;->scroll:Landroid/widget/ScrollView;

    const/4 v9, 0x0

    invoke-virtual {v6, v9}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    iget-object v6, v0, Lmod/netmirror/OfflineActivity;->scroll:Landroid/widget/ScrollView;

    invoke-direct {v0, v12}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v12}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v12

    const/16 v13, 0x18

    invoke-direct {v0, v13}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v14

    invoke-virtual {v6, v11, v9, v12, v14}, Landroid/widget/ScrollView;->setPadding(IIII)V

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x1

    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v9, v0, Lmod/netmirror/OfflineActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v9, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    if-eqz v5, :cond_366

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_366
    iget-object v2, v0, Lmod/netmirror/OfflineActivity;->scroll:Landroid/widget/ScrollView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v11, -0x1

    const/4 v12, 0x0

    invoke-direct {v5, v11, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 96
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3c9

    const-string v2, "all"

    iget-object v5, v0, Lmod/netmirror/OfflineActivity;->providerFilter:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_387

    const-string v2, "Movies and shows, ready to go\n\nDownload a title to watch it here without internet."

    goto :goto_3a6

    :cond_387
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "No "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, v0, Lmod/netmirror/OfflineActivity;->providerFilter:Ljava/lang/String;

    invoke-static {v5}, Lmod/netmirror/OfflineActivity;->providerName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " downloads yet\n\nChoose All to see your other saved titles."

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_3a6
    const v5, -0x52524b

    const/16 v9, 0x10

    invoke-direct {v0, v2, v9, v5}, Lmod/netmirror/OfflineActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const/16 v5, 0x8

    invoke-direct {v0, v5}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v9

    const/16 v11, 0x18

    invoke-direct {v0, v11}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v5}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v13

    invoke-direct {v0, v11}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v5

    invoke-virtual {v2, v9, v12, v13, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 98
    :cond_3c9
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const-string v5, ""

    move-object v11, v5

    move-object v12, v11

    const/4 v9, 0x0

    :goto_3d2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_a1a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lmod/netmirror/OfflineActivity$Item;

    invoke-static {v13}, Lmod/netmirror/OfflineActivity;->group(Lmod/netmirror/OfflineActivity$Item;)Ljava/lang/String;

    move-result-object v14

    iget-object v15, v13, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v8, "seriesId"

    invoke-virtual {v15, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    const/4 v15, 0x1

    xor-int/2addr v8, v15

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_3f9
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_41a

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v10, v18

    check-cast v10, Lmod/netmirror/OfflineActivity$Item;

    move-object/from16 v18, v2

    invoke-static {v10}, Lmod/netmirror/OfflineActivity;->group(Lmod/netmirror/OfflineActivity$Item;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_416

    invoke-interface {v15, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_416
    move-object/from16 v2, v18

    const/4 v10, -0x2

    goto :goto_3f9

    :cond_41a
    move-object/from16 v18, v2

    invoke-virtual {v14, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v10, 0x2

    if-nez v2, :cond_462

    if-eqz v8, :cond_42d

    invoke-direct {v0, v15, v14}, Lmod/netmirror/OfflineActivity;->seriesHeader(Ljava/util/List;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    :goto_429
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_460

    :cond_42d
    if-eqz v8, :cond_43a

    iget-object v2, v13, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v11, "seriesTitle"

    const-string v12, "Series"

    invoke-virtual {v2, v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_43e

    :cond_43a
    invoke-virtual {v14, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    :goto_43e
    const/16 v11, 0x11

    const/4 v12, -0x1

    invoke-direct {v0, v2, v11, v12}, Lmod/netmirror/OfflineActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const/4 v11, 0x0

    const/4 v12, 0x1

    invoke-virtual {v2, v11, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/4 v11, 0x4

    invoke-direct {v0, v11}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v12

    const/16 v11, 0x10

    invoke-direct {v0, v11}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v15

    const/16 v11, 0xc

    invoke-direct {v0, v11}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v10

    const/4 v11, 0x0

    invoke-virtual {v2, v12, v15, v11, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    goto :goto_429

    :goto_460
    move-object v12, v5

    move-object v11, v14

    :cond_462
    if-eqz v8, :cond_473

    iget-object v2, v0, Lmod/netmirror/OfflineActivity;->expandedSeries:Ljava/util/Set;

    invoke-interface {v2, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_473

    move-object/from16 v2, v18

    const/16 v8, 0x2c

    const/4 v10, -0x2

    goto/16 :goto_3d2

    :cond_473
    if-eqz v8, :cond_4cb

    iget-object v8, v13, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v10, "1"

    move-object/from16 v15, v16

    invoke-virtual {v8, v15, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4c8

    iget-object v8, v13, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v10, "1"

    invoke-virtual {v8, v15, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Season "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/16 v12, 0xe

    const v2, -0x47463d

    invoke-direct {v0, v10, v12, v2}, Lmod/netmirror/OfflineActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const/4 v10, 0x5

    invoke-direct {v0, v10}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v10

    move-object/from16 v19, v8

    const/16 v12, 0xa

    invoke-direct {v0, v12}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v8

    move-object/from16 v20, v11

    const/16 v12, 0x8

    invoke-direct {v0, v12}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v11

    const/4 v12, 0x0

    invoke-virtual {v2, v10, v8, v12, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v12, v19

    goto :goto_4cf

    :cond_4c8
    move-object/from16 v20, v11

    goto :goto_4cf

    :cond_4cb
    move-object/from16 v20, v11

    move-object/from16 v15, v16

    :goto_4cf
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v8, 0xc

    invoke-direct {v0, v8}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v8}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v11

    move-object/from16 v19, v12

    invoke-direct {v0, v8}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v12

    move-object/from16 v21, v15

    invoke-direct {v0, v8}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v15

    invoke-virtual {v2, v10, v11, v12, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-static/range {p0 .. p0}, Lmod/netmirror/CinemaPalette;->surface(Landroid/content/Context;)I

    move-result v10

    invoke-virtual {v8, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v10, 0xe

    invoke-direct {v0, v10}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v8, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v10, 0x1

    invoke-direct {v0, v10}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v11

    invoke-static/range {p0 .. p0}, Lmod/netmirror/CinemaPalette;->line(Landroid/content/Context;)I

    move-result v10

    invoke-virtual {v8, v11, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    const/4 v11, -0x1

    invoke-direct {v8, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v10, 0xa

    invoke-direct {v0, v10}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v11

    iput v11, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v6, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    iget-object v8, v0, Lmod/netmirror/OfflineActivity;->openingGroup:Ljava/lang/String;

    invoke-virtual {v14, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const/4 v11, 0x0

    if-eqz v8, :cond_570

    if-ge v9, v10, :cond_570

    .line 100
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setPivotY(F)V

    const v8, 0x3f59999a    # 0.85f

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setScaleY(F)V

    const v8, 0x3e19999a    # 0.15f

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setAlpha(F)V

    const/16 v8, 0xc

    invoke-direct {v0, v8}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v10

    neg-int v8, v10

    int-to-float v8, v8

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 101
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v8

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-virtual {v8, v10}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v8

    invoke-virtual {v8, v10}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v8

    invoke-virtual {v8, v11}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v8

    add-int/lit8 v10, v9, 0x1

    int-to-long v14, v9

    const-wide/16 v22, 0x12

    mul-long v14, v14, v22

    invoke-virtual {v8, v14, v15}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v8

    const-wide/16 v14, 0xc8

    invoke-virtual {v8, v14, v15}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move v9, v10

    .line 102
    :cond_570
    new-instance v8, Lmod/netmirror/OfflineActivity$DownloadRow;

    const/4 v10, 0x0

    invoke-direct {v8, v10}, Lmod/netmirror/OfflineActivity$DownloadRow;-><init>(Lmod/netmirror/OfflineActivity$1;)V

    iget-object v10, v0, Lmod/netmirror/OfflineActivity;->downloadRows:Ljava/util/Map;

    iget-wide v14, v13, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-interface {v10, v12, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v12, 0x10

    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 104
    new-instance v12, Landroid/widget/FrameLayout;

    invoke-direct {v12, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v14, Landroid/graphics/drawable/GradientDrawable;

    sget-object v15, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v11, -0xc6c6bf

    move-object/from16 v23, v6

    const v6, -0xdfdfdc

    filled-new-array {v11, v6}, [I

    move-result-object v6

    invoke-direct {v14, v15, v6}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/4 v6, 0x7

    invoke-direct {v0, v6}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v14, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v12, v14}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v6, 0x1

    invoke-virtual {v12, v6}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    const/16 v6, 0x1a

    const v11, -0x33332d

    const-string v14, "\u25b6"

    invoke-direct {v0, v14, v6, v11}, Lmod/netmirror/OfflineActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    const/16 v11, 0x11

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v14, -0x1

    invoke-direct {v11, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v6, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v11, Landroid/widget/ImageView;

    invoke-direct {v11, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v15, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v11, v15}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const-string v15, "Video thumbnail"

    invoke-virtual {v11, v15}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v15, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v15, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v11, v15}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual/range {p0 .. p0}, Lmod/netmirror/OfflineActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    invoke-virtual {v15}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v15

    iget v15, v15, Landroid/content/res/Configuration;->screenWidthDp:I

    move/from16 v24, v9

    const/16 v9, 0x258

    if-lt v15, v9, :cond_5f8

    const/16 v9, 0xb4

    goto :goto_5fa

    :cond_5f8
    const/16 v9, 0x7c

    :goto_5fa
    invoke-direct {v0, v9}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v9

    invoke-virtual/range {p0 .. p0}, Lmod/netmirror/OfflineActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    invoke-virtual {v15}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v15

    iget v15, v15, Landroid/content/res/Configuration;->screenWidthDp:I

    move/from16 v25, v3

    const/16 v3, 0x258

    if-lt v15, v3, :cond_611

    const/16 v3, 0x6e

    goto :goto_613

    :cond_611
    const/16 v3, 0x54

    :goto_613
    invoke-direct {v0, v3}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v3

    invoke-direct {v14, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v12, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-wide v14, v13, Lmod/netmirror/OfflineActivity$Item;->id:J

    iget-boolean v3, v13, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    invoke-static {v0, v14, v15, v11, v3}, Lmod/netmirror/OfflineThumbnails;->bind(Landroid/content/Context;JLandroid/widget/ImageView;Z)V

    .line 105
    iget-wide v14, v13, Lmod/netmirror/OfflineActivity$Item;->id:J

    const-wide/16 v26, -0x1

    cmp-long v3, v14, v26

    if-gez v3, :cond_664

    iget-boolean v3, v13, Lmod/netmirror/OfflineActivity$Item;->active:Z

    if-nez v3, :cond_63a

    const-string v3, "paused"

    iget-object v9, v13, Lmod/netmirror/OfflineActivity$Item;->state:Ljava/lang/String;

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_664

    :cond_63a
    iget-object v3, v13, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    invoke-static {v3}, Lmod/netmirror/DownloadRecovery;->needsChoice(Lorg/json/JSONObject;)Z

    move-result v3

    if-nez v3, :cond_664

    .line 106
    const/16 v3, 0x8

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setVisibility(I)V

    new-instance v3, Lmod/netmirror/OfflineActivity$TransferRing;

    invoke-direct {v3, v0, v13}, Lmod/netmirror/OfflineActivity$TransferRing;-><init>(Lmod/netmirror/OfflineActivity;Lmod/netmirror/OfflineActivity$Item;)V

    iput-object v3, v8, Lmod/netmirror/OfflineActivity$DownloadRow;->ring:Lmod/netmirror/OfflineActivity$TransferRing;

    .line 107
    iget-object v3, v8, Lmod/netmirror/OfflineActivity$DownloadRow;->ring:Lmod/netmirror/OfflineActivity$TransferRing;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v9, 0x30

    invoke-direct {v0, v9}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v9}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v14

    const/16 v9, 0x11

    invoke-direct {v6, v11, v14, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v12, v3, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    :cond_664
    iget-boolean v3, v13, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    if-eqz v3, :cond_698

    new-instance v3, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda15;

    invoke-direct {v3, v0, v13}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda15;-><init>(Lmod/netmirror/OfflineActivity;Lmod/netmirror/OfflineActivity$Item;)V

    invoke-virtual {v12, v3}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v3, "Play downloaded video"

    invoke-virtual {v12, v3}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    const-string v3, "\u25b6"

    const/16 v6, 0x18

    const/4 v9, -0x1

    invoke-direct {v0, v3, v6, v9}, Lmod/netmirror/OfflineActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    const/16 v11, 0x11

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v11, 0x4

    invoke-direct {v0, v11}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v14

    int-to-float v11, v14

    const/high16 v14, -0x1000000

    const/4 v15, 0x0

    invoke-virtual {v3, v11, v15, v15, v14}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v11, v9, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v3, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_69a

    :cond_698
    const/16 v6, 0x18

    .line 110
    :goto_69a
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x1

    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0xc

    invoke-direct {v0, v9}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v11

    const/4 v9, 0x0

    invoke-virtual {v3, v11, v9, v9, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v9, v13, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v11, "seriesId"

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_6c6

    iget-object v9, v13, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v11, "title"

    const-string v14, "Downloaded video"

    invoke-virtual {v9, v11, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_714

    :cond_6c6
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v13, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v14, "episode"

    invoke-virtual {v11, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v11

    if-lez v11, :cond_6f7

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "E"

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-object v14, v13, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v15, "episode"

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v14, " \u00b7 "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    goto :goto_6f8

    :cond_6f7
    move-object v11, v5

    :goto_6f8
    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v11, v13, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    iget-object v14, v13, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v15, "title"

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "episodeTitle"

    invoke-virtual {v11, v15, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :goto_714
    const/16 v11, 0x10

    const/4 v14, -0x1

    invoke-direct {v0, v9, v11, v14}, Lmod/netmirror/OfflineActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v9

    const/4 v11, 0x2

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/4 v11, 0x1

    const/4 v14, 0x0

    invoke-virtual {v9, v14, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-boolean v9, v13, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    if-eqz v9, :cond_740

    iget-object v9, v13, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v14, "watched"

    invoke-virtual {v9, v14}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_73d

    const-string v9, "Watched"

    goto :goto_75e

    :cond_73d
    const-string v9, "Downloaded"

    goto :goto_75e

    :cond_740
    iget-object v9, v13, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    invoke-static {v9}, Lmod/netmirror/DownloadRecovery;->needsChoice(Lorg/json/JSONObject;)Z

    move-result v9

    if-eqz v9, :cond_75c

    iget-object v9, v13, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v14, "sourceRejected"

    invoke-virtual {v9, v14}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_759

    iget-object v9, v13, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    invoke-static {v9}, Lmod/netmirror/DownloadIssue;->label(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v9

    goto :goto_75e

    :cond_759
    const-string v9, "Quality unavailable \u00b7 Choose quality to continue"

    goto :goto_75e

    :cond_75c
    iget-object v9, v13, Lmod/netmirror/OfflineActivity$Item;->note:Ljava/lang/String;

    :goto_75e
    iget-boolean v14, v13, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    if-eqz v14, :cond_766

    const v14, -0x4c4c4d

    goto :goto_76a

    :cond_766
    invoke-static {v13}, Lmod/netmirror/OfflineActivity;->accent(Lmod/netmirror/OfflineActivity$Item;)I

    move-result v14

    :goto_76a
    const/16 v15, 0xb

    invoke-direct {v0, v9, v15, v14}, Lmod/netmirror/OfflineActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v8, Lmod/netmirror/OfflineActivity$DownloadRow;->status:Landroid/widget/TextView;

    const/4 v14, 0x2

    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setMaxLines(I)V

    iget-boolean v14, v13, Lmod/netmirror/OfflineActivity$Item;->active:Z

    if-eqz v14, :cond_77c

    const/4 v14, 0x2

    goto :goto_77d

    :cond_77c
    move v14, v11

    :goto_77d
    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setMinLines(I)V

    const/4 v14, 0x5

    invoke-direct {v0, v14}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v14

    const/4 v15, 0x0

    invoke-virtual {v9, v15, v14, v15, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {v0, v13}, Lmod/netmirror/OfflineActivity;->downloadMeta(Lmod/netmirror/OfflineActivity$Item;)Ljava/lang/String;

    move-result-object v9

    const/16 v14, 0xb

    const v6, -0x6d695d

    invoke-direct {v0, v9, v14, v6}, Lmod/netmirror/OfflineActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v8, Lmod/netmirror/OfflineActivity$DownloadRow;->meta:Landroid/widget/TextView;

    const/4 v9, 0x2

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v6, v15, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v15}, Lmod/netmirror/OfflineActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "position-"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move-object v9, v12

    iget-wide v11, v13, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-virtual {v6, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v6, v15}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iget-object v6, v13, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v11, "duration"

    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    new-instance v11, Landroid/widget/ProgressBar;

    const v12, 0x1010078

    const/4 v14, 0x0

    invoke-direct {v11, v0, v14, v12}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v11, v8, Lmod/netmirror/OfflineActivity$DownloadRow;->bar:Landroid/widget/ProgressBar;

    iget-wide v14, v13, Lmod/netmirror/OfflineActivity$Item;->total:J

    const-wide/16 v28, 0x0

    cmp-long v12, v14, v28

    if-lez v12, :cond_7ed

    iget-boolean v12, v13, Lmod/netmirror/OfflineActivity$Item;->active:Z

    if-nez v12, :cond_7f1

    :cond_7ed
    if-lez v2, :cond_7f3

    if-lez v6, :cond_7f3

    :cond_7f1
    const/4 v12, 0x0

    goto :goto_7f5

    :cond_7f3
    const/16 v12, 0x8

    :goto_7f5
    invoke-virtual {v11, v12}, Landroid/widget/ProgressBar;->setVisibility(I)V

    const/16 v12, 0x3e8

    invoke-virtual {v11, v12}, Landroid/widget/ProgressBar;->setMax(I)V

    iget-boolean v12, v13, Lmod/netmirror/OfflineActivity$Item;->active:Z

    if-eqz v12, :cond_81b

    iget-wide v14, v13, Lmod/netmirror/OfflineActivity$Item;->id:J

    cmp-long v2, v14, v26

    if-gez v2, :cond_811

    iget-object v2, v13, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v6, "done"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    int-to-long v14, v2

    goto :goto_813

    :cond_811
    iget-wide v14, v13, Lmod/netmirror/OfflineActivity$Item;->bytes:J

    :goto_813
    move-object v12, v1

    iget-wide v1, v13, Lmod/netmirror/OfflineActivity$Item;->total:J

    invoke-static {v14, v15, v1, v2}, Lmod/netmirror/OfflineMath;->progress(JJ)I

    move-result v1

    goto :goto_822

    :cond_81b
    move-object v12, v1

    int-to-long v1, v2

    int-to-long v14, v6

    invoke-static {v1, v2, v14, v15}, Lmod/netmirror/OfflineMath;->progress(JJ)I

    move-result v1

    :goto_822
    invoke-virtual {v11, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    invoke-static {v13}, Lmod/netmirror/OfflineActivity;->accent(Lmod/netmirror/OfflineActivity$Item;)I

    move-result v1

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v11, v1}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    const v1, -0xcacacb

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v11, v1}, Landroid/widget/ProgressBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, 0x3

    invoke-direct {v0, v2}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v2

    const/16 v6, 0x50

    const/4 v14, -0x1

    invoke-direct {v1, v14, v2, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v9, v11, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 112
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v6, 0x4

    invoke-direct {v0, v6}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v11

    const/4 v15, 0x0

    invoke-virtual {v1, v15, v11, v15, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v0, v15}, Lmod/netmirror/OfflineActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v11

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "position-"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v14, v13, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-virtual {v2, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x0

    invoke-interface {v11, v2, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iget-boolean v6, v13, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    if-eqz v6, :cond_8e5

    iget-wide v14, v13, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_88e

    invoke-static {v9}, Lmod/netmirror/CinemaMotion;->complete(Landroid/widget/FrameLayout;)V

    :cond_88e
    const/16 v6, 0x1388

    if-lt v2, v6, :cond_8aa

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Resume \u00b7 "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v2}, Lmod/netmirror/OfflinePlayer;->time(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_8ac

    :cond_8aa
    const-string v2, "\u25b6 Play"

    :goto_8ac
    new-instance v6, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda16;

    invoke-direct {v6, v0, v13}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda16;-><init>(Lmod/netmirror/OfflineActivity;Lmod/netmirror/OfflineActivity$Item;)V

    invoke-direct {v0, v2, v6}, Lmod/netmirror/OfflineActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v2

    iput-object v2, v8, Lmod/netmirror/OfflineActivity$DownloadRow;->play:Landroid/widget/Button;

    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-static/range {p0 .. p0}, Lmod/netmirror/CinemaPalette;->accent(Landroid/content/Context;)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-static/range {p0 .. p0}, Lmod/netmirror/CinemaPalette;->ink(Landroid/content/Context;)I

    move-result v8

    invoke-virtual {v2, v8}, Landroid/widget/Button;->setTextColor(I)V

    const/16 v8, 0xa

    invoke-direct {v0, v8}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v6, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v2, v6}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x2c

    invoke-direct {v0, v8}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v9

    const/4 v8, -0x2

    invoke-direct {v6, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    goto/16 :goto_963

    :cond_8e5
    iget-wide v8, v13, Lmod/netmirror/OfflineActivity$Item;->id:J

    cmp-long v2, v8, v26

    if-gez v2, :cond_93f

    const-string v2, "failed"

    iget-object v6, v13, Lmod/netmirror/OfflineActivity$Item;->state:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_902

    const-string v2, "paused"

    iget-object v6, v13, Lmod/netmirror/OfflineActivity$Item;->state:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_900

    goto :goto_902

    :cond_900
    const/4 v8, -0x2

    goto :goto_940

    :cond_902
    :goto_902
    iget-object v2, v13, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    invoke-static {v2}, Lmod/netmirror/DownloadRecovery;->needsChoice(Lorg/json/JSONObject;)Z

    move-result v2

    if-eqz v2, :cond_91a

    iget-object v2, v13, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v6, "sourceRejected"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_917

    const-string v2, "Download again"

    goto :goto_929

    :cond_917
    const-string v2, "Choose quality"

    goto :goto_929

    :cond_91a
    const-string v2, "failed"

    iget-object v6, v13, Lmod/netmirror/OfflineActivity$Item;->state:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_927

    const-string v2, "Retry"

    goto :goto_929

    :cond_927
    const-string v2, "Resume"

    :goto_929
    new-instance v6, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda17;

    invoke-direct {v6, v0, v13}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda17;-><init>(Lmod/netmirror/OfflineActivity;Lmod/netmirror/OfflineActivity$Item;)V

    invoke-direct {v0, v2, v6}, Lmod/netmirror/OfflineActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v2

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x2c

    invoke-direct {v0, v8}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v9

    const/4 v8, -0x2

    invoke-direct {v6, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    goto :goto_963

    :cond_93f
    const/4 v8, -0x2

    :goto_940
    iget-wide v14, v13, Lmod/netmirror/OfflineActivity$Item;->id:J

    cmp-long v2, v14, v26

    if-gez v2, :cond_96e

    iget-boolean v2, v13, Lmod/netmirror/OfflineActivity$Item;->active:Z

    if-eqz v2, :cond_96e

    new-instance v2, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda18;

    invoke-direct {v2, v0, v13}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda18;-><init>(Lmod/netmirror/OfflineActivity;Lmod/netmirror/OfflineActivity$Item;)V

    const-string v6, "Pause"

    invoke-direct {v0, v6, v2}, Lmod/netmirror/OfflineActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v2

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x2c

    invoke-direct {v0, v9}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v11

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    invoke-direct {v6, v14, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    :goto_963
    invoke-virtual {v1, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v8, 0x0

    const/16 v9, 0x2c

    const/16 v11, 0xc

    const/high16 v15, 0x3f800000    # 1.0f

    goto :goto_9bc

    :cond_96e
    const-string v2, "planned"

    iget-object v6, v13, Lmod/netmirror/OfflineActivity$Item;->state:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_999

    new-instance v2, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda19;

    invoke-direct {v2, v0, v13}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda19;-><init>(Lmod/netmirror/OfflineActivity;Lmod/netmirror/OfflineActivity$Item;)V

    const-string v6, "Download now"

    invoke-direct {v0, v6, v2}, Lmod/netmirror/OfflineActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v2

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x2c

    invoke-direct {v0, v9}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v11

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v15, 0x0

    invoke-direct {v6, v15, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v8, v15

    const/16 v11, 0xc

    move v15, v14

    goto :goto_9bc

    :cond_999
    const/16 v9, 0x2c

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v15, 0x0

    iget-wide v14, v13, Lmod/netmirror/OfflineActivity$Item;->bytes:J

    invoke-static {v14, v15}, Lmod/netmirror/OfflineActivity;->size(J)Ljava/lang/String;

    move-result-object v2

    const v6, -0x65655e

    const/16 v11, 0xc

    invoke-direct {v0, v2, v11, v6}, Lmod/netmirror/OfflineActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v9}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v14

    const/4 v8, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v6, v8, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_9bc
    new-instance v2, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda20;

    invoke-direct {v2}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda20;-><init>()V

    const-string v6, "\u22ee"

    invoke-direct {v0, v6, v2}, Lmod/netmirror/OfflineActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {v2, v8}, Landroid/widget/Button;->setBackgroundColor(I)V

    invoke-direct {v0, v9}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/widget/Button;->setMinWidth(I)V

    invoke-direct {v0, v9}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/widget/Button;->setMinimumWidth(I)V

    const/high16 v6, 0x41b00000    # 22.0f

    invoke-virtual {v2, v6}, Landroid/widget/Button;->setTextSize(F)V

    const-string v6, "More download options"

    invoke-virtual {v2, v6}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v6, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda10;

    invoke-direct {v6, v0, v13, v2}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda10;-><init>(Lmod/netmirror/OfflineActivity;Lmod/netmirror/OfflineActivity$Item;Landroid/widget/Button;)V

    invoke-virtual {v2, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x30

    invoke-direct {v0, v8}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v13

    invoke-direct {v0, v9}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v14

    invoke-direct {v6, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v13, 0x8

    invoke-direct {v0, v13}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v14

    iput v14, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v10, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 114
    move v8, v9

    move-object v1, v12

    move-object/from16 v2, v18

    move-object/from16 v12, v19

    move-object/from16 v11, v20

    move-object/from16 v16, v21

    move-object/from16 v6, v23

    move/from16 v9, v24

    move/from16 v3, v25

    const/4 v10, -0x2

    goto/16 :goto_3d2

    :cond_a1a
    move-object v12, v1

    move/from16 v25, v3

    iput-object v5, v0, Lmod/netmirror/OfflineActivity;->openingGroup:Ljava/lang/String;

    iget-object v1, v0, Lmod/netmirror/OfflineActivity;->lastDownloadsPage:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_a9a

    iget-object v1, v0, Lmod/netmirror/OfflineActivity;->lastDownloadsPage:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/widget/FrameLayout;

    if-eqz v1, :cond_a9a

    iget-object v1, v0, Lmod/netmirror/OfflineActivity;->lastDownloadsPage:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_a9a

    iget-object v1, v0, Lmod/netmirror/OfflineActivity;->lastDownloadsPage:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getTag()Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Ljava/lang/Integer;

    if-eqz v1, :cond_a9a

    iget-object v1, v0, Lmod/netmirror/OfflineActivity;->lastDownloadsPage:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lmod/netmirror/OfflineActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->screenWidthDp:I

    if-ne v1, v2, :cond_a9a

    .line 115
    iget-object v1, v0, Lmod/netmirror/OfflineActivity;->lastDownloadsPage:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    iget-object v2, v0, Lmod/netmirror/OfflineActivity;->lastDownloadsPage:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 116
    iget-object v3, v0, Lmod/netmirror/OfflineActivity;->lastDownloadsPage:Landroid/widget/LinearLayout;

    const-string v4, "drt-scroll"

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ScrollView;

    if-eqz v3, :cond_a90

    iget-object v3, v0, Lmod/netmirror/OfflineActivity;->scroll:Landroid/widget/ScrollView;

    iget-object v4, v0, Lmod/netmirror/OfflineActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v4}, Landroid/widget/ScrollView;->getPaddingLeft()I

    move-result v4

    iget-object v5, v0, Lmod/netmirror/OfflineActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v5}, Landroid/widget/ScrollView;->getPaddingRight()I

    move-result v5

    iget-object v6, v0, Lmod/netmirror/OfflineActivity;->lastDownloadsPage:Landroid/widget/LinearLayout;

    const-string v8, "drt-scroll"

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getPaddingBottom()I

    move-result v6

    const/4 v8, 0x0

    invoke-virtual {v3, v4, v8, v5, v6}, Landroid/widget/ScrollView;->setPadding(IIII)V

    goto :goto_a91

    :cond_a90
    const/4 v8, 0x0

    .line 117
    :goto_a91
    iget-object v3, v0, Lmod/netmirror/OfflineActivity;->lastDownloadsPage:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    invoke-virtual {v1, v7, v8, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 118
    goto :goto_aa3

    :cond_a9a
    iget-object v1, v0, Lmod/netmirror/OfflineActivity;->scroll:Landroid/widget/ScrollView;

    invoke-static {v0, v7, v1}, Lmod/netmirror/DownloadTabs;->wrap(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/widget/ScrollView;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Lmod/netmirror/OfflineActivity;->setContentView(Landroid/view/View;)V

    .line 119
    :goto_aa3
    iput-object v7, v0, Lmod/netmirror/OfflineActivity;->lastDownloadsPage:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lmod/netmirror/OfflineActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->screenWidthDp:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    iget-object v1, v0, Lmod/netmirror/OfflineActivity;->scroll:Landroid/widget/ScrollView;

    const-string v2, "drt-scroll"

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setTag(Ljava/lang/Object;)V

    invoke-direct {v0, v12}, Lmod/netmirror/OfflineActivity;->updateProgress(Ljava/util/List;)V

    iget-object v1, v0, Lmod/netmirror/OfflineActivity;->scroll:Landroid/widget/ScrollView;

    new-instance v2, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda11;

    move/from16 v3, v25

    invoke-direct {v2, v1, v3}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda11;-><init>(Landroid/widget/ScrollView;I)V

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 121
    return-void

    .line 85
    :cond_acd
    :goto_acd
    return-void
.end method

.method private save(I)V
    .registers 6

    .line 204
    iget-wide v0, p0, Lmod/netmirror/OfflineActivity;->playing:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-eqz v0, :cond_2f

    if-lez p1, :cond_2f

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lmod/netmirror/OfflineActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "position-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lmod/netmirror/OfflineActivity;->playing:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_2f
    return-void
.end method

.method private static seasonNumber(Lmod/netmirror/OfflineActivity$Item;)I
    .registers 3

    .line 142
    :try_start_0
    iget-object p0, p0, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v0, "season"

    const-string v1, "1"

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_e} :catch_f

    return p0

    :catch_f
    move-exception p0

    const p0, 0x7fffffff

    return p0
.end method

.method private seriesHeader(Ljava/util/List;Ljava/lang/String;)Landroid/view/View;
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lmod/netmirror/OfflineActivity$Item;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Landroid/view/View;"
        }
    .end annotation

    .line 143
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const/4 v3, 0x0

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lmod/netmirror/OfflineActivity$Item;

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v6, v3

    move v7, v6

    move v8, v7

    :cond_14
    :goto_14
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_46

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lmod/netmirror/OfflineActivity$Item;

    iget-boolean v10, v9, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    if-eqz v10, :cond_28

    add-int/lit8 v6, v6, 0x1

    move-object v4, v9

    goto :goto_14

    :cond_28
    iget-boolean v10, v9, Lmod/netmirror/OfflineActivity$Item;->active:Z

    if-eqz v10, :cond_2f

    add-int/lit8 v7, v7, 0x1

    goto :goto_14

    :cond_2f
    const-string v10, "failed"

    iget-object v11, v9, Lmod/netmirror/OfflineActivity$Item;->state:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_43

    const-string v10, "paused"

    iget-object v9, v9, Lmod/netmirror/OfflineActivity$Item;->state:Ljava/lang/String;

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_14

    :cond_43
    add-int/lit8 v8, v8, 0x1

    goto :goto_14

    :cond_46
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v9, 0x10

    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v10, 0xe

    invoke-direct {v0, v10}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v10}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v12

    invoke-virtual {v5, v3, v11, v3, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v11, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v11}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-static/range {p0 .. p0}, Lmod/netmirror/CinemaPalette;->raised(Landroid/content/Context;)I

    move-result v12

    invoke-virtual {v11, v12}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-direct {v0, v10}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v11, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v10, 0x1

    invoke-direct {v0, v10}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v12

    invoke-static/range {p0 .. p0}, Lmod/netmirror/CinemaPalette;->line(Landroid/content/Context;)I

    move-result v13

    invoke-virtual {v11, v12, v13}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v11, Landroid/widget/ImageView;

    invoke-direct {v11, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v12, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const v12, -0xd6d5cd

    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x6e

    invoke-direct {v0, v13}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v13

    const/16 v14, 0x4e

    invoke-direct {v0, v14}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v14

    invoke-direct {v12, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-wide v12, v4, Lmod/netmirror/OfflineActivity$Item;->id:J

    iget-boolean v4, v4, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    invoke-static {v0, v12, v13, v11, v4}, Lmod/netmirror/OfflineThumbnails;->bind(Landroid/content/Context;JLandroid/widget/ImageView;Z)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v11, 0xc

    invoke-direct {v0, v11}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v12

    const/16 v13, 0x8

    invoke-direct {v0, v13}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v14

    invoke-virtual {v4, v12, v3, v14, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lmod/netmirror/OfflineActivity$Item;

    iget-object v12, v12, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v14, "seriesTitle"

    const-string v15, "Series"

    invoke-virtual {v12, v14, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const/4 v13, -0x1

    invoke-direct {v0, v12, v9, v13}, Lmod/netmirror/OfflineActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v9

    const/4 v12, 0x0

    invoke-virtual {v9, v12, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/4 v12, 0x2

    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lmod/netmirror/OfflineActivity$Item;

    iget-object v12, v12, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v10, "provider"

    invoke-virtual {v12, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lmod/netmirror/OfflineActivity;->providerName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v10, v12}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lmod/netmirror/OfflineActivity$Item;

    invoke-static {v12}, Lmod/netmirror/OfflineActivity;->accent(Lmod/netmirror/OfflineActivity$Item;)I

    move-result v12

    const/16 v13, 0xa

    invoke-direct {v0, v10, v13, v12}, Lmod/netmirror/OfflineActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v10

    const v12, 0x3df5c28f    # 0.12f

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setLetterSpacing(F)V

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " episodes \u00b7 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, " ready"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, " \u00b7 "

    const-string v10, ""

    if-lez v7, :cond_14e

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v12, " downloading"

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_14f

    :cond_14e
    move-object v7, v10

    :goto_14f
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    if-lez v8, :cond_16c

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " need attention"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    :cond_16c
    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const v7, -0x47463b

    invoke-direct {v0, v6, v11, v7}, Lmod/netmirror/OfflineActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    iget-object v7, v0, Lmod/netmirror/OfflineActivity;->seriesLabels:Ljava/util/Map;

    invoke-interface {v7, v2, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, -0x2

    invoke-direct {v6, v3, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v4, v0, Lmod/netmirror/OfflineActivity;->expandedSeries:Ljava/util/Set;

    invoke-interface {v4, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_199

    const-string v4, "\u2303"

    goto :goto_19b

    :cond_199
    const-string v4, "\u2304"

    :goto_19b
    const/16 v6, 0x18

    const/4 v7, -0x1

    invoke-direct {v0, v4, v6, v7}, Lmod/netmirror/OfflineActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v4, "Series download group"

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 v4, 0x1

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    new-instance v4, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda3;

    invoke-direct {v4, v0, v2}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda3;-><init>(Lmod/netmirror/OfflineActivity;Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {v0, v11}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-direct {v0, v13}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 144
    iget-object v4, v0, Lmod/netmirror/OfflineActivity;->expandedSeries:Ljava/util/Set;

    invoke-interface {v4, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1d3

    return-object v5

    .line 145
    :cond_1d3
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 146
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmod/netmirror/OfflineActivity$Item;

    iget-object v1, v1, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    invoke-virtual {v1, v14, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 147
    new-instance v3, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda4;

    invoke-direct {v3, v0, v2, v1}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda4;-><init>(Lmod/netmirror/OfflineActivity;Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "Delete whole series"

    invoke-direct {v0, v2, v3}, Lmod/netmirror/OfflineActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v2

    .line 148
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Delete all downloaded episodes of "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 149
    const/16 v1, -0x7071

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 150
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-static/range {p0 .. p0}, Lmod/netmirror/CinemaPalette;->surface(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-direct {v0, v13}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v3, 0x1

    invoke-direct {v0, v3}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v3

    const v5, -0x74bebf

    invoke-virtual {v1, v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 151
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x2c

    invoke-direct {v0, v3}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v3

    invoke-direct {v1, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const v3, 0x800005

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/16 v3, 0x8

    invoke-direct {v0, v3}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v4, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    return-object v4
.end method

.method private static size(J)Ljava/lang/String;
    .registers 5

    .line 178
    const-wide/32 v0, 0x40000000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_1c

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v1, 0x41d0000000000000L    # 1.073741824E9

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f GB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_36

    :cond_1c
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-wide/16 v1, 0x0

    invoke-static {v1, v2, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    long-to-double p0, p0

    const-wide/high16 v1, 0x4130000000000000L    # 1048576.0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f MB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_36
    return-object p0
.end method

.method private storageCard(Ljava/util/List;JI)Landroid/view/View;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lmod/netmirror/OfflineActivity$Item;",
            ">;JI)",
            "Landroid/view/View;"
        }
    .end annotation

    .line 130
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-direct {p0, v2}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v3

    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v2

    const/16 v6, 0xe

    invoke-direct {p0, v6}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v7

    invoke-virtual {v0, v3, v5, v2, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 131
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->surface(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v3, 0xf

    invoke-direct {p0, v3}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v2, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-direct {p0, v1}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result v5

    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->line(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v2, v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 132
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u25c9  Offline storage  \u00b7  "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p2, p3}, Lmod/netmirror/OfflineActivity;->size(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->text(Landroid/content/Context;)I

    move-result p3

    invoke-direct {p0, p2, v6, p3}, Lmod/netmirror/OfflineActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iput-object p2, p0, Lmod/netmirror/OfflineActivity;->storageTitle:Landroid/widget/TextView;

    .line 133
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " ready "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    if-ne p4, v1, :cond_7e

    const-string p3, "file"

    goto :goto_80

    :cond_7e
    const-string p3, "files"

    :goto_80
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->muted(Landroid/content/Context;)I

    move-result p3

    invoke-direct {p0, p2, v4, p3}, Lmod/netmirror/OfflineActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    const/4 p3, 0x6

    invoke-direct {p0, p3}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result p3

    const/4 p4, 0x0

    invoke-virtual {p2, p4, p3, p4, p4}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iput-object p2, p0, Lmod/netmirror/OfflineActivity;->storageCount:Landroid/widget/TextView;

    .line 134
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_a2
    :goto_a2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_bf

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lmod/netmirror/OfflineActivity$Item;

    iget-boolean p3, p2, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    if-eqz p3, :cond_a2

    iget-object p2, p2, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string p3, "watched"

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_a2

    add-int/lit8 p4, p4, 0x1

    goto :goto_a2

    .line 135
    :cond_bf
    const/4 p1, -0x2

    if-lez p4, :cond_ff

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u25a4  Remove watched ("

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ")"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda26;

    invoke-direct {p3, p0, p4}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda26;-><init>(Lmod/netmirror/OfflineActivity;I)V

    invoke-direct {p0, p2, p3}, Lmod/netmirror/OfflineActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object p2

    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->text(Landroid/content/Context;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setTextColor(I)V

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 p4, 0x2a

    invoke-direct {p0, p4}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result p4

    invoke-direct {p3, p1, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, v4}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result p4

    iput p4, p3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v0, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    :cond_ff
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    invoke-direct {p2, p3, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, v3}, Lmod/netmirror/OfflineActivity;->dp(I)I

    move-result p1

    iput p1, p2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private text(Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 5

    .line 73
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0x10

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    return-object v0
.end method

.method private updateProgress(Ljava/util/List;)V
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lmod/netmirror/OfflineActivity$Item;",
            ">;)V"
        }
    .end annotation

    .line 170
    move-object/from16 v0, p0

    .line 171
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, -0x1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-wide/16 v4, -0x1

    const-string v6, "done"

    if-eqz v3, :cond_3b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lmod/netmirror/OfflineActivity$Item;

    iget-boolean v7, v3, Lmod/netmirror/OfflineActivity$Item;->active:Z

    if-eqz v7, :cond_3a

    iget-boolean v7, v3, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    if-nez v7, :cond_3a

    .line 172
    iget-wide v7, v3, Lmod/netmirror/OfflineActivity$Item;->id:J

    cmp-long v4, v7, v4

    if-gez v4, :cond_2c

    iget-object v4, v3, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    goto :goto_2e

    :cond_2c
    iget-wide v4, v3, Lmod/netmirror/OfflineActivity$Item;->bytes:J

    .line 173
    :goto_2e
    iget-wide v6, v3, Lmod/netmirror/OfflineActivity$Item;->total:J

    invoke-static {v4, v5, v6, v7}, Lmod/netmirror/OfflineMath;->progress(JJ)I

    move-result v3

    div-int/lit8 v3, v3, 0xa

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 171
    :cond_3a
    goto :goto_7

    .line 175
    :cond_3b
    invoke-static {v0, v2}, Lmod/netmirror/DownloadTabs;->progress(Landroid/app/Activity;I)V

    .line 176
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const-wide/16 v7, 0x0

    const/4 v3, 0x0

    move v9, v3

    move-wide v10, v7

    :goto_4c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_18a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lmod/netmirror/OfflineActivity$Item;

    iget-wide v14, v12, Lmod/netmirror/OfflineActivity$Item;->bytes:J

    invoke-static {v7, v8, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v14

    add-long/2addr v10, v14

    iget-boolean v14, v12, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    if-eqz v14, :cond_65

    add-int/lit8 v9, v9, 0x1

    :cond_65
    invoke-static {v12}, Lmod/netmirror/OfflineActivity;->group(Lmod/netmirror/OfflineActivity$Item;)Ljava/lang/String;

    move-result-object v14

    new-instance v15, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda29;

    invoke-direct {v15}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda29;-><init>()V

    invoke-interface {v1, v14, v15}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/List;

    invoke-interface {v14, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v14, v0, Lmod/netmirror/OfflineActivity;->downloadRows:Ljava/util/Map;

    iget-wide v4, v12, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v14, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lmod/netmirror/OfflineActivity$DownloadRow;

    if-nez v4, :cond_8a

    move-wide v15, v7

    goto/16 :goto_184

    :cond_8a
    iget-object v5, v4, Lmod/netmirror/OfflineActivity$DownloadRow;->status:Landroid/widget/TextView;

    iget-boolean v14, v12, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    if-eqz v14, :cond_a0

    iget-object v14, v12, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v15, "watched"

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_9d

    const-string v14, "Watched"

    goto :goto_be

    :cond_9d
    const-string v14, "Downloaded"

    goto :goto_be

    :cond_a0
    iget-object v14, v12, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    invoke-static {v14}, Lmod/netmirror/DownloadRecovery;->needsChoice(Lorg/json/JSONObject;)Z

    move-result v14

    if-eqz v14, :cond_bc

    iget-object v14, v12, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v15, "sourceRejected"

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_b9

    iget-object v14, v12, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    invoke-static {v14}, Lmod/netmirror/DownloadIssue;->label(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v14

    goto :goto_be

    :cond_b9
    const-string v14, "Quality unavailable \u00b7 Choose quality to continue"

    goto :goto_be

    :cond_bc
    iget-object v14, v12, Lmod/netmirror/OfflineActivity$Item;->note:Ljava/lang/String;

    :goto_be
    invoke-direct {v0, v5, v14}, Lmod/netmirror/OfflineActivity;->changed(Landroid/widget/TextView;Ljava/lang/String;)V

    iget-object v5, v4, Lmod/netmirror/OfflineActivity$DownloadRow;->meta:Landroid/widget/TextView;

    invoke-direct {v0, v12}, Lmod/netmirror/OfflineActivity;->downloadMeta(Lmod/netmirror/OfflineActivity$Item;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v0, v5, v14}, Lmod/netmirror/OfflineActivity;->changed(Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lmod/netmirror/OfflineActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v5

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "position-"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    iget-wide v7, v12, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-virtual {v14, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v7, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    iget-object v7, v12, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v8, "duration"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    iget-boolean v8, v12, Lmod/netmirror/OfflineActivity$Item;->active:Z

    if-eqz v8, :cond_fc

    iget-wide v13, v12, Lmod/netmirror/OfflineActivity$Item;->total:J

    const-wide/16 v15, 0x0

    cmp-long v8, v13, v15

    if-gtz v8, :cond_102

    goto :goto_fe

    :cond_fc
    const-wide/16 v15, 0x0

    :goto_fe
    if-lez v5, :cond_104

    if-lez v7, :cond_104

    :cond_102
    const/4 v13, 0x1

    goto :goto_105

    :cond_104
    move v13, v3

    :goto_105
    iget-object v8, v4, Lmod/netmirror/OfflineActivity$DownloadRow;->bar:Landroid/widget/ProgressBar;

    if-eqz v13, :cond_10b

    move v13, v3

    goto :goto_10d

    :cond_10b
    const/16 v13, 0x8

    :goto_10d
    invoke-virtual {v8, v13}, Landroid/widget/ProgressBar;->setVisibility(I)V

    iget-boolean v8, v12, Lmod/netmirror/OfflineActivity$Item;->active:Z

    if-eqz v8, :cond_12d

    iget-wide v7, v12, Lmod/netmirror/OfflineActivity$Item;->id:J

    const-wide/16 v13, -0x1

    cmp-long v7, v7, v13

    if-gez v7, :cond_124

    iget-object v7, v12, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    invoke-virtual {v7, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    int-to-long v7, v7

    goto :goto_126

    :cond_124
    iget-wide v7, v12, Lmod/netmirror/OfflineActivity$Item;->bytes:J

    :goto_126
    iget-wide v13, v12, Lmod/netmirror/OfflineActivity$Item;->total:J

    invoke-static {v7, v8, v13, v14}, Lmod/netmirror/OfflineMath;->progress(JJ)I

    move-result v7

    goto :goto_133

    :cond_12d
    int-to-long v13, v5

    int-to-long v7, v7

    invoke-static {v13, v14, v7, v8}, Lmod/netmirror/OfflineMath;->progress(JJ)I

    move-result v7

    :goto_133
    iget-object v8, v4, Lmod/netmirror/OfflineActivity$DownloadRow;->ring:Lmod/netmirror/OfflineActivity$TransferRing;

    if-eqz v8, :cond_14c

    iget-object v8, v4, Lmod/netmirror/OfflineActivity$DownloadRow;->ring:Lmod/netmirror/OfflineActivity$TransferRing;

    iget-object v13, v12, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    invoke-virtual {v13, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v13

    int-to-long v13, v13

    move-object/from16 v17, v4

    iget-wide v3, v12, Lmod/netmirror/OfflineActivity$Item;->total:J

    invoke-static {v13, v14, v3, v4}, Lmod/netmirror/OfflineMath;->progress(JJ)I

    move-result v3

    invoke-virtual {v8, v3}, Lmod/netmirror/OfflineActivity$TransferRing;->update(I)V

    goto :goto_14e

    :cond_14c
    move-object/from16 v17, v4

    :goto_14e
    move-object/from16 v4, v17

    iget-object v3, v4, Lmod/netmirror/OfflineActivity$DownloadRow;->bar:Landroid/widget/ProgressBar;

    invoke-virtual {v3}, Landroid/widget/ProgressBar;->getProgress()I

    move-result v3

    if-eq v3, v7, :cond_15d

    iget-object v3, v4, Lmod/netmirror/OfflineActivity$DownloadRow;->bar:Landroid/widget/ProgressBar;

    invoke-virtual {v3, v7}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_15d
    iget-object v3, v4, Lmod/netmirror/OfflineActivity$DownloadRow;->play:Landroid/widget/Button;

    if-eqz v3, :cond_184

    iget-object v3, v4, Lmod/netmirror/OfflineActivity$DownloadRow;->play:Landroid/widget/Button;

    const/16 v4, 0x1388

    if-lt v5, v4, :cond_17f

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Resume \u00b7 "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v5}, Lmod/netmirror/OfflinePlayer;->time(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_181

    :cond_17f
    const-string v4, "\u25b6 Play"

    :goto_181
    invoke-direct {v0, v3, v4}, Lmod/netmirror/OfflineActivity;->changed(Landroid/widget/TextView;Ljava/lang/String;)V

    :cond_184
    :goto_184
    move-wide v7, v15

    const/4 v3, 0x0

    const-wide/16 v4, -0x1

    goto/16 :goto_4c

    :cond_18a
    iget-object v2, v0, Lmod/netmirror/OfflineActivity;->totalSummary:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ready \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v10, v11}, Lmod/netmirror/OfflineActivity;->size(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " saved"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Lmod/netmirror/OfflineActivity;->changed(Landroid/widget/TextView;Ljava/lang/String;)V

    iget-object v2, v0, Lmod/netmirror/OfflineActivity;->storageTitle:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u25c9  Offline storage  \u00b7  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v10, v11}, Lmod/netmirror/OfflineActivity;->size(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Lmod/netmirror/OfflineActivity;->changed(Landroid/widget/TextView;Ljava/lang/String;)V

    iget-object v2, v0, Lmod/netmirror/OfflineActivity;->storageCount:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ready "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x1

    if-ne v9, v4, :cond_1e3

    const-string v4, "file"

    goto :goto_1e5

    :cond_1e3
    const-string v4, "files"

    :goto_1e5
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Lmod/netmirror/OfflineActivity;->changed(Landroid/widget/TextView;Ljava/lang/String;)V

    iget-object v2, v0, Lmod/netmirror/OfflineActivity;->seriesLabels:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1fa
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2bf

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    if-nez v4, :cond_213

    goto :goto_1fa

    :cond_213
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :cond_21a
    :goto_21a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_24b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lmod/netmirror/OfflineActivity$Item;

    iget-boolean v10, v9, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    if-eqz v10, :cond_22d

    add-int/lit8 v6, v6, 0x1

    goto :goto_21a

    :cond_22d
    iget-boolean v10, v9, Lmod/netmirror/OfflineActivity$Item;->active:Z

    if-eqz v10, :cond_234

    add-int/lit8 v7, v7, 0x1

    goto :goto_21a

    :cond_234
    const-string v10, "failed"

    iget-object v11, v9, Lmod/netmirror/OfflineActivity$Item;->state:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_248

    const-string v10, "paused"

    iget-object v9, v9, Lmod/netmirror/OfflineActivity$Item;->state:Ljava/lang/String;

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_21a

    :cond_248
    add-int/lit8 v8, v8, 0x1

    goto :goto_21a

    :cond_24b
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " episodes \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " ready"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u00b7 "

    const-string v6, ""

    if-lez v7, :cond_28c

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " downloading"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_28d

    :cond_28c
    move-object v7, v6

    :goto_28d
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-lez v8, :cond_2b1

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const/4 v7, 0x1

    if-ne v8, v7, :cond_2a6

    const-string v6, " needs attention"

    goto :goto_2a8

    :cond_2a6
    const-string v6, " need attention"

    :goto_2a8
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_2b2

    :cond_2b1
    const/4 v7, 0x1

    :goto_2b2
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v3, v4}, Lmod/netmirror/OfflineActivity;->changed(Landroid/widget/TextView;Ljava/lang/String;)V

    goto/16 :goto_1fa

    :cond_2bf
    return-void
.end method


# virtual methods
.method synthetic lambda$confirmRemoveSeries$22$mod-netmirror-OfflineActivity(Ljava/lang/String;I)V
    .registers 5

    .line 163
    const/4 v0, 0x0

    iput-boolean v0, p0, Lmod/netmirror/OfflineActivity;->batchRemoving:Z

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->expandedSeries:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    const-string p1, ""

    iput-object p1, p0, Lmod/netmirror/OfflineActivity;->signature:Ljava/lang/String;

    invoke-virtual {p0}, Lmod/netmirror/OfflineActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_46

    invoke-virtual {p0}, Lmod/netmirror/OfflineActivity;->isDestroyed()Z

    move-result p1

    if-eqz p1, :cond_19

    goto :goto_46

    :cond_19
    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->render()V

    if-lez p2, :cond_39

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " episodes could not be removed"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_39
    iget-boolean p1, p0, Lmod/netmirror/OfflineActivity;->visible:Z

    if-eqz p1, :cond_46

    iget-object p1, p0, Lmod/netmirror/OfflineActivity;->handler:Landroid/os/Handler;

    iget-object p2, p0, Lmod/netmirror/OfflineActivity;->refresh:Ljava/lang/Runnable;

    const-wide/16 v0, 0x5dc

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_46
    :goto_46
    return-void
.end method

.method synthetic lambda$confirmRemoveSeries$23$mod-netmirror-OfflineActivity(Ljava/util/List;Ljava/lang/String;)V
    .registers 6

    .line 162
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    :try_start_11
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-direct {p0, v1, v2}, Lmod/netmirror/OfflineActivity;->remove(J)V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_18} :catch_19

    goto :goto_5

    :catch_19
    move-exception v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 163
    :cond_1d
    iget-object p1, p0, Lmod/netmirror/OfflineActivity;->handler:Landroid/os/Handler;

    new-instance v1, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda24;

    invoke-direct {v1, p0, p2, v0}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda24;-><init>(Lmod/netmirror/OfflineActivity;Ljava/lang/String;I)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 164
    return-void
.end method

.method synthetic lambda$confirmRemoveSeries$24$mod-netmirror-OfflineActivity(Ljava/util/List;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .registers 5

    .line 161
    const/4 p3, 0x1

    iput-boolean p3, p0, Lmod/netmirror/OfflineActivity;->batchRemoving:Z

    iget-object p3, p0, Lmod/netmirror/OfflineActivity;->handler:Landroid/os/Handler;

    iget-object p4, p0, Lmod/netmirror/OfflineActivity;->refresh:Ljava/lang/Runnable;

    invoke-virtual {p3, p4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 162
    iget-object p3, p0, Lmod/netmirror/OfflineActivity;->checks:Ljava/util/concurrent/ExecutorService;

    new-instance p4, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda2;

    invoke-direct {p4, p0, p1, p2}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda2;-><init>(Lmod/netmirror/OfflineActivity;Ljava/util/List;Ljava/lang/String;)V

    invoke-interface {p3, p4}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 165
    return-void
.end method

.method synthetic lambda$onPause$0$mod-netmirror-OfflineActivity()V
    .registers 2

    .line 63
    iget-boolean v0, p0, Lmod/netmirror/OfflineActivity;->visible:Z

    if-nez v0, :cond_13

    invoke-static {p0}, Lmod/netmirror/PlayerPip;->active(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_13

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->pause()V

    :cond_13
    return-void
.end method

.method synthetic lambda$options$18$mod-netmirror-OfflineActivity(Lmod/netmirror/OfflineActivity$Item;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 139
    iget-wide p1, p1, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-direct {p0, p1, p2}, Lmod/netmirror/OfflineActivity;->remove(J)V

    return-void
.end method

.method synthetic lambda$options$19$mod-netmirror-OfflineActivity(Lmod/netmirror/OfflineActivity$Item;Landroid/view/MenuItem;)Z
    .registers 13

    .line 139
    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const/4 v1, 0x6

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_29

    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "Download details"

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    iget-object p1, p1, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    invoke-static {p1}, Lmod/netmirror/DownloadIssue;->details(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "OK"

    invoke-virtual {p1, p2, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    :goto_24
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto/16 :goto_e1

    :cond_29
    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_37

    iget-wide p1, p1, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-static {p0, p1, p2}, Lmod/netmirror/DownloadRecovery;->report(Landroid/app/Activity;J)Landroid/app/AlertDialog;

    goto/16 :goto_e1

    :cond_37
    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_45

    iget-wide p1, p1, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-static {p0, p1, p2}, Lmod/netmirror/DownloadRecovery;->open(Landroid/app/Activity;J)V

    goto/16 :goto_e1

    :cond_45
    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const-string v1, ""

    if-ne v0, v3, :cond_a4

    iget-object p2, p1, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v0, "watched"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p2

    const/4 v2, 0x0

    if-eqz p2, :cond_6f

    :try_start_58
    iget-wide v4, p1, Lmod/netmirror/OfflineActivity$Item;->id:J

    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p2, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p2

    const-string v0, "watchCleared"

    invoke-virtual {p2, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p2

    invoke-static {p0, v4, v5, p2}, Lmod/netmirror/HlsDownloads;->patch(Landroid/content/Context;JLorg/json/JSONObject;)V
    :try_end_6c
    .catch Ljava/lang/Exception; {:try_start_58 .. :try_end_6c} :catch_6d

    goto :goto_7f

    :catch_6d
    move-exception p2

    goto :goto_7f

    :cond_6f
    iget-wide v5, p1, Lmod/netmirror/OfflineActivity$Item;->id:J

    iget-object p2, p1, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v0, "duration"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    const/4 v9, 0x1

    const/4 v7, 0x0

    move-object v4, p0

    invoke-static/range {v4 .. v9}, Lmod/netmirror/HlsDownloads;->progress(Landroid/content/Context;JIIZ)V

    :goto_7f
    invoke-virtual {p0, v2}, Lmod/netmirror/OfflineActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "position-"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v4, p1, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_b0

    :cond_a4
    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result p2

    const/4 v0, 0x2

    if-ne p2, v0, :cond_b6

    iget-wide p1, p1, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->first(Landroid/content/Context;J)V

    :goto_b0
    iput-object v1, p0, Lmod/netmirror/OfflineActivity;->signature:Ljava/lang/String;

    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->render()V

    goto :goto_e1

    :cond_b6
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-boolean v0, p1, Lmod/netmirror/OfflineActivity$Item;->active:Z

    if-eqz v0, :cond_c2

    const-string v0, "Cancel download?"

    goto :goto_c4

    :cond_c2
    const-string v0, "Remove download?"

    :goto_c4
    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string v0, "The saved video will be removed from this phone."

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string v0, "Keep"

    invoke-virtual {p2, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda28;

    invoke-direct {v0, p0, p1}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda28;-><init>(Lmod/netmirror/OfflineActivity;Lmod/netmirror/OfflineActivity$Item;)V

    const-string p1, "Remove"

    invoke-virtual {p2, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    goto/16 :goto_24

    :goto_e1
    return v3
.end method

.method synthetic lambda$play$26$mod-netmirror-OfflineActivity(ZJIZ)V
    .registers 15

    .line 182
    const/4 v0, 0x0

    iput-boolean v0, p0, Lmod/netmirror/OfflineActivity;->checking:Z

    invoke-virtual {p0}, Lmod/netmirror/OfflineActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_4d

    invoke-virtual {p0}, Lmod/netmirror/OfflineActivity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_10

    goto :goto_4d

    :cond_10
    if-nez p1, :cond_4a

    iget-object p1, p0, Lmod/netmirror/OfflineActivity;->orientation:Lmod/netmirror/LandscapePlayback;

    invoke-virtual {p1, p0, v0}, Lmod/netmirror/LandscapePlayback;->sync(Landroid/app/Activity;Z)V

    invoke-static {p0, p2, p3}, Lmod/netmirror/HlsDownloads;->get(Landroid/content/Context;J)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_38

    const-string p4, "done"

    invoke-virtual {p1, p4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    const-string p4, "total"

    invoke-virtual {p1, p4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    const-string p4, "bytes"

    invoke-virtual {p1, p4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v7

    const-string v3, "failed"

    const-string v4, "File check failed. Remove and download again."

    move-object v0, p0

    move-wide v1, p2

    invoke-static/range {v0 .. v8}, Lmod/netmirror/HlsDownloads;->update(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;IIJ)V

    :cond_38
    const-string p1, ""

    iput-object p1, p0, Lmod/netmirror/OfflineActivity;->signature:Ljava/lang/String;

    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->render()V

    const-string p1, "Saved video is incomplete or damaged"

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_4d

    :cond_4a
    invoke-direct {p0, p2, p3, p4, p5}, Lmod/netmirror/OfflineActivity;->playChecked(JIZ)V

    :cond_4d
    :goto_4d
    return-void
.end method

.method synthetic lambda$play$27$mod-netmirror-OfflineActivity(JIZ)V
    .registers 14

    .line 182
    :try_start_0
    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->directory(Landroid/content/Context;J)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lmod/netmirror/DownloadIntegrity;->validate(Ljava/io/File;)Z

    move-result v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_9

    goto :goto_b

    :catch_9
    move-exception v0

    const/4 v0, 0x0

    :goto_b
    move v3, v0

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->handler:Landroid/os/Handler;

    new-instance v8, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda8;

    move-object v1, v8

    move-object v2, p0

    move-wide v4, p1

    move v6, p3

    move v7, p4

    invoke-direct/range {v1 .. v7}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda8;-><init>(Lmod/netmirror/OfflineActivity;ZJIZ)V

    invoke-virtual {v0, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$playChecked$28$mod-netmirror-OfflineActivity(Lmod/netmirror/OfflineActivity$Item;)V
    .registers 4

    .line 194
    iget-wide v0, p1, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-direct {p0, v0, v1}, Lmod/netmirror/OfflineActivity;->advanceTo(J)V

    return-void
.end method

.method synthetic lambda$playChecked$29$mod-netmirror-OfflineActivity(Lmod/netmirror/OfflineActivity$Item;)V
    .registers 4

    .line 196
    iget-wide v0, p1, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-direct {p0, v0, v1}, Lmod/netmirror/OfflineActivity;->advanceTo(J)V

    return-void
.end method

.method synthetic lambda$providerTabs$15$mod-netmirror-OfflineActivity(Ljava/lang/String;)V
    .registers 2

    .line 127
    iput-object p1, p0, Lmod/netmirror/OfflineActivity;->providerFilter:Ljava/lang/String;

    const-string p1, ""

    iput-object p1, p0, Lmod/netmirror/OfflineActivity;->signature:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, Lmod/netmirror/OfflineActivity;->scroll:Landroid/widget/ScrollView;

    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->render()V

    return-void
.end method

.method synthetic lambda$render$10$mod-netmirror-OfflineActivity(Lmod/netmirror/OfflineActivity$Item;)V
    .registers 4

    .line 112
    iget-wide v0, p1, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-static {p0, v0, v1}, Lmod/netmirror/HlsDownloads;->pause(Landroid/content/Context;J)V

    const-string p1, ""

    iput-object p1, p0, Lmod/netmirror/OfflineActivity;->signature:Ljava/lang/String;

    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->render()V

    return-void
.end method

.method synthetic lambda$render$11$mod-netmirror-OfflineActivity(Lmod/netmirror/OfflineActivity$Item;)V
    .registers 4

    .line 112
    iget-wide v0, p1, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-static {p0, v0, v1}, Lmod/netmirror/HlsDownloads;->start(Landroid/content/Context;J)V

    const-string p1, ""

    iput-object p1, p0, Lmod/netmirror/OfflineActivity;->signature:Ljava/lang/String;

    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->render()V

    return-void
.end method

.method synthetic lambda$render$13$mod-netmirror-OfflineActivity(Lmod/netmirror/OfflineActivity$Item;Landroid/widget/Button;Landroid/view/View;)V
    .registers 4

    .line 112
    invoke-direct {p0, p1, p2}, Lmod/netmirror/OfflineActivity;->options(Lmod/netmirror/OfflineActivity$Item;Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$render$3$mod-netmirror-OfflineActivity(Lmod/netmirror/OfflineActivity$Item;)Z
    .registers 5

    .line 85
    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->providerFilter:Ljava/lang/String;

    iget-object v1, p1, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v2, "provider"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a

    const-string v0, "hs"

    iget-object v1, p0, Lmod/netmirror/OfflineActivity;->providerFilter:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    iget-object p1, p1, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "dp"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2a

    :cond_28
    const/4 p1, 0x1

    goto :goto_2b

    :cond_2a
    const/4 p1, 0x0

    :goto_2b
    return p1
.end method

.method synthetic lambda$render$4$mod-netmirror-OfflineActivity()V
    .registers 7

    .line 92
    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->items()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmod/netmirror/OfflineActivity$Item;

    iget-wide v2, v1, Lmod/netmirror/OfflineActivity$Item;->id:J

    const-wide/16 v4, -0x1

    cmp-long v2, v2, v4

    if-gez v2, :cond_8

    iget-boolean v2, v1, Lmod/netmirror/OfflineActivity$Item;->active:Z

    if-eqz v2, :cond_8

    iget-wide v1, v1, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-static {p0, v1, v2}, Lmod/netmirror/HlsDownloads;->pause(Landroid/content/Context;J)V

    goto :goto_8

    :cond_26
    const-string v0, ""

    iput-object v0, p0, Lmod/netmirror/OfflineActivity;->signature:Ljava/lang/String;

    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->render()V

    return-void
.end method

.method synthetic lambda$render$5$mod-netmirror-OfflineActivity()V
    .registers 7

    .line 92
    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->items()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmod/netmirror/OfflineActivity$Item;

    iget-wide v2, v1, Lmod/netmirror/OfflineActivity$Item;->id:J

    const-wide/16 v4, -0x1

    cmp-long v2, v2, v4

    if-gez v2, :cond_8

    const-string v2, "paused"

    iget-object v3, v1, Lmod/netmirror/OfflineActivity$Item;->state:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    iget-wide v1, v1, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-static {p0, v1, v2}, Lmod/netmirror/HlsDownloads;->start(Landroid/content/Context;J)V

    goto :goto_8

    :cond_2c
    const-string v0, ""

    iput-object v0, p0, Lmod/netmirror/OfflineActivity;->signature:Ljava/lang/String;

    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->render()V

    return-void
.end method

.method synthetic lambda$render$7$mod-netmirror-OfflineActivity(Lmod/netmirror/OfflineActivity$Item;Landroid/view/View;)V
    .registers 9

    .line 108
    iget-wide v0, p1, Lmod/netmirror/OfflineActivity$Item;->id:J

    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Lmod/netmirror/OfflineActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "position-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p1, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v2, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    const/4 p2, 0x1

    invoke-direct {p0, v0, v1, p1, p2}, Lmod/netmirror/OfflineActivity;->play(JIZ)V

    return-void
.end method

.method synthetic lambda$render$8$mod-netmirror-OfflineActivity(Lmod/netmirror/OfflineActivity$Item;)V
    .registers 9

    .line 112
    iget-wide v0, p1, Lmod/netmirror/OfflineActivity$Item;->id:J

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lmod/netmirror/OfflineActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "position-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v5, p1, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v3, p1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, p1, v2}, Lmod/netmirror/OfflineActivity;->play(JIZ)V

    return-void
.end method

.method synthetic lambda$render$9$mod-netmirror-OfflineActivity(Lmod/netmirror/OfflineActivity$Item;)V
    .registers 4

    .line 112
    iget-object v0, p1, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    invoke-static {v0}, Lmod/netmirror/DownloadRecovery;->needsChoice(Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_e

    iget-wide v0, p1, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-static {p0, v0, v1}, Lmod/netmirror/DownloadRecovery;->open(Landroid/app/Activity;J)V

    goto :goto_13

    :cond_e
    iget-wide v0, p1, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-static {p0, v0, v1}, Lmod/netmirror/HlsDownloads;->start(Landroid/content/Context;J)V

    :goto_13
    const-string p1, ""

    iput-object p1, p0, Lmod/netmirror/OfflineActivity;->signature:Ljava/lang/String;

    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->render()V

    return-void
.end method

.method synthetic lambda$seriesHeader$20$mod-netmirror-OfflineActivity(Ljava/lang/String;Landroid/view/View;)V
    .registers 3

    .line 143
    iget-object p2, p0, Lmod/netmirror/OfflineActivity;->expandedSeries:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_e

    iget-object p2, p0, Lmod/netmirror/OfflineActivity;->expandedSeries:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_16

    :cond_e
    invoke-static {p0}, Lmod/netmirror/CinemaMotion;->enabled(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_16

    iput-object p1, p0, Lmod/netmirror/OfflineActivity;->openingGroup:Ljava/lang/String;

    :cond_16
    :goto_16
    const-string p1, ""

    iput-object p1, p0, Lmod/netmirror/OfflineActivity;->signature:Ljava/lang/String;

    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->render()V

    return-void
.end method

.method synthetic lambda$seriesHeader$21$mod-netmirror-OfflineActivity(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 147
    invoke-direct {p0, p1, p2}, Lmod/netmirror/OfflineActivity;->confirmRemoveSeries(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$storageCard$16$mod-netmirror-OfflineActivity(Landroid/content/DialogInterface;I)V
    .registers 7

    .line 135
    const-string p1, ""

    const/4 p2, 0x1

    iput-boolean p2, p0, Lmod/netmirror/OfflineActivity;->batchRemoving:Z

    const/4 p2, 0x0

    :try_start_6
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->items()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_13
    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmod/netmirror/OfflineActivity$Item;

    iget-boolean v2, v1, Lmod/netmirror/OfflineActivity$Item;->ready:Z

    if-eqz v2, :cond_13

    iget-object v2, v1, Lmod/netmirror/OfflineActivity$Item;->data:Lorg/json/JSONObject;

    const-string v3, "watched"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_13

    iget-wide v1, v1, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-direct {p0, v1, v2}, Lmod/netmirror/OfflineActivity;->remove(J)V
    :try_end_32
    .catchall {:try_start_6 .. :try_end_32} :catchall_3b

    goto :goto_13

    :cond_33
    iput-boolean p2, p0, Lmod/netmirror/OfflineActivity;->batchRemoving:Z

    iput-object p1, p0, Lmod/netmirror/OfflineActivity;->signature:Ljava/lang/String;

    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->render()V

    return-void

    :catchall_3b
    move-exception v0

    iput-boolean p2, p0, Lmod/netmirror/OfflineActivity;->batchRemoving:Z

    iput-object p1, p0, Lmod/netmirror/OfflineActivity;->signature:Ljava/lang/String;

    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->render()V

    throw v0
.end method

.method synthetic lambda$storageCard$17$mod-netmirror-OfflineActivity(I)V
    .registers 5

    .line 135
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Remove watched downloads?"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Remove "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " watched "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x1

    if-ne p1, v2, :cond_26

    const-string p1, "video"

    goto :goto_28

    :cond_26
    const-string p1, "videos"

    :goto_28
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " from this phone?"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "Keep"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda22;-><init>(Lmod/netmirror/OfflineActivity;)V

    const-string v1, "Remove"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public onBackPressed()V
    .registers 4

    .line 211
    invoke-static {p0}, Lmod/netmirror/StartupTransition;->back(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    if-eqz v0, :cond_17

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->back()Z

    move-result v0

    if-nez v0, :cond_2d

    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->leavePlayer()V

    goto :goto_2d

    :cond_17
    invoke-virtual {p0}, Lmod/netmirror/OfflineActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "drtTabs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2a

    const-string v0, "back"

    invoke-static {p0, v0}, Lmod/netmirror/DownloadTabs;->go(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_2d

    :cond_2a
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    :cond_2d
    :goto_2d
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 3

    .line 177
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lmod/netmirror/OfflineActivity;->lastDownloadsPage:Landroid/widget/LinearLayout;

    iget-object p1, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    if-eqz p1, :cond_19

    iget-object p1, p0, Lmod/netmirror/OfflineActivity;->orientation:Lmod/netmirror/LandscapePlayback;

    const/4 v0, 0x1

    invoke-virtual {p1, p0, v0}, Lmod/netmirror/LandscapePlayback;->sync(Landroid/app/Activity;Z)V

    iget-object p1, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {p1}, Lmod/netmirror/OfflinePlayer;->viewportChanged()V

    invoke-direct {p0, v0}, Lmod/netmirror/OfflineActivity;->immersive(Z)V

    goto :goto_20

    :cond_19
    const-string p1, ""

    iput-object p1, p0, Lmod/netmirror/OfflineActivity;->signature:Ljava/lang/String;

    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->render()V

    :goto_20
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 9

    .line 55
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lmod/netmirror/HlsDownloads;->recoverRunning(Landroid/content/Context;)V

    invoke-static {p0}, Lmod/netmirror/DownloadIssue;->existing(Landroid/content/Context;)V

    invoke-static {p0}, Lmod/netmirror/IntroCleanup;->run(Landroid/content/Context;)V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lmod/netmirror/OfflineActivity;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Lmod/netmirror/OfflineActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->bg(Landroid/content/Context;)I

    move-result v2

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    const/4 v2, 0x1

    if-lt v0, v1, :cond_3b

    invoke-virtual {p0}, Lmod/netmirror/OfflineActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    invoke-virtual {p0}, Lmod/netmirror/OfflineActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_3b
    const-string v0, "all"

    const/4 v1, 0x0

    if-nez p1, :cond_6b

    invoke-virtual {p0}, Lmod/netmirror/OfflineActivity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    const-string v4, "drtTabs"

    invoke-virtual {v3, v4, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_6b

    .line 56
    invoke-virtual {p0, v1}, Lmod/netmirror/OfflineActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "lastFilter"

    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lmod/netmirror/OfflineActivity;->providerFilter:Ljava/lang/String;

    .line 57
    iget-object v3, p0, Lmod/netmirror/OfflineActivity;->expandedSeries:Ljava/util/Set;

    invoke-virtual {p0, v1}, Lmod/netmirror/OfflineActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v5, "lastGroups"

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 59
    :cond_6b
    const-wide/16 v3, -0x1

    if-eqz p1, :cond_9c

    const-string v5, "providerFilter"

    invoke-virtual {p1, v5, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lmod/netmirror/OfflineActivity;->providerFilter:Ljava/lang/String;

    const-string v0, "expandedSeries"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_84

    iget-object v5, p0, Lmod/netmirror/OfflineActivity;->expandedSeries:Ljava/util/Set;

    invoke-interface {v5, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :cond_84
    const-string v0, "playing"

    invoke-virtual {p1, v0, v3, v4}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v5

    iput-wide v5, p0, Lmod/netmirror/OfflineActivity;->playing:J

    const-string v0, "position"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lmod/netmirror/OfflineActivity;->restorePosition:I

    const-string v0, "running"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lmod/netmirror/OfflineActivity;->resumePlayback:Z

    :cond_9c
    iget-wide v5, p0, Lmod/netmirror/OfflineActivity;->playing:J

    cmp-long p1, v5, v3

    if-eqz p1, :cond_ac

    iget-wide v3, p0, Lmod/netmirror/OfflineActivity;->playing:J

    iget p1, p0, Lmod/netmirror/OfflineActivity;->restorePosition:I

    iget-boolean v0, p0, Lmod/netmirror/OfflineActivity;->resumePlayback:Z

    invoke-direct {p0, v3, v4, p1, v0}, Lmod/netmirror/OfflineActivity;->play(JIZ)V

    goto :goto_af

    :cond_ac
    invoke-direct {p0}, Lmod/netmirror/OfflineActivity;->render()V

    :goto_af
    invoke-virtual {p0}, Lmod/netmirror/OfflineActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "drt_intro_start"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_c5

    invoke-virtual {p0}, Lmod/netmirror/OfflineActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    invoke-static {p0, v2}, Lmod/netmirror/StartupTransition;->show(Landroid/app/Activity;Z)V

    :cond_c5
    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .line 213
    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->checks:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    invoke-static {p0}, Lmod/netmirror/StartupTransition;->destroy(Landroid/app/Activity;)V

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    if-eqz v0, :cond_17

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->release()V

    :cond_17
    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->localServer:Lmod/netmirror/LocalHlsServer;

    if-eqz v0, :cond_20

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->localServer:Lmod/netmirror/LocalHlsServer;

    invoke-virtual {v0}, Lmod/netmirror/LocalHlsServer;->close()V

    :cond_20
    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->orientation:Lmod/netmirror/LandscapePlayback;

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Lmod/netmirror/LandscapePlayback;->sync(Landroid/app/Activity;Z)V

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .registers 5

    .line 63
    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->scroll:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    if-eqz v0, :cond_31

    invoke-virtual {p0, v1}, Lmod/netmirror/OfflineActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v2, p0, Lmod/netmirror/OfflineActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v2

    const-string v3, "lastScroll"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "lastFilter"

    iget-object v3, p0, Lmod/netmirror/OfflineActivity;->providerFilter:Ljava/lang/String;

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v2, Ljava/util/HashSet;

    iget-object v3, p0, Lmod/netmirror/OfflineActivity;->expandedSeries:Ljava/util/Set;

    invoke-direct {v2, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    const-string v3, "lastGroups"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_31
    invoke-static {p0}, Lmod/netmirror/BackBridge;->detach(Landroid/app/Activity;)V

    invoke-static {p0}, Lmod/netmirror/StartupTransition;->pause(Landroid/app/Activity;)V

    iput-boolean v1, p0, Lmod/netmirror/OfflineActivity;->visible:Z

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lmod/netmirror/OfflineActivity;->refresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    if-eqz v0, :cond_73

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->position()I

    move-result v0

    iput v0, p0, Lmod/netmirror/OfflineActivity;->restorePosition:I

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->playing()Z

    move-result v0

    iput-boolean v0, p0, Lmod/netmirror/OfflineActivity;->resumePlayback:Z

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->completed()Z

    move-result v0

    if-nez v0, :cond_61

    iget v0, p0, Lmod/netmirror/OfflineActivity;->restorePosition:I

    invoke-direct {p0, v0}, Lmod/netmirror/OfflineActivity;->save(I)V

    :cond_61
    invoke-static {p0}, Lmod/netmirror/PlayerPip;->active(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_73

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->handler:Landroid/os/Handler;

    new-instance v1, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda25;

    invoke-direct {v1, p0}, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda25;-><init>(Lmod/netmirror/OfflineActivity;)V

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_73
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onPictureInPictureModeChanged(ZLandroid/content/res/Configuration;)V
    .registers 3

    .line 66
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onPictureInPictureModeChanged(ZLandroid/content/res/Configuration;)V

    iget-object p2, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    if-eqz p2, :cond_19

    iget-object p2, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {p2, p1}, Lmod/netmirror/OfflinePlayer;->pip(Z)V

    if-nez p1, :cond_19

    iget-object p1, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    iget-boolean p2, p0, Lmod/netmirror/OfflineActivity;->resumePlayback:Z

    invoke-virtual {p1, p2}, Lmod/netmirror/OfflinePlayer;->resume(Z)V

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lmod/netmirror/OfflineActivity;->immersive(Z)V

    :cond_19
    return-void
.end method

.method protected onResume()V
    .registers 5

    .line 61
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-static {p0}, Lmod/netmirror/BackBridge;->attach(Landroid/app/Activity;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lmod/netmirror/OfflineActivity;->visible:Z

    invoke-static {p0}, Lmod/netmirror/StartupTransition;->resume(Landroid/app/Activity;)V

    iget-object v1, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    if-eqz v1, :cond_24

    iget-object v1, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    iget-boolean v2, p0, Lmod/netmirror/OfflineActivity;->resumePlayback:Z

    invoke-virtual {v1, v2}, Lmod/netmirror/OfflinePlayer;->resume(Z)V

    invoke-direct {p0, v0}, Lmod/netmirror/OfflineActivity;->immersive(Z)V

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->playing()Z

    move-result v0

    invoke-static {p0, v0}, Lmod/netmirror/PlayerPip;->prepare(Landroid/app/Activity;Z)V

    goto :goto_4b

    :cond_24
    invoke-static {p0}, Lmod/netmirror/HlsDownloads;->next(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_3d

    const-string v1, "id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {v2, v3}, Lmod/netmirror/HlsDownloadService;->active(J)Z

    move-result v2

    if-nez v2, :cond_3d

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {p0, v0, v1}, Lmod/netmirror/HlsDownloads;->start(Landroid/content/Context;J)V

    :cond_3d
    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lmod/netmirror/OfflineActivity;->refresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lmod/netmirror/OfflineActivity;->refresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_4b
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 5

    .line 67
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    const-string v0, "providerFilter"

    iget-object v1, p0, Lmod/netmirror/OfflineActivity;->providerFilter:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lmod/netmirror/OfflineActivity;->expandedSeries:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-string v1, "expandedSeries"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    const-string v0, "playing"

    iget-wide v1, p0, Lmod/netmirror/OfflineActivity;->playing:J

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    if-nez v0, :cond_24

    iget v0, p0, Lmod/netmirror/OfflineActivity;->restorePosition:I

    goto :goto_2a

    :cond_24
    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->position()I

    move-result v0

    :goto_2a
    const-string v1, "position"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    if-nez v0, :cond_36

    iget-boolean v0, p0, Lmod/netmirror/OfflineActivity;->resumePlayback:Z

    goto :goto_3c

    :cond_36
    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->playing()Z

    move-result v0

    :goto_3c
    const-string v1, "running"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method protected onUserLeaveHint()V
    .registers 2

    .line 65
    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->playing()Z

    move-result v0

    invoke-static {p0, v0}, Lmod/netmirror/PlayerPip;->leave(Landroid/app/Activity;Z)V

    :cond_d
    invoke-super {p0}, Landroid/app/Activity;->onUserLeaveHint()V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .registers 2

    .line 69
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_d

    iget-object p1, p0, Lmod/netmirror/OfflineActivity;->player:Lmod/netmirror/OfflinePlayer;

    if-eqz p1, :cond_d

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lmod/netmirror/OfflineActivity;->immersive(Z)V

    :cond_d
    return-void
.end method

###### Class mod.netmirror.OfflineActivity.AnonymousClass1 (mod.netmirror.OfflineActivity$1)
.class Lmod/netmirror/OfflineActivity$1;
.super Ljava/lang/Object;
.source "OfflineActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/OfflineActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmod/netmirror/OfflineActivity;


# direct methods
.method constructor <init>(Lmod/netmirror/OfflineActivity;)V
    .registers 2

    .line 51
    iput-object p1, p0, Lmod/netmirror/OfflineActivity$1;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 51
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$1;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v0}, Lmod/netmirror/OfflineActivity;->access$400(Lmod/netmirror/OfflineActivity;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lmod/netmirror/OfflineActivity$1;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v0}, Lmod/netmirror/OfflineActivity;->access$500(Lmod/netmirror/OfflineActivity;)Lmod/netmirror/OfflinePlayer;

    move-result-object v0

    if-nez v0, :cond_20

    iget-object v0, p0, Lmod/netmirror/OfflineActivity$1;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v0}, Lmod/netmirror/OfflineActivity;->access$300(Lmod/netmirror/OfflineActivity;)V

    iget-object v0, p0, Lmod/netmirror/OfflineActivity$1;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v0}, Lmod/netmirror/OfflineActivity;->access$600(Lmod/netmirror/OfflineActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x5dc

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_20
    return-void
.end method

###### Class mod.netmirror.OfflineActivity.AnonymousClass2 (mod.netmirror.OfflineActivity$2)
.class Lmod/netmirror/OfflineActivity$2;
.super Ljava/lang/Object;
.source "OfflineActivity.java"

# interfaces
.implements Lmod/netmirror/OfflinePlayer$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmod/netmirror/OfflineActivity;->playChecked(JIZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmod/netmirror/OfflineActivity;


# direct methods
.method constructor <init>(Lmod/netmirror/OfflineActivity;)V
    .registers 2

    .line 184
    iput-object p1, p0, Lmod/netmirror/OfflineActivity$2;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public back()V
    .registers 2

    .line 184
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$2;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v0}, Lmod/netmirror/OfflineActivity;->access$900(Lmod/netmirror/OfflineActivity;)V

    return-void
.end method

.method public completed()V
    .registers 9

    .line 184
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$2;->this$0:Lmod/netmirror/OfflineActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lmod/netmirror/OfflineActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "position-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lmod/netmirror/OfflineActivity$2;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v3}, Lmod/netmirror/OfflineActivity;->access$1200(Lmod/netmirror/OfflineActivity;)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, p0, Lmod/netmirror/OfflineActivity$2;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v0, v1}, Lmod/netmirror/OfflineActivity;->access$1302(Lmod/netmirror/OfflineActivity;I)I

    iget-object v0, p0, Lmod/netmirror/OfflineActivity$2;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v0, v1}, Lmod/netmirror/OfflineActivity;->access$1402(Lmod/netmirror/OfflineActivity;Z)Z

    iget-object v0, p0, Lmod/netmirror/OfflineActivity$2;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v0}, Lmod/netmirror/OfflineActivity;->access$1200(Lmod/netmirror/OfflineActivity;)J

    move-result-wide v2

    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    if-gez v0, :cond_62

    iget-object v2, p0, Lmod/netmirror/OfflineActivity$2;->this$0:Lmod/netmirror/OfflineActivity;

    iget-object v0, p0, Lmod/netmirror/OfflineActivity$2;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v0}, Lmod/netmirror/OfflineActivity;->access$1200(Lmod/netmirror/OfflineActivity;)J

    move-result-wide v3

    iget-object v0, p0, Lmod/netmirror/OfflineActivity$2;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v0}, Lmod/netmirror/OfflineActivity;->access$500(Lmod/netmirror/OfflineActivity;)Lmod/netmirror/OfflinePlayer;

    move-result-object v0

    if-nez v0, :cond_52

    goto :goto_5c

    :cond_52
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$2;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v0}, Lmod/netmirror/OfflineActivity;->access$500(Lmod/netmirror/OfflineActivity;)Lmod/netmirror/OfflinePlayer;

    move-result-object v0

    invoke-virtual {v0}, Lmod/netmirror/OfflinePlayer;->duration()I

    move-result v1

    :goto_5c
    move v6, v1

    const/4 v7, 0x1

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lmod/netmirror/HlsDownloads;->progress(Landroid/content/Context;JIIZ)V

    :cond_62
    return-void
.end method

.method public error()V
    .registers 4

    .line 184
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$2;->this$0:Lmod/netmirror/OfflineActivity;

    const-string v1, "This saved video could not play on this phone"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    iget-object v0, p0, Lmod/netmirror/OfflineActivity$2;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v0}, Lmod/netmirror/OfflineActivity;->access$900(Lmod/netmirror/OfflineActivity;)V

    return-void
.end method

.method public progress(II)V
    .registers 10

    .line 184
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lmod/netmirror/OfflineActivity$2;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v2}, Lmod/netmirror/OfflineActivity;->access$1000(Lmod/netmirror/OfflineActivity;)J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7d0

    cmp-long v2, v2, v4

    if-lez v2, :cond_36

    iget-object v2, p0, Lmod/netmirror/OfflineActivity$2;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v2, v0, v1}, Lmod/netmirror/OfflineActivity;->access$1002(Lmod/netmirror/OfflineActivity;J)J

    iget-object v0, p0, Lmod/netmirror/OfflineActivity$2;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v0, p1}, Lmod/netmirror/OfflineActivity;->access$1100(Lmod/netmirror/OfflineActivity;I)V

    iget-object v0, p0, Lmod/netmirror/OfflineActivity$2;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v0}, Lmod/netmirror/OfflineActivity;->access$1200(Lmod/netmirror/OfflineActivity;)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-gez v0, :cond_36

    iget-object v1, p0, Lmod/netmirror/OfflineActivity$2;->this$0:Lmod/netmirror/OfflineActivity;

    iget-object v0, p0, Lmod/netmirror/OfflineActivity$2;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v0}, Lmod/netmirror/OfflineActivity;->access$1200(Lmod/netmirror/OfflineActivity;)J

    move-result-wide v2

    const/4 v6, 0x0

    move v4, p1

    move v5, p2

    invoke-static/range {v1 .. v6}, Lmod/netmirror/HlsDownloads;->progress(Landroid/content/Context;JIIZ)V

    :cond_36
    return-void
.end method

###### Class mod.netmirror.OfflineActivity.DownloadRow (mod.netmirror.OfflineActivity$DownloadRow)
.class final Lmod/netmirror/OfflineActivity$DownloadRow;
.super Ljava/lang/Object;
.source "OfflineActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/OfflineActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DownloadRow"
.end annotation


# instance fields
.field bar:Landroid/widget/ProgressBar;

.field meta:Landroid/widget/TextView;

.field play:Landroid/widget/Button;

.field ring:Lmod/netmirror/OfflineActivity$TransferRing;

.field status:Landroid/widget/TextView;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lmod/netmirror/OfflineActivity$1;)V
    .registers 2

    .line 46
    invoke-direct {p0}, Lmod/netmirror/OfflineActivity$DownloadRow;-><init>()V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity.Item (mod.netmirror.OfflineActivity$Item)
.class final Lmod/netmirror/OfflineActivity$Item;
.super Ljava/lang/Object;
.source "OfflineActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/OfflineActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Item"
.end annotation


# instance fields
.field active:Z

.field bytes:J

.field data:Lorg/json/JSONObject;

.field id:J

.field note:Ljava/lang/String;

.field ready:Z

.field state:Ljava/lang/String;

.field total:J

.field uri:Landroid/net/Uri;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lmod/netmirror/OfflineActivity$1;)V
    .registers 2

    .line 53
    invoke-direct {p0}, Lmod/netmirror/OfflineActivity$Item;-><init>()V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity.TransferRing (mod.netmirror.OfflineActivity$TransferRing)
.class final Lmod/netmirror/OfflineActivity$TransferRing;
.super Landroid/view/View;
.source "OfflineActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/OfflineActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "TransferRing"
.end annotation


# instance fields
.field final paint:Landroid/graphics/Paint;

.field final paused:Z

.field progress:I

.field final synthetic this$0:Lmod/netmirror/OfflineActivity;

.field final tint:I


# direct methods
.method constructor <init>(Lmod/netmirror/OfflineActivity;Lmod/netmirror/OfflineActivity$Item;)V
    .registers 4

    .line 22
    iput-object p1, p0, Lmod/netmirror/OfflineActivity$TransferRing;->this$0:Lmod/netmirror/OfflineActivity;

    .line 23
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 18
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$TransferRing;->paint:Landroid/graphics/Paint;

    .line 24
    invoke-static {p2}, Lmod/netmirror/OfflineActivity;->access$000(Lmod/netmirror/OfflineActivity$Item;)I

    move-result p1

    iput p1, p0, Lmod/netmirror/OfflineActivity$TransferRing;->tint:I

    const-string p1, "paused"

    iget-object v0, p2, Lmod/netmirror/OfflineActivity$Item;->state:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lmod/netmirror/OfflineActivity$TransferRing;->paused:Z

    .line 25
    iget-object p1, p0, Lmod/netmirror/OfflineActivity$TransferRing;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 26
    iget-boolean p1, p0, Lmod/netmirror/OfflineActivity$TransferRing;->paused:Z

    if-eqz p1, :cond_2b

    const-string p1, "Resume download"

    goto :goto_2d

    :cond_2b
    const-string p1, "Pause download"

    :goto_2d
    invoke-virtual {p0, p1}, Lmod/netmirror/OfflineActivity$TransferRing;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 27
    new-instance p1, Lmod/netmirror/OfflineActivity$TransferRing$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, p2}, Lmod/netmirror/OfflineActivity$TransferRing$$ExternalSyntheticLambda0;-><init>(Lmod/netmirror/OfflineActivity$TransferRing;Lmod/netmirror/OfflineActivity$Item;)V

    invoke-virtual {p0, p1}, Lmod/netmirror/OfflineActivity$TransferRing;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 28
    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$mod-netmirror-OfflineActivity$TransferRing(Lmod/netmirror/OfflineActivity$Item;Landroid/view/View;)V
    .registers 5

    .line 27
    iget-boolean p2, p0, Lmod/netmirror/OfflineActivity$TransferRing;->paused:Z

    if-eqz p2, :cond_c

    iget-object p2, p0, Lmod/netmirror/OfflineActivity$TransferRing;->this$0:Lmod/netmirror/OfflineActivity;

    iget-wide v0, p1, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-static {p2, v0, v1}, Lmod/netmirror/HlsDownloads;->start(Landroid/content/Context;J)V

    goto :goto_13

    :cond_c
    iget-object p2, p0, Lmod/netmirror/OfflineActivity$TransferRing;->this$0:Lmod/netmirror/OfflineActivity;

    iget-wide v0, p1, Lmod/netmirror/OfflineActivity$Item;->id:J

    invoke-static {p2, v0, v1}, Lmod/netmirror/HlsDownloads;->pause(Landroid/content/Context;J)V

    :goto_13
    iget-object p1, p0, Lmod/netmirror/OfflineActivity$TransferRing;->this$0:Lmod/netmirror/OfflineActivity;

    const-string p2, ""

    invoke-static {p1, p2}, Lmod/netmirror/OfflineActivity;->access$202(Lmod/netmirror/OfflineActivity;Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p0, Lmod/netmirror/OfflineActivity$TransferRing;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {p1}, Lmod/netmirror/OfflineActivity;->access$300(Lmod/netmirror/OfflineActivity;)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    .line 35
    invoke-virtual {p0}, Lmod/netmirror/OfflineActivity$TransferRing;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float v9, v0, v1

    invoke-virtual {p0}, Lmod/netmirror/OfflineActivity$TransferRing;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float v10, v0, v1

    iget-object v0, p0, Lmod/netmirror/OfflineActivity$TransferRing;->this$0:Lmod/netmirror/OfflineActivity;

    const/16 v1, 0x13

    invoke-static {v0, v1}, Lmod/netmirror/OfflineActivity;->access$100(Lmod/netmirror/OfflineActivity;I)I

    move-result v0

    int-to-float v0, v0

    .line 36
    iget-object v1, p0, Lmod/netmirror/OfflineActivity$TransferRing;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, p0, Lmod/netmirror/OfflineActivity$TransferRing;->paint:Landroid/graphics/Paint;

    const v2, -0x42efeee8

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lmod/netmirror/OfflineActivity$TransferRing;->this$0:Lmod/netmirror/OfflineActivity;

    const/4 v11, 0x4

    invoke-static {v1, v11}, Lmod/netmirror/OfflineActivity;->access$100(Lmod/netmirror/OfflineActivity;I)I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, v0

    iget-object v2, p0, Lmod/netmirror/OfflineActivity$TransferRing;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v9, v10, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 37
    iget-object v1, p0, Lmod/netmirror/OfflineActivity$TransferRing;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, p0, Lmod/netmirror/OfflineActivity$TransferRing;->paint:Landroid/graphics/Paint;

    iget-object v2, p0, Lmod/netmirror/OfflineActivity$TransferRing;->this$0:Lmod/netmirror/OfflineActivity;

    const/4 v3, 0x3

    invoke-static {v2, v3}, Lmod/netmirror/OfflineActivity;->access$100(Lmod/netmirror/OfflineActivity;I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, p0, Lmod/netmirror/OfflineActivity$TransferRing;->paint:Landroid/graphics/Paint;

    const v2, 0x55ffffff    # 3.518437E13f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lmod/netmirror/OfflineActivity$TransferRing;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v9, v10, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 38
    iget-object v1, p0, Lmod/netmirror/OfflineActivity$TransferRing;->paint:Landroid/graphics/Paint;

    iget v2, p0, Lmod/netmirror/OfflineActivity$TransferRing;->tint:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    sub-float v1, v9, v0

    sub-float v2, v10, v0

    add-float v3, v9, v0

    add-float v4, v10, v0

    iget v0, p0, Lmod/netmirror/OfflineActivity$TransferRing;->progress:I

    int-to-float v0, v0

    const v5, 0x3eb851ec    # 0.36f

    mul-float v6, v0, v5

    const/4 v7, 0x0

    iget-object v8, p0, Lmod/netmirror/OfflineActivity$TransferRing;->paint:Landroid/graphics/Paint;

    const/high16 v5, -0x3d4c0000    # -90.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v8}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    .line 39
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$TransferRing;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 40
    iget-boolean v0, p0, Lmod/netmirror/OfflineActivity$TransferRing;->paused:Z

    const/4 v6, 0x6

    if-eqz v0, :cond_c8

    iget-object v0, p0, Lmod/netmirror/OfflineActivity$TransferRing;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v0, v11}, Lmod/netmirror/OfflineActivity;->access$100(Lmod/netmirror/OfflineActivity;I)I

    move-result v0

    int-to-float v0, v0

    sub-float v1, v9, v0

    iget-object v0, p0, Lmod/netmirror/OfflineActivity$TransferRing;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v0, v6}, Lmod/netmirror/OfflineActivity;->access$100(Lmod/netmirror/OfflineActivity;I)I

    move-result v0

    int-to-float v0, v0

    sub-float v2, v10, v0

    iget-object v0, p0, Lmod/netmirror/OfflineActivity$TransferRing;->this$0:Lmod/netmirror/OfflineActivity;

    const/4 v7, 0x5

    invoke-static {v0, v7}, Lmod/netmirror/OfflineActivity;->access$100(Lmod/netmirror/OfflineActivity;I)I

    move-result v0

    int-to-float v0, v0

    add-float v3, v9, v0

    iget-object v5, p0, Lmod/netmirror/OfflineActivity$TransferRing;->paint:Landroid/graphics/Paint;

    move-object v0, p1

    move v4, v10

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lmod/netmirror/OfflineActivity$TransferRing;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v0, v7}, Lmod/netmirror/OfflineActivity;->access$100(Lmod/netmirror/OfflineActivity;I)I

    move-result v0

    int-to-float v0, v0

    add-float v1, v9, v0

    iget-object v0, p0, Lmod/netmirror/OfflineActivity$TransferRing;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v0, v11}, Lmod/netmirror/OfflineActivity;->access$100(Lmod/netmirror/OfflineActivity;I)I

    move-result v0

    int-to-float v0, v0

    sub-float v3, v9, v0

    iget-object v0, p0, Lmod/netmirror/OfflineActivity$TransferRing;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v0, v6}, Lmod/netmirror/OfflineActivity;->access$100(Lmod/netmirror/OfflineActivity;I)I

    move-result v0

    int-to-float v0, v0

    add-float v4, v10, v0

    iget-object v5, p0, Lmod/netmirror/OfflineActivity$TransferRing;->paint:Landroid/graphics/Paint;

    move-object v0, p1

    move v2, v10

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_102

    .line 41
    :cond_c8
    const/4 v0, 0x1

    filled-new-array {v1, v0}, [I

    move-result-object v7

    const/4 v0, 0x0

    move v8, v0

    :goto_cf
    const/4 v0, 0x2

    if-ge v8, v0, :cond_102

    aget v0, v7, v8

    iget-object v1, p0, Lmod/netmirror/OfflineActivity$TransferRing;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v1, v11}, Lmod/netmirror/OfflineActivity;->access$100(Lmod/netmirror/OfflineActivity;I)I

    move-result v1

    mul-int/2addr v1, v0

    int-to-float v1, v1

    add-float/2addr v1, v9

    iget-object v2, p0, Lmod/netmirror/OfflineActivity$TransferRing;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v2, v6}, Lmod/netmirror/OfflineActivity;->access$100(Lmod/netmirror/OfflineActivity;I)I

    move-result v2

    int-to-float v2, v2

    sub-float v2, v10, v2

    iget-object v3, p0, Lmod/netmirror/OfflineActivity$TransferRing;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v3, v11}, Lmod/netmirror/OfflineActivity;->access$100(Lmod/netmirror/OfflineActivity;I)I

    move-result v3

    mul-int/2addr v0, v3

    int-to-float v0, v0

    add-float v3, v9, v0

    iget-object v0, p0, Lmod/netmirror/OfflineActivity$TransferRing;->this$0:Lmod/netmirror/OfflineActivity;

    invoke-static {v0, v6}, Lmod/netmirror/OfflineActivity;->access$100(Lmod/netmirror/OfflineActivity;I)I

    move-result v0

    int-to-float v0, v0

    add-float v4, v10, v0

    iget-object v5, p0, Lmod/netmirror/OfflineActivity$TransferRing;->paint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_cf

    .line 42
    :cond_102
    :goto_102
    return-void
.end method

.method update(I)V
    .registers 4

    .line 30
    iget v0, p0, Lmod/netmirror/OfflineActivity$TransferRing;->progress:I

    if-ne v0, p1, :cond_5

    return-void

    .line 31
    :cond_5
    iput p1, p0, Lmod/netmirror/OfflineActivity$TransferRing;->progress:I

    invoke-virtual {p0}, Lmod/netmirror/OfflineActivity$TransferRing;->invalidate()V

    .line 32
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v1, p0, Lmod/netmirror/OfflineActivity$TransferRing;->paused:Z

    if-eqz v1, :cond_16

    const-string v1, "Resume"

    goto :goto_18

    :cond_16
    const-string v1, "Pause"

    :goto_18
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " download, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    div-int/lit8 p1, p1, 0xa

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " percent"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lmod/netmirror/OfflineActivity$TransferRing;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 33
    return-void
.end method

###### Class mod.netmirror.OfflineActivity$TransferRing$$ExternalSyntheticLambda0 (mod.netmirror.OfflineActivity$TransferRing$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/OfflineActivity$TransferRing$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineActivity$TransferRing;

.field public final synthetic f$1:Lmod/netmirror/OfflineActivity$Item;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineActivity$TransferRing;Lmod/netmirror/OfflineActivity$Item;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$TransferRing$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/OfflineActivity$TransferRing;

    iput-object p2, p0, Lmod/netmirror/OfflineActivity$TransferRing$$ExternalSyntheticLambda0;->f$1:Lmod/netmirror/OfflineActivity$Item;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$TransferRing$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/OfflineActivity$TransferRing;

    iget-object v1, p0, Lmod/netmirror/OfflineActivity$TransferRing$$ExternalSyntheticLambda0;->f$1:Lmod/netmirror/OfflineActivity$Item;

    invoke-virtual {v0, v1, p1}, Lmod/netmirror/OfflineActivity$TransferRing;->lambda$new$0$mod-netmirror-OfflineActivity$TransferRing(Lmod/netmirror/OfflineActivity$Item;Landroid/view/View;)V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda0 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineActivity;

.field public final synthetic f$1:Lmod/netmirror/OfflineActivity$Item;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineActivity;Lmod/netmirror/OfflineActivity$Item;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/OfflineActivity;

    iput-object p2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda0;->f$1:Lmod/netmirror/OfflineActivity$Item;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/OfflineActivity;

    iget-object v1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda0;->f$1:Lmod/netmirror/OfflineActivity$Item;

    invoke-virtual {v0, v1}, Lmod/netmirror/OfflineActivity;->lambda$playChecked$28$mod-netmirror-OfflineActivity(Lmod/netmirror/OfflineActivity$Item;)V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda1 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda1)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineActivity;

.field public final synthetic f$1:Lmod/netmirror/OfflineActivity$Item;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineActivity;Lmod/netmirror/OfflineActivity$Item;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda1;->f$0:Lmod/netmirror/OfflineActivity;

    iput-object p2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda1;->f$1:Lmod/netmirror/OfflineActivity$Item;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda1;->f$0:Lmod/netmirror/OfflineActivity;

    iget-object v1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda1;->f$1:Lmod/netmirror/OfflineActivity$Item;

    invoke-virtual {v0, v1}, Lmod/netmirror/OfflineActivity;->lambda$playChecked$29$mod-netmirror-OfflineActivity(Lmod/netmirror/OfflineActivity$Item;)V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda10 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda10)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineActivity;

.field public final synthetic f$1:Lmod/netmirror/OfflineActivity$Item;

.field public final synthetic f$2:Landroid/widget/Button;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineActivity;Lmod/netmirror/OfflineActivity$Item;Landroid/widget/Button;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda10;->f$0:Lmod/netmirror/OfflineActivity;

    iput-object p2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda10;->f$1:Lmod/netmirror/OfflineActivity$Item;

    iput-object p3, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda10;->f$2:Landroid/widget/Button;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda10;->f$0:Lmod/netmirror/OfflineActivity;

    iget-object v1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda10;->f$1:Lmod/netmirror/OfflineActivity$Item;

    iget-object v2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda10;->f$2:Landroid/widget/Button;

    invoke-virtual {v0, v1, v2, p1}, Lmod/netmirror/OfflineActivity;->lambda$render$13$mod-netmirror-OfflineActivity(Lmod/netmirror/OfflineActivity$Item;Landroid/widget/Button;Landroid/view/View;)V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda11 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda11)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/ScrollView;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Landroid/widget/ScrollView;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda11;->f$0:Landroid/widget/ScrollView;

    iput p2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda11;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda11;->f$0:Landroid/widget/ScrollView;

    iget v1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda11;->f$1:I

    invoke-static {v0, v1}, Lmod/netmirror/OfflineActivity;->lambda$render$14(Landroid/widget/ScrollView;I)V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda12 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda12)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda12;->f$0:Lmod/netmirror/OfflineActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda12;->f$0:Lmod/netmirror/OfflineActivity;

    invoke-virtual {v0}, Lmod/netmirror/OfflineActivity;->lambda$render$4$mod-netmirror-OfflineActivity()V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda13 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda13)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda13;->f$0:Lmod/netmirror/OfflineActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda13;->f$0:Lmod/netmirror/OfflineActivity;

    invoke-virtual {v0}, Lmod/netmirror/OfflineActivity;->lambda$render$5$mod-netmirror-OfflineActivity()V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda14 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda14)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    check-cast p1, Lmod/netmirror/OfflineActivity$Item;

    invoke-static {p1}, Lmod/netmirror/OfflineActivity;->lambda$render$6(Lmod/netmirror/OfflineActivity$Item;)Z

    move-result p1

    return p1
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda15 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda15)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineActivity;

.field public final synthetic f$1:Lmod/netmirror/OfflineActivity$Item;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineActivity;Lmod/netmirror/OfflineActivity$Item;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda15;->f$0:Lmod/netmirror/OfflineActivity;

    iput-object p2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda15;->f$1:Lmod/netmirror/OfflineActivity$Item;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda15;->f$0:Lmod/netmirror/OfflineActivity;

    iget-object v1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda15;->f$1:Lmod/netmirror/OfflineActivity$Item;

    invoke-virtual {v0, v1, p1}, Lmod/netmirror/OfflineActivity;->lambda$render$7$mod-netmirror-OfflineActivity(Lmod/netmirror/OfflineActivity$Item;Landroid/view/View;)V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda16 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda16)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineActivity;

.field public final synthetic f$1:Lmod/netmirror/OfflineActivity$Item;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineActivity;Lmod/netmirror/OfflineActivity$Item;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda16;->f$0:Lmod/netmirror/OfflineActivity;

    iput-object p2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda16;->f$1:Lmod/netmirror/OfflineActivity$Item;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda16;->f$0:Lmod/netmirror/OfflineActivity;

    iget-object v1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda16;->f$1:Lmod/netmirror/OfflineActivity$Item;

    invoke-virtual {v0, v1}, Lmod/netmirror/OfflineActivity;->lambda$render$8$mod-netmirror-OfflineActivity(Lmod/netmirror/OfflineActivity$Item;)V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda17 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda17)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineActivity;

.field public final synthetic f$1:Lmod/netmirror/OfflineActivity$Item;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineActivity;Lmod/netmirror/OfflineActivity$Item;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda17;->f$0:Lmod/netmirror/OfflineActivity;

    iput-object p2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda17;->f$1:Lmod/netmirror/OfflineActivity$Item;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda17;->f$0:Lmod/netmirror/OfflineActivity;

    iget-object v1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda17;->f$1:Lmod/netmirror/OfflineActivity$Item;

    invoke-virtual {v0, v1}, Lmod/netmirror/OfflineActivity;->lambda$render$9$mod-netmirror-OfflineActivity(Lmod/netmirror/OfflineActivity$Item;)V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda18 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda18)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineActivity;

.field public final synthetic f$1:Lmod/netmirror/OfflineActivity$Item;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineActivity;Lmod/netmirror/OfflineActivity$Item;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda18;->f$0:Lmod/netmirror/OfflineActivity;

    iput-object p2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda18;->f$1:Lmod/netmirror/OfflineActivity$Item;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda18;->f$0:Lmod/netmirror/OfflineActivity;

    iget-object v1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda18;->f$1:Lmod/netmirror/OfflineActivity$Item;

    invoke-virtual {v0, v1}, Lmod/netmirror/OfflineActivity;->lambda$render$10$mod-netmirror-OfflineActivity(Lmod/netmirror/OfflineActivity$Item;)V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda19 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda19)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineActivity;

.field public final synthetic f$1:Lmod/netmirror/OfflineActivity$Item;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineActivity;Lmod/netmirror/OfflineActivity$Item;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda19;->f$0:Lmod/netmirror/OfflineActivity;

    iput-object p2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda19;->f$1:Lmod/netmirror/OfflineActivity$Item;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda19;->f$0:Lmod/netmirror/OfflineActivity;

    iget-object v1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda19;->f$1:Lmod/netmirror/OfflineActivity$Item;

    invoke-virtual {v0, v1}, Lmod/netmirror/OfflineActivity;->lambda$render$11$mod-netmirror-OfflineActivity(Lmod/netmirror/OfflineActivity$Item;)V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda2 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda2)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineActivity;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineActivity;Ljava/util/List;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda2;->f$0:Lmod/netmirror/OfflineActivity;

    iput-object p2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda2;->f$1:Ljava/util/List;

    iput-object p3, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda2;->f$0:Lmod/netmirror/OfflineActivity;

    iget-object v1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda2;->f$1:Ljava/util/List;

    iget-object v2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lmod/netmirror/OfflineActivity;->lambda$confirmRemoveSeries$23$mod-netmirror-OfflineActivity(Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda20 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda20)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda20;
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
    invoke-static {}, Lmod/netmirror/OfflineActivity;->lambda$render$12()V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda21 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda21)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineActivity;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineActivity;Ljava/util/List;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda21;->f$0:Lmod/netmirror/OfflineActivity;

    iput-object p2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda21;->f$1:Ljava/util/List;

    iput-object p3, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda21;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda21;->f$0:Lmod/netmirror/OfflineActivity;

    iget-object v1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda21;->f$1:Ljava/util/List;

    iget-object v2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda21;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1, p2}, Lmod/netmirror/OfflineActivity;->lambda$confirmRemoveSeries$24$mod-netmirror-OfflineActivity(Ljava/util/List;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda22 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda22)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda22;->f$0:Lmod/netmirror/OfflineActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda22;->f$0:Lmod/netmirror/OfflineActivity;

    invoke-virtual {v0, p1, p2}, Lmod/netmirror/OfflineActivity;->lambda$storageCard$16$mod-netmirror-OfflineActivity(Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda23 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda23)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda23;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineActivity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineActivity;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda23;->f$0:Lmod/netmirror/OfflineActivity;

    iput-object p2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda23;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda23;->f$0:Lmod/netmirror/OfflineActivity;

    iget-object v1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda23;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lmod/netmirror/OfflineActivity;->lambda$providerTabs$15$mod-netmirror-OfflineActivity(Ljava/lang/String;)V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda24 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda24)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineActivity;Ljava/lang/String;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda24;->f$0:Lmod/netmirror/OfflineActivity;

    iput-object p2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda24;->f$1:Ljava/lang/String;

    iput p3, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda24;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda24;->f$0:Lmod/netmirror/OfflineActivity;

    iget-object v1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda24;->f$1:Ljava/lang/String;

    iget v2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda24;->f$2:I

    invoke-virtual {v0, v1, v2}, Lmod/netmirror/OfflineActivity;->lambda$confirmRemoveSeries$22$mod-netmirror-OfflineActivity(Ljava/lang/String;I)V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda25 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda25)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda25;->f$0:Lmod/netmirror/OfflineActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda25;->f$0:Lmod/netmirror/OfflineActivity;

    invoke-virtual {v0}, Lmod/netmirror/OfflineActivity;->lambda$onPause$0$mod-netmirror-OfflineActivity()V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda26 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda26)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineActivity;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineActivity;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda26;->f$0:Lmod/netmirror/OfflineActivity;

    iput p2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda26;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda26;->f$0:Lmod/netmirror/OfflineActivity;

    iget v1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda26;->f$1:I

    invoke-virtual {v0, v1}, Lmod/netmirror/OfflineActivity;->lambda$storageCard$17$mod-netmirror-OfflineActivity(I)V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda27 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda27)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineActivity;

.field public final synthetic f$1:Lmod/netmirror/OfflineActivity$Item;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineActivity;Lmod/netmirror/OfflineActivity$Item;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda27;->f$0:Lmod/netmirror/OfflineActivity;

    iput-object p2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda27;->f$1:Lmod/netmirror/OfflineActivity$Item;

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda27;->f$0:Lmod/netmirror/OfflineActivity;

    iget-object v1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda27;->f$1:Lmod/netmirror/OfflineActivity$Item;

    invoke-virtual {v0, v1, p1}, Lmod/netmirror/OfflineActivity;->lambda$options$19$mod-netmirror-OfflineActivity(Lmod/netmirror/OfflineActivity$Item;Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda28 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda28)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda28;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineActivity;

.field public final synthetic f$1:Lmod/netmirror/OfflineActivity$Item;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineActivity;Lmod/netmirror/OfflineActivity$Item;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda28;->f$0:Lmod/netmirror/OfflineActivity;

    iput-object p2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda28;->f$1:Lmod/netmirror/OfflineActivity$Item;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda28;->f$0:Lmod/netmirror/OfflineActivity;

    iget-object v1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda28;->f$1:Lmod/netmirror/OfflineActivity$Item;

    invoke-virtual {v0, v1, p1, p2}, Lmod/netmirror/OfflineActivity;->lambda$options$18$mod-netmirror-OfflineActivity(Lmod/netmirror/OfflineActivity$Item;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda29 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda29)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda29;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lmod/netmirror/OfflineActivity;->lambda$updateProgress$25(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda3 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda3)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineActivity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineActivity;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda3;->f$0:Lmod/netmirror/OfflineActivity;

    iput-object p2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda3;->f$0:Lmod/netmirror/OfflineActivity;

    iget-object v1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lmod/netmirror/OfflineActivity;->lambda$seriesHeader$20$mod-netmirror-OfflineActivity(Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda4 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda4)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda4;->f$0:Lmod/netmirror/OfflineActivity;

    iput-object p2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda4;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda4;->f$0:Lmod/netmirror/OfflineActivity;

    iget-object v1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda4;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lmod/netmirror/OfflineActivity;->lambda$seriesHeader$21$mod-netmirror-OfflineActivity(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda5 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda5)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 0
    check-cast p1, Lmod/netmirror/OfflineActivity$Item;

    check-cast p2, Lmod/netmirror/OfflineActivity$Item;

    invoke-static {p1, p2}, Lmod/netmirror/OfflineActivity;->lambda$items$2(Lmod/netmirror/OfflineActivity$Item;Lmod/netmirror/OfflineActivity$Item;)I

    move-result p1

    return p1
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda6 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda6)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda6;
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

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda6;->f$0:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda6;->f$0:Ljava/lang/Runnable;

    invoke-static {v0, p1}, Lmod/netmirror/OfflineActivity;->lambda$button$1(Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda7 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda7)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineActivity;

.field public final synthetic f$1:J

.field public final synthetic f$2:I

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineActivity;JIZ)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda7;->f$0:Lmod/netmirror/OfflineActivity;

    iput-wide p2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda7;->f$1:J

    iput p4, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda7;->f$2:I

    iput-boolean p5, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda7;->f$3:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda7;->f$0:Lmod/netmirror/OfflineActivity;

    iget-wide v1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda7;->f$1:J

    iget v3, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda7;->f$2:I

    iget-boolean v4, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda7;->f$3:Z

    invoke-virtual {v0, v1, v2, v3, v4}, Lmod/netmirror/OfflineActivity;->lambda$play$27$mod-netmirror-OfflineActivity(JIZ)V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda8 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda8)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineActivity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:J

.field public final synthetic f$3:I

.field public final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineActivity;ZJIZ)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda8;->f$0:Lmod/netmirror/OfflineActivity;

    iput-boolean p2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda8;->f$1:Z

    iput-wide p3, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda8;->f$2:J

    iput p5, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda8;->f$3:I

    iput-boolean p6, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda8;->f$4:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda8;->f$0:Lmod/netmirror/OfflineActivity;

    iget-boolean v1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda8;->f$1:Z

    iget-wide v2, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda8;->f$2:J

    iget v4, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda8;->f$3:I

    iget-boolean v5, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda8;->f$4:Z

    invoke-virtual/range {v0 .. v5}, Lmod/netmirror/OfflineActivity;->lambda$play$26$mod-netmirror-OfflineActivity(ZJIZ)V

    return-void
.end method

###### Class mod.netmirror.OfflineActivity$$ExternalSyntheticLambda9 (mod.netmirror.OfflineActivity$$ExternalSyntheticLambda9)
.class public final synthetic Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/OfflineActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/OfflineActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda9;->f$0:Lmod/netmirror/OfflineActivity;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineActivity$$ExternalSyntheticLambda9;->f$0:Lmod/netmirror/OfflineActivity;

    check-cast p1, Lmod/netmirror/OfflineActivity$Item;

    invoke-virtual {v0, p1}, Lmod/netmirror/OfflineActivity;->lambda$render$3$mod-netmirror-OfflineActivity(Lmod/netmirror/OfflineActivity$Item;)Z

    move-result p1

    return p1
.end method
