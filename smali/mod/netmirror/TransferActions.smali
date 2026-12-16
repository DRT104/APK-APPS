###### Class mod.netmirror.TransferActions (mod.netmirror.TransferActions)
.class public final Lmod/netmirror/TransferActions;
.super Landroid/content/BroadcastReceiver;
.source "TransferActions.java"


# static fields
.field private static final PAUSED:I = 0x132f

.field private static final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 12
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lmod/netmirror/TransferActions;->worker:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method static buttons(Landroid/content/Context;Landroid/app/Notification$Builder;JZ)V
    .registers 7

    .line 19
    const-wide/16 v0, -0x1

    cmp-long v0, p2, v0

    if-ltz v0, :cond_7

    return-void

    .line 20
    :cond_7
    if-eqz p4, :cond_d

    const v0, 0x1080024

    goto :goto_10

    :cond_d
    const v0, 0x1080023

    :goto_10
    if-eqz p4, :cond_15

    const-string v1, "Resume"

    goto :goto_17

    :cond_15
    const-string v1, "Pause"

    :goto_17
    if-eqz p4, :cond_1c

    const-string p4, "resume"

    goto :goto_1e

    :cond_1c
    const-string p4, "pause"

    :goto_1e
    invoke-static {p0, p2, p3, p4}, Lmod/netmirror/TransferActions;->intent(Landroid/content/Context;JLjava/lang/String;)Landroid/app/PendingIntent;

    move-result-object p4

    invoke-virtual {p1, v0, v1, p4}, Landroid/app/Notification$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 21
    const-string p4, "cancel"

    invoke-static {p0, p2, p3, p4}, Lmod/netmirror/TransferActions;->intent(Landroid/content/Context;JLjava/lang/String;)Landroid/app/PendingIntent;

    move-result-object p0

    const p2, 0x1080038

    const-string p3, "Cancel"

    invoke-virtual {p1, p2, p3, p0}, Landroid/app/Notification$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 22
    return-void
.end method

.method static clear(Landroid/content/Context;J)V
    .registers 5

    .line 23
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "transfer-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x132f

    invoke-virtual {p0, p1, p2}, Landroid/app/NotificationManager;->cancel(Ljava/lang/String;I)V

    return-void
.end method

.method private static intent(Landroid/content/Context;JLjava/lang/String;)Landroid/app/PendingIntent;
    .registers 6

    .line 15
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lmod/netmirror/TransferActions;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, p3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "drt-download://job/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object p3

    const-string v0, "job"

    invoke-virtual {p3, v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    move-result-object p1

    .line 16
    const/4 p2, 0x0

    const/high16 p3, 0xc000000

    invoke-static {p0, p2, p1, p3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$onReceive$0(Landroid/content/Context;JLjava/lang/String;Landroid/content/BroadcastReceiver$PendingResult;)V
    .registers 10

    .line 35
    :try_start_0
    const-class v0, Lmod/netmirror/HlsDownloads;

    monitor-enter v0
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_8b

    .line 36
    :try_start_3
    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->get(Landroid/content/Context;J)Lorg/json/JSONObject;

    move-result-object v1

    .line 37
    if-eqz v1, :cond_80

    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->ready(Landroid/content/Context;J)Z

    move-result v2

    if-eqz v2, :cond_11

    goto/16 :goto_80

    .line 38
    :cond_11
    const-string v2, "status"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 39
    const-string v3, "paused"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "downloading"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_30

    const-string v4, "wifi"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2e

    goto :goto_30

    :cond_2e
    const/4 v2, 0x0

    goto :goto_31

    :cond_30
    :goto_30
    const/4 v2, 0x1

    .line 40
    :goto_31
    const-string v4, "pause"

    invoke-virtual {v4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_42

    if-eqz v2, :cond_42

    .line 41
    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->pause(Landroid/content/Context;J)V

    invoke-static {p0, p1, p2, v1}, Lmod/netmirror/TransferActions;->paused(Landroid/content/Context;JLorg/json/JSONObject;)V

    goto :goto_7b

    .line 42
    :cond_42
    const-string v1, "resume"

    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_67

    if-eqz v3, :cond_67

    .line 43
    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->start(Landroid/content/Context;J)V

    .line 44
    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->get(Landroid/content/Context;J)Lorg/json/JSONObject;

    move-result-object p3

    .line 45
    if-eqz p3, :cond_7a

    const-string v1, "paused"

    const-string v2, "status"

    invoke-virtual {p3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_7a

    invoke-static {p0, p1, p2}, Lmod/netmirror/TransferActions;->clear(Landroid/content/Context;J)V

    goto :goto_7a

    .line 46
    :cond_67
    const-string v1, "cancel"

    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_7a

    if-nez v3, :cond_73

    if-eqz v2, :cond_7a

    .line 47
    :cond_73
    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->remove(Landroid/content/Context;J)V

    invoke-static {p0, p1, p2}, Lmod/netmirror/TransferActions;->clear(Landroid/content/Context;J)V

    goto :goto_7b

    .line 46
    :cond_7a
    :goto_7a
    nop

    .line 49
    :goto_7b
    monitor-exit v0
    :try_end_7c
    .catchall {:try_start_3 .. :try_end_7c} :catchall_88

    .line 50
    invoke-virtual {p4}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    .line 51
    return-void

    .line 37
    :cond_80
    :goto_80
    :try_start_80
    invoke-static {p0, p1, p2}, Lmod/netmirror/TransferActions;->clear(Landroid/content/Context;J)V

    monitor-exit v0
    :try_end_84
    .catchall {:try_start_80 .. :try_end_84} :catchall_88

    .line 50
    invoke-virtual {p4}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    .line 37
    return-void

    .line 49
    :catchall_88
    move-exception p0

    :try_start_89
    monitor-exit v0
    :try_end_8a
    .catchall {:try_start_89 .. :try_end_8a} :catchall_88

    :try_start_8a
    throw p0
    :try_end_8b
    .catchall {:try_start_8a .. :try_end_8b} :catchall_8b

    .line 50
    :catchall_8b
    move-exception p0

    invoke-virtual {p4}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    throw p0
.end method

.method private static paused(Landroid/content/Context;JLorg/json/JSONObject;)V
    .registers 9

    .line 25
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_e

    new-instance v0, Landroid/app/Notification$Builder;

    const-string v1, "nm-offline"

    invoke-direct {v0, p0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_13

    :cond_e
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 26
    :goto_13
    const v1, 0x1080081

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    const-string v3, "Download paused"

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    const-string v3, "title"

    const-string v4, "DRT"

    invoke-virtual {p3, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p3

    new-instance v1, Landroid/content/Intent;

    const-class v3, Lmod/netmirror/OfflineActivity;

    invoke-direct {v1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v3, 0xc000000

    const/16 v4, 0x132f

    invoke-static {p0, v4, v1, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 27
    invoke-static {p0, v0, p1, p2, v2}, Lmod/netmirror/TransferActions;->buttons(Landroid/content/Context;Landroid/app/Notification$Builder;JZ)V

    .line 28
    const-string p3, "notification"

    invoke-virtual {p0, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "transfer-"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p2

    invoke-virtual {p0, p1, v4, p2}, Landroid/app/NotificationManager;->notify(Ljava/lang/String;ILandroid/app/Notification;)V

    .line 29
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 12

    .line 31
    const-string v0, "job"

    const-wide/16 v1, 0x0

    invoke-virtual {p2, v0, v1, v2}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v5

    const-wide/16 v0, -0x1

    cmp-long v0, v5, v0

    if-ltz v0, :cond_f

    return-void

    .line 32
    :cond_f
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0}, Lmod/netmirror/TransferActions;->goAsync()Landroid/content/BroadcastReceiver$PendingResult;

    move-result-object v8

    .line 33
    sget-object p1, Lmod/netmirror/TransferActions;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance p2, Lmod/netmirror/TransferActions$$ExternalSyntheticLambda0;

    move-object v3, p2

    invoke-direct/range {v3 .. v8}, Lmod/netmirror/TransferActions$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;JLjava/lang/String;Landroid/content/BroadcastReceiver$PendingResult;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 52
    return-void
.end method

###### Class mod.netmirror.TransferActions$$ExternalSyntheticLambda0 (mod.netmirror.TransferActions$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/TransferActions$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:J

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/content/BroadcastReceiver$PendingResult;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;JLjava/lang/String;Landroid/content/BroadcastReceiver$PendingResult;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/TransferActions$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iput-wide p2, p0, Lmod/netmirror/TransferActions$$ExternalSyntheticLambda0;->f$1:J

    iput-object p4, p0, Lmod/netmirror/TransferActions$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iput-object p5, p0, Lmod/netmirror/TransferActions$$ExternalSyntheticLambda0;->f$3:Landroid/content/BroadcastReceiver$PendingResult;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    .line 0
    iget-object v0, p0, Lmod/netmirror/TransferActions$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iget-wide v1, p0, Lmod/netmirror/TransferActions$$ExternalSyntheticLambda0;->f$1:J

    iget-object v3, p0, Lmod/netmirror/TransferActions$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iget-object v4, p0, Lmod/netmirror/TransferActions$$ExternalSyntheticLambda0;->f$3:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-static {v0, v1, v2, v3, v4}, Lmod/netmirror/TransferActions;->lambda$onReceive$0(Landroid/content/Context;JLjava/lang/String;Landroid/content/BroadcastReceiver$PendingResult;)V

    return-void
.end method
