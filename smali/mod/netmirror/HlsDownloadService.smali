###### Class mod.netmirror.HlsDownloadService (mod.netmirror.HlsDownloadService)
.class public final Lmod/netmirror/HlsDownloadService;
.super Landroid/app/Service;
.source "HlsDownloadService.java"


# static fields
.field private static final NOTE:I = 0x12dc

.field private static final active:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final cancelled:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private volatile currentJob:J

.field private lastNote:J

.field private final main:Landroid/os/Handler;

.field private manifestAddress:Ljava/lang/String;

.field private running:Z

.field private final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 11
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    sput-object v0, Lmod/netmirror/HlsDownloadService;->active:Ljava/util/Set;

    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    sput-object v0, Lmod/netmirror/HlsDownloadService;->cancelled:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 9
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 11
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lmod/netmirror/HlsDownloadService;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lmod/netmirror/HlsDownloadService;->main:Landroid/os/Handler;

    return-void
.end method

.method static active(J)Z
    .registers 3

    .line 13
    sget-object v0, Lmod/netmirror/HlsDownloadService;->active:Ljava/util/Set;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static atomic(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".part"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    :try_start_22
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_2b
    .catchall {:try_start_22 .. :try_end_2b} :catchall_3d

    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_35

    return-void

    :cond_35
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Could not save video playlist"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_3d
    move-exception p1

    :try_start_3e
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_42

    goto :goto_46

    :catchall_42
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_46
    throw p1
.end method

.method static cancel(J)V
    .registers 4

    .line 13
    sget-object v0, Lmod/netmirror/HlsDownloadService;->active:Ljava/util/Set;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    sget-object v0, Lmod/netmirror/HlsDownloadService;->cancelled:Ljava/util/Set;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_15
    return-void
.end method

.method private check(J)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    sget-object v0, Lmod/netmirror/HlsDownloadService;->cancelled:Ljava/util/Set;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_1d

    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->get(Landroid/content/Context;J)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_1d

    return-void

    :cond_1d
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Download cancelled"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static claim(J)V
    .registers 4

    .line 13
    sget-object v0, Lmod/netmirror/HlsDownloadService;->active:Ljava/util/Set;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v0, Lmod/netmirror/HlsDownloadService;->cancelled:Ljava/util/Set;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method private connection(Ljava/lang/String;Lorg/json/JSONObject;JJ)Ljava/net/HttpURLConnection;
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-wide/from16 v2, p3

    const/4 v4, 0x0

    move-object/from16 v5, p1

    move v6, v4

    :goto_a
    const/4 v7, 0x5

    if-ge v6, v7, :cond_135

    invoke-static {v5}, Lmod/netmirror/HlsManifest;->remote(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_12d

    invoke-static {v0, v5}, Lmod/netmirror/SourceCooldown;->check(Landroid/content/Context;Ljava/lang/String;)V

    new-instance v7, Ljava/net/URL;

    invoke-direct {v7, v5}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v7

    check-cast v7, Ljava/net/HttpURLConnection;

    invoke-virtual {v7, v4}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v8, 0x4e20

    invoke-virtual {v7, v8}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v8, 0x7530

    invoke-virtual {v7, v8}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v8, "agent"

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "User-Agent"

    invoke-virtual {v7, v9, v8}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v8, "referer"

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "Referer"

    invoke-virtual {v7, v9, v8}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v8, "Accept-Encoding"

    const-string v9, "identity"

    invoke-virtual {v7, v8, v9}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v8

    invoke-virtual {v8, v5}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_5a

    const-string v9, "Cookie"

    invoke-virtual {v7, v9, v8}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5a
    const-wide/16 v8, 0x0

    cmp-long v10, p5, v8

    if-gtz v10, :cond_64

    cmp-long v11, v2, v8

    if-lez v11, :cond_94

    :cond_64
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "bytes="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "-"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    if-lez v10, :cond_85

    add-long v12, v2, p5

    const-wide/16 v14, 0x1

    sub-long/2addr v12, v14

    invoke-static {v12, v13}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v10

    goto :goto_87

    :cond_85
    const-string v10, ""

    :goto_87
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v11, "Range"

    invoke-virtual {v7, v11, v10}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_94
    cmp-long v8, v2, v8

    if-lez v8, :cond_ad

    const-string v8, "resumeValidator"

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_ad

    const-string v9, "If-Range"

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v9, v8}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_ad
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v8

    const/16 v9, 0x12c

    if-lt v8, v9, :cond_de

    const/16 v9, 0x190

    if-ge v8, v9, :cond_de

    const-string v8, "Location"

    invoke-virtual {v7, v8}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    if-eqz v8, :cond_d6

    new-instance v7, Ljava/net/URL;

    new-instance v9, Ljava/net/URL;

    invoke-direct {v9, v5}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v7, v9, v8}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v5

    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_a

    :cond_d6
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Download redirected without an address"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_de
    const/16 v2, 0x1ad

    if-eq v8, v2, :cond_10e

    const/16 v1, 0xc8

    if-eq v8, v1, :cond_10d

    const/16 v1, 0xce

    if-ne v8, v1, :cond_eb

    goto :goto_10d

    :cond_eb
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Video server returned "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ". Reopen the episode and try again."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_10d
    :goto_10d
    return-object v7

    :cond_10e
    const-string v2, "Retry-After"

    invoke-virtual {v7, v2}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v5, v3}, Lmod/netmirror/SourceCooldown;->limit(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "url"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v2}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lmod/netmirror/SourceCooldown;->limit(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    new-instance v1, Lmod/netmirror/SourceCooldown$Waiting;

    invoke-direct {v1}, Lmod/netmirror/SourceCooldown$Waiting;-><init>()V

    throw v1

    :cond_12d
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Unsupported video address"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_135
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Too many video redirects"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private direct(JLorg/json/JSONObject;Ljava/io/File;)V
    .registers 33
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 47
    move-object/from16 v10, p0

    move-object/from16 v0, p3

    invoke-static/range {p0 .. p2}, Lmod/netmirror/HlsDownloads;->mediaFile(Landroid/content/Context;J)Ljava/io/File;

    move-result-object v11

    new-instance v12, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".part"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v13, p4

    invoke-direct {v12, v13, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v12}, Ljava/io/File;->isFile()Z

    move-result v1

    const-wide/16 v14, 0x0

    if-eqz v1, :cond_33

    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v1

    goto :goto_34

    :cond_33
    move-wide v1, v14

    .line 49
    :goto_34
    cmp-long v3, v1, v14

    const-string v8, "resumeValidator"

    if-lez v3, :cond_49

    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_49

    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    move-wide v6, v14

    goto :goto_4a

    .line 51
    :cond_49
    move-wide v6, v1

    :goto_4a
    const-string v1, "url"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide/16 v16, -0x1

    move-object/from16 v1, p0

    move-object/from16 v3, p3

    move-wide v4, v6

    move-object/from16 v18, v11

    move-object/from16 v19, v12

    move-wide v11, v6

    move-wide/from16 v6, v16

    invoke-direct/range {v1 .. v7}, Lmod/netmirror/HlsDownloadService;->connection(Ljava/lang/String;Lorg/json/JSONObject;JJ)Ljava/net/HttpURLConnection;

    move-result-object v9

    .line 53
    cmp-long v1, v11, v14

    const/4 v7, 0x0

    if-lez v1, :cond_75

    :try_start_67
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xce

    if-ne v1, v2, :cond_75

    const/4 v1, 0x1

    goto :goto_76

    .line 61
    :catchall_71
    move-exception v0

    move-object v15, v9

    goto/16 :goto_229

    .line 53
    :cond_75
    move v1, v7

    :goto_76
    const-string v2, "Content-Range"

    invoke-virtual {v9, v2}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v1, :cond_a8

    if-eqz v2, :cond_a0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "bytes "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a0

    goto :goto_a8

    :cond_a0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid resumed file range"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a8
    :goto_a8
    if-nez v1, :cond_ab

    move-wide v11, v14

    .line 55
    :cond_ab
    const-string v2, "ETag"

    invoke-virtual {v9, v2}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_b9

    const-string v2, "Last-Modified"

    invoke-virtual {v9, v2}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_b9
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    if-nez v2, :cond_c2

    const-string v2, ""

    :cond_c2
    invoke-virtual {v3, v8, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    move-wide/from16 v5, p1

    invoke-static {v10, v5, v6, v2}, Lmod/netmirror/HlsDownloads;->patch(Landroid/content/Context;JLorg/json/JSONObject;)V

    .line 57
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v16

    new-instance v8, Ljava/io/BufferedInputStream;

    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    const/high16 v3, 0x10000

    invoke-direct {v8, v2, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_da
    .catchall {:try_start_67 .. :try_end_da} :catchall_71

    :try_start_da
    new-instance v4, Ljava/io/FileOutputStream;

    move-object/from16 v2, v19

    invoke-direct {v4, v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_e1
    .catchall {:try_start_da .. :try_end_e1} :catchall_219

    if-eqz v1, :cond_e5

    const/4 v1, 0x3

    goto :goto_e6

    :cond_e5
    move v1, v7

    :goto_e6
    :try_start_e6
    invoke-static {v8, v1}, Lmod/netmirror/SourceResponse;->verify(Ljava/io/InputStream;I)V

    new-array v3, v3, [B

    move-wide/from16 v19, v14

    :goto_ed
    invoke-virtual {v8, v3}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v14, -0x1

    if-eq v1, v14, :cond_1b1

    invoke-direct/range {p0 .. p2}, Lmod/netmirror/HlsDownloadService;->check(J)V

    invoke-direct/range {p0 .. p3}, Lmod/netmirror/HlsDownloadService;->wifi(JLorg/json/JSONObject;)V

    invoke-virtual/range {p4 .. p4}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v14

    const-wide/32 v21, 0x1000000

    cmp-long v14, v14, v21

    if-ltz v14, :cond_1a2

    invoke-virtual {v4, v3, v7, v1}, Ljava/io/FileOutputStream;->write([BII)V

    int-to-long v14, v1

    add-long v19, v19, v14

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14
    :try_end_10f
    .catchall {:try_start_e6 .. :try_end_10f} :catchall_206

    move-object/from16 v22, v8

    :try_start_111
    iget-wide v7, v10, Lmod/netmirror/HlsDownloadService;->lastNote:J

    sub-long/2addr v14, v7

    const-wide/16 v7, 0x3e8

    cmp-long v1, v14, v7

    if-lez v1, :cond_183

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iput-wide v7, v10, Lmod/netmirror/HlsDownloadService;->lastNote:J
    :try_end_120
    .catchall {:try_start_111 .. :try_end_120} :catchall_19d

    const-wide/16 v7, 0x0

    cmp-long v1, v16, v7

    if-lez v1, :cond_13e

    add-long v7, v11, v19

    const-wide/16 v14, 0x64

    mul-long/2addr v7, v14

    add-long v14, v11, v16

    :try_start_12d
    div-long/2addr v7, v14

    const-wide/16 v14, 0x63

    invoke-static {v14, v15, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7
    :try_end_134
    .catchall {:try_start_12d .. :try_end_134} :catchall_137

    long-to-int v1, v7

    move v14, v1

    goto :goto_13f

    :catchall_137
    move-exception v0

    move-object v1, v0

    move-object/from16 v27, v4

    move-object v15, v9

    goto/16 :goto_20d

    :cond_13e
    const/4 v14, 0x0

    :goto_13f
    :try_start_13f
    const-string v7, "downloading"

    const-string v8, ""
    :try_end_143
    .catchall {:try_start_13f .. :try_end_143} :catchall_19d

    add-long v23, v11, v19

    const/16 v15, 0x64

    move-object/from16 v1, p0

    move-object/from16 v25, v2

    move-object/from16 v26, v3

    move-wide/from16 v2, p1

    move-object/from16 v27, v4

    move-object v4, v7

    move-object v5, v8

    move v6, v14

    const/16 v21, 0x0

    move v7, v15

    move-object v15, v9

    move-wide/from16 v8, v23

    :try_start_15a
    invoke-static/range {v1 .. v9}, Lmod/netmirror/HlsDownloads;->update(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;IIJ)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "% \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-wide/32 v2, 0x100000

    div-long v2, v23, v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " MB"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v10, v1}, Lmod/netmirror/HlsDownloadService;->report(Ljava/lang/String;)V

    goto :goto_18c

    :cond_183
    move-object/from16 v25, v2

    move-object/from16 v26, v3

    move-object/from16 v27, v4

    move-object v15, v9

    const/16 v21, 0x0

    :goto_18c
    move-wide/from16 v5, p1

    move-object v9, v15

    move/from16 v7, v21

    move-object/from16 v8, v22

    move-object/from16 v2, v25

    move-object/from16 v3, v26

    move-object/from16 v4, v27

    const-wide/16 v14, 0x0

    goto/16 :goto_ed

    :catchall_19d
    move-exception v0

    move-object/from16 v27, v4

    goto/16 :goto_20b

    :cond_1a2
    move-object/from16 v27, v4

    move-object/from16 v22, v8

    move-object v15, v9

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Not enough free storage"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1af
    .catchall {:try_start_15a .. :try_end_1af} :catchall_1af

    :catchall_1af
    move-exception v0

    goto :goto_20c

    :cond_1b1
    move-object/from16 v25, v2

    move-object/from16 v27, v4

    move-object/from16 v22, v8

    move-object v15, v9

    :try_start_1b8
    invoke-virtual/range {v27 .. v27}, Ljava/io/FileOutputStream;->close()V
    :try_end_1bb
    .catchall {:try_start_1b8 .. :try_end_1bb} :catchall_217

    :try_start_1bb
    invoke-virtual/range {v22 .. v22}, Ljava/io/InputStream;->close()V

    .line 59
    const-wide/16 v0, 0x0

    cmp-long v2, v19, v0

    if-eqz v2, :cond_1fe

    cmp-long v0, v16, v0

    if-lez v0, :cond_1cc

    cmp-long v0, v19, v16

    if-nez v0, :cond_1fe

    :cond_1cc
    invoke-direct/range {p0 .. p2}, Lmod/netmirror/HlsDownloadService;->check(J)V

    invoke-static/range {v25 .. v25}, Lmod/netmirror/SourceResponse;->file(Ljava/io/File;)V

    move-object/from16 v0, v18

    move-object/from16 v1, v25

    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_1f6

    invoke-static/range {p4 .. p4}, Lmod/netmirror/DownloadIntegrity;->write(Ljava/io/File;)V

    const-string v4, "ready"

    const-string v5, ""

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v8

    const/16 v6, 0x64

    const/16 v7, 0x64

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    invoke-static/range {v1 .. v9}, Lmod/netmirror/HlsDownloads;->update(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;IIJ)V
    :try_end_1f2
    .catchall {:try_start_1bb .. :try_end_1f2} :catchall_228

    .line 61
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 63
    return-void

    .line 59
    :cond_1f6
    :try_start_1f6
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Could not save video file"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_1fd
    throw v0

    :cond_1fe
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Incomplete video file. Tap Resume."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    :try_end_205
    .catchall {:try_start_1f6 .. :try_end_205} :catchall_228

    goto :goto_1fd

    .line 57
    :catchall_206
    move-exception v0

    move-object/from16 v27, v4

    move-object/from16 v22, v8

    :goto_20b
    move-object v15, v9

    :goto_20c
    move-object v1, v0

    :goto_20d
    :try_start_20d
    invoke-virtual/range {v27 .. v27}, Ljava/io/FileOutputStream;->close()V
    :try_end_210
    .catchall {:try_start_20d .. :try_end_210} :catchall_211

    goto :goto_216

    :catchall_211
    move-exception v0

    move-object v2, v0

    :try_start_213
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_216
    throw v1
    :try_end_217
    .catchall {:try_start_213 .. :try_end_217} :catchall_217

    :catchall_217
    move-exception v0

    goto :goto_21d

    :catchall_219
    move-exception v0

    move-object/from16 v22, v8

    move-object v15, v9

    :goto_21d
    move-object v1, v0

    :try_start_21e
    invoke-virtual/range {v22 .. v22}, Ljava/io/InputStream;->close()V
    :try_end_221
    .catchall {:try_start_21e .. :try_end_221} :catchall_222

    goto :goto_227

    :catchall_222
    move-exception v0

    move-object v2, v0

    :try_start_224
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_227
    throw v1
    :try_end_228
    .catchall {:try_start_224 .. :try_end_228} :catchall_228

    .line 61
    :catchall_228
    move-exception v0

    :goto_229
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v0
.end method

.method private download(J)V
    .registers 28

    .line 43
    move-object/from16 v10, p0

    move-wide/from16 v11, p1

    const-string v0, "source.hash"

    const-string v13, "v"

    const-string v1, "\n"

    invoke-static/range {p0 .. p2}, Lmod/netmirror/HlsDownloads;->get(Landroid/content/Context;J)Lorg/json/JSONObject;

    move-result-object v14

    if-nez v14, :cond_11

    return-void

    :cond_11
    const/4 v2, 0x0

    const/4 v15, 0x1

    :try_start_13
    invoke-direct {v10, v11, v12, v14}, Lmod/netmirror/HlsDownloadService;->wifi(JLorg/json/JSONObject;)V

    const-string v3, "power"

    invoke-virtual {v10, v3}, Lmod/netmirror/HlsDownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/PowerManager;

    const-string v4, "DRT:OfflineDownload"

    invoke-virtual {v3, v15, v4}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v8
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_24} :catch_371
    .catchall {:try_start_13 .. :try_end_24} :catchall_36e

    const-wide/32 v3, 0x6ddd00

    :try_start_27
    invoke-virtual {v8, v3, v4}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    invoke-static/range {p0 .. p2}, Lmod/netmirror/HlsDownloads;->directory(Landroid/content/Context;J)Ljava/io/File;

    move-result-object v9

    invoke-virtual {v9}, Ljava/io/File;->isDirectory()Z

    move-result v3
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_32} :catch_369
    .catchall {:try_start_27 .. :try_end_32} :catchall_364

    if-nez v3, :cond_4d

    :try_start_34
    invoke-virtual {v9}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-eqz v3, :cond_3b

    goto :goto_4d

    :cond_3b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Could not create download folder"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_43
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_43} :catch_47
    .catchall {:try_start_34 .. :try_end_43} :catchall_43

    :catchall_43
    move-exception v0

    move-object v2, v8

    goto/16 :goto_43c

    :catch_47
    move-exception v0

    move-object v1, v0

    move-object/from16 v16, v8

    goto/16 :goto_375

    :cond_4d
    :goto_4d
    :try_start_4d
    const-string v3, "hls"

    invoke-virtual {v14, v3, v15}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_53} :catch_369
    .catchall {:try_start_4d .. :try_end_53} :catchall_364

    if-nez v3, :cond_64

    :try_start_55
    invoke-direct {v10, v11, v12, v14, v9}, Lmod/netmirror/HlsDownloadService;->direct(JLorg/json/JSONObject;Ljava/io/File;)V
    :try_end_58
    .catch Ljava/lang/Exception; {:try_start_55 .. :try_end_58} :catch_47
    .catchall {:try_start_55 .. :try_end_58} :catchall_43

    if-eqz v8, :cond_63

    invoke-virtual {v8}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_63

    invoke-virtual {v8}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_63
    return-void

    :cond_64
    :try_start_64
    const-string v3, "url"

    invoke-virtual {v14, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v10, v3, v14}, Lmod/netmirror/HlsDownloadService;->manifest(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v10, Lmod/netmirror/HlsDownloadService;->manifestAddress:Ljava/lang/String;

    const-string v5, "explicitChoice"

    invoke-virtual {v14, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5
    :try_end_76
    .catch Ljava/lang/Exception; {:try_start_64 .. :try_end_76} :catch_369
    .catchall {:try_start_64 .. :try_end_76} :catchall_364

    if-eqz v5, :cond_89

    :try_start_78
    const-string v5, "variantKey"

    invoke-virtual {v14, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "audioKey"

    invoke-virtual {v14, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v3, v5, v6}, Lmod/netmirror/HlsManifest;->exact(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lmod/netmirror/HlsManifest$Choice;

    move-result-object v5
    :try_end_88
    .catch Ljava/lang/Exception; {:try_start_78 .. :try_end_88} :catch_47
    .catchall {:try_start_78 .. :try_end_88} :catchall_43

    goto :goto_9b

    :cond_89
    :try_start_89
    const-string v5, "quality"

    const/16 v6, 0x2d0

    invoke-virtual {v14, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    const-string v6, "audio"

    invoke-virtual {v14, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v3, v5, v6}, Lmod/netmirror/HlsManifest;->choose(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Lmod/netmirror/HlsManifest$Choice;

    move-result-object v5

    :goto_9b
    move-object v7, v5

    iget-object v5, v7, Lmod/netmirror/HlsManifest$Choice;->video:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a5

    :goto_a4
    goto :goto_ac

    :cond_a5
    iget-object v3, v7, Lmod/netmirror/HlsManifest$Choice;->video:Ljava/lang/String;

    invoke-direct {v10, v3, v14}, Lmod/netmirror/HlsDownloadService;->manifest(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v3

    goto :goto_a4

    :goto_ac
    iget-object v5, v7, Lmod/netmirror/HlsManifest$Choice;->video:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b5

    goto :goto_b7

    :cond_b5
    iget-object v4, v10, Lmod/netmirror/HlsDownloadService;->manifestAddress:Ljava/lang/String;

    :goto_b7
    invoke-static {v4, v3, v13}, Lmod/netmirror/HlsManifest;->media(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lmod/netmirror/HlsManifest$Media;

    move-result-object v6

    iget-object v3, v7, Lmod/netmirror/HlsManifest$Choice;->audio:Ljava/lang/String;
    :try_end_bd
    .catch Ljava/lang/Exception; {:try_start_89 .. :try_end_bd} :catch_369
    .catchall {:try_start_89 .. :try_end_bd} :catchall_364

    if-eqz v3, :cond_cd

    :try_start_bf
    iget-object v2, v7, Lmod/netmirror/HlsManifest$Choice;->audio:Ljava/lang/String;

    invoke-direct {v10, v2, v14}, Lmod/netmirror/HlsDownloadService;->manifest(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v10, Lmod/netmirror/HlsDownloadService;->manifestAddress:Ljava/lang/String;

    const-string v5, "a"

    invoke-static {v3, v2, v5}, Lmod/netmirror/HlsManifest;->media(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lmod/netmirror/HlsManifest$Media;

    move-result-object v2
    :try_end_cd
    .catch Ljava/lang/Exception; {:try_start_bf .. :try_end_cd} :catch_47
    .catchall {:try_start_bf .. :try_end_cd} :catchall_43

    :cond_cd
    move-object v5, v2

    :try_start_ce
    new-instance v2, Ljava/lang/StringBuilder;

    iget-object v3, v6, Lmod/netmirror/HlsManifest$Media;->text:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2
    :try_end_e1
    .catch Ljava/lang/Exception; {:try_start_ce .. :try_end_e1} :catch_369
    .catchall {:try_start_ce .. :try_end_e1} :catchall_364

    if-nez v5, :cond_e6

    :try_start_e3
    const-string v3, ""
    :try_end_e5
    .catch Ljava/lang/Exception; {:try_start_e3 .. :try_end_e5} :catch_47
    .catchall {:try_start_e3 .. :try_end_e5} :catchall_43

    goto :goto_ff

    :cond_e6
    :try_start_e6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v5, Lmod/netmirror/HlsManifest$Media;->text:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v7, Lmod/netmirror/HlsManifest$Choice;->audio:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_ff
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v6, Lmod/netmirror/HlsManifest$Media;->parts:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_109
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4
    :try_end_10d
    .catch Ljava/lang/Exception; {:try_start_e6 .. :try_end_10d} :catch_369
    .catchall {:try_start_e6 .. :try_end_10d} :catchall_364

    const-string v15, ":"

    move-object/from16 v16, v8

    const-string v8, "@"

    if-eqz v4, :cond_147

    :try_start_115
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lmod/netmirror/HlsManifest$Part;

    move-object/from16 v17, v3

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v18, v7

    iget-object v7, v4, Lmod/netmirror/HlsManifest$Part;->url:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v7, v4, Lmod/netmirror/HlsManifest$Part;->offset:J

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v7, v4, Lmod/netmirror/HlsManifest$Part;->length:J

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-object/from16 v8, v16

    move-object/from16 v3, v17

    move-object/from16 v7, v18

    const/4 v15, 0x1

    goto :goto_109

    :catch_144
    move-exception v0

    goto/16 :goto_36c

    :cond_147
    move-object/from16 v18, v7

    if-eqz v5, :cond_183

    iget-object v3, v5, Lmod/netmirror/HlsManifest$Media;->parts:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_151
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_183

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lmod/netmirror/HlsManifest$Part;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move-object/from16 v17, v1

    iget-object v1, v4, Lmod/netmirror/HlsManifest$Part;->url:Ljava/lang/String;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v19, v8

    iget-wide v7, v4, Lmod/netmirror/HlsManifest$Part;->offset:J

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v7, v4, Lmod/netmirror/HlsManifest$Part;->length:J

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-object/from16 v1, v17

    move-object/from16 v8, v19

    goto :goto_151

    :cond_183
    move-object/from16 v19, v8

    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v9, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    const/16 v8, 0x80

    const/4 v4, 0x0

    if-eqz v3, :cond_1e0

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1b1
    .catch Ljava/lang/Exception; {:try_start_115 .. :try_end_1b1} :catch_144
    .catchall {:try_start_115 .. :try_end_1b1} :catchall_439

    :try_start_1b1
    new-array v0, v8, [B

    invoke-virtual {v3, v0}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    new-instance v7, Ljava/lang/String;

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v7, v0, v4, v2, v8}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V
    :try_end_1c2
    .catchall {:try_start_1b1 .. :try_end_1c2} :catchall_1d4

    :try_start_1c2
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1cc

    goto :goto_1e3

    :cond_1cc
    new-instance v0, Ljava/io/IOException;

    const-string v1, "The video changed. Remove this partial download and download the episode again."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_1d3
    throw v0
    :try_end_1d4
    .catch Ljava/lang/Exception; {:try_start_1c2 .. :try_end_1d4} :catch_144
    .catchall {:try_start_1c2 .. :try_end_1d4} :catchall_439

    :catchall_1d4
    move-exception v0

    move-object v1, v0

    :try_start_1d6
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_1d9
    .catchall {:try_start_1d6 .. :try_end_1d9} :catchall_1da

    goto :goto_1df

    :catchall_1da
    move-exception v0

    move-object v2, v0

    :try_start_1dc
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1df
    throw v1

    :cond_1e0
    invoke-static {v9, v0, v1}, Lmod/netmirror/HlsDownloadService;->atomic(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1e3
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, v6, Lmod/netmirror/HlsManifest$Media;->parts:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    if-eqz v5, :cond_1f1

    iget-object v1, v5, Lmod/netmirror/HlsManifest$Media;->parts:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_1f1
    new-instance v8, Lmod/netmirror/SourceResponse$Repeats;

    invoke-direct {v8}, Lmod/netmirror/SourceResponse$Repeats;-><init>()V

    const-wide/16 v1, 0x0

    move-wide/from16 v20, v1

    move v7, v4

    :goto_1fb
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v7, v1, :cond_323

    invoke-direct/range {p0 .. p2}, Lmod/netmirror/HlsDownloadService;->check(J)V

    invoke-direct {v10, v11, v12, v14}, Lmod/netmirror/HlsDownloadService;->wifi(JLorg/json/JSONObject;)V

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lmod/netmirror/HlsManifest$Part;

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move-object v11, v5

    move-object v5, v9

    move-object v12, v6

    move-object v6, v14

    invoke-direct/range {v1 .. v6}, Lmod/netmirror/HlsDownloadService;->segment(JLmod/netmirror/HlsManifest$Part;Ljava/io/File;Lorg/json/JSONObject;)V

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmod/netmirror/HlsManifest$Part;

    iget-object v2, v1, Lmod/netmirror/HlsManifest$Part;->name:Ljava/lang/String;

    invoke-virtual {v2, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_278

    new-instance v2, Ljava/lang/String;

    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v1, Lmod/netmirror/HlsManifest$Part;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".sha"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v9, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 v6, 0x80

    invoke-static {v3, v6}, Lmod/netmirror/DownloadIntegrity;->read(Ljava/io/File;I)[B

    move-result-object v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v1, Lmod/netmirror/HlsManifest$Part;->url:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v5, v19

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move v4, v7

    iget-wide v6, v1, Lmod/netmirror/HlsManifest$Part;->offset:J

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v6, v1, Lmod/netmirror/HlsManifest$Part;->length:J

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v2, v1}, Lmod/netmirror/SourceResponse$Repeats;->add(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_27b

    :cond_278
    move v4, v7

    move-object/from16 v5, v19

    :goto_27b
    new-instance v1, Ljava/io/File;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmod/netmirror/HlsManifest$Part;

    iget-object v2, v2, Lmod/netmirror/HlsManifest$Part;->name:Ljava/lang/String;

    invoke-direct {v1, v9, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v1

    add-long v20, v20, v1

    const-string v6, "downloading"

    const-string v7, ""

    add-int/lit8 v19, v4, 0x1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v22

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move-object v4, v6

    move-object/from16 v23, v5

    move-object v5, v7

    const/16 v17, 0x80

    move/from16 v6, v19

    move/from16 v7, v22

    move-object/from16 v22, v8

    move-object/from16 v24, v23

    move/from16 v23, v17

    move-object/from16 v17, v13

    move-object v13, v9

    move-wide/from16 v8, v20

    invoke-static/range {v1 .. v9}, Lmod/netmirror/HlsDownloads;->update(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;IIJ)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, v10, Lmod/netmirror/HlsDownloadService;->lastNote:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x5dc

    cmp-long v3, v3, v5

    if-lez v3, :cond_2fe

    iput-wide v1, v10, Lmod/netmirror/HlsDownloadService;->lastNote:J

    const-string v1, "notification"

    invoke-virtual {v10, v1}, Lmod/netmirror/HlsDownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    mul-int/lit8 v3, v19, 0x64

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    div-int/2addr v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "% \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-wide/32 v3, 0x100000

    div-long v3, v20, v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " MB"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v10, v2}, Lmod/netmirror/HlsDownloadService;->notice(Ljava/lang/String;)Landroid/app/Notification;

    move-result-object v2

    const/16 v3, 0x12dc

    invoke-virtual {v1, v3, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_2fe
    .catch Ljava/lang/Exception; {:try_start_1dc .. :try_end_2fe} :catch_144
    .catchall {:try_start_1dc .. :try_end_2fe} :catchall_439

    :cond_2fe
    const-wide/16 v1, 0x64

    :try_start_300
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_303
    .catch Ljava/lang/InterruptedException; {:try_start_300 .. :try_end_303} :catch_312
    .catch Ljava/lang/Exception; {:try_start_300 .. :try_end_303} :catch_144
    .catchall {:try_start_300 .. :try_end_303} :catchall_439

    move-object v5, v11

    move-object v6, v12

    move-object v9, v13

    move-object/from16 v13, v17

    move/from16 v7, v19

    move-object/from16 v8, v22

    move-object/from16 v19, v24

    move-wide/from16 v11, p1

    goto/16 :goto_1fb

    :catch_312
    move-exception v0

    :try_start_313
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Download paused"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto/16 :goto_1d3

    :cond_323
    move-object v11, v5

    move-object v12, v6

    move-object v13, v9

    invoke-direct/range {p0 .. p2}, Lmod/netmirror/HlsDownloadService;->check(J)V

    const-string v1, "video.m3u8"

    iget-object v2, v12, Lmod/netmirror/HlsManifest$Media;->text:Ljava/lang/String;

    invoke-static {v13, v1, v2}, Lmod/netmirror/HlsDownloadService;->atomic(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v11, :cond_339

    const-string v1, "audio.m3u8"

    iget-object v2, v11, Lmod/netmirror/HlsManifest$Media;->text:Ljava/lang/String;

    invoke-static {v13, v1, v2}, Lmod/netmirror/HlsDownloadService;->atomic(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    :cond_339
    const-string v1, "master.m3u8"

    invoke-static/range {v18 .. v18}, Lmod/netmirror/HlsManifest;->master(Lmod/netmirror/HlsManifest$Choice;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v13, v1, v2}, Lmod/netmirror/HlsDownloadService;->atomic(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v13}, Lmod/netmirror/DownloadIntegrity;->write(Ljava/io/File;)V

    const-string v4, "ready"

    const-string v5, ""

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move-wide/from16 v8, v20

    invoke-static/range {v1 .. v9}, Lmod/netmirror/HlsDownloads;->update(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;IIJ)V
    :try_end_35a
    .catch Ljava/lang/Exception; {:try_start_313 .. :try_end_35a} :catch_144
    .catchall {:try_start_313 .. :try_end_35a} :catchall_439

    if-eqz v16, :cond_438

    invoke-virtual/range {v16 .. v16}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_438

    goto/16 :goto_435

    :catchall_364
    move-exception v0

    move-object/from16 v16, v8

    goto/16 :goto_43a

    :catch_369
    move-exception v0

    move-object/from16 v16, v8

    :goto_36c
    move-object v1, v0

    goto :goto_375

    :catchall_36e
    move-exception v0

    goto/16 :goto_43c

    :catch_371
    move-exception v0

    move-object v1, v0

    move-object/from16 v16, v2

    :goto_375
    :try_start_375
    sget-object v0, Lmod/netmirror/HlsDownloadService;->cancelled:Ljava/util/Set;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0
    :try_end_37f
    .catchall {:try_start_375 .. :try_end_37f} :catchall_439

    if-eqz v0, :cond_38d

    if-eqz v16, :cond_38c

    invoke-virtual/range {v16 .. v16}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_38c

    invoke-virtual/range {v16 .. v16}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_38c
    return-void

    :cond_38d
    :try_start_38d
    const-string v0, "TRANSFER"

    invoke-static {v10, v0, v1}, Lmod/netmirror/DownloadIssue;->failure(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Exception;)V

    instance-of v0, v1, Lmod/netmirror/SourceResponse$Rejected;
    :try_end_394
    .catchall {:try_start_38d .. :try_end_394} :catchall_439

    if-eqz v0, :cond_3ab

    :try_start_396
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "sourceRejected"

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_3a2
    .catch Ljava/lang/Exception; {:try_start_396 .. :try_end_3a2} :catch_3aa
    .catchall {:try_start_396 .. :try_end_3a2} :catchall_439

    move-wide/from16 v2, p1

    :try_start_3a4
    invoke-static {v10, v2, v3, v0}, Lmod/netmirror/HlsDownloads;->patch(Landroid/content/Context;JLorg/json/JSONObject;)V
    :try_end_3a7
    .catch Ljava/lang/Exception; {:try_start_3a4 .. :try_end_3a7} :catch_3a8
    .catchall {:try_start_3a4 .. :try_end_3a7} :catchall_439

    goto :goto_3ad

    :catch_3a8
    move-exception v0

    goto :goto_3ad

    :catch_3aa
    move-exception v0

    :cond_3ab
    move-wide/from16 v2, p1

    :goto_3ad
    :try_start_3ad
    instance-of v0, v1, Lmod/netmirror/HlsManifest$OptionsUnavailable;
    :try_end_3af
    .catchall {:try_start_3ad .. :try_end_3af} :catchall_439

    if-eqz v0, :cond_3c2

    :try_start_3b1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "optionsRequired"

    const/4 v5, 0x1

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v10, v2, v3, v0}, Lmod/netmirror/HlsDownloads;->patch(Landroid/content/Context;JLorg/json/JSONObject;)V
    :try_end_3c0
    .catch Ljava/lang/Exception; {:try_start_3b1 .. :try_end_3c0} :catch_3c1
    .catchall {:try_start_3b1 .. :try_end_3c0} :catchall_439

    goto :goto_3c2

    :catch_3c1
    move-exception v0

    :cond_3c2
    :goto_3c2
    :try_start_3c2
    invoke-static/range {p0 .. p2}, Lmod/netmirror/HlsDownloads;->get(Landroid/content/Context;J)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_42d

    const-string v4, "queued"

    const-string v5, "status"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_42d

    sget-object v4, Lmod/netmirror/HlsDownloadService;->cancelled:Ljava/util/Set;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3f4

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v4

    if-nez v4, :cond_3f4

    instance-of v4, v1, Lmod/netmirror/SourceCooldown$Waiting;

    if-eqz v4, :cond_3f1

    goto :goto_3f4

    :cond_3f1
    const-string v4, "failed"

    goto :goto_3f6

    :cond_3f4
    :goto_3f4
    const-string v4, "paused"

    :goto_3f6
    sget-object v5, Lmod/netmirror/HlsDownloadService;->cancelled:Ljava/util/Set;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_406

    const-string v1, "Paused \u00b7 Resume when ready"

    :goto_404
    move-object v5, v1

    goto :goto_414

    :cond_406
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_40f

    const-string v1, "Download failed. Tap Retry."

    goto :goto_404

    :cond_40f
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    goto :goto_404

    :goto_414
    const-string v1, "done"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    const-string v1, "total"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    const-string v1, "bytes"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    invoke-static/range {v1 .. v9}, Lmod/netmirror/HlsDownloads;->update(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;IIJ)V
    :try_end_42d
    .catchall {:try_start_3c2 .. :try_end_42d} :catchall_439

    :cond_42d
    if-eqz v16, :cond_438

    invoke-virtual/range {v16 .. v16}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_438

    :goto_435
    invoke-virtual/range {v16 .. v16}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_438
    return-void

    :catchall_439
    move-exception v0

    :goto_43a
    move-object/from16 v2, v16

    :goto_43c
    if-eqz v2, :cond_447

    invoke-virtual {v2}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v1

    if-eqz v1, :cond_447

    invoke-virtual {v2}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_447
    throw v0
.end method

.method static interruptedJob(J)Z
    .registers 3

    .line 13
    sget-object v0, Lmod/netmirror/HlsDownloadService;->cancelled:Ljava/util/Set;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private manifest(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 37
    const-wide/16 v3, 0x0

    const-wide/16 v5, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v6}, Lmod/netmirror/HlsDownloadService;->connection(Ljava/lang/String;Lorg/json/JSONObject;JJ)Ljava/net/HttpURLConnection;

    move-result-object p1

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object p2

    invoke-virtual {p2}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lmod/netmirror/HlsDownloadService;->manifestAddress:Ljava/lang/String;

    :try_start_15
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2
    :try_end_19
    .catchall {:try_start_15 .. :try_end_19} :catchall_6b

    :try_start_19
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1e
    .catchall {:try_start_19 .. :try_end_1e} :catchall_5f

    const/16 v1, 0x2000

    :try_start_20
    new-array v1, v1, [B

    :goto_22
    invoke-virtual {p2, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-ltz v2, :cond_3e

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    const v3, 0x1e8480

    if-gt v2, v3, :cond_36

    goto :goto_22

    :cond_36
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Video playlist is too large"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3e
    new-instance v1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_49
    .catchall {:try_start_20 .. :try_end_49} :catchall_55

    :try_start_49
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4c
    .catchall {:try_start_49 .. :try_end_4c} :catchall_5f

    if-eqz p2, :cond_51

    :try_start_4e
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_51
    .catchall {:try_start_4e .. :try_end_51} :catchall_6b

    :cond_51
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v1

    :catchall_55
    move-exception v1

    :try_start_56
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_59
    .catchall {:try_start_56 .. :try_end_59} :catchall_5a

    goto :goto_5e

    :catchall_5a
    move-exception v0

    :try_start_5b
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5e
    throw v1
    :try_end_5f
    .catchall {:try_start_5b .. :try_end_5f} :catchall_5f

    :catchall_5f
    move-exception v0

    if-eqz p2, :cond_6a

    :try_start_62
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_65
    .catchall {:try_start_62 .. :try_end_65} :catchall_66

    goto :goto_6a

    :catchall_66
    move-exception p2

    :try_start_67
    invoke-virtual {v0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6a
    :goto_6a
    throw v0
    :try_end_6b
    .catchall {:try_start_67 .. :try_end_6b} :catchall_6b

    :catchall_6b
    move-exception p2

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    throw p2
.end method

.method private notice(Ljava/lang/String;)Landroid/app/Notification;
    .registers 8

    .line 19
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lmod/netmirror/OfflineActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0xc000000

    const/16 v2, 0x12dc

    invoke-static {p0, v2, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_1d

    new-instance v1, Landroid/app/Notification$Builder;

    const-string v2, "nm-offline"

    invoke-direct {v1, p0, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_22

    :cond_1d
    new-instance v1, Landroid/app/Notification$Builder;

    invoke-direct {v1, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    :goto_22
    iget-wide v2, p0, Lmod/netmirror/HlsDownloadService;->currentJob:J

    const/4 v4, 0x0

    invoke-static {p0, v1, v2, v3, v4}, Lmod/netmirror/TransferActions;->buttons(Landroid/content/Context;Landroid/app/Notification$Builder;JZ)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object v3

    const-string v5, "progress"

    invoke-virtual {v3, v5}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    const/16 v3, 0x25

    const/4 v5, -0x1

    :try_start_35
    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-lez v3, :cond_46

    invoke-virtual {p1, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_43
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_43} :catch_45

    move v5, v3

    goto :goto_46

    :catch_45
    move-exception v3

    :cond_46
    :goto_46
    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    if-gez v5, :cond_4d

    move v4, v2

    :cond_4d
    const/16 v5, 0x64

    invoke-virtual {v1, v5, v3, v4}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    const v3, 0x1080081

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    const-string v3, "DRT offline download"

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    return-object p1
.end method

.method private report(Ljava/lang/String;)V
    .registers 4

    .line 29
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lmod/netmirror/HlsDownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    const/16 v1, 0x12dc

    invoke-direct {p0, p1}, Lmod/netmirror/HlsDownloadService;->notice(Ljava/lang/String;)Landroid/app/Notification;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 30
    return-void
.end method

.method private segment(JLmod/netmirror/HlsManifest$Part;Ljava/io/File;Lorg/json/JSONObject;)V
    .registers 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    move-object/from16 v0, p3

    move-object/from16 v1, p4

    new-instance v2, Ljava/io/File;

    iget-object v3, v0, Lmod/netmirror/HlsManifest$Part;->name:Ljava/lang/String;

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v0, Lmod/netmirror/HlsManifest$Part;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".sha"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v4

    const-string v6, "v"

    const-wide/16 v7, 0x0

    if-eqz v4, :cond_5e

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v9

    cmp-long v4, v9, v7

    if-lez v4, :cond_5e

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_5e

    new-instance v4, Ljava/lang/String;

    const/16 v9, 0x80

    invoke-static {v3, v9}, Lmod/netmirror/DownloadIntegrity;->read(Ljava/io/File;I)[B

    move-result-object v3

    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v3, v9}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v2}, Lmod/netmirror/DownloadIntegrity;->hash(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5e

    iget-object v0, v0, Lmod/netmirror/HlsManifest$Part;->name:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v2, v0}, Lmod/netmirror/SourceResponse;->segment(Ljava/io/File;Z)V

    return-void

    :cond_5e
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    invoke-virtual/range {p4 .. p4}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v3

    const-wide/32 v9, 0x1000000

    cmp-long v3, v3, v9

    if-ltz v3, :cond_1a2

    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v0, Lmod/netmirror/HlsManifest$Part;->name:Ljava/lang/String;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v9, ".part"

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object v10, v0, Lmod/netmirror/HlsManifest$Part;->url:Ljava/lang/String;

    iget-wide v12, v0, Lmod/netmirror/HlsManifest$Part;->offset:J

    iget-wide v14, v0, Lmod/netmirror/HlsManifest$Part;->length:J

    move-object/from16 v9, p0

    move-object/from16 v11, p5

    invoke-direct/range {v9 .. v15}, Lmod/netmirror/HlsDownloadService;->connection(Ljava/lang/String;Lorg/json/JSONObject;JJ)Ljava/net/HttpURLConnection;

    move-result-object v4

    iget-wide v9, v0, Lmod/netmirror/HlsManifest$Part;->length:J

    cmp-long v9, v9, v7

    if-lez v9, :cond_9d

    iget-wide v9, v0, Lmod/netmirror/HlsManifest$Part;->length:J

    goto :goto_a1

    :cond_9d
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v9

    :goto_a1
    :try_start_a1
    new-instance v11, Ljava/io/BufferedInputStream;

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v12

    const/high16 v13, 0x10000

    invoke-direct {v11, v12, v13}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_ac
    .catchall {:try_start_a1 .. :try_end_ac} :catchall_19d

    :try_start_ac
    new-instance v12, Ljava/io/FileOutputStream;

    invoke-direct {v12, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_b1
    .catchall {:try_start_ac .. :try_end_b1} :catchall_191

    :try_start_b1
    iget-wide v14, v0, Lmod/netmirror/HlsManifest$Part;->length:J

    cmp-long v14, v14, v7

    if-lez v14, :cond_e1

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v14

    const/16 v15, 0xce

    if-eq v14, v15, :cond_e1

    iget-wide v14, v0, Lmod/netmirror/HlsManifest$Part;->offset:J

    :goto_c1
    cmp-long v16, v14, v7

    if-lez v16, :cond_e1

    invoke-virtual {v11, v14, v15}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v16

    cmp-long v18, v16, v7

    if-gtz v18, :cond_de

    invoke-virtual {v11}, Ljava/io/InputStream;->read()I

    move-result v16

    if-ltz v16, :cond_d6

    const-wide/16 v16, 0x1

    goto :goto_de

    :cond_d6
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Segment range is unavailable"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_dd
    throw v0

    :cond_de
    :goto_de
    sub-long v14, v14, v16

    goto :goto_c1

    :cond_e1
    iget-object v14, v0, Lmod/netmirror/HlsManifest$Part;->name:Ljava/lang/String;

    invoke-virtual {v14, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_eb

    const/4 v14, 0x1

    goto :goto_ec

    :cond_eb
    const/4 v14, 0x2

    :goto_ec
    invoke-static {v11, v14}, Lmod/netmirror/SourceResponse;->verify(Ljava/io/InputStream;I)V

    new-array v14, v13, [B

    move-wide v15, v7

    :goto_f2
    cmp-long v17, v9, v7

    if-ltz v17, :cond_fa

    cmp-long v18, v15, v9

    if-gez v18, :cond_117

    :cond_fa
    invoke-direct/range {p0 .. p2}, Lmod/netmirror/HlsDownloadService;->check(J)V

    if-lez v17, :cond_10a

    int-to-long v7, v13

    move-object/from16 v20, v14

    sub-long v13, v9, v15

    invoke-static {v7, v8, v13, v14}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    long-to-int v7, v7

    goto :goto_10e

    :cond_10a
    move-object/from16 v20, v14

    const/high16 v7, 0x10000

    :goto_10e
    const/4 v8, 0x0

    move-object/from16 v13, v20

    invoke-virtual {v11, v13, v8, v7}, Ljava/io/InputStream;->read([BII)I

    move-result v7
    :try_end_115
    .catchall {:try_start_b1 .. :try_end_115} :catchall_185

    if-gez v7, :cond_167

    :cond_117
    const-wide/16 v18, 0x0

    cmp-long v7, v15, v18

    if-eqz v7, :cond_15e

    if-lez v17, :cond_123

    cmp-long v7, v15, v9

    if-nez v7, :cond_15e

    :cond_123
    :try_start_123
    invoke-virtual {v12}, Ljava/io/FileOutputStream;->close()V
    :try_end_126
    .catchall {:try_start_123 .. :try_end_126} :catchall_191

    :try_start_126
    invoke-virtual {v11}, Ljava/io/InputStream;->close()V
    :try_end_129
    .catchall {:try_start_126 .. :try_end_129} :catchall_19d

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    iget-object v4, v0, Lmod/netmirror/HlsManifest$Part;->name:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    invoke-static {v3, v4}, Lmod/netmirror/SourceResponse;->segment(Ljava/io/File;Z)V

    invoke-virtual {v3, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_156

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, v0, Lmod/netmirror/HlsManifest$Part;->name:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2}, Lmod/netmirror/DownloadIntegrity;->hash(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lmod/netmirror/HlsDownloadService;->atomic(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_156
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Could not save video segment"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_15e
    :try_start_15e
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Incomplete video segment. Tap Retry."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto/16 :goto_dd

    :cond_167
    const-wide/16 v18, 0x0

    invoke-virtual {v12, v13, v8, v7}, Ljava/io/FileOutputStream;->write([BII)V

    int-to-long v7, v7

    add-long/2addr v15, v7

    const-wide/32 v7, 0x4000000

    cmp-long v7, v15, v7

    if-gtz v7, :cond_17c

    move-object v14, v13

    move-wide/from16 v7, v18

    const/high16 v13, 0x10000

    goto/16 :goto_f2

    :cond_17c
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Video segment is too large"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    :try_end_183
    .catchall {:try_start_15e .. :try_end_183} :catchall_185

    goto/16 :goto_dd

    :catchall_185
    move-exception v0

    move-object v1, v0

    :try_start_187
    invoke-virtual {v12}, Ljava/io/FileOutputStream;->close()V
    :try_end_18a
    .catchall {:try_start_187 .. :try_end_18a} :catchall_18b

    goto :goto_190

    :catchall_18b
    move-exception v0

    move-object v2, v0

    :try_start_18d
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_190
    throw v1
    :try_end_191
    .catchall {:try_start_18d .. :try_end_191} :catchall_191

    :catchall_191
    move-exception v0

    move-object v1, v0

    :try_start_193
    invoke-virtual {v11}, Ljava/io/InputStream;->close()V
    :try_end_196
    .catchall {:try_start_193 .. :try_end_196} :catchall_197

    goto :goto_19c

    :catchall_197
    move-exception v0

    move-object v2, v0

    :try_start_199
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_19c
    throw v1
    :try_end_19d
    .catchall {:try_start_199 .. :try_end_19d} :catchall_19d

    :catchall_19d
    move-exception v0

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v0

    :cond_1a2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Not enough free storage"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private wifi(JLorg/json/JSONObject;)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    const-string v0, "wifi"

    const/4 v1, 0x1

    invoke-virtual {p3, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p3

    if-nez p3, :cond_a

    return-void

    :cond_a
    const-string p3, "connectivity"

    invoke-virtual {p0, p3}, Lmod/netmirror/HlsDownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/net/ConnectivityManager;

    :goto_12
    invoke-direct {p0, p1, p2}, Lmod/netmirror/HlsDownloadService;->check(J)V

    invoke-virtual {p3}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v0

    if-nez v0, :cond_1d

    const/4 v0, 0x0

    goto :goto_21

    :cond_1d
    invoke-virtual {p3, v0}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v0

    :goto_21
    if-eqz v0, :cond_2a

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0

    if-eqz v0, :cond_2a

    return-void

    :cond_2a
    invoke-static {p0, p1, p2}, Lmod/netmirror/HlsDownloads;->get(Landroid/content/Context;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "done"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    const-string v2, "total"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    const-string v2, "bytes"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v10

    const-string v6, "wifi"

    const-string v7, ""

    move-object v3, p0

    move-wide v4, p1

    invoke-static/range {v3 .. v11}, Lmod/netmirror/HlsDownloads;->update(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;IIJ)V

    const-wide/16 v2, 0xbb8

    :try_start_4b
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_4e
    .catch Ljava/lang/InterruptedException; {:try_start_4b .. :try_end_4e} :catch_4f

    goto :goto_12

    :catch_4f
    move-exception p1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    new-instance p1, Ljava/io/IOException;

    const-string p2, "Download paused"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method synthetic lambda$onStartCommand$0$mod-netmirror-HlsDownloadService()V
    .registers 2

    .line 21
    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lmod/netmirror/HlsDownloadService;->running:Z

    if-nez v0, :cond_c

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lmod/netmirror/HlsDownloadService;->stopForeground(Z)V

    invoke-virtual {p0}, Lmod/netmirror/HlsDownloadService;->stopSelf()V

    :cond_c
    monitor-exit p0

    return-void

    :catchall_e
    move-exception v0

    monitor-exit p0
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_e

    throw v0
.end method

.method synthetic lambda$onStartCommand$1$mod-netmirror-HlsDownloadService()V
    .registers 8

    .line 21
    nop

    :goto_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_6d

    monitor-enter p0

    :try_start_c
    invoke-static {p0}, Lmod/netmirror/HlsDownloads;->claim(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_21

    const/4 v0, 0x0

    iput-boolean v0, p0, Lmod/netmirror/HlsDownloadService;->running:Z

    iget-object v0, p0, Lmod/netmirror/HlsDownloadService;->main:Landroid/os/Handler;

    new-instance v1, Lmod/netmirror/HlsDownloadService$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lmod/netmirror/HlsDownloadService$$ExternalSyntheticLambda0;-><init>(Lmod/netmirror/HlsDownloadService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    monitor-exit p0

    goto :goto_6d

    :cond_21
    monitor-exit p0
    :try_end_22
    .catchall {:try_start_c .. :try_end_22} :catchall_6a

    const-string v1, "id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, p0, Lmod/netmirror/HlsDownloadService;->currentJob:J

    const-wide/16 v3, 0x0

    iput-wide v3, p0, Lmod/netmirror/HlsDownloadService;->lastNote:J

    .line 23
    :try_start_2e
    invoke-static {p0, v1, v2}, Lmod/netmirror/TransferActions;->clear(Landroid/content/Context;J)V

    .line 24
    const-string v5, "title"

    const-string v6, "Downloading"

    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lmod/netmirror/HlsDownloadService;->report(Ljava/lang/String;)V

    .line 25
    invoke-direct {p0, v1, v2}, Lmod/netmirror/HlsDownloadService;->download(J)V
    :try_end_3f
    .catchall {:try_start_2e .. :try_end_3f} :catchall_54

    .line 26
    iput-wide v3, p0, Lmod/netmirror/HlsDownloadService;->currentJob:J

    sget-object v0, Lmod/netmirror/HlsDownloadService;->active:Ljava/util/Set;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    sget-object v0, Lmod/netmirror/HlsDownloadService;->cancelled:Ljava/util/Set;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_1

    :catchall_54
    move-exception v0

    iput-wide v3, p0, Lmod/netmirror/HlsDownloadService;->currentJob:J

    sget-object v3, Lmod/netmirror/HlsDownloadService;->active:Ljava/util/Set;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    sget-object v3, Lmod/netmirror/HlsDownloadService;->cancelled:Ljava/util/Set;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    throw v0

    .line 21
    :catchall_6a
    move-exception v0

    :try_start_6b
    monitor-exit p0
    :try_end_6c
    .catchall {:try_start_6b .. :try_end_6c} :catchall_6a

    throw v0

    .line 26
    :cond_6d
    :goto_6d
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    .line 15
    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .registers 5

    .line 17
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    invoke-static {p0}, Lmod/netmirror/HlsDownloads;->recoverRunning(Landroid/content/Context;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_21

    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "Offline downloads"

    const/4 v2, 0x2

    const-string v3, "nm-offline"

    invoke-direct {v0, v3, v1, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const-string v1, "notification"

    invoke-virtual {p0, v1}, Lmod/netmirror/HlsDownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :cond_21
    return-void
.end method

.method public onDestroy()V
    .registers 2

    .line 67
    iget-object v0, p0, Lmod/netmirror/HlsDownloadService;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public declared-synchronized onStartCommand(Landroid/content/Intent;II)I
    .registers 4

    monitor-enter p0

    .line 21
    :try_start_1
    const-string p1, "Download queue"

    invoke-direct {p0, p1}, Lmod/netmirror/HlsDownloadService;->notice(Ljava/lang/String;)Landroid/app/Notification;

    move-result-object p1

    const/16 p2, 0x12dc

    invoke-virtual {p0, p2, p1}, Lmod/netmirror/HlsDownloadService;->startForeground(ILandroid/app/Notification;)V

    iget-boolean p1, p0, Lmod/netmirror/HlsDownloadService;->running:Z

    const/4 p2, 0x1

    if-nez p1, :cond_1d

    iput-boolean p2, p0, Lmod/netmirror/HlsDownloadService;->running:Z

    iget-object p1, p0, Lmod/netmirror/HlsDownloadService;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance p3, Lmod/netmirror/HlsDownloadService$$ExternalSyntheticLambda1;

    invoke-direct {p3, p0}, Lmod/netmirror/HlsDownloadService$$ExternalSyntheticLambda1;-><init>(Lmod/netmirror/HlsDownloadService;)V

    invoke-interface {p1, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_1f

    .line 26
    :cond_1d
    monitor-exit p0

    return p2

    .line 20
    :catchall_1f
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public onTimeout(II)V
    .registers 3

    .line 65
    iget-object p1, p0, Lmod/netmirror/HlsDownloadService;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lmod/netmirror/HlsDownloadService;->stopForeground(Z)V

    invoke-virtual {p0}, Lmod/netmirror/HlsDownloadService;->stopSelf()V

    return-void
.end method

###### Class mod.netmirror.HlsDownloadService$$ExternalSyntheticLambda0 (mod.netmirror.HlsDownloadService$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/HlsDownloadService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/HlsDownloadService;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/HlsDownloadService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/HlsDownloadService$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/HlsDownloadService;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/HlsDownloadService$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/HlsDownloadService;

    invoke-virtual {v0}, Lmod/netmirror/HlsDownloadService;->lambda$onStartCommand$0$mod-netmirror-HlsDownloadService()V

    return-void
.end method

###### Class mod.netmirror.HlsDownloadService$$ExternalSyntheticLambda1 (mod.netmirror.HlsDownloadService$$ExternalSyntheticLambda1)
.class public final synthetic Lmod/netmirror/HlsDownloadService$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/HlsDownloadService;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/HlsDownloadService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/HlsDownloadService$$ExternalSyntheticLambda1;->f$0:Lmod/netmirror/HlsDownloadService;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/HlsDownloadService$$ExternalSyntheticLambda1;->f$0:Lmod/netmirror/HlsDownloadService;

    invoke-virtual {v0}, Lmod/netmirror/HlsDownloadService;->lambda$onStartCommand$1$mod-netmirror-HlsDownloadService()V

    return-void
.end method
