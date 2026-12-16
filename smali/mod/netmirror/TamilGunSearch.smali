###### Class mod.netmirror.TamilGunSearch (mod.netmirror.TamilGunSearch)
.class final Lmod/netmirror/TamilGunSearch;
.super Ljava/lang/Object;
.source "TamilGunSearch.java"


# static fields
.field private static volatile connection:Ljava/net/HttpURLConnection;

.field private static volatile generation:J

.field private static final main:Landroid/os/Handler;

.field private static final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 5
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lmod/netmirror/TamilGunSearch;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lmod/netmirror/TamilGunSearch;->main:Landroid/os/Handler;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static cancel()V
    .registers 4

    .line 8
    sget-wide v0, Lmod/netmirror/TamilGunSearch;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lmod/netmirror/TamilGunSearch;->generation:J

    sget-object v0, Lmod/netmirror/TamilGunSearch;->connection:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_e
    return-void
.end method

.method static consume(Landroid/app/Activity;Landroid/webkit/WebView;Lorg/json/JSONObject;)V
    .registers 14

    .line 9
    const-string v0, "DRT player"

    const-string v1, "title"

    const-string v2, "action"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "tamilgunCancel"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    invoke-static {}, Lmod/netmirror/TamilGunSearch;->cancel()V

    return-void

    :cond_16
    const-string v3, "tamilgunOpen"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4d

    const-string p1, "url"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lmod/netmirror/TamilGunSearch;->page(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4c

    :try_start_2a
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "page"

    invoke-virtual {v2, v3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p2, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p2, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_4a} :catch_4b

    goto :goto_4c

    :catch_4b
    move-exception p0

    :cond_4c
    :goto_4c
    return-void

    :cond_4d
    const-string v0, "tamilgunBrowse"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5e

    const-string v0, "tamilgunSearch"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5e

    return-void

    :cond_5e
    const-string v0, "query"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    const-string v0, "requestId"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 p2, 0x64

    if-nez v5, :cond_7f

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_a1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p2, :cond_a1

    :cond_7f
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p2, :cond_a1

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_8c

    goto :goto_a1

    :cond_8c
    invoke-static {}, Lmod/netmirror/TamilGunSearch;->cancel()V

    sget-wide v8, Lmod/netmirror/TamilGunSearch;->generation:J

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    sget-object p0, Lmod/netmirror/TamilGunSearch;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance p2, Lmod/netmirror/TamilGunSearch$$ExternalSyntheticLambda0;

    move-object v3, p2

    move-object v10, p1

    invoke-direct/range {v3 .. v10}, Lmod/netmirror/TamilGunSearch$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;ZLjava/lang/String;Landroid/content/Context;JLandroid/webkit/WebView;)V

    invoke-interface {p0, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_a1
    :goto_a1
    return-void
.end method

.method static host(Ljava/lang/String;)Z
    .registers 2

    .line 6
    const-string v0, "www.tamilgun.now"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_13

    const-string v0, "tamilgun.now"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 p0, 0x1

    :goto_14
    return p0
.end method

.method static synthetic lambda$consume$0(JLandroid/webkit/WebView;Lorg/json/JSONObject;)V
    .registers 6

    .line 9
    sget-wide v0, Lmod/netmirror/TamilGunSearch;->generation:J

    cmp-long p0, p0, v0

    if-nez p0, :cond_31

    invoke-virtual {p2}, Landroid/webkit/WebView;->isAttachedToWindow()Z

    move-result p0

    if-eqz p0, :cond_31

    invoke-static {p2}, Lmod/netmirror/OfflineDownloads;->trusted(Landroid/webkit/WebView;)Z

    move-result p0

    if-eqz p0, :cond_31

    :try_start_12
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "window.nmTamilGunSearch?.result("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p2, p0, p1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_2f
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_2f} :catch_30

    goto :goto_31

    :catch_30
    move-exception p0

    :cond_31
    :goto_31
    return-void
.end method

.method static synthetic lambda$consume$1(Ljava/lang/String;ZLjava/lang/String;Landroid/content/Context;JLandroid/webkit/WebView;)V
    .registers 25

    .line 9
    move-object/from16 v0, p3

    move-wide/from16 v1, p4

    const-string v3, "html"

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    const-wide/16 v6, 0x61a8

    add-long/2addr v4, v6

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    :try_start_12
    const-string v7, "requestId"

    move-object/from16 v8, p0

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_19} :catch_1e7

    const-string v7, "UTF-8"

    if-eqz p1, :cond_20

    :try_start_1d
    const-string v8, "https://tamilgun.now/home/"

    goto :goto_39

    :cond_20
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "https://tamilgun.now/?s="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    move-object/from16 v9, p2

    invoke-static {v9, v7}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_39
    invoke-static {v0, v8}, Lmod/netmirror/SourceCooldown;->check(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_3c} :catch_1e7

    const/4 v10, 0x0

    :goto_3d
    const/4 v11, 0x4

    const-string v12, "large"

    const-string v13, "redirect"

    if-ge v10, v11, :cond_1bd

    :try_start_44
    sget-wide v15, Lmod/netmirror/TamilGunSearch;->generation:J

    cmp-long v11, v1, v15

    if-eqz v11, :cond_4b

    return-void

    :cond_4b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v15
    :try_end_4f
    .catch Ljava/lang/Exception; {:try_start_44 .. :try_end_4f} :catch_1e7

    cmp-long v11, v15, v4

    const-string v15, "timeout"

    if-gtz v11, :cond_1b7

    :try_start_55
    new-instance v11, Ljava/net/URI;

    invoke-direct {v11, v8}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v14

    const/16 v9, 0x2000

    if-gt v14, v9, :cond_1b1

    const-string v14, "https"

    invoke-virtual {v11}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v14, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1b1

    invoke-virtual {v11}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lmod/netmirror/TamilGunSearch;->host(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1b1

    invoke-virtual {v11}, Ljava/net/URI;->getRawUserInfo()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_1b1

    invoke-virtual {v11}, Ljava/net/URI;->getPort()I

    move-result v9

    const/4 v11, -0x1

    if-ne v9, v11, :cond_1b1

    new-instance v9, Ljava/net/URL;

    invoke-direct {v9, v8}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v9

    check-cast v9, Ljava/net/HttpURLConnection;

    sput-object v9, Lmod/netmirror/TamilGunSearch;->connection:Ljava/net/HttpURLConnection;

    const/16 v14, 0x2ee0

    invoke-virtual {v9, v14}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v14, 0x3a98

    invoke-virtual {v9, v14}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v14, 0x0

    invoke-virtual {v9, v14}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    invoke-virtual {v9, v14}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    const-string v14, "User-Agent"

    const-string v11, "DRT/3.1 catalogue-search"

    invoke-virtual {v9, v14, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v11, "Accept-Encoding"

    const-string v14, "identity"

    invoke-virtual {v9, v11, v14}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_b1
    .catch Ljava/lang/Exception; {:try_start_55 .. :try_end_b1} :catch_1e7

    :try_start_b1
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v11

    const/16 v14, 0x12c

    if-lt v11, v14, :cond_e7

    const/16 v14, 0x190

    if-ge v11, v14, :cond_e7

    const-string v11, "Location"

    invoke-virtual {v9, v11}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_e1

    new-instance v12, Ljava/net/URL;

    new-instance v13, Ljava/net/URL;

    invoke-direct {v13, v8}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v12, v13, v11}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v12}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v8
    :try_end_d3
    .catchall {:try_start_b1 .. :try_end_d3} :catchall_1a5

    :try_start_d3
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    sget-object v11, Lmod/netmirror/TamilGunSearch;->connection:Ljava/net/HttpURLConnection;

    if-ne v11, v9, :cond_dd

    const/4 v9, 0x0

    sput-object v9, Lmod/netmirror/TamilGunSearch;->connection:Ljava/net/HttpURLConnection;
    :try_end_dd
    .catch Ljava/lang/Exception; {:try_start_d3 .. :try_end_dd} :catch_1e7

    :cond_dd
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_3d

    :cond_e1
    :try_start_e1
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v13}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_e6
    throw v0

    :cond_e7
    const/16 v10, 0x1ad

    if-eq v11, v10, :cond_195

    const/16 v0, 0xc8

    if-ne v11, v0, :cond_18c

    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_10c

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v8, "text/html"

    invoke-virtual {v0, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_104

    goto :goto_10c

    :cond_104
    new-instance v0, Ljava/io/IOException;

    const-string v3, "format"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_e6

    :cond_10c
    :goto_10c
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v8
    :try_end_110
    .catchall {:try_start_e1 .. :try_end_110} :catchall_1a5

    :try_start_110
    new-instance v10, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v10}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_115
    .catchall {:try_start_110 .. :try_end_115} :catchall_17e

    const/16 v0, 0x2000

    :try_start_117
    new-array v0, v0, [B

    :goto_119
    invoke-virtual {v8, v0}, Ljava/io/InputStream;->read([B)I

    move-result v11

    const/4 v14, -0x1

    if-eq v11, v14, :cond_15a

    sget-wide v16, Lmod/netmirror/TamilGunSearch;->generation:J
    :try_end_122
    .catchall {:try_start_117 .. :try_end_122} :catchall_172

    cmp-long v16, v1, v16

    if-eqz v16, :cond_139

    :try_start_126
    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_129
    .catchall {:try_start_126 .. :try_end_129} :catchall_17e

    if-eqz v8, :cond_12e

    :try_start_12b
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_12e
    .catchall {:try_start_12b .. :try_end_12e} :catchall_1a5

    :cond_12e
    :try_start_12e
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    sget-object v0, Lmod/netmirror/TamilGunSearch;->connection:Ljava/net/HttpURLConnection;

    if-ne v0, v9, :cond_138

    const/4 v3, 0x0

    sput-object v3, Lmod/netmirror/TamilGunSearch;->connection:Ljava/net/HttpURLConnection;
    :try_end_138
    .catch Ljava/lang/Exception; {:try_start_12e .. :try_end_138} :catch_1e7

    :cond_138
    return-void

    :cond_139
    :try_start_139
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v16

    cmp-long v16, v16, v4

    if-gtz v16, :cond_154

    const/4 v14, 0x0

    invoke-virtual {v10, v0, v14, v11}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v11

    const/high16 v14, 0x80000

    if-gt v11, v14, :cond_14e

    goto :goto_119

    :cond_14e
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v12}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_153
    throw v0

    :cond_154
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v15}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_153

    :cond_15a
    invoke-virtual {v10, v7}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_15e
    .catchall {:try_start_139 .. :try_end_15e} :catchall_172

    :try_start_15e
    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_161
    .catchall {:try_start_15e .. :try_end_161} :catchall_17e

    if-eqz v8, :cond_166

    :try_start_163
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_166
    .catchall {:try_start_163 .. :try_end_166} :catchall_1a5

    :cond_166
    :try_start_166
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    sget-object v4, Lmod/netmirror/TamilGunSearch;->connection:Ljava/net/HttpURLConnection;

    if-ne v4, v9, :cond_170

    const/4 v4, 0x0

    sput-object v4, Lmod/netmirror/TamilGunSearch;->connection:Ljava/net/HttpURLConnection;
    :try_end_170
    .catch Ljava/lang/Exception; {:try_start_166 .. :try_end_170} :catch_1e7

    :cond_170
    move-object v14, v0

    goto :goto_1bf

    :catchall_172
    move-exception v0

    move-object v3, v0

    :try_start_174
    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_177
    .catchall {:try_start_174 .. :try_end_177} :catchall_178

    goto :goto_17d

    :catchall_178
    move-exception v0

    move-object v4, v0

    :try_start_17a
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_17d
    throw v3
    :try_end_17e
    .catchall {:try_start_17a .. :try_end_17e} :catchall_17e

    :catchall_17e
    move-exception v0

    move-object v3, v0

    if-eqz v8, :cond_18b

    :try_start_182
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_185
    .catchall {:try_start_182 .. :try_end_185} :catchall_186

    goto :goto_18b

    :catchall_186
    move-exception v0

    move-object v4, v0

    :try_start_188
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_18b
    :goto_18b
    throw v3

    :cond_18c
    new-instance v0, Ljava/io/IOException;

    const-string v3, "http"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto/16 :goto_e6

    :cond_195
    const-string v3, "Retry-After"

    invoke-virtual {v9, v3}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v8, v3}, Lmod/netmirror/SourceCooldown;->limit(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lmod/netmirror/SourceCooldown$Waiting;

    invoke-direct {v0}, Lmod/netmirror/SourceCooldown$Waiting;-><init>()V
    :try_end_1a3
    .catchall {:try_start_188 .. :try_end_1a3} :catchall_1a5

    goto/16 :goto_e6

    :catchall_1a5
    move-exception v0

    :try_start_1a6
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    sget-object v3, Lmod/netmirror/TamilGunSearch;->connection:Ljava/net/HttpURLConnection;

    if-ne v3, v9, :cond_1b0

    const/4 v4, 0x0

    sput-object v4, Lmod/netmirror/TamilGunSearch;->connection:Ljava/net/HttpURLConnection;

    :cond_1b0
    :goto_1b0
    throw v0

    :cond_1b1
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v13}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_1b0

    :cond_1b7
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v15}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_1b0

    :cond_1bd
    const/4 v4, 0x0

    move-object v14, v4

    :goto_1bf
    if-eqz v14, :cond_1e1

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v0, v3, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const v4, 0xaae60

    if-gt v0, v4, :cond_1db

    invoke-virtual {v6, v3, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1f8

    :cond_1db
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v12}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_1b0

    :cond_1e1
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v13}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    :try_end_1e6
    .catch Ljava/lang/Exception; {:try_start_1a6 .. :try_end_1e6} :catch_1e7

    goto :goto_1b0

    :catch_1e7
    move-exception v0

    :try_start_1e8
    const-string v3, "error"

    instance-of v0, v0, Lmod/netmirror/SourceCooldown$Waiting;

    if-eqz v0, :cond_1f1

    const-string v0, "TamilGun is limiting requests. Try again after the waiting period."

    goto :goto_1f3

    :cond_1f1
    const-string v0, "TamilGun search is unavailable. Try again later."

    :goto_1f3
    invoke-virtual {v6, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1f6
    .catch Ljava/lang/Exception; {:try_start_1e8 .. :try_end_1f6} :catch_1f7

    goto :goto_1f8

    :catch_1f7
    move-exception v0

    :goto_1f8
    sget-wide v3, Lmod/netmirror/TamilGunSearch;->generation:J

    cmp-long v0, v1, v3

    if-eqz v0, :cond_1ff

    return-void

    :cond_1ff
    sget-object v0, Lmod/netmirror/TamilGunSearch;->main:Landroid/os/Handler;

    new-instance v3, Lmod/netmirror/TamilGunSearch$$ExternalSyntheticLambda1;

    move-object/from16 v4, p6

    invoke-direct {v3, v1, v2, v4, v6}, Lmod/netmirror/TamilGunSearch$$ExternalSyntheticLambda1;-><init>(JLandroid/webkit/WebView;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static page(Ljava/lang/String;)Z
    .registers 4

    .line 7
    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/net/URI;

    invoke-direct {v1, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v2, 0x800

    if-ge p0, v2, :cond_44

    const-string p0, "https"

    invoke-virtual {v1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_44

    invoke-virtual {v1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lmod/netmirror/TamilGunSearch;->host(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_44

    invoke-virtual {v1}, Ljava/net/URI;->getRawUserInfo()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_44

    invoke-virtual {v1}, Ljava/net/URI;->getPort()I

    move-result p0

    const/4 v2, -0x1

    if-ne p0, v2, :cond_44

    invoke-virtual {v1}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object p0

    const-string v2, "/video/"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_44

    invoke-virtual {v1}, Ljava/net/URI;->getRawQuery()Ljava/lang/String;

    move-result-object p0
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_41} :catch_45

    if-nez p0, :cond_44

    const/4 v0, 0x1

    :cond_44
    return v0

    :catch_45
    move-exception p0

    return v0
.end method

###### Class mod.netmirror.TamilGunSearch$$ExternalSyntheticLambda0 (mod.netmirror.TamilGunSearch$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/TamilGunSearch$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/content/Context;

.field public final synthetic f$4:J

.field public final synthetic f$5:Landroid/webkit/WebView;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;ZLjava/lang/String;Landroid/content/Context;JLandroid/webkit/WebView;)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/TamilGunSearch$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    iput-boolean p2, p0, Lmod/netmirror/TamilGunSearch$$ExternalSyntheticLambda0;->f$1:Z

    iput-object p3, p0, Lmod/netmirror/TamilGunSearch$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lmod/netmirror/TamilGunSearch$$ExternalSyntheticLambda0;->f$3:Landroid/content/Context;

    iput-wide p5, p0, Lmod/netmirror/TamilGunSearch$$ExternalSyntheticLambda0;->f$4:J

    iput-object p7, p0, Lmod/netmirror/TamilGunSearch$$ExternalSyntheticLambda0;->f$5:Landroid/webkit/WebView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    .line 0
    iget-object v0, p0, Lmod/netmirror/TamilGunSearch$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    iget-boolean v1, p0, Lmod/netmirror/TamilGunSearch$$ExternalSyntheticLambda0;->f$1:Z

    iget-object v2, p0, Lmod/netmirror/TamilGunSearch$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lmod/netmirror/TamilGunSearch$$ExternalSyntheticLambda0;->f$3:Landroid/content/Context;

    iget-wide v4, p0, Lmod/netmirror/TamilGunSearch$$ExternalSyntheticLambda0;->f$4:J

    iget-object v6, p0, Lmod/netmirror/TamilGunSearch$$ExternalSyntheticLambda0;->f$5:Landroid/webkit/WebView;

    invoke-static/range {v0 .. v6}, Lmod/netmirror/TamilGunSearch;->lambda$consume$1(Ljava/lang/String;ZLjava/lang/String;Landroid/content/Context;JLandroid/webkit/WebView;)V

    return-void
.end method

###### Class mod.netmirror.TamilGunSearch$$ExternalSyntheticLambda1 (mod.netmirror.TamilGunSearch$$ExternalSyntheticLambda1)
.class public final synthetic Lmod/netmirror/TamilGunSearch$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:J

.field public final synthetic f$1:Landroid/webkit/WebView;

.field public final synthetic f$2:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(JLandroid/webkit/WebView;Lorg/json/JSONObject;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lmod/netmirror/TamilGunSearch$$ExternalSyntheticLambda1;->f$0:J

    iput-object p3, p0, Lmod/netmirror/TamilGunSearch$$ExternalSyntheticLambda1;->f$1:Landroid/webkit/WebView;

    iput-object p4, p0, Lmod/netmirror/TamilGunSearch$$ExternalSyntheticLambda1;->f$2:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-wide v0, p0, Lmod/netmirror/TamilGunSearch$$ExternalSyntheticLambda1;->f$0:J

    iget-object v2, p0, Lmod/netmirror/TamilGunSearch$$ExternalSyntheticLambda1;->f$1:Landroid/webkit/WebView;

    iget-object v3, p0, Lmod/netmirror/TamilGunSearch$$ExternalSyntheticLambda1;->f$2:Lorg/json/JSONObject;

    invoke-static {v0, v1, v2, v3}, Lmod/netmirror/TamilGunSearch;->lambda$consume$0(JLandroid/webkit/WebView;Lorg/json/JSONObject;)V

    return-void
.end method
