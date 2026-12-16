###### Class mod.netmirror.FriendlyBridge (mod.netmirror.FriendlyBridge)
.class final Lmod/netmirror/FriendlyBridge;
.super Ljava/lang/Object;
.source "FriendlyBridge.java"


# static fields
.field private static lastSync:J

.field private static launchId:J

.field private static restore:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lmod/netmirror/FriendlyBridge;->launchId:J

    const/4 v0, 0x1

    sput-boolean v0, Lmod/netmirror/FriendlyBridge;->restore:Z

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static begin()V
    .registers 2

    .line 5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lmod/netmirror/FriendlyBridge;->launchId:J

    const/4 v0, 0x1

    sput-boolean v0, Lmod/netmirror/FriendlyBridge;->restore:Z

    return-void
.end method

.method static consume(Landroid/app/Activity;Landroid/webkit/WebView;Lorg/json/JSONObject;)V
    .registers 7

    .line 6
    if-eqz p0, :cond_9a

    if-eqz p2, :cond_9a

    invoke-static {p1}, Lmod/netmirror/OfflineDownloads;->trusted(Landroid/webkit/WebView;)Z

    move-result v0

    if-eqz v0, :cond_9a

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-string v2, "created"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/16 v2, 0x2710

    cmp-long v0, v0, v2

    if-lez v0, :cond_21

    goto/16 :goto_9a

    :cond_21
    const-string v0, "action"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "mirror"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-static {p0}, Lmod/netmirror/CastMenu;->mirror(Landroid/app/Activity;)V

    goto :goto_9a

    :cond_33
    const-string v1, "preferences"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "value"

    if-eqz v1, :cond_47

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_9a

    invoke-static {p0, p1}, Lmod/netmirror/FriendlyPreferences;->patch(Landroid/content/Context;Lorg/json/JSONObject;)V

    goto :goto_9a

    :cond_47
    const-string v1, "home"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9a

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    if-eqz p2, :cond_9a

    :try_start_55
    invoke-virtual {p1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "_agent"

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "_referer"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "://"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {p0, p2}, Lmod/netmirror/HomeCache;->save(Landroid/content/Context;Lorg/json/JSONObject;)V
    :try_end_98
    .catch Ljava/lang/Exception; {:try_start_55 .. :try_end_98} :catch_99

    goto :goto_9a

    :catch_99
    move-exception p0

    :cond_9a
    :goto_9a
    return-void
.end method

.method static synthetic lambda$sync$0(Ljava/lang/String;)V
    .registers 2

    .line 7
    const-string v0, "true"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    const/4 p0, 0x0

    sput-boolean p0, Lmod/netmirror/FriendlyBridge;->restore:Z

    :cond_b
    return-void
.end method

.method static sync(Landroid/app/Activity;Landroid/webkit/WebView;ZZ)V
    .registers 6

    .line 7
    if-eqz p0, :cond_67

    invoke-static {p1}, Lmod/netmirror/OfflineDownloads;->trusted(Landroid/webkit/WebView;)Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_67

    :cond_9
    invoke-static {p0, p1, p2, p3}, Lmod/netmirror/HomeCache;->ready(Landroid/app/Activity;Landroid/webkit/WebView;ZZ)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p2

    sget-wide v0, Lmod/netmirror/FriendlyBridge;->lastSync:J

    sub-long/2addr p2, v0

    const-wide/16 v0, 0x708

    cmp-long p2, p2, v0

    if-gez p2, :cond_1a

    return-void

    :cond_1a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p2

    sput-wide p2, Lmod/netmirror/FriendlyBridge;->lastSync:J

    :try_start_20
    invoke-static {p0}, Lmod/netmirror/FriendlyPreferences;->read(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object p2

    const-string p3, "launchId"

    sget-wide v0, Lmod/netmirror/FriendlyBridge;->launchId:J

    invoke-virtual {p2, p3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p3

    const-string v0, "restoreProvider"

    sget-boolean v1, Lmod/netmirror/FriendlyBridge;->restore:Z

    if-eqz v1, :cond_40

    invoke-static {}, Lmod/netmirror/HomeCache;->pending()Z

    move-result v1

    if-nez v1, :cond_40

    invoke-static {p0}, Lmod/netmirror/DownloadRetry;->pending(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_40

    const/4 p0, 0x1

    goto :goto_41

    :cond_40
    const/4 p0, 0x0

    :goto_41
    invoke-virtual {p3, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "window.nmFriendly?window.nmFriendly.applyNative("

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "):false"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Lmod/netmirror/FriendlyBridge$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lmod/netmirror/FriendlyBridge$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p1, p0, p2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_65
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_65} :catch_66

    goto :goto_67

    :catch_66
    move-exception p0

    :cond_67
    :goto_67
    return-void
.end method

###### Class mod.netmirror.FriendlyBridge$$ExternalSyntheticLambda0 (mod.netmirror.FriendlyBridge$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/FriendlyBridge$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .registers 2

    .line 0
    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lmod/netmirror/FriendlyBridge;->lambda$sync$0(Ljava/lang/String;)V

    return-void
.end method
