###### Class mod.netmirror.DownloadRecovery (mod.netmirror.DownloadRecovery)
.class final Lmod/netmirror/DownloadRecovery;
.super Ljava/lang/Object;
.source "DownloadRecovery.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmod/netmirror/DownloadRecovery$OptionsNeeded;
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$offer$0(Landroid/content/Context;Lorg/json/JSONObject;)V
    .registers 5

    .line 7
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_14

    move-object v1, p0

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_13

    invoke-virtual {v1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_14

    :cond_13
    return-void

    :cond_14
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lmod/netmirror/DownloadOptionsActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "download"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    if-nez v0, :cond_2c

    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_2c
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic lambda$report$1(Landroid/app/Activity;JLandroid/content/DialogInterface;I)V
    .registers 7

    .line 9
    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->get(Landroid/content/Context;J)Lorg/json/JSONObject;

    move-result-object p3

    if-nez p3, :cond_7

    return-void

    :cond_7
    const/4 p3, 0x1

    :try_start_8
    new-instance p4, Lorg/json/JSONObject;

    invoke-direct {p4}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "status"

    const-string v1, "failed"

    invoke-virtual {p4, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p4

    const-string v0, "sourceRejected"

    invoke-virtual {p4, v0, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p4

    const-string v0, "error"

    const-string v1, "Reported incorrect video. Wait for the source to recover, then download again."

    invoke-virtual {p4, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p4

    invoke-static {p0, p1, p2, p4}, Lmod/netmirror/HlsDownloads;->patch(Landroid/content/Context;JLorg/json/JSONObject;)V

    invoke-static {p0, p1, p2}, Lmod/netmirror/OfflineThumbnails;->remove(Landroid/content/Context;J)V
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_29} :catch_2a

    goto :goto_2b

    :catch_2a
    move-exception p1

    :goto_2b
    const-string p1, "Marked incorrect \u00b7 Choose Download again after the source recovers"

    invoke-static {p0, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static needsChoice(Lorg/json/JSONObject;)Z
    .registers 4

    .line 6
    const/4 v0, 0x0

    if-eqz p0, :cond_4d

    const-string v1, "status"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "failed"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    goto :goto_4d

    :cond_12
    const-string v1, "error"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "optionsRequired"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4c

    const-string v2, "sourceRejected"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_4c

    const-string p0, "selected quality"

    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    const-string v2, "available"

    if-eqz p0, :cond_3e

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_4c

    :cond_3e
    const-string p0, "selected audio"

    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_4d

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_4d

    :cond_4c
    const/4 v0, 0x1

    :cond_4d
    :goto_4d
    return v0
.end method

.method static offer(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 5

    .line 7
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "reselect"

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "batchAuto"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "qualityReason"

    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lmod/netmirror/DownloadRecovery$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lmod/netmirror/DownloadRecovery$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;Lorg/json/JSONObject;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2e} :catch_2f

    goto :goto_30

    :catch_2f
    move-exception p0

    :goto_30
    return-void
.end method

.method static open(Landroid/app/Activity;J)V
    .registers 13

    .line 8
    const-string v0, "hls"

    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->get(Landroid/content/Context;J)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_15

    const-string v2, "url"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lmod/netmirror/SourceCooldown;->allow(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_15

    return-void

    :cond_15
    if-eqz v1, :cond_29

    const-string v2, "sourceRejected"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_29

    invoke-static {p1, p2}, Lmod/netmirror/HlsDownloadService;->active(J)Z

    move-result p1

    if-nez p1, :cond_28

    invoke-static {p0, v1}, Lmod/netmirror/DownloadRetry;->begin(Landroid/app/Activity;Lorg/json/JSONObject;)Z

    :cond_28
    return-void

    :cond_29
    const/4 v2, 0x0

    if-eqz v1, :cond_92

    invoke-static {p1, p2}, Lmod/netmirror/HlsDownloadService;->active(J)Z

    move-result v3

    if-nez v3, :cond_92

    const-string v3, "failed"

    const-string v4, "paused"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const-string v4, "status"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4b

    goto :goto_92

    :cond_4b
    :try_start_4b
    new-instance v3, Lorg/json/JSONObject;

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v4, "recoveryId"

    invoke-virtual {v3, v4, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p1

    const-string p2, "format"

    const/4 v4, 0x1

    invoke-virtual {v1, v0, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_64

    goto :goto_66

    :cond_64
    const-string v0, "file"

    :goto_66
    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string p2, "planned"

    invoke-virtual {p1, p2, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v4, "batchId"

    const-string v5, "batchAuto"

    const-string v6, "batchCount"

    const-string v7, "batchStage"

    const-string v8, "afterEpisode"

    const-string v9, "optionsRequired"

    filled-new-array/range {v4 .. v9}, [Ljava/lang/String;

    move-result-object p1

    :goto_7f
    const/4 p2, 0x6

    if-ge v2, p2, :cond_8a

    aget-object p2, p1, v2

    invoke-virtual {v3, p2}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_7f

    :cond_8a
    const-string p1, "Choose an available quality and audio language. Confirming restarts only this episode; Cancel keeps the current download."

    invoke-static {p0, v3, p1}, Lmod/netmirror/DownloadRecovery;->offer(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_8f
    .catch Ljava/lang/Exception; {:try_start_4b .. :try_end_8f} :catch_90

    goto :goto_91

    :catch_90
    move-exception p0

    :goto_91
    return-void

    :cond_92
    :goto_92
    const-string p1, "Pause this download before changing quality"

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static report(Landroid/app/Activity;J)Landroid/app/AlertDialog;
    .registers 6

    .line 9
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Incorrect saved video?"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Use this if the saved video contains a server error or the wrong content. The file stays on your phone until you confirm a replacement download."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Keep"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lmod/netmirror/DownloadRecovery$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lmod/netmirror/DownloadRecovery$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;J)V

    const-string p0, "Mark incorrect"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p0

    return-object p0
.end method

.method static selected(Landroid/content/Context;Lorg/json/JSONObject;Z)J
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 10
    const-string v0, "recoveryId"

    const-wide/16 v1, 0x0

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-ltz v2, :cond_13

    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->add(Landroid/content/Context;Lorg/json/JSONObject;Z)J

    move-result-wide p0

    return-wide p0

    :cond_13
    invoke-static {p0, v0, v1, p1, p2}, Lmod/netmirror/HlsDownloads;->replace(Landroid/content/Context;JLorg/json/JSONObject;Z)J

    move-result-wide p1

    const-class v2, Lmod/netmirror/OfflineActivity;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "position-"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-lez v2, :cond_6c

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_6c
    return-wide p1
.end method

###### Class mod.netmirror.DownloadRecovery.OptionsNeeded (mod.netmirror.DownloadRecovery$OptionsNeeded)
.class final Lmod/netmirror/DownloadRecovery$OptionsNeeded;
.super Ljava/lang/Exception;
.source "DownloadRecovery.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/DownloadRecovery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "OptionsNeeded"
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 5
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    return-void
.end method

###### Class mod.netmirror.DownloadRecovery$$ExternalSyntheticLambda0 (mod.netmirror.DownloadRecovery$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/DownloadRecovery$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;J)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/DownloadRecovery$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iput-wide p2, p0, Lmod/netmirror/DownloadRecovery$$ExternalSyntheticLambda0;->f$1:J

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 0
    iget-object v0, p0, Lmod/netmirror/DownloadRecovery$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iget-wide v1, p0, Lmod/netmirror/DownloadRecovery$$ExternalSyntheticLambda0;->f$1:J

    invoke-static {v0, v1, v2, p1, p2}, Lmod/netmirror/DownloadRecovery;->lambda$report$1(Landroid/app/Activity;JLandroid/content/DialogInterface;I)V

    return-void
.end method

###### Class mod.netmirror.DownloadRecovery$$ExternalSyntheticLambda1 (mod.netmirror.DownloadRecovery$$ExternalSyntheticLambda1)
.class public final synthetic Lmod/netmirror/DownloadRecovery$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Lorg/json/JSONObject;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/DownloadRecovery$$ExternalSyntheticLambda1;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lmod/netmirror/DownloadRecovery$$ExternalSyntheticLambda1;->f$1:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/DownloadRecovery$$ExternalSyntheticLambda1;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lmod/netmirror/DownloadRecovery$$ExternalSyntheticLambda1;->f$1:Lorg/json/JSONObject;

    invoke-static {v0, v1}, Lmod/netmirror/DownloadRecovery;->lambda$offer$0(Landroid/content/Context;Lorg/json/JSONObject;)V

    return-void
.end method
