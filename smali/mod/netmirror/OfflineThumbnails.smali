###### Class mod.netmirror.OfflineThumbnails (mod.netmirror.OfflineThumbnails)
.class public final Lmod/netmirror/OfflineThumbnails;
.super Ljava/lang/Object;
.source "OfflineThumbnails.java"


# static fields
.field private static final cache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/Long;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static final decoder:Ljava/util/concurrent/ExecutorService;

.field private static final failed:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final main:Landroid/os/Handler;

.field private static final pending:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final waiting:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/util/List<",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/ImageView;",
            ">;>;>;"
        }
    .end annotation
.end field

.field private static final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 5
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lmod/netmirror/OfflineThumbnails;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lmod/netmirror/OfflineThumbnails;->decoder:Ljava/util/concurrent/ExecutorService;

    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    sput-object v0, Lmod/netmirror/OfflineThumbnails;->pending:Ljava/util/Set;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lmod/netmirror/OfflineThumbnails;->failed:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lmod/netmirror/OfflineThumbnails;->waiting:Ljava/util/Map;

    .line 6
    new-instance v0, Lmod/netmirror/OfflineThumbnails$1;

    const/16 v1, 0x2000

    invoke-direct {v0, v1}, Lmod/netmirror/OfflineThumbnails$1;-><init>(I)V

    sput-object v0, Lmod/netmirror/OfflineThumbnails;->cache:Landroid/util/LruCache;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lmod/netmirror/OfflineThumbnails;->main:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static bind(Landroid/content/Context;JLandroid/widget/ImageView;Z)V
    .registers 9

    .line 10
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    const-string v0, "Video thumbnail"

    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    sget-object v0, Lmod/netmirror/OfflineThumbnails;->cache:Landroid/util/LruCache;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_27

    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    const-string p0, "Downloaded video thumbnail"

    invoke-virtual {p3, p0}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void

    :cond_27
    sget-object v0, Lmod/netmirror/OfflineThumbnails;->waiting:Ljava/util/Map;

    monitor-enter v0

    :try_start_2a
    sget-object v1, Lmod/netmirror/OfflineThumbnails;->waiting:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    new-instance v3, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda5;

    invoke-direct {v3}, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda5;-><init>()V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    new-instance v2, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda6;

    invoke-direct {v2, p3}, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda6;-><init>(Landroid/widget/ImageView;)V

    invoke-interface {v1, v2}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    monitor-exit v0
    :try_end_4c
    .catchall {:try_start_2a .. :try_end_4c} :catchall_90

    if-nez p4, :cond_59

    invoke-static {p0, p1, p2}, Lmod/netmirror/OfflineThumbnails;->file(Landroid/content/Context;J)Ljava/io/File;

    move-result-object p3

    invoke-virtual {p3}, Ljava/io/File;->isFile()Z

    move-result p3

    if-nez p3, :cond_59

    return-void

    :cond_59
    sget-object p3, Lmod/netmirror/OfflineThumbnails;->failed:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-wide/16 v1, 0x0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {p3, v0, v1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Long;

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    cmp-long p3, v0, v2

    if-gtz p3, :cond_8f

    sget-object p3, Lmod/netmirror/OfflineThumbnails;->pending:Ljava/util/Set;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_84

    goto :goto_8f

    .line 11
    :cond_84
    sget-object p3, Lmod/netmirror/OfflineThumbnails;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p1, p2, p4}, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda7;-><init>(Landroid/content/Context;JZ)V

    invoke-interface {p3, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    .line 10
    :cond_8f
    :goto_8f
    return-void

    :catchall_90
    move-exception p0

    :try_start_91
    monitor-exit v0
    :try_end_92
    .catchall {:try_start_91 .. :try_end_92} :catchall_90

    throw p0
.end method

.method private static cachedPoster(Landroid/content/Context;J)Landroid/graphics/Bitmap;
    .registers 20

    .line 15
    move-object/from16 v0, p0

    const-string v1, "seriesId"

    const-string v2, "title"

    const-string v3, "|"

    const-string v4, "poster"

    const-wide/16 v5, -0x1

    cmp-long v5, p1, v5

    const/4 v6, 0x0

    if-gez v5, :cond_19

    :try_start_11
    invoke-static/range {p0 .. p2}, Lmod/netmirror/HlsDownloads;->get(Landroid/content/Context;J)Lorg/json/JSONObject;

    move-result-object v5
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_15} :catch_16

    goto :goto_1a

    :catch_16
    move-exception v0

    goto/16 :goto_11d

    :cond_19
    move-object v5, v6

    :goto_1a
    const-string v7, "id"

    const/4 v8, 0x0

    if-nez v5, :cond_44

    :try_start_1f
    invoke-static/range {p0 .. p0}, Lmod/netmirror/OfflineDownloads;->entries(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v9

    move v10, v8

    :goto_24
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v10, v11, :cond_44

    invoke-virtual {v9, v10}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    if-eqz v11, :cond_41

    invoke-virtual {v9, v10}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    invoke-virtual {v11, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v11

    cmp-long v11, v11, p1

    if-nez v11, :cond_41

    invoke-virtual {v9, v10}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    goto :goto_44

    :cond_41
    add-int/lit8 v10, v10, 0x1

    goto :goto_24

    :cond_44
    :goto_44
    if-nez v5, :cond_47

    return-object v6

    :cond_47
    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_117

    const-string v10, "provider"

    invoke-virtual {v5, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "episodeKey"

    invoke-virtual {v5, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    const/16 v13, 0x7c

    if-eqz v12, :cond_70

    invoke-virtual {v11, v13}, Ljava/lang/String;->indexOf(I)I

    move-result v12

    add-int/lit8 v12, v12, 0x1

    invoke-virtual {v11, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    goto :goto_72

    :cond_70
    const-string v12, ""

    :goto_72
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_86

    invoke-virtual {v11, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_86

    invoke-virtual {v11, v13}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    invoke-virtual {v11, v8, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    :cond_86
    invoke-static {v10}, Lmod/netmirror/FriendlyPreferences;->service(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_8d

    return-object v6

    :cond_8d
    invoke-static {v0, v10}, Lmod/netmirror/HomeCache;->snapshot(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v10, "rows"

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_117

    move v10, v8

    :goto_9a
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v10, v11, :cond_117

    invoke-virtual {v3, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    const-string v13, "cards"

    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    if-nez v11, :cond_ad

    :cond_ac
    goto :goto_112

    :cond_ad
    move v13, v8

    :goto_ae
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v13, v14, :cond_10b

    invoke-virtual {v11, v13}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    invoke-virtual {v14, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-nez v16, :cond_cc

    invoke-virtual {v14, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_100

    :cond_cc
    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_e4

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v14, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_100

    :cond_e4
    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_106

    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v15, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_100

    const-string v6, "seriesTitle"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v15, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_106

    :cond_100
    invoke-virtual {v14, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object v9, v6

    goto :goto_10b

    :cond_106
    add-int/lit8 v13, v13, 0x1

    const/4 v6, 0x0

    const/4 v8, 0x0

    goto :goto_ae

    :cond_10b
    :goto_10b
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_ac

    goto :goto_117

    :goto_112
    add-int/lit8 v10, v10, 0x1

    const/4 v6, 0x0

    const/4 v8, 0x0

    goto :goto_9a

    :cond_117
    :goto_117
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_11f

    :cond_11d
    :goto_11d
    const/4 v1, 0x0

    return-object v1

    :cond_11f
    const/4 v1, 0x0

    invoke-static {v0, v9}, Lmod/netmirror/HomeCache;->image(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_12b

    return-object v1

    :cond_12b
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {v0}, Lmod/netmirror/OfflineThumbnails;->useful(Landroid/graphics/Bitmap;)Z

    move-result v1

    if-eqz v1, :cond_13a

    return-object v0

    :cond_13a
    if-eqz v0, :cond_11d

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_13f
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_13f} :catch_16

    goto :goto_11d
.end method

.method private static copyTransport(Ljava/io/File;Ljava/io/OutputStream;)J
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 16
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 p0, 0x10000

    :try_start_7
    new-array v1, p0, [B

    const/4 v2, 0x0

    move v3, v2

    :goto_b
    if-ge v3, p0, :cond_17

    sub-int v4, p0, v3

    invoke-virtual {v0, v1, v3, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    if-lez v4, :cond_17

    add-int/2addr v3, v4

    goto :goto_b

    :cond_17
    move v4, v2

    :goto_18
    add-int/lit16 v5, v4, 0x2f0

    if-ge v5, v3, :cond_37

    move v5, v2

    :goto_1d
    const/4 v6, 0x5

    if-ge v5, v6, :cond_30

    mul-int/lit16 v6, v5, 0xbc

    add-int/2addr v6, v4

    aget-byte v6, v1, v6

    and-int/lit16 v6, v6, 0xff

    const/16 v7, 0x47

    if-eq v6, v7, :cond_2d

    move v5, v2

    goto :goto_31

    :cond_2d
    add-int/lit8 v5, v5, 0x1

    goto :goto_1d

    :cond_30
    const/4 v5, 0x1

    :goto_31
    if-eqz v5, :cond_34

    goto :goto_38

    :cond_34
    add-int/lit8 v4, v4, 0x1

    goto :goto_18

    :cond_37
    move v4, v2

    :goto_38
    sub-int/2addr v3, v4

    invoke-virtual {p1, v1, v4, v3}, Ljava/io/OutputStream;->write([BII)V

    int-to-long v3, v3

    new-array p0, p0, [B

    :goto_3f
    invoke-virtual {v0, p0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v5, -0x1

    if-eq v1, v5, :cond_4c

    invoke-virtual {p1, p0, v2, v1}, Ljava/io/OutputStream;->write([BII)V
    :try_end_49
    .catchall {:try_start_7 .. :try_end_49} :catchall_50

    int-to-long v5, v1

    add-long/2addr v3, v5

    goto :goto_3f

    :cond_4c
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-wide v3

    :catchall_50
    move-exception p0

    :try_start_51
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_54
    .catchall {:try_start_51 .. :try_end_54} :catchall_55

    goto :goto_59

    :catchall_55
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_59
    throw p0
.end method

.method private static create(Landroid/content/Context;J)Landroid/graphics/Bitmap;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 17
    const-wide/16 v0, -0x1

    cmp-long v0, p1, v0

    const/4 v1, 0x0

    if-ltz v0, :cond_34

    new-instance v0, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v0}, Landroid/media/MediaMetadataRetriever;-><init>()V

    :try_start_c
    const-string v2, "download"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/DownloadManager;

    invoke-virtual {v2, p1, p2}, Landroid/app/DownloadManager;->getUriForDownloadedFile(J)Landroid/net/Uri;

    move-result-object p1
    :try_end_18
    .catchall {:try_start_c .. :try_end_18} :catchall_2d

    if-nez p1, :cond_20

    :try_start_1a
    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1d} :catch_1e

    goto :goto_1f

    :catch_1e
    move-exception p0

    :goto_1f
    return-object v1

    :cond_20
    :try_start_20
    invoke-virtual {v0, p0, p1}, Landroid/media/MediaMetadataRetriever;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    invoke-static {v0}, Lmod/netmirror/OfflineThumbnails;->frame(Landroid/media/MediaMetadataRetriever;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_27
    .catchall {:try_start_20 .. :try_end_27} :catchall_2d

    :try_start_27
    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_2a} :catch_2b

    goto :goto_2c

    :catch_2b
    move-exception p1

    :goto_2c
    return-object p0

    :catchall_2d
    move-exception p0

    :try_start_2e
    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_31} :catch_32

    goto :goto_33

    :catch_32
    move-exception p1

    :goto_33
    throw p0

    :cond_34
    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->get(Landroid/content/Context;J)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_3b

    return-object v1

    :cond_3b
    const-string v2, "hls"

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_4d

    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->mediaFile(Landroid/content/Context;J)Ljava/io/File;

    move-result-object p0

    invoke-static {p0}, Lmod/netmirror/OfflineThumbnails;->read(Ljava/io/File;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_4d
    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->directory(Landroid/content/Context;J)Ljava/io/File;

    move-result-object p1

    const-string p2, ".ts"

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v0, "drt-thumb-"

    invoke-static {v0, p2, p0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    :try_start_5d
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_62
    .catchall {:try_start_5d .. :try_end_62} :catchall_102

    const/4 v0, 0x0

    const-wide/16 v2, 0x0

    move v4, v0

    :goto_66
    const-wide/32 v5, 0x2000000

    const-string v7, "v%05d.seg"

    const/16 v8, 0xc

    if-ge v4, v8, :cond_a4

    :try_start_6f
    new-instance v8, Ljava/io/File;

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v9, v7, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, p1, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v9

    if-eqz v9, :cond_a4

    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v9

    add-long/2addr v9, v2

    cmp-long v9, v9, v5

    if-lez v9, :cond_92

    goto :goto_a4

    :cond_92
    invoke-static {v8, p2}, Lmod/netmirror/OfflineThumbnails;->copyTransport(Ljava/io/File;Ljava/io/OutputStream;)J

    move-result-wide v5
    :try_end_96
    .catchall {:try_start_6f .. :try_end_96} :catchall_9a

    add-long/2addr v2, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_66

    :catchall_9a
    move-exception p1

    :try_start_9b
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V
    :try_end_9e
    .catchall {:try_start_9b .. :try_end_9e} :catchall_9f

    goto :goto_a3

    :catchall_9f
    move-exception p2

    :try_start_a0
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_a3
    throw p1

    :cond_a4
    :goto_a4
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V

    invoke-static {p0}, Lmod/netmirror/OfflineThumbnails;->read(Ljava/io/File;)Landroid/graphics/Bitmap;

    move-result-object p2
    :try_end_ab
    .catchall {:try_start_a0 .. :try_end_ab} :catchall_102

    if-eqz p2, :cond_b1

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-object p2

    :cond_b1
    const/4 p2, 0x7

    :try_start_b2
    new-array v2, p2, [I

    fill-array-data v2, :array_108

    :goto_b7
    if-ge v0, p2, :cond_fe

    aget v3, v2, v0

    new-instance v4, Ljava/io/File;

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v8, v7, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_fb

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v8

    cmp-long v3, v8, v5

    if-gtz v3, :cond_fb

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_e1
    .catchall {:try_start_b2 .. :try_end_e1} :catchall_102

    :try_start_e1
    invoke-static {v4, v3}, Lmod/netmirror/OfflineThumbnails;->copyTransport(Ljava/io/File;Ljava/io/OutputStream;)J
    :try_end_e4
    .catchall {:try_start_e1 .. :try_end_e4} :catchall_f1

    :try_start_e4
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    invoke-static {p0}, Lmod/netmirror/OfflineThumbnails;->read(Ljava/io/File;)Landroid/graphics/Bitmap;

    move-result-object v3
    :try_end_eb
    .catchall {:try_start_e4 .. :try_end_eb} :catchall_102

    if-eqz v3, :cond_fb

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-object v3

    :catchall_f1
    move-exception p1

    :try_start_f2
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_f5
    .catchall {:try_start_f2 .. :try_end_f5} :catchall_f6

    goto :goto_a3

    :catchall_f6
    move-exception p2

    :try_start_f7
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
    :try_end_fa
    .catchall {:try_start_f7 .. :try_end_fa} :catchall_102

    goto :goto_a3

    :cond_fb
    add-int/lit8 v0, v0, 0x1

    goto :goto_b7

    :cond_fe
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-object v1

    :catchall_102
    move-exception p1

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    throw p1

    nop

    :array_108
    .array-data 4
        0xc
        0x18
        0x24
        0x1
        0x3
        0x5
        0x0
    .end array-data
.end method

.method private static deliver(JLandroid/graphics/Bitmap;)V
    .registers 7

    .line 12
    sget-object v0, Lmod/netmirror/OfflineThumbnails;->pending:Ljava/util/Set;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    sget-object v0, Lmod/netmirror/OfflineThumbnails;->waiting:Ljava/util/Map;

    monitor-enter v0

    :try_start_c
    sget-object v1, Lmod/netmirror/OfflineThumbnails;->waiting:Ljava/util/Map;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_c .. :try_end_19} :catchall_52

    if-eqz v1, :cond_51

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1f
    :goto_1f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_51

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    if-eqz v1, :cond_1f

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Long;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f

    if-eqz p2, :cond_46

    invoke-virtual {v1, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_46
    if-eqz p2, :cond_4b

    const-string v2, "Downloaded video thumbnail"

    goto :goto_4d

    :cond_4b
    const-string v2, "Thumbnail unavailable"

    :goto_4d
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_1f

    :cond_51
    return-void

    :catchall_52
    move-exception p0

    :try_start_53
    monitor-exit v0
    :try_end_54
    .catchall {:try_start_53 .. :try_end_54} :catchall_52

    throw p0
.end method

.method static file(Landroid/content/Context;J)Ljava/io/File;
    .registers 5

    .line 7
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "offline-thumbnails-v2"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    new-instance p0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ".jpg"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p0
.end method

.method private static frame(Landroid/media/MediaMetadataRetriever;)Landroid/graphics/Bitmap;
    .registers 10

    .line 13
    const/16 v0, 0x8

    new-array v1, v0, [J

    fill-array-data v1, :array_36

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v0, :cond_33

    aget-wide v4, v1, v2

    :try_start_c
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1b

    if-lt v3, v6, :cond_1d

    const/16 v7, 0x180

    const/16 v8, 0xd8

    const/4 v6, 0x2

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Landroid/media/MediaMetadataRetriever;->getScaledFrameAtTime(JIII)Landroid/graphics/Bitmap;

    move-result-object v3

    goto :goto_22

    :cond_1d
    const/4 v3, 0x2

    invoke-virtual {p0, v4, v5, v3}, Landroid/media/MediaMetadataRetriever;->getFrameAtTime(JI)Landroid/graphics/Bitmap;

    move-result-object v3

    :goto_22
    invoke-static {v3}, Lmod/netmirror/OfflineThumbnails;->useful(Landroid/graphics/Bitmap;)Z

    move-result v4

    if-eqz v4, :cond_29

    return-object v3

    :cond_29
    if-eqz v3, :cond_30

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_2e} :catch_2f

    goto :goto_30

    :catch_2f
    move-exception v3

    :cond_30
    :goto_30
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_33
    const/4 p0, 0x0

    return-object p0

    nop

    :array_36
    .array-data 8
        0x4c4b40
        0xb71b00
        0x1c9c380
        0x3938700
        0x7270e00
        -0x1
        0x1e8480
        0x0
    .end array-data
.end method

.method static synthetic lambda$bind$0(Ljava/lang/Long;)Ljava/util/List;
    .registers 1

    .line 10
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$bind$1(Landroid/widget/ImageView;Ljava/lang/ref/WeakReference;)Z
    .registers 3

    .line 10
    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_f

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    if-ne p1, p0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 p0, 0x1

    :goto_10
    return p0
.end method

.method static synthetic lambda$bind$2(Landroid/content/Context;JLjava/util/concurrent/atomic/AtomicBoolean;)Landroid/graphics/Bitmap;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 11
    invoke-static {p0, p1, p2}, Lmod/netmirror/OfflineThumbnails;->create(Landroid/content/Context;J)Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_10

    if-eqz p0, :cond_10

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    const/4 p0, 0x0

    :cond_10
    return-object p0
.end method

.method static synthetic lambda$bind$3(JLandroid/graphics/Bitmap;)V
    .registers 3

    .line 11
    invoke-static {p0, p1, p2}, Lmod/netmirror/OfflineThumbnails;->deliver(JLandroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic lambda$bind$4(Landroid/content/Context;JLandroid/graphics/Bitmap;)V
    .registers 6

    .line 11
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-static {p0, p1, p2}, Lmod/netmirror/OfflineThumbnails;->file(Landroid/content/Context;J)Ljava/io/File;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_1e

    :try_start_9
    sget-object p0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v1, 0x54

    invoke-virtual {p3, p0, v1, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_10
    .catchall {:try_start_9 .. :try_end_10} :catchall_14

    :try_start_10
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_13} :catch_1e

    goto :goto_1f

    :catchall_14
    move-exception p0

    :try_start_15
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_18
    .catchall {:try_start_15 .. :try_end_18} :catchall_19

    goto :goto_1d

    :catchall_19
    move-exception v0

    :try_start_1a
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1d
    throw p0
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1e} :catch_1e

    :catch_1e
    move-exception p0

    :goto_1f
    sget-object p0, Lmod/netmirror/OfflineThumbnails;->cache:Landroid/util/LruCache;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, v0, p3}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lmod/netmirror/OfflineThumbnails;->failed:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lmod/netmirror/OfflineThumbnails;->main:Landroid/os/Handler;

    new-instance v0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1, p2, p3}, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda2;-><init>(JLandroid/graphics/Bitmap;)V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$bind$5(JLandroid/content/Context;Landroid/graphics/Bitmap;)V
    .registers 6

    .line 11
    if-nez p3, :cond_7

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Lmod/netmirror/OfflineThumbnails;->deliver(JLandroid/graphics/Bitmap;)V

    return-void

    :cond_7
    sget-object v0, Lmod/netmirror/OfflineThumbnails;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda0;

    invoke-direct {v1, p2, p0, p1, p3}, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;JLandroid/graphics/Bitmap;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$bind$6(Landroid/graphics/Bitmap;JZLandroid/content/Context;)V
    .registers 10

    .line 11
    if-eqz p0, :cond_6

    invoke-static {p1, p2, p0}, Lmod/netmirror/OfflineThumbnails;->deliver(JLandroid/graphics/Bitmap;)V

    return-void

    :cond_6
    sget-object p0, Lmod/netmirror/OfflineThumbnails;->waiting:Ljava/util/Map;

    monitor-enter p0

    :try_start_9
    sget-object v0, Lmod/netmirror/OfflineThumbnails;->waiting:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_45

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_45

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    if-eqz v2, :cond_1c

    invoke-virtual {v2}, Landroid/widget/ImageView;->isAttachedToWindow()Z

    move-result v3

    if-eqz v3, :cond_1c

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Long;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1c

    goto :goto_46

    :cond_45
    move-object v2, v1

    :goto_46
    monitor-exit p0
    :try_end_47
    .catchall {:try_start_9 .. :try_end_47} :catchall_58

    if-eqz p3, :cond_54

    if-eqz v2, :cond_54

    new-instance p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda1;

    invoke-direct {p0, p1, p2, p4}, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda1;-><init>(JLandroid/content/Context;)V

    invoke-static {p4, p1, p2, v2, p0}, Lmod/netmirror/ThumbnailFrame;->create(Landroid/content/Context;JLandroid/widget/ImageView;Ljava/util/function/Consumer;)V

    goto :goto_57

    :cond_54
    invoke-static {p1, p2, v1}, Lmod/netmirror/OfflineThumbnails;->deliver(JLandroid/graphics/Bitmap;)V

    :goto_57
    return-void

    :catchall_58
    move-exception p1

    :try_start_59
    monitor-exit p0
    :try_end_5a
    .catchall {:try_start_59 .. :try_end_5a} :catchall_58

    throw p1
.end method

.method static synthetic lambda$bind$7(Landroid/content/Context;JZ)V
    .registers 15

    .line 11
    const-wide/32 v0, 0xea60

    const/4 v2, 0x0

    :try_start_4
    invoke-static {p0, p1, p2}, Lmod/netmirror/OfflineThumbnails;->file(Landroid/content/Context;J)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_2b

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_16} :catch_c3
    .catchall {:try_start_4 .. :try_end_16} :catchall_c1

    :try_start_16
    invoke-static {v4}, Lmod/netmirror/OfflineThumbnails;->useful(Landroid/graphics/Bitmap;)Z

    move-result v5

    if-nez v5, :cond_25

    if-eqz v4, :cond_21

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_21} :catch_27
    .catchall {:try_start_16 .. :try_end_21} :catchall_c1

    :cond_21
    :try_start_21
    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_24} :catch_c3
    .catchall {:try_start_21 .. :try_end_24} :catchall_c1

    goto :goto_2b

    :cond_25
    move-object v2, v4

    goto :goto_2b

    :catch_27
    move-exception v2

    move-object v2, v4

    goto/16 :goto_c4

    :cond_2b
    :goto_2b
    if-nez v2, :cond_55

    if-eqz p3, :cond_55

    :try_start_2f
    new-instance v4, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sget-object v5, Lmod/netmirror/OfflineThumbnails;->decoder:Ljava/util/concurrent/ExecutorService;

    new-instance v6, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda3;

    invoke-direct {v6, p0, p1, p2, v4}, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda3;-><init>(Landroid/content/Context;JLjava/util/concurrent/atomic/AtomicBoolean;)V

    invoke-interface {v5, v6}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v5
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_3f} :catch_54
    .catchall {:try_start_2f .. :try_end_3f} :catchall_c1

    :try_start_3f
    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v7, 0x8

    invoke-interface {v5, v7, v8, v6}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Bitmap;
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_49} :catch_4b
    .catchall {:try_start_3f .. :try_end_49} :catchall_c1

    move-object v2, v6

    goto :goto_55

    :catch_4b
    move-exception v6

    const/4 v6, 0x1

    :try_start_4d
    invoke-virtual {v4, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-interface {v5, v6}, Ljava/util/concurrent/Future;->cancel(Z)Z
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_53} :catch_54
    .catchall {:try_start_4d .. :try_end_53} :catchall_c1

    goto :goto_55

    :catch_54
    move-exception v4

    :cond_55
    :goto_55
    if-nez v2, :cond_5b

    :try_start_57
    invoke-static {p0, p1, p2}, Lmod/netmirror/OfflineThumbnails;->cachedPoster(Landroid/content/Context;J)Landroid/graphics/Bitmap;

    move-result-object v2

    :cond_5b
    if-eqz v2, :cond_ae

    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".part"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_7e
    .catch Ljava/lang/Exception; {:try_start_57 .. :try_end_7e} :catch_c3
    .catchall {:try_start_57 .. :try_end_7e} :catchall_c1

    :try_start_7e
    sget-object v6, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v7, 0x54

    invoke-virtual {v2, v6, v7, v5}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_85
    .catchall {:try_start_7e .. :try_end_85} :catchall_a4

    :try_start_85
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v4, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_91

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    :cond_91
    sget-object v3, Lmod/netmirror/OfflineThumbnails;->cache:Landroid/util/LruCache;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lmod/netmirror/OfflineThumbnails;->failed:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a3
    .catch Ljava/lang/Exception; {:try_start_85 .. :try_end_a3} :catch_c3
    .catchall {:try_start_85 .. :try_end_a3} :catchall_c1

    goto :goto_d6

    :catchall_a4
    move-exception v3

    :try_start_a5
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_a8
    .catchall {:try_start_a5 .. :try_end_a8} :catchall_a9

    goto :goto_ad

    :catchall_a9
    move-exception v4

    :try_start_aa
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_ad
    throw v3

    :cond_ae
    sget-object v3, Lmod/netmirror/OfflineThumbnails;->failed:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    add-long/2addr v5, v0

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_c0
    .catch Ljava/lang/Exception; {:try_start_aa .. :try_end_c0} :catch_c3
    .catchall {:try_start_aa .. :try_end_c0} :catchall_c1

    goto :goto_d6

    :catchall_c1
    move-exception p0

    goto :goto_e6

    :catch_c3
    move-exception v3

    :goto_c4
    :try_start_c4
    sget-object v3, Lmod/netmirror/OfflineThumbnails;->failed:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    add-long/2addr v5, v0

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v3, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_d6
    .catchall {:try_start_c4 .. :try_end_d6} :catchall_c1

    :goto_d6
    move-object v6, v2

    sget-object v0, Lmod/netmirror/OfflineThumbnails;->main:Landroid/os/Handler;

    new-instance v1, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda4;

    move-object v5, v1

    move-wide v7, p1

    move v9, p3

    move-object v10, p0

    invoke-direct/range {v5 .. v10}, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda4;-><init>(Landroid/graphics/Bitmap;JZLandroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :goto_e6
    throw p0
.end method

.method private static read(Ljava/io/File;)Landroid/graphics/Bitmap;
    .registers 2

    .line 14
    new-instance v0, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v0}, Landroid/media/MediaMetadataRetriever;-><init>()V

    :try_start_5
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    invoke-static {v0}, Lmod/netmirror/OfflineThumbnails;->frame(Landroid/media/MediaMetadataRetriever;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_10} :catch_1d
    .catchall {:try_start_5 .. :try_end_10} :catchall_16

    :try_start_10
    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_13} :catch_14

    goto :goto_15

    :catch_14
    move-exception v0

    :goto_15
    return-object p0

    :catchall_16
    move-exception p0

    :try_start_17
    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_1a} :catch_1b

    goto :goto_1c

    :catch_1b
    move-exception v0

    :goto_1c
    throw p0

    :catch_1d
    move-exception p0

    :try_start_1e
    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_21} :catch_22

    goto :goto_23

    :catch_22
    move-exception p0

    :goto_23
    const/4 p0, 0x0

    return-object p0
.end method

.method static remove(Landroid/content/Context;J)V
    .registers 6

    .line 8
    invoke-static {p0, p1, p2}, Lmod/netmirror/OfflineThumbnails;->file(Landroid/content/Context;J)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v2, "offline-thumbnails"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, ".jpg"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    sget-object p0, Lmod/netmirror/OfflineThumbnails;->cache:Landroid/util/LruCache;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lmod/netmirror/OfflineThumbnails;->failed:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lmod/netmirror/OfflineThumbnails;->waiting:Ljava/util/Map;

    monitor-enter p0

    :try_start_42
    sget-object v0, Lmod/netmirror/OfflineThumbnails;->waiting:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit p0

    return-void

    :catchall_4d
    move-exception p1

    monitor-exit p0
    :try_end_4f
    .catchall {:try_start_42 .. :try_end_4f} :catchall_4d

    throw p1
.end method

.method static useful(Landroid/graphics/Bitmap;)Z
    .registers 13

    .line 9
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    const-wide/16 v1, 0x0

    move v3, v0

    move v4, v3

    :goto_8
    const/16 v5, 0x9

    const/4 v6, 0x1

    if-ge v3, v5, :cond_56

    move v7, v0

    :goto_e
    const/16 v8, 0x10

    if-ge v7, v8, :cond_53

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    sub-int/2addr v9, v6

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    mul-int/2addr v10, v7

    div-int/2addr v10, v8

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    sub-int/2addr v9, v6

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    mul-int/2addr v10, v3

    div-int/2addr v10, v5

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-virtual {p0, v8, v9}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v8

    invoke-static {v8}, Landroid/graphics/Color;->red(I)I

    move-result v9

    mul-int/lit8 v9, v9, 0x3

    invoke-static {v8}, Landroid/graphics/Color;->green(I)I

    move-result v10

    mul-int/lit8 v10, v10, 0x6

    add-int/2addr v9, v10

    invoke-static {v8}, Landroid/graphics/Color;->blue(I)I

    move-result v8

    add-int/2addr v9, v8

    div-int/lit8 v9, v9, 0xa

    int-to-long v10, v9

    add-long/2addr v1, v10

    const/16 v8, 0x18

    if-le v9, v8, :cond_50

    add-int/lit8 v4, v4, 0x1

    :cond_50
    add-int/lit8 v7, v7, 0x1

    goto :goto_e

    :cond_53
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_56
    const-wide/16 v7, 0x90

    div-long/2addr v1, v7

    const-wide/16 v7, 0xc

    cmp-long p0, v1, v7

    if-lez p0, :cond_63

    const/4 p0, 0x5

    if-le v4, p0, :cond_63

    move v0, v6

    :cond_63
    return v0
.end method

###### Class mod.netmirror.OfflineThumbnails.AnonymousClass1 (mod.netmirror.OfflineThumbnails$1)
.class Lmod/netmirror/OfflineThumbnails$1;
.super Landroid/util/LruCache;
.source "OfflineThumbnails.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/OfflineThumbnails;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/LruCache<",
        "Ljava/lang/Long;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(I)V
    .registers 2

    .line 6
    invoke-direct {p0, p1}, Landroid/util/LruCache;-><init>(I)V

    return-void
.end method


# virtual methods
.method protected sizeOf(Ljava/lang/Long;Landroid/graphics/Bitmap;)I
    .registers 3

    .line 6
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getByteCount()I

    move-result p1

    div-int/lit16 p1, p1, 0x400

    const/4 p2, 0x1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method protected bridge synthetic sizeOf(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 6
    check-cast p1, Ljava/lang/Long;

    check-cast p2, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1, p2}, Lmod/netmirror/OfflineThumbnails$1;->sizeOf(Ljava/lang/Long;Landroid/graphics/Bitmap;)I

    move-result p1

    return p1
.end method

###### Class mod.netmirror.OfflineThumbnails$$ExternalSyntheticLambda0 (mod.netmirror.OfflineThumbnails$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:J

.field public final synthetic f$2:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;JLandroid/graphics/Bitmap;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iput-wide p2, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda0;->f$1:J

    iput-object p4, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda0;->f$2:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iget-wide v1, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda0;->f$1:J

    iget-object v3, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda0;->f$2:Landroid/graphics/Bitmap;

    invoke-static {v0, v1, v2, v3}, Lmod/netmirror/OfflineThumbnails;->lambda$bind$4(Landroid/content/Context;JLandroid/graphics/Bitmap;)V

    return-void
.end method

###### Class mod.netmirror.OfflineThumbnails$$ExternalSyntheticLambda1 (mod.netmirror.OfflineThumbnails$$ExternalSyntheticLambda1)
.class public final synthetic Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:J

.field public final synthetic f$1:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(JLandroid/content/Context;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda1;->f$0:J

    iput-object p3, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 5

    .line 0
    iget-wide v0, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda1;->f$0:J

    iget-object v2, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    check-cast p1, Landroid/graphics/Bitmap;

    invoke-static {v0, v1, v2, p1}, Lmod/netmirror/OfflineThumbnails;->lambda$bind$5(JLandroid/content/Context;Landroid/graphics/Bitmap;)V

    return-void
.end method

###### Class mod.netmirror.OfflineThumbnails$$ExternalSyntheticLambda2 (mod.netmirror.OfflineThumbnails$$ExternalSyntheticLambda2)
.class public final synthetic Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:J

.field public final synthetic f$1:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(JLandroid/graphics/Bitmap;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda2;->f$0:J

    iput-object p3, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda2;->f$1:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-wide v0, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda2;->f$0:J

    iget-object v2, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda2;->f$1:Landroid/graphics/Bitmap;

    invoke-static {v0, v1, v2}, Lmod/netmirror/OfflineThumbnails;->lambda$bind$3(JLandroid/graphics/Bitmap;)V

    return-void
.end method

###### Class mod.netmirror.OfflineThumbnails$$ExternalSyntheticLambda3 (mod.netmirror.OfflineThumbnails$$ExternalSyntheticLambda3)
.class public final synthetic Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:J

.field public final synthetic f$2:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;JLjava/util/concurrent/atomic/AtomicBoolean;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda3;->f$0:Landroid/content/Context;

    iput-wide p2, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda3;->f$1:J

    iput-object p4, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda3;->f$2:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda3;->f$0:Landroid/content/Context;

    iget-wide v1, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda3;->f$1:J

    iget-object v3, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda3;->f$2:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-static {v0, v1, v2, v3}, Lmod/netmirror/OfflineThumbnails;->lambda$bind$2(Landroid/content/Context;JLjava/util/concurrent/atomic/AtomicBoolean;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

###### Class mod.netmirror.OfflineThumbnails$$ExternalSyntheticLambda4 (mod.netmirror.OfflineThumbnails$$ExternalSyntheticLambda4)
.class public final synthetic Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/graphics/Bitmap;

.field public final synthetic f$1:J

.field public final synthetic f$2:Z

.field public final synthetic f$3:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/graphics/Bitmap;JZLandroid/content/Context;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda4;->f$0:Landroid/graphics/Bitmap;

    iput-wide p2, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda4;->f$1:J

    iput-boolean p4, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda4;->f$2:Z

    iput-object p5, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda4;->f$3:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda4;->f$0:Landroid/graphics/Bitmap;

    iget-wide v1, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda4;->f$1:J

    iget-boolean v3, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda4;->f$2:Z

    iget-object v4, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda4;->f$3:Landroid/content/Context;

    invoke-static {v0, v1, v2, v3, v4}, Lmod/netmirror/OfflineThumbnails;->lambda$bind$6(Landroid/graphics/Bitmap;JZLandroid/content/Context;)V

    return-void
.end method

###### Class mod.netmirror.OfflineThumbnails$$ExternalSyntheticLambda5 (mod.netmirror.OfflineThumbnails$$ExternalSyntheticLambda5)
.class public final synthetic Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda5;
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
    check-cast p1, Ljava/lang/Long;

    invoke-static {p1}, Lmod/netmirror/OfflineThumbnails;->lambda$bind$0(Ljava/lang/Long;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

###### Class mod.netmirror.OfflineThumbnails$$ExternalSyntheticLambda6 (mod.netmirror.OfflineThumbnails$$ExternalSyntheticLambda6)
.class public final synthetic Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Landroid/widget/ImageView;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/ImageView;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda6;->f$0:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda6;->f$0:Landroid/widget/ImageView;

    check-cast p1, Ljava/lang/ref/WeakReference;

    invoke-static {v0, p1}, Lmod/netmirror/OfflineThumbnails;->lambda$bind$1(Landroid/widget/ImageView;Ljava/lang/ref/WeakReference;)Z

    move-result p1

    return p1
.end method

###### Class mod.netmirror.OfflineThumbnails$$ExternalSyntheticLambda7 (mod.netmirror.OfflineThumbnails$$ExternalSyntheticLambda7)
.class public final synthetic Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:J

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;JZ)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda7;->f$0:Landroid/content/Context;

    iput-wide p2, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda7;->f$1:J

    iput-boolean p4, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda7;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda7;->f$0:Landroid/content/Context;

    iget-wide v1, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda7;->f$1:J

    iget-boolean v3, p0, Lmod/netmirror/OfflineThumbnails$$ExternalSyntheticLambda7;->f$2:Z

    invoke-static {v0, v1, v2, v3}, Lmod/netmirror/OfflineThumbnails;->lambda$bind$7(Landroid/content/Context;JZ)V

    return-void
.end method
