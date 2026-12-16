###### Class mod.netmirror.HlsDownloads (mod.netmirror.HlsDownloads)
.class public final Lmod/netmirror/HlsDownloads;
.super Ljava/lang/Object;
.source "HlsDownloads.java"


# static fields
.field static final PREFS:Ljava/lang/String; = "nm-hls-downloads"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static declared-synchronized add(Landroid/content/Context;Lorg/json/JSONObject;Z)J
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lmod/netmirror/HlsDownloads;

    monitor-enter v0

    .line 16
    :try_start_3
    invoke-static {p0}, Lmod/netmirror/HlsDownloads;->entries(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v1

    const-string v2, "episodeKey"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :goto_f
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_92

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_8e

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_8e

    const-string v6, "episodeKey"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8e

    const-string v1, "planned"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_68

    const-string v1, "failed"

    const-string v2, "paused"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v2, "status"

    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_68

    const-string v1, "id"

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {v1, v2}, Lmod/netmirror/HlsDownloadService;->active(J)Z

    move-result v1

    if-nez v1, :cond_68

    const-string v1, "id"

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {p0, v1, v2}, Lmod/netmirror/HlsDownloads;->remove(Landroid/content/Context;J)V

    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->add(Landroid/content/Context;Lorg/json/JSONObject;Z)J

    move-result-wide p0
    :try_end_66
    .catchall {:try_start_3 .. :try_end_66} :catchall_18a

    :goto_66
    monitor-exit v0

    return-wide p0

    :cond_68
    :try_start_68
    const-string p2, "planned"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_87

    const-string p1, "planned"

    const-string p2, "status"

    invoke-virtual {v5, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_87

    const-string p1, "id"

    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide p1

    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->start(Landroid/content/Context;J)V

    :cond_87
    const-string p0, "id"

    invoke-virtual {v5, p0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide p0

    goto :goto_66

    :cond_8e
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_f

    .line 17
    :cond_92
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/16 v4, 0x96

    if-ge v2, v4, :cond_182

    const-string v2, "hls"

    const-string v4, "format"

    const-string v5, "hls"

    invoke-virtual {p1, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b7

    const-string v4, "url"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lmod/netmirror/HlsManifest;->remote(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_17a

    goto :goto_c3

    :cond_b7
    const-string v4, "url"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lmod/netmirror/DownloadFile;->supported(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_17a

    .line 18
    :goto_c3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    neg-long v4, v4

    :goto_c8
    invoke-static {p0, v4, v5}, Lmod/netmirror/HlsDownloads;->get(Landroid/content/Context;J)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_d2

    const-wide/16 v6, 0x1

    sub-long/2addr v4, v6

    goto :goto_c8

    :cond_d2
    new-instance v6, Lorg/json/JSONObject;

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v7, "id"

    invoke-virtual {v6, v7, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "hls"

    invoke-virtual {v7, v8, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v2

    const-string v7, "managed"

    const/4 v8, 0x1

    invoke-virtual {v2, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v2

    const-string v7, "wifi"

    if-nez p2, :cond_fc

    const-string p2, "planned"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_fb

    goto :goto_fc

    :cond_fb
    move v8, v3

    :cond_fc
    :goto_fc
    invoke-virtual {v2, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p2

    const-string v2, "created"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {p2, v2, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p2

    const-string v2, "updated"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {p2, v2, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p2

    const-string v2, "status"

    const-string v7, "planned"

    invoke-virtual {p1, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_121

    const-string v7, "planned"

    goto :goto_123

    :cond_121
    const-string v7, "queued"

    :goto_123
    invoke-virtual {p2, v2, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v2, "done"

    invoke-virtual {p2, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    const-string v2, "total"

    invoke-virtual {p2, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    const-string v2, "bytes"

    invoke-virtual {p2, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-static {p0, v1}, Lmod/netmirror/HlsDownloads;->write(Landroid/content/Context;Lorg/json/JSONArray;)V

    const-string p2, "planned"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_14a

    :goto_146
    invoke-static {p0, v4, v5}, Lmod/netmirror/HlsDownloads;->start(Landroid/content/Context;J)V

    goto :goto_178

    :cond_14a
    invoke-static {p0}, Lmod/netmirror/HlsDownloads;->entries(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object p1

    :goto_14e
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-ge v3, p2, :cond_178

    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p2

    if-eqz p2, :cond_175

    const-string v1, "watched"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_175

    const-string v1, "episodeKey"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v1, "afterEpisode"

    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2
    :try_end_172
    .catchall {:try_start_68 .. :try_end_172} :catchall_18a

    if-eqz p2, :cond_175

    goto :goto_146

    :cond_175
    add-int/lit8 v3, v3, 0x1

    goto :goto_14e

    :cond_178
    :goto_178
    monitor-exit v0

    return-wide v4

    .line 17
    :cond_17a
    :try_start_17a
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Unsupported video address"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_181
    throw p0

    :cond_182
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Remove an old download before adding more"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    :try_end_189
    .catchall {:try_start_17a .. :try_end_189} :catchall_18a

    goto :goto_181

    .line 15
    :catchall_18a
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized claim(Landroid/content/Context;)Lorg/json/JSONObject;
    .registers 15

    const-class v0, Lmod/netmirror/HlsDownloads;

    monitor-enter v0

    .line 24
    :try_start_3
    invoke-static {p0}, Lmod/netmirror/HlsDownloads;->next(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_36

    if-nez v1, :cond_c

    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    :cond_c
    :try_start_c
    const-string v2, "id"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v12

    invoke-static {v12, v13}, Lmod/netmirror/HlsDownloadService;->claim(J)V

    const-string v6, "downloading"

    const-string v7, ""

    const-string v2, "done"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    const-string v2, "total"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    const-string v2, "bytes"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v10

    move-object v3, p0

    move-wide v4, v12

    invoke-static/range {v3 .. v11}, Lmod/netmirror/HlsDownloads;->update(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;IIJ)V

    invoke-static {p0, v12, v13}, Lmod/netmirror/HlsDownloads;->get(Landroid/content/Context;J)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_34
    .catchall {:try_start_c .. :try_end_34} :catchall_36

    monitor-exit v0

    return-object p0

    .line 24
    :catchall_36
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static delete(Ljava/io/File;Ljava/io/File;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    invoke-virtual {p0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_30

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_28

    goto :goto_30

    :cond_28
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid path"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_30
    :goto_30
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_42

    array-length v1, v0

    const/4 v2, 0x0

    :goto_38
    if-ge v2, v1, :cond_42

    aget-object v3, v0, v2

    invoke-static {v3, p1}, Lmod/netmirror/HlsDownloads;->delete(Ljava/io/File;Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_38

    :cond_42
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_57

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    if-eqz p0, :cond_4f

    goto :goto_57

    :cond_4f
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Could not remove file"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_57
    :goto_57
    return-void
.end method

.method static directory(Landroid/content/Context;J)Ljava/io/File;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 12
    const-wide/16 v0, -0x1

    cmp-long v0, p1, v0

    if-gez v0, :cond_4a

    sget-object v0, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_42

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "offline-hls-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    neg-long p1, p1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3a

    return-object p1

    :cond_3a
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid download folder"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_42
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Storage is unavailable"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4a
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid download"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static enqueue(Landroid/app/Activity;Lorg/json/JSONObject;Z)V
    .registers 3

    .line 21
    :try_start_0
    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->add(Landroid/content/Context;Lorg/json/JSONObject;Z)J

    const-string p1, "Added to Downloads"

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_e

    goto :goto_1b

    :catch_e
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_1b
    return-void
.end method

.method static declared-synchronized entries(Landroid/content/Context;)Lorg/json/JSONArray;
    .registers 5

    const-class v0, Lmod/netmirror/HlsDownloads;

    monitor-enter v0

    .line 5
    :try_start_3
    new-instance v1, Lorg/json/JSONArray;

    const-string v2, "nm-hls-downloads"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v2, "items"

    const-string v3, "[]"

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_17} :catch_1b
    .catchall {:try_start_3 .. :try_end_17} :catchall_19

    monitor-exit v0

    return-object v1

    .line 5
    :catchall_19
    move-exception p0

    goto :goto_23

    .line 5
    :catch_1b
    move-exception p0

    :try_start_1c
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V
    :try_end_21
    .catchall {:try_start_1c .. :try_end_21} :catchall_19

    monitor-exit v0

    return-object p0

    .line 5
    :goto_23
    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized first(Landroid/content/Context;J)V
    .registers 12

    const-class v0, Lmod/netmirror/HlsDownloads;

    monitor-enter v0

    .line 25
    :try_start_3
    invoke-static {p0}, Lmod/netmirror/HlsDownloads;->entries(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const/4 v4, 0x0

    :goto_c
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_2b

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_28

    const-string v6, "queueOrder"

    const-string v7, "created"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v7

    invoke-virtual {v5, v6, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    invoke-static {v2, v3, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_40

    :cond_28
    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    :cond_2b
    :try_start_2b
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "queueOrder"

    const-wide/16 v5, 0x1

    sub-long/2addr v2, v5

    invoke-virtual {v1, v4, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {p0, p1, p2, v1}, Lmod/netmirror/HlsDownloads;->patch(Landroid/content/Context;JLorg/json/JSONObject;)V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_3c} :catch_3d
    .catchall {:try_start_2b .. :try_end_3c} :catchall_40

    goto :goto_3e

    :catch_3d
    move-exception p0

    :goto_3e
    monitor-exit v0

    return-void

    .line 25
    :catchall_40
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized get(Landroid/content/Context;J)Lorg/json/JSONObject;
    .registers 8

    const-class v0, Lmod/netmirror/HlsDownloads;

    monitor-enter v0

    .line 7
    :try_start_3
    invoke-static {p0}, Lmod/netmirror/HlsDownloads;->entries(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object p0

    const/4 v1, 0x0

    :goto_8
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_23

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_20

    const-string v3, "id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_26

    cmp-long v3, v3, p1

    if-nez v3, :cond_20

    monitor-exit v0

    return-object v2

    :cond_20
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_23
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    .line 7
    :catchall_26
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static label(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 6

    .line 30
    const-string v0, "status"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ready"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "watched"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1e

    const-string v1, "Watched"

    goto :goto_20

    :cond_1e
    const-string v1, "Ready offline"

    :goto_20
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "qualityLabel"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const-string v3, ""

    const-string v4, " \u00b7 "

    if-eqz v2, :cond_36

    move-object v1, v3

    goto :goto_4b

    :cond_36
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_4b
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "audio"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5c

    goto :goto_71

    :cond_5c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_71
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7a
    const-string v1, "planned"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_85

    const-string p0, "Smart download \u00b7 waits until previous episode is watched"

    return-object p0

    :cond_85
    const-string v1, "queued"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_90

    const-string p0, "Queued"

    return-object p0

    :cond_90
    const-string v1, "paused"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e8

    const-string v1, "failed"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a1

    goto :goto_e8

    :cond_a1
    const-string v1, "wifi"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ac

    const-string p0, "Waiting for Wi-Fi"

    return-object p0

    :cond_ac
    const-string v0, "total"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_e5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Downloading "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "done"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    mul-int/lit8 v2, v2, 0x64

    div-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "% \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "bytes"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {v1, v2}, Lmod/netmirror/DownloadEstimate;->size(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_e7

    :cond_e5
    const-string p0, "Preparing video\u2026"

    :goto_e7
    return-object p0

    :cond_e8
    :goto_e8
    const-string v0, "error"

    const-string v1, "Download paused"

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static mediaFile(Landroid/content/Context;J)Ljava/io/File;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 13
    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->get(Landroid/content/Context;J)Lorg/json/JSONObject;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->directory(Landroid/content/Context;J)Ljava/io/File;

    move-result-object p0

    if-eqz v0, :cond_2c

    const-string p1, "url"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "\\?"

    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aget-object p1, p1, p2

    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string p2, ".webm"

    invoke-virtual {p1, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2c

    const-string p1, "video.webm"

    goto :goto_2e

    :cond_2c
    const-string p1, "video.mp4"

    :goto_2e
    invoke-direct {v1, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1
.end method

.method static declared-synchronized next(Landroid/content/Context;)Lorg/json/JSONObject;
    .registers 10

    const-class v0, Lmod/netmirror/HlsDownloads;

    monitor-enter v0

    .line 23
    :try_start_3
    invoke-static {p0}, Lmod/netmirror/HlsDownloads;->entries(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_9
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_45

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_42

    const-string v4, "queued"

    const-string v5, "status"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_42

    if-eqz v1, :cond_41

    const-string v4, "queueOrder"

    const-string v5, "created"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    const-string v6, "queueOrder"

    const-string v7, "created"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v7

    invoke-virtual {v1, v6, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6
    :try_end_3d
    .catchall {:try_start_3 .. :try_end_3d} :catchall_47

    cmp-long v4, v4, v6

    if-gez v4, :cond_42

    :cond_41
    move-object v1, v3

    :cond_42
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_45
    monitor-exit v0

    return-object v1

    .line 23
    :catchall_47
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized patch(Landroid/content/Context;JLorg/json/JSONObject;)V
    .registers 11

    const-class v0, Lmod/netmirror/HlsDownloads;

    monitor-enter v0

    .line 8
    :try_start_3
    invoke-static {p0}, Lmod/netmirror/HlsDownloads;->entries(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    :goto_8
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_44

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_41

    const-string v4, "id"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_49

    cmp-long v4, v4, p1

    if-nez v4, :cond_41

    :try_start_1e
    invoke-virtual {p3}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v4

    :goto_22
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_36

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {p3, v5}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_22

    :cond_36
    const-string v4, "updated"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_3f} :catch_40
    .catchall {:try_start_1e .. :try_end_3f} :catchall_49

    goto :goto_41

    :catch_40
    move-exception v3

    :cond_41
    :goto_41
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_44
    :try_start_44
    invoke-static {p0, v1}, Lmod/netmirror/HlsDownloads;->write(Landroid/content/Context;Lorg/json/JSONArray;)V
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_49

    monitor-exit v0

    return-void

    .line 8
    :catchall_49
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized pause(Landroid/content/Context;J)V
    .registers 15

    const-class v0, Lmod/netmirror/HlsDownloads;

    monitor-enter v0

    .line 26
    :try_start_3
    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->get(Landroid/content/Context;J)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_36

    const-string v2, "ready"

    const-string v3, "status"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    goto :goto_36

    :cond_18
    invoke-static {p1, p2}, Lmod/netmirror/HlsDownloadService;->cancel(J)V

    const-string v6, "paused"

    const-string v7, "Paused \u00b7 Resume when ready"

    const-string v2, "done"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    const-string v2, "total"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    const-string v2, "bytes"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v10

    move-object v3, p0

    move-wide v4, p1

    invoke-static/range {v3 .. v11}, Lmod/netmirror/HlsDownloads;->update(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;IIJ)V
    :try_end_36
    .catchall {:try_start_3 .. :try_end_36} :catchall_38

    :cond_36
    :goto_36
    monitor-exit v0

    return-void

    .line 26
    :catchall_38
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized progress(Landroid/content/Context;JIIZ)V
    .registers 11

    const-class v0, Lmod/netmirror/HlsDownloads;

    monitor-enter v0

    .line 27
    :try_start_3
    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->get(Landroid/content/Context;J)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_96

    if-nez v1, :cond_b

    :cond_9
    :goto_9
    monitor-exit v0

    return-void

    :cond_b
    :try_start_b
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "position"

    const/4 v4, 0x0

    if-eqz p5, :cond_16

    move p3, v4

    :cond_16
    invoke-virtual {v2, v3, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p3

    const-string v2, "duration"

    invoke-virtual {p3, v2, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p3

    const-string p4, "watched"

    if-nez p5, :cond_2f

    const-string v2, "watched"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2d

    goto :goto_2f

    :cond_2d
    move v2, v4

    goto :goto_30

    :cond_2f
    :goto_2f
    const/4 v2, 0x1

    :goto_30
    invoke-virtual {p3, p4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p3

    const-string p4, "watchCleared"

    if-eqz p5, :cond_3a

    move v2, v4

    goto :goto_40

    :cond_3a
    const-string v2, "watchCleared"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    :goto_40
    invoke-virtual {p3, p4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p3

    invoke-static {p0, p1, p2, p3}, Lmod/netmirror/HlsDownloads;->patch(Landroid/content/Context;JLorg/json/JSONObject;)V

    if-eqz p5, :cond_9

    invoke-static {p0}, Lmod/netmirror/HlsDownloads;->entries(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object p1

    :goto_4d
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-ge v4, p2, :cond_9

    invoke-virtual {p1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p2

    if-eqz p2, :cond_90

    const-string p3, "planned"

    const-string p4, "status"

    invoke-virtual {p2, p4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_90

    const-string p3, "episodeKey"

    invoke-virtual {v1, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string p4, "afterEpisode"

    invoke-virtual {p2, p4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_90

    const-string p3, "episodeKey"

    invoke-virtual {v1, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_90

    const-string p1, "id"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide p1

    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->start(Landroid/content/Context;J)V
    :try_end_8e
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_8e} :catch_93
    .catchall {:try_start_b .. :try_end_8e} :catchall_96

    goto/16 :goto_9

    :cond_90
    add-int/lit8 v4, v4, 0x1

    goto :goto_4d

    :catch_93
    move-exception p0

    goto/16 :goto_9

    .line 27
    :catchall_96
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static ready(Landroid/content/Context;J)Z
    .registers 8

    .line 31
    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->get(Landroid/content/Context;J)Lorg/json/JSONObject;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3e

    :try_start_7
    const-string v2, "ready"

    const-string v3, "status"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_16

    goto :goto_3e

    :cond_16
    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->directory(Landroid/content/Context;J)Ljava/io/File;

    move-result-object v2

    const-string v3, "hls"

    const/4 v4, 0x1

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2b

    new-instance p0, Ljava/io/File;

    const-string p1, "master.m3u8"

    invoke-direct {p0, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_2f

    :cond_2b
    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->mediaFile(Landroid/content/Context;J)Ljava/io/File;

    move-result-object p0

    :goto_2f
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_3c

    invoke-static {v2, v1}, Lmod/netmirror/DownloadIntegrity;->check(Ljava/io/File;Z)Z

    move-result p0
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_39} :catch_3d

    if-eqz p0, :cond_3c

    move v1, v4

    :cond_3c
    return v1

    :catch_3d
    move-exception p0

    :cond_3e
    :goto_3e
    return v1
.end method

.method static declared-synchronized recoverRunning(Landroid/content/Context;)V
    .registers 9

    const-class v0, Lmod/netmirror/HlsDownloads;

    monitor-enter v0

    .line 22
    :try_start_3
    invoke-static {p0}, Lmod/netmirror/HlsDownloads;->entries(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_9
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v2, v4, :cond_59

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_56

    const-string v5, "id"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    invoke-static {v5, v6}, Lmod/netmirror/HlsDownloadService;->active(J)Z

    move-result v5

    if-eqz v5, :cond_22

    goto :goto_56

    :cond_22
    const-string v5, "downloading"

    const-string v6, "wifi"

    filled-new-array {v5, v6}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    const-string v6, "status"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5
    :try_end_38
    .catchall {:try_start_3 .. :try_end_38} :catchall_60

    if-eqz v5, :cond_56

    :try_start_3a
    const-string v5, "status"

    const-string v6, "queued"

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "error"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "updated"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_3a .. :try_end_53} :catch_55
    .catchall {:try_start_3a .. :try_end_53} :catchall_60

    const/4 v3, 0x1

    goto :goto_56

    :catch_55
    move-exception v4

    :cond_56
    :goto_56
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_59
    if-eqz v3, :cond_5e

    :try_start_5b
    invoke-static {p0, v1}, Lmod/netmirror/HlsDownloads;->write(Landroid/content/Context;Lorg/json/JSONArray;)V
    :try_end_5e
    .catchall {:try_start_5b .. :try_end_5e} :catchall_60

    :cond_5e
    monitor-exit v0

    return-void

    .line 22
    :catchall_60
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized remove(Landroid/content/Context;J)V
    .registers 10

    const-class v0, Lmod/netmirror/HlsDownloads;

    monitor-enter v0

    .line 28
    :try_start_3
    invoke-static {p0, p1, p2}, Lmod/netmirror/TransferActions;->clear(Landroid/content/Context;J)V

    invoke-static {p1, p2}, Lmod/netmirror/HlsDownloadService;->cancel(J)V

    invoke-static {p0}, Lmod/netmirror/HlsDownloads;->entries(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v1

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    const/4 v3, 0x0

    :goto_13
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_2f

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_2c

    const-string v5, "id"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    cmp-long v5, v5, p1

    if-eqz v5, :cond_2c

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_2c
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    :cond_2f
    invoke-static {p0, v2}, Lmod/netmirror/HlsDownloads;->write(Landroid/content/Context;Lorg/json/JSONArray;)V
    :try_end_32
    .catchall {:try_start_3 .. :try_end_32} :catchall_3d

    :try_start_32
    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->directory(Landroid/content/Context;J)Ljava/io/File;

    move-result-object p0

    invoke-static {p0, p0}, Lmod/netmirror/HlsDownloads;->delete(Ljava/io/File;Ljava/io/File;)V
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_39} :catch_3a
    .catchall {:try_start_32 .. :try_end_39} :catchall_3d

    goto :goto_3b

    :catch_3a
    move-exception p0

    :goto_3b
    monitor-exit v0

    return-void

    .line 28
    :catchall_3d
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized replace(Landroid/content/Context;JLorg/json/JSONObject;Z)J
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lmod/netmirror/HlsDownloads;

    monitor-enter v0

    .line 20
    :try_start_3
    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->get(Landroid/content/Context;J)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_d3

    invoke-static {p1, p2}, Lmod/netmirror/HlsDownloadService;->active(J)Z

    move-result v2

    if-nez v2, :cond_d3

    const-string v2, "failed"

    const-string v3, "paused"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-string v3, "status"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d3

    const-string v2, "hls"

    const-string v3, "format"

    const-string v4, "hls"

    invoke-virtual {p3, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_44

    const-string v2, "url"

    invoke-virtual {p3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lmod/netmirror/HlsManifest;->remote(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_cb

    goto :goto_50

    :cond_44
    const-string v2, "url"

    invoke-virtual {p3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lmod/netmirror/DownloadFile;->supported(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_cb

    :goto_50
    const-string v2, "episodeKey"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "episodeKey"

    invoke-virtual {p3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c3

    invoke-static {p0}, Lmod/netmirror/HlsDownloads;->entries(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v1

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    const/4 v3, 0x0

    move v4, v3

    :goto_6d
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_8b

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "id"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    cmp-long v5, v5, p1

    if-eqz v5, :cond_88

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_88
    add-int/lit8 v4, v4, 0x1

    goto :goto_6d

    :cond_8b
    new-instance v4, Lorg/json/JSONObject;

    invoke-virtual {p3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {v4, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v5, "recoveryId"

    const-string v6, "reselect"

    const-string v7, "qualityReason"

    const-string v8, "optionsRequired"

    const-string v9, "sourceRejected"

    const-string v10, "error"

    filled-new-array/range {v5 .. v10}, [Ljava/lang/String;

    move-result-object p3

    :goto_a4
    const/4 v5, 0x6

    if-ge v3, v5, :cond_af

    aget-object v5, p3, v3

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_a4

    :cond_af
    invoke-static {p0, v2}, Lmod/netmirror/HlsDownloads;->write(Landroid/content/Context;Lorg/json/JSONArray;)V
    :try_end_b2
    .catchall {:try_start_3 .. :try_end_b2} :catchall_db

    :try_start_b2
    invoke-static {p0, v4, p4}, Lmod/netmirror/HlsDownloads;->add(Landroid/content/Context;Lorg/json/JSONObject;Z)J

    move-result-wide p3
    :try_end_b6
    .catch Ljava/lang/Exception; {:try_start_b2 .. :try_end_b6} :catch_be
    .catchall {:try_start_b2 .. :try_end_b6} :catchall_db

    :try_start_b6
    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->remove(Landroid/content/Context;J)V

    invoke-static {p0, p1, p2}, Lmod/netmirror/OfflineThumbnails;->remove(Landroid/content/Context;J)V
    :try_end_bc
    .catchall {:try_start_b6 .. :try_end_bc} :catchall_db

    monitor-exit v0

    return-wide p3

    :catch_be
    move-exception p1

    :try_start_bf
    invoke-static {p0, v1}, Lmod/netmirror/HlsDownloads;->write(Landroid/content/Context;Lorg/json/JSONArray;)V

    throw p1

    :cond_c3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "The episode changed. Reopen Download."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_ca
    throw p0

    :cond_cb
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Unsupported video address"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_ca

    :cond_d3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "This download cannot be replaced now"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    :try_end_da
    .catchall {:try_start_bf .. :try_end_da} :catchall_db

    goto :goto_ca

    .line 20
    :catchall_db
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static start(Landroid/content/Context;J)V
    .registers 13

    .line 14
    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->get(Landroid/content/Context;J)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_7

    return-void

    :cond_7
    const-string v0, "url"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lmod/netmirror/SourceCooldown;->allow(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    const-string v5, "bytes"

    const-string v6, "total"

    const-string v7, "done"

    if-nez v0, :cond_36

    invoke-static {v4}, Lmod/netmirror/DownloadRecovery;->needsChoice(Lorg/json/JSONObject;)Z

    move-result v0

    if-nez v0, :cond_35

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    const-string v4, "paused"

    const-string v5, "Source limit \u00b7 Wait before retrying."

    move-object v1, p0

    move-wide v2, p1

    move v6, v0

    invoke-static/range {v1 .. v9}, Lmod/netmirror/HlsDownloads;->update(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;IIJ)V

    :cond_35
    return-void

    :cond_36
    invoke-static {v4}, Lmod/netmirror/DownloadRecovery;->needsChoice(Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_47

    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_46

    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0, p1, p2}, Lmod/netmirror/DownloadRecovery;->open(Landroid/app/Activity;J)V

    :cond_46
    return-void

    :cond_47
    :try_start_47
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "status"

    const-string v9, "queued"

    invoke-virtual {v0, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v8, "error"

    const-string v9, ""

    invoke-virtual {v0, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {p0, p1, p2, v0}, Lmod/netmirror/HlsDownloads;->patch(Landroid/content/Context;JLorg/json/JSONObject;)V

    new-instance v0, Landroid/content/Intent;

    const-class v8, Lmod/netmirror/HlsDownloadService;

    invoke-direct {v0, p0, v8}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v8, "id"

    invoke-virtual {v0, v8, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    move-result-object v0

    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x1a

    if-lt v8, v9, :cond_76

    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_91

    :cond_76
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_79
    .catch Ljava/lang/Exception; {:try_start_47 .. :try_end_79} :catch_7a

    goto :goto_91

    :catch_7a
    move-exception v0

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    const-string v4, "paused"

    const-string v5, "Open Downloads and tap Resume to continue."

    move-object v1, p0

    move-wide v2, p1

    move v6, v0

    invoke-static/range {v1 .. v9}, Lmod/netmirror/HlsDownloads;->update(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;IIJ)V

    :goto_91
    return-void
.end method

.method static declared-synchronized update(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;IIJ)V
    .registers 12

    const-class v0, Lmod/netmirror/HlsDownloads;

    monitor-enter v0

    .line 10
    :try_start_3
    invoke-static {p1, p2}, Lmod/netmirror/HlsDownloadService;->interruptedJob(J)Z

    move-result v1

    if-eqz v1, :cond_13

    const-string v1, "paused"

    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_3d

    if-nez v1, :cond_13

    monitor-exit v0

    return-void

    .line 11
    :cond_13
    :try_start_13
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "status"

    invoke-virtual {v1, v2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p3

    const-string v1, "error"

    invoke-virtual {p3, v1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p3

    const-string p4, "done"

    invoke-virtual {p3, p4, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p3

    const-string p4, "total"

    invoke-virtual {p3, p4, p6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p3

    const-string p4, "bytes"

    invoke-virtual {p3, p4, p7, p8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p3

    invoke-static {p0, p1, p2, p3}, Lmod/netmirror/HlsDownloads;->patch(Landroid/content/Context;JLorg/json/JSONObject;)V
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_39} :catch_3a
    .catchall {:try_start_13 .. :try_end_39} :catchall_3d

    goto :goto_3b

    :catch_3a
    move-exception p0

    :goto_3b
    monitor-exit v0

    return-void

    .line 9
    :catchall_3d
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized write(Landroid/content/Context;Lorg/json/JSONArray;)V
    .registers 5

    const-class v0, Lmod/netmirror/HlsDownloads;

    monitor-enter v0

    .line 6
    :try_start_3
    const-string v1, "nm-hls-downloads"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "items"

    invoke-virtual {p1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_1d

    monitor-exit v0

    return-void

    .line 6
    :catchall_1d
    move-exception p0

    monitor-exit v0

    throw p0
.end method
