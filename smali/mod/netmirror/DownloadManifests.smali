###### Class mod.netmirror.DownloadManifests (mod.netmirror.DownloadManifests)
.class final Lmod/netmirror/DownloadManifests;
.super Ljava/lang/Object;
.source "DownloadManifests.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmod/netmirror/DownloadManifests$Result;
    }
.end annotation


# static fields
.field private static context:Landroid/content/Context;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static app()Landroid/content/Context;
    .registers 1

    .line 4
    sget-object v0, Lmod/netmirror/DownloadManifests;->context:Landroid/content/Context;

    return-object v0
.end method

.method static context(Landroid/content/Context;)V
    .registers 1

    .line 4
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lmod/netmirror/DownloadManifests;->context:Landroid/content/Context;

    return-void
.end method

.method static load(Ljava/lang/String;Lorg/json/JSONObject;)Lmod/netmirror/DownloadManifests$Result;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    const/4 v2, 0x5

    if-ge v1, v2, :cond_14f

    invoke-static {p0}, Lmod/netmirror/HlsManifest;->remote(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_147

    invoke-static {}, Lmod/netmirror/DownloadManifests;->app()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_18

    invoke-static {}, Lmod/netmirror/DownloadManifests;->app()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, p0}, Lmod/netmirror/SourceCooldown;->check(Landroid/content/Context;Ljava/lang/String;)V

    :cond_18
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v3, 0x3a98

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v3, 0x4e20

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v3, "agent"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "User-Agent"

    invoke-virtual {v2, v4, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "referer"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "Referer"

    invoke-virtual {v2, v4, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "Accept-Encoding"

    const-string v4, "identity"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v3

    invoke-virtual {v3, p0}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_5c

    const-string v4, "Cookie"

    invoke-virtual {v2, v4, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5c
    :try_start_5c
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    const/16 v4, 0x12c

    if-lt v3, v4, :cond_8d

    const/16 v4, 0x190

    if-ge v3, v4, :cond_8d

    const-string v3, "Location"

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_85

    new-instance v4, Ljava/net/URL;

    new-instance v5, Ljava/net/URL;

    invoke-direct {v5, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v5, v3}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_7e
    .catchall {:try_start_5c .. :try_end_7e} :catchall_142

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2

    :cond_85
    :try_start_85
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Video server returned an invalid redirect"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_8c
    throw p0

    :cond_8d
    const/16 p1, 0x1ad

    if-ne v3, p1, :cond_aa

    invoke-static {}, Lmod/netmirror/DownloadManifests;->app()Landroid/content/Context;

    move-result-object p1

    if-eqz p1, :cond_a4

    invoke-static {}, Lmod/netmirror/DownloadManifests;->app()Landroid/content/Context;

    move-result-object p1

    const-string v0, "Retry-After"

    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p0, v0}, Lmod/netmirror/SourceCooldown;->limit(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_a4
    new-instance p0, Lmod/netmirror/SourceCooldown$Waiting;

    invoke-direct {p0}, Lmod/netmirror/SourceCooldown$Waiting;-><init>()V

    goto :goto_8c

    :cond_aa
    const/16 p0, 0xc8

    if-ne v3, p0, :cond_122

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0
    :try_end_b2
    .catchall {:try_start_85 .. :try_end_b2} :catchall_142

    :try_start_b2
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_b7
    .catchall {:try_start_b2 .. :try_end_b7} :catchall_116

    const/16 v1, 0x2000

    :try_start_b9
    new-array v1, v1, [B

    :goto_bb
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-ltz v3, :cond_e8

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v4

    if-nez v4, :cond_e0

    invoke-virtual {p1, v1, v0, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    const v4, 0x1e8480

    if-gt v3, v4, :cond_d8

    goto :goto_bb

    :cond_d8
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Video playlist is too large"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_df
    throw v0

    :cond_e0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Download options cancelled"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_df

    :cond_e8
    new-instance v0, Lmod/netmirror/DownloadManifests$Result;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v4, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v0, v1, v3}, Lmod/netmirror/DownloadManifests$Result;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_100
    .catchall {:try_start_b9 .. :try_end_100} :catchall_10c

    :try_start_100
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_103
    .catchall {:try_start_100 .. :try_end_103} :catchall_116

    if-eqz p0, :cond_108

    :try_start_105
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_108
    .catchall {:try_start_105 .. :try_end_108} :catchall_142

    :cond_108
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v0

    :catchall_10c
    move-exception v0

    :try_start_10d
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_110
    .catchall {:try_start_10d .. :try_end_110} :catchall_111

    goto :goto_115

    :catchall_111
    move-exception p1

    :try_start_112
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_115
    throw v0
    :try_end_116
    .catchall {:try_start_112 .. :try_end_116} :catchall_116

    :catchall_116
    move-exception p1

    if-eqz p0, :cond_121

    :try_start_119
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_11c
    .catchall {:try_start_119 .. :try_end_11c} :catchall_11d

    goto :goto_121

    :catchall_11d
    move-exception p0

    :try_start_11e
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_121
    :goto_121
    throw p1

    :cond_122
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Video server returned "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ". Reopen this title and try again."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    :try_end_140
    .catchall {:try_start_11e .. :try_end_140} :catchall_142

    goto/16 :goto_8c

    :catchall_142
    move-exception p0

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    throw p0

    :cond_147
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Unsupported video address"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 9
    :cond_14f
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Too many video redirects"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static size(Ljava/lang/String;Lorg/json/JSONObject;)J
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 5
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    const/4 v2, 0x5

    const-wide/16 v3, 0x0

    if-ge v1, v2, :cond_be

    invoke-static {p0}, Lmod/netmirror/DownloadFile;->supported(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_e

    return-wide v3

    :cond_e
    invoke-static {}, Lmod/netmirror/DownloadManifests;->app()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_1b

    invoke-static {}, Lmod/netmirror/DownloadManifests;->app()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, p0}, Lmod/netmirror/SourceCooldown;->check(Landroid/content/Context;Ljava/lang/String;)V

    :cond_1b
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const-string v5, "HEAD"

    invoke-virtual {v2, v5}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v5, 0x2710

    invoke-virtual {v2, v5}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v2, v5}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v5, "agent"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "User-Agent"

    invoke-virtual {v2, v6, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "referer"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "Referer"

    invoke-virtual {v2, v6, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "Accept-Encoding"

    const-string v6, "identity"

    invoke-virtual {v2, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v5

    invoke-virtual {v5, p0}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_62

    const-string v6, "Cookie"

    invoke-virtual {v2, v6, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_62
    :try_start_62
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v5

    const/16 v6, 0x12c

    if-lt v5, v6, :cond_8f

    const/16 v6, 0x190

    if-ge v5, v6, :cond_8f

    const-string v5, "Location"

    invoke-virtual {v2, v5}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_74
    .catchall {:try_start_62 .. :try_end_74} :catchall_b9

    if-nez v5, :cond_7a

    :cond_76
    :goto_76
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    return-wide v3

    :cond_7a
    :try_start_7a
    new-instance v3, Ljava/net/URL;

    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v4, v5}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_88
    .catchall {:try_start_7a .. :try_end_88} :catchall_b9

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2

    :cond_8f
    const/16 p1, 0x1ad

    if-ne v5, p1, :cond_ac

    :try_start_93
    invoke-static {}, Lmod/netmirror/DownloadManifests;->app()Landroid/content/Context;

    move-result-object p1

    if-eqz p1, :cond_a6

    invoke-static {}, Lmod/netmirror/DownloadManifests;->app()Landroid/content/Context;

    move-result-object p1

    const-string v0, "Retry-After"

    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p0, v0}, Lmod/netmirror/SourceCooldown;->limit(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_a6
    new-instance p0, Lmod/netmirror/SourceCooldown$Waiting;

    invoke-direct {p0}, Lmod/netmirror/SourceCooldown$Waiting;-><init>()V

    throw p0

    :cond_ac
    const/16 p0, 0xc8

    if-ne v5, p0, :cond_76

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide p0

    invoke-static {v3, v4, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3
    :try_end_b8
    .catchall {:try_start_93 .. :try_end_b8} :catchall_b9

    goto :goto_76

    :catchall_b9
    move-exception p0

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    throw p0

    :cond_be
    return-wide v3
.end method

###### Class mod.netmirror.DownloadManifests.Result (mod.netmirror.DownloadManifests$Result)
.class final Lmod/netmirror/DownloadManifests$Result;
.super Ljava/lang/Object;
.source "DownloadManifests.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/DownloadManifests;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Result"
.end annotation


# instance fields
.field address:Ljava/lang/String;

.field text:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/DownloadManifests$Result;->address:Ljava/lang/String;

    iput-object p2, p0, Lmod/netmirror/DownloadManifests$Result;->text:Ljava/lang/String;

    return-void
.end method
