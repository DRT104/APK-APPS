###### Class mod.netmirror.DownloadBatch (mod.netmirror.DownloadBatch)
.class final Lmod/netmirror/DownloadBatch;
.super Ljava/lang/Object;
.source "DownloadBatch.java"


# static fields
.field private static final main:Landroid/os/Handler;

.field private static page:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/webkit/WebView;",
            ">;"
        }
    .end annotation
.end field

.field private static final preferences:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private static synced:J

.field private static final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 5
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lmod/netmirror/DownloadBatch;->preferences:Ljava/util/Map;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lmod/netmirror/DownloadBatch;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lmod/netmirror/DownloadBatch;->main:Landroid/os/Handler;

    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lmod/netmirror/DownloadBatch;->page:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static ack(Lorg/json/JSONObject;ZLjava/lang/String;)V
    .registers 4

    .line 12
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lmod/netmirror/DownloadBatch;->ack(Lorg/json/JSONObject;ZLjava/lang/String;Z)V

    return-void
.end method

.method private static ack(Lorg/json/JSONObject;ZLjava/lang/String;Z)V
    .registers 7

    .line 13
    const-string v0, "batchId"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    return-void

    :cond_d
    sget-object v1, Lmod/netmirror/DownloadBatch;->page:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/webkit/WebView;

    if-nez v1, :cond_18

    return-void

    :cond_18
    :try_start_18
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v2, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "ok"

    invoke-virtual {p0, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "cancelled"

    invoke-virtual {p0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "error"

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lmod/netmirror/DownloadBatch;->main:Landroid/os/Handler;

    new-instance p2, Lmod/netmirror/DownloadBatch$$ExternalSyntheticLambda0;

    invoke-direct {p2, v1, p0}, Lmod/netmirror/DownloadBatch$$ExternalSyntheticLambda0;-><init>(Landroid/webkit/WebView;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_41} :catch_42

    goto :goto_43

    :catch_42
    move-exception p0

    :goto_43
    return-void
.end method

.method static automatic(Landroid/content/Context;Lorg/json/JSONObject;)Z
    .registers 9

    .line 14
    const-string v0, "batchAuto"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return p0

    :cond_a
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lmod/netmirror/DownloadManifests;->context(Landroid/content/Context;)V

    sget-object v1, Lmod/netmirror/DownloadBatch;->preferences:Ljava/util/Map;

    monitor-enter v1

    :try_start_14
    sget-object v2, Lmod/netmirror/DownloadBatch;->preferences:Ljava/util/Map;

    const-string v3, "batchId"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    monitor-exit v1
    :try_end_23
    .catchall {:try_start_14 .. :try_end_23} :catchall_4a

    const/4 v1, 0x1

    if-eqz v2, :cond_44

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-string v5, "created"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/32 v5, 0x1b7740

    cmp-long v3, v3, v5

    if-lez v3, :cond_39

    goto :goto_44

    .line 15
    :cond_39
    sget-object v3, Lmod/netmirror/DownloadBatch;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Lmod/netmirror/DownloadBatch$$ExternalSyntheticLambda2;

    invoke-direct {v4, p1, v2, v0, p0}, Lmod/netmirror/DownloadBatch$$ExternalSyntheticLambda2;-><init>(Lorg/json/JSONObject;Lorg/json/JSONObject;Landroid/content/Context;Landroid/content/Context;)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 17
    return v1

    .line 14
    :cond_44
    :goto_44
    const-string v0, "Choose download options again for this episode."

    invoke-static {p0, p1, v0}, Lmod/netmirror/DownloadRecovery;->offer(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)V

    return v1

    :catchall_4a
    move-exception p0

    :try_start_4b
    monitor-exit v1
    :try_end_4c
    .catchall {:try_start_4b .. :try_end_4c} :catchall_4a

    throw p0
.end method

.method static cancelled(Lorg/json/JSONObject;)V
    .registers 4

    .line 11
    sget-object v0, Lmod/netmirror/DownloadBatch;->preferences:Ljava/util/Map;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lmod/netmirror/DownloadBatch;->preferences:Ljava/util/Map;

    const-string v2, "batchId"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_17

    const-string v0, ""

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lmod/netmirror/DownloadBatch;->ack(Lorg/json/JSONObject;ZLjava/lang/String;Z)V

    return-void

    :catchall_17
    move-exception p0

    :try_start_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    throw p0
.end method

.method private static includes(Lorg/json/JSONArray;Lorg/json/JSONObject;)Z
    .registers 7

    .line 19
    const/4 v0, 0x0

    if-eqz p0, :cond_4d

    move v1, v0

    :goto_4
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_4d

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_4a

    const-string v3, "audioLanguage"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2c

    const-string v4, "language"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_48

    :cond_2c
    const-string v3, "audio"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4a

    const-string v4, "name"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4a

    :cond_48
    const/4 p0, 0x1

    return p0

    :cond_4a
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_4d
    return v0
.end method

.method static synthetic lambda$ack$1(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 4

    .line 13
    invoke-static {p0}, Lmod/netmirror/OfflineDownloads;->trusted(Landroid/webkit/WebView;)Z

    move-result v0

    if-eqz v0, :cond_23

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "window.nmOffline?.nativeResult("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_23
    return-void
.end method

.method static synthetic lambda$automatic$2(Lorg/json/JSONObject;Lorg/json/JSONObject;Landroid/content/Context;Landroid/content/Context;)V
    .registers 21

    .line 15
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "audioKey"

    :try_start_6
    const-string v4, "hls"

    const-string v5, "format"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_12} :catch_197

    const-string v5, "audio"

    const-string v6, ""

    const-string v7, "Choose an available audio language for this episode to continue."

    const-string v8, "qualityLabel"

    const-string v9, "audioTracks"

    const-string v10, "audioDefault"

    const-string v12, "quality"

    const-string v13, "audioLanguage"

    const-string v14, "url"

    if-eqz v4, :cond_ed

    :try_start_26
    invoke-virtual {v1, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v1}, Lmod/netmirror/DownloadManifests;->load(Ljava/lang/String;Lorg/json/JSONObject;)Lmod/netmirror/DownloadManifests$Result;

    move-result-object v4

    iget-object v11, v4, Lmod/netmirror/DownloadManifests$Result;->address:Ljava/lang/String;

    iget-object v3, v4, Lmod/netmirror/DownloadManifests$Result;->text:Ljava/lang/String;

    invoke-static {v11, v3}, Lmod/netmirror/HlsManifest;->options(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_54

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lmod/netmirror/HlsManifest$Choice;

    iget v15, v11, Lmod/netmirror/HlsManifest$Choice;->height:I

    move-object/from16 v16, v3

    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    if-ne v15, v3, :cond_51

    goto :goto_55

    :cond_51
    move-object/from16 v3, v16

    goto :goto_3a

    :cond_54
    const/4 v11, 0x0

    :goto_55
    if-eqz v11, :cond_e5

    iget-object v3, v4, Lmod/netmirror/DownloadManifests$Result;->address:Ljava/lang/String;

    invoke-virtual {v1, v14, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "explicitChoice"

    const/4 v14, 0x1

    invoke-virtual {v3, v4, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "variantKey"

    iget-object v14, v11, Lmod/netmirror/HlsManifest$Choice;->key:Ljava/lang/String;

    invoke-virtual {v3, v4, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v3, v11, Lmod/netmirror/HlsManifest$Choice;->audios:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_bf

    iget-object v3, v11, Lmod/netmirror/HlsManifest$Choice;->audios:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_7d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_ae

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lmod/netmirror/HlsManifest$Audio;

    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_a0

    iget-object v7, v4, Lmod/netmirror/HlsManifest$Audio;->language:Ljava/lang/String;

    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_7d

    goto :goto_ac

    :cond_a0
    iget-object v7, v4, Lmod/netmirror/HlsManifest$Audio;->name:Ljava/lang/String;

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_7d

    :goto_ac
    move-object v11, v4

    goto :goto_af

    :cond_ae
    const/4 v11, 0x0

    :goto_af
    if-eqz v11, :cond_b7

    iget-object v3, v11, Lmod/netmirror/HlsManifest$Audio;->key:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_dd

    :cond_b7
    new-instance v0, Lmod/netmirror/DownloadRecovery$OptionsNeeded;

    const-string v2, "Your chosen audio language is unavailable for this episode. Choose an available language to continue."

    invoke-direct {v0, v2}, Lmod/netmirror/DownloadRecovery$OptionsNeeded;-><init>(Ljava/lang/String;)V

    :goto_be
    throw v0

    :cond_bf
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_d3

    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_dd

    :cond_d3
    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-static {v2, v0}, Lmod/netmirror/DownloadBatch;->includes(Lorg/json/JSONArray;Lorg/json/JSONObject;)Z

    move-result v2

    if-eqz v2, :cond_df

    :cond_dd
    :goto_dd
    goto/16 :goto_163

    :cond_df
    new-instance v0, Lmod/netmirror/DownloadRecovery$OptionsNeeded;

    invoke-direct {v0, v7}, Lmod/netmirror/DownloadRecovery$OptionsNeeded;-><init>(Ljava/lang/String;)V

    goto :goto_be

    :cond_e5
    new-instance v0, Lmod/netmirror/DownloadRecovery$OptionsNeeded;

    const-string v2, "Your chosen quality is unavailable for this episode. Choose one of the available qualities to continue the series download."

    invoke-direct {v0, v2}, Lmod/netmirror/DownloadRecovery$OptionsNeeded;-><init>(Ljava/lang/String;)V

    goto :goto_be

    :cond_ed
    const-string v2, "files"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_13b

    const/4 v3, 0x0

    :goto_f6
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_13b

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_138

    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v11

    if-lez v11, :cond_115

    const-string v11, "height"

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v15

    if-ne v11, v15, :cond_138

    goto :goto_12c

    :cond_115
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v11

    const/4 v15, 0x1

    if-eq v11, v15, :cond_12c

    const-string v11, "label"

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_138

    :cond_12c
    :goto_12c
    invoke-virtual {v4, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lmod/netmirror/DownloadFile;->supported(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_138

    move-object v11, v4

    goto :goto_13c

    :cond_138
    add-int/lit8 v3, v3, 0x1

    goto :goto_f6

    :cond_13b
    const/4 v11, 0x0

    :goto_13c
    if-eqz v11, :cond_18e

    invoke-virtual {v11, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v14, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_159

    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_163

    :cond_159
    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-static {v2, v0}, Lmod/netmirror/DownloadBatch;->includes(Lorg/json/JSONArray;Lorg/json/JSONObject;)Z

    move-result v2

    if-eqz v2, :cond_187

    .line 16
    :cond_163
    :goto_163
    filled-new-array {v12, v8, v5, v13, v10}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    :goto_168
    const/4 v4, 0x5

    if-ge v3, v4, :cond_177

    aget-object v4, v2, v3

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    add-int/lit8 v3, v3, 0x1

    goto :goto_168

    :cond_177
    const-string v2, "wifi"

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    move-object/from16 v2, p2

    invoke-static {v2, v1, v0}, Lmod/netmirror/HlsDownloads;->add(Landroid/content/Context;Lorg/json/JSONObject;Z)J

    invoke-static {v1, v3, v6}, Lmod/netmirror/DownloadBatch;->ack(Lorg/json/JSONObject;ZLjava/lang/String;)V

    .line 17
    goto :goto_1b7

    .line 15
    :cond_187
    new-instance v0, Lmod/netmirror/DownloadRecovery$OptionsNeeded;

    invoke-direct {v0, v7}, Lmod/netmirror/DownloadRecovery$OptionsNeeded;-><init>(Ljava/lang/String;)V

    goto/16 :goto_be

    :cond_18e
    new-instance v0, Lmod/netmirror/DownloadRecovery$OptionsNeeded;

    const-string v2, "Your chosen quality is unavailable for this episode. Choose an available file to continue."

    invoke-direct {v0, v2}, Lmod/netmirror/DownloadRecovery$OptionsNeeded;-><init>(Ljava/lang/String;)V
    :try_end_195
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_195} :catch_197

    goto/16 :goto_be

    .line 17
    :catch_197
    move-exception v0

    instance-of v2, v0, Lmod/netmirror/DownloadRecovery$OptionsNeeded;

    if-eqz v2, :cond_1a6

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v2, p3

    invoke-static {v2, v1, v0}, Lmod/netmirror/DownloadRecovery;->offer(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void

    :cond_1a6
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1af

    const-string v0, "Could not prepare this episode"

    goto :goto_1b3

    :cond_1af
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_1b3
    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Lmod/netmirror/DownloadBatch;->ack(Lorg/json/JSONObject;ZLjava/lang/String;)V

    :goto_1b7
    return-void
.end method

.method static synthetic lambda$selected$0(Landroid/webkit/WebView;)V
    .registers 3

    .line 9
    invoke-static {p0}, Lmod/netmirror/OfflineDownloads;->trusted(Landroid/webkit/WebView;)Z

    move-result v0

    if-eqz v0, :cond_c

    const-string v0, "window.drtMotion?.fly();window.nmCleanUI?.toast(\'Added to Downloads\')"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_c
    return-void
.end method

.method static page(Landroid/webkit/WebView;)V
    .registers 2

    .line 6
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lmod/netmirror/DownloadBatch;->page:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method static progress(Landroid/content/Context;Lorg/json/JSONObject;)V
    .registers 15

    .line 31
    const-string v0, "episodeKey"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0xfa

    if-gt v2, v3, :cond_58

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_15

    goto :goto_58

    :cond_15
    invoke-static {p0}, Lmod/netmirror/HlsDownloads;->entries(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :goto_1b
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_58

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_55

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_55

    const-string v6, "id"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    const-string v5, "position"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v10

    const-string v5, "duration"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v11

    const-string v5, "completed"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v12

    move-object v7, p0

    invoke-static/range {v7 .. v12}, Lmod/netmirror/HlsDownloads;->progress(Landroid/content/Context;JIIZ)V

    :cond_55
    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    :cond_58
    :goto_58
    return-void
.end method

.method static selected(Landroid/content/Context;Lorg/json/JSONObject;Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 7
    invoke-static {p0, p1, p2}, Lmod/netmirror/DownloadRecovery;->selected(Landroid/content/Context;Lorg/json/JSONObject;Z)J

    .line 8
    sget-object p0, Lmod/netmirror/DownloadBatch;->page:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/webkit/WebView;

    .line 9
    if-eqz p0, :cond_17

    sget-object v0, Lmod/netmirror/DownloadBatch;->main:Landroid/os/Handler;

    new-instance v1, Lmod/netmirror/DownloadBatch$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lmod/netmirror/DownloadBatch$$ExternalSyntheticLambda1;-><init>(Landroid/webkit/WebView;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 10
    :cond_17
    const-string p0, "batchId"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_90

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "quality"

    const-string v2, "quality"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "qualityLabel"

    const-string v2, "qualityLabel"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "audio"

    const-string v2, "audio"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "audioLanguage"

    const-string v2, "audioLanguage"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "audioDefault"

    const-string v2, "audioDefault"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "wifi"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p2

    const-string v0, "created"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p2, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p2

    sget-object v0, Lmod/netmirror/DownloadBatch;->preferences:Ljava/util/Map;

    monitor-enter v0

    :try_start_77
    sget-object v1, Lmod/netmirror/DownloadBatch;->preferences:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    const/16 v2, 0x8

    if-le v1, v2, :cond_86

    sget-object v1, Lmod/netmirror/DownloadBatch;->preferences:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    :cond_86
    sget-object v1, Lmod/netmirror/DownloadBatch;->preferences:Ljava/util/Map;

    invoke-interface {v1, p0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    goto :goto_90

    :catchall_8d
    move-exception p0

    monitor-exit v0
    :try_end_8f
    .catchall {:try_start_77 .. :try_end_8f} :catchall_8d

    throw p0

    :cond_90
    :goto_90
    const/4 p0, 0x1

    const-string p2, ""

    invoke-static {p1, p0, p2}, Lmod/netmirror/DownloadBatch;->ack(Lorg/json/JSONObject;ZLjava/lang/String;)V

    return-void
.end method

.method static sync(Landroid/content/Context;Landroid/webkit/WebView;)V
    .registers 16

    .line 20
    const-string v0, "duration"

    const-string v1, "position"

    const-string v2, "watchCleared"

    const-string v3, "watched"

    invoke-static {p1}, Lmod/netmirror/OfflineDownloads;->trusted(Landroid/webkit/WebView;)Z

    move-result v4

    if-eqz v4, :cond_130

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sget-wide v6, Lmod/netmirror/DownloadBatch;->synced:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0xfa0

    cmp-long v4, v4, v6

    if-gez v4, :cond_1d

    goto/16 :goto_130

    :cond_1d
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sput-wide v4, Lmod/netmirror/DownloadBatch;->synced:J

    invoke-static {p0}, Lmod/netmirror/HlsDownloads;->entries(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object p0

    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    const/4 v5, 0x0

    move v6, v5

    :goto_2e
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v7

    const-string v8, "total"

    const-string v9, "done"

    const-string v10, "status"

    if-ge v6, v7, :cond_9b

    invoke-virtual {p0, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_98

    const-string v11, "episodeKey"

    invoke-virtual {v7, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_98

    :try_start_4c
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    const-string v13, "key"

    invoke-virtual {v7, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v12, v13, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v11

    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v10, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v10

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v10, v9, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v9

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v9, v8, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v8

    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v9

    invoke-virtual {v8, v3, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v8

    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v9

    invoke-virtual {v8, v2, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v8

    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v8, v1, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v8

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v8, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_96
    .catch Ljava/lang/Exception; {:try_start_4c .. :try_end_96} :catch_97

    goto :goto_98

    :catch_97
    move-exception v7

    :cond_98
    :goto_98
    add-int/lit8 v6, v6, 0x1

    goto :goto_2e

    .line 21
    :cond_9b
    move v0, v5

    move v1, v0

    move v2, v1

    move v3, v2

    :goto_9f
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v0, v6, :cond_eb

    .line 22
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_ac

    goto :goto_e8

    .line 23
    :cond_ac
    invoke-virtual {v6, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 24
    const-string v11, "ready"

    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_ba

    add-int/lit8 v3, v3, 0x1

    .line 25
    :cond_ba
    const-string v11, "queued"

    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    const-string v12, "downloading"

    if-nez v11, :cond_d2

    const-string v11, "wifi"

    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_d2

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_e8

    .line 26
    :cond_d2
    add-int/lit8 v1, v1, 0x1

    .line 27
    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_e8

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v11

    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v6

    invoke-static {v11, v12, v6, v7}, Lmod/netmirror/OfflineMath;->progress(JJ)I

    move-result v2

    div-int/lit8 v2, v2, 0xa

    .line 21
    :cond_e8
    :goto_e8
    add-int/lit8 v0, v0, 0x1

    goto :goto_9f

    .line 30
    :cond_eb
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "window.nmEpisodeDownloads?.sync("

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ");window.drtPolish?.transfers("

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-lez v2, :cond_11d

    const/4 v5, 0x1

    :cond_11d
    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void

    .line 20
    :cond_130
    :goto_130
    return-void
.end method

###### Class mod.netmirror.DownloadBatch$$ExternalSyntheticLambda0 (mod.netmirror.DownloadBatch$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/DownloadBatch$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/webkit/WebView;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/DownloadBatch$$ExternalSyntheticLambda0;->f$0:Landroid/webkit/WebView;

    iput-object p2, p0, Lmod/netmirror/DownloadBatch$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/DownloadBatch$$ExternalSyntheticLambda0;->f$0:Landroid/webkit/WebView;

    iget-object v1, p0, Lmod/netmirror/DownloadBatch$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lmod/netmirror/DownloadBatch;->lambda$ack$1(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

###### Class mod.netmirror.DownloadBatch$$ExternalSyntheticLambda1 (mod.netmirror.DownloadBatch$$ExternalSyntheticLambda1)
.class public final synthetic Lmod/netmirror/DownloadBatch$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/webkit/WebView;


# direct methods
.method public synthetic constructor <init>(Landroid/webkit/WebView;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/DownloadBatch$$ExternalSyntheticLambda1;->f$0:Landroid/webkit/WebView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/DownloadBatch$$ExternalSyntheticLambda1;->f$0:Landroid/webkit/WebView;

    invoke-static {v0}, Lmod/netmirror/DownloadBatch;->lambda$selected$0(Landroid/webkit/WebView;)V

    return-void
.end method

###### Class mod.netmirror.DownloadBatch$$ExternalSyntheticLambda2 (mod.netmirror.DownloadBatch$$ExternalSyntheticLambda2)
.class public final synthetic Lmod/netmirror/DownloadBatch$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/json/JSONObject;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Landroid/content/Context;

.field public final synthetic f$3:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lorg/json/JSONObject;Lorg/json/JSONObject;Landroid/content/Context;Landroid/content/Context;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/DownloadBatch$$ExternalSyntheticLambda2;->f$0:Lorg/json/JSONObject;

    iput-object p2, p0, Lmod/netmirror/DownloadBatch$$ExternalSyntheticLambda2;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lmod/netmirror/DownloadBatch$$ExternalSyntheticLambda2;->f$2:Landroid/content/Context;

    iput-object p4, p0, Lmod/netmirror/DownloadBatch$$ExternalSyntheticLambda2;->f$3:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/DownloadBatch$$ExternalSyntheticLambda2;->f$0:Lorg/json/JSONObject;

    iget-object v1, p0, Lmod/netmirror/DownloadBatch$$ExternalSyntheticLambda2;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lmod/netmirror/DownloadBatch$$ExternalSyntheticLambda2;->f$2:Landroid/content/Context;

    iget-object v3, p0, Lmod/netmirror/DownloadBatch$$ExternalSyntheticLambda2;->f$3:Landroid/content/Context;

    invoke-static {v0, v1, v2, v3}, Lmod/netmirror/DownloadBatch;->lambda$automatic$2(Lorg/json/JSONObject;Lorg/json/JSONObject;Landroid/content/Context;Landroid/content/Context;)V

    return-void
.end method
