###### Class mod.netmirror.LocalHlsServer (mod.netmirror.LocalHlsServer)
.class public final Lmod/netmirror/LocalHlsServer;
.super Ljava/lang/Object;
.source "LocalHlsServer.java"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field private final clients:Ljava/util/concurrent/ExecutorService;

.field private volatile closed:Z

.field private final directory:Ljava/io/File;

.field private final socket:Ljava/net/ServerSocket;

.field private final token:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lmod/netmirror/LocalHlsServer;->token:Ljava/lang/String;

    const/4 v0, 0x3

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lmod/netmirror/LocalHlsServer;->clients:Ljava/util/concurrent/ExecutorService;

    .line 7
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lmod/netmirror/LocalHlsServer;->directory:Ljava/io/File;

    new-instance p1, Ljava/net/ServerSocket;

    const-string v0, "127.0.0.1"

    invoke-static {v0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0xc

    invoke-direct {p1, v1, v2, v0}, Ljava/net/ServerSocket;-><init>(IILjava/net/InetAddress;)V

    iput-object p1, p0, Lmod/netmirror/LocalHlsServer;->socket:Ljava/net/ServerSocket;

    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lmod/netmirror/LocalHlsServer$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lmod/netmirror/LocalHlsServer$$ExternalSyntheticLambda1;-><init>(Lmod/netmirror/LocalHlsServer;)V

    const-string v1, "Offline video server"

    invoke-direct {p1, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static reply(Ljava/io/OutputStream;ILjava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 10
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HTTP/1.1 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\r\nContent-Length: 0\r\nConnection: close\r\n\r\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method

.method private serve(Ljava/net/Socket;)V
    .registers 26

    .line 9
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "/"

    const/16 v3, 0x3a98

    :try_start_8
    invoke-virtual {v2, v3}, Ljava/net/Socket;->setSoTimeout(I)V

    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    sget-object v6, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v4, v5, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4
    :try_end_1f
    .catchall {:try_start_8 .. :try_end_1f} :catchall_24f

    if-nez v4, :cond_27

    if-eqz v2, :cond_26

    :try_start_23
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_26} :catch_25d

    :cond_26
    return-void

    :cond_27
    :try_start_27
    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    const/4 v6, 0x0

    move v7, v6

    :goto_34
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_67

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_67

    add-int/lit8 v9, v7, 0x1

    const/16 v10, 0x32

    if-ge v7, v10, :cond_67

    const/16 v7, 0x3a

    invoke-virtual {v8, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    if-lez v7, :cond_65

    invoke-virtual {v8, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v10, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v8, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v10, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_65
    move v7, v9

    goto :goto_34

    :cond_67
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    array-length v7, v4

    const/4 v8, 0x2

    if-lt v7, v8, :cond_242

    const-string v7, "GET"

    aget-object v9, v4, v6

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_77
    .catchall {:try_start_27 .. :try_end_77} :catchall_24f

    const-string v9, "HEAD"

    if-nez v7, :cond_85

    :try_start_7b
    aget-object v7, v4, v6

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_85

    goto/16 :goto_242

    :cond_85
    const/4 v7, 0x1

    aget-object v10, v4, v7

    const-string v11, "\\?"

    invoke-virtual {v10, v11, v8}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v10

    aget-object v10, v10, v6

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-object v12, v1, Lmod/netmirror/LocalHlsServer;->token:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12
    :try_end_ab
    .catchall {:try_start_7b .. :try_end_ab} :catchall_24f

    const-string v13, "Not Found"

    const/16 v14, 0x194

    if-nez v12, :cond_ba

    :try_start_b1
    invoke-static {v3, v14, v13}, Lmod/netmirror/LocalHlsServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;)V
    :try_end_b4
    .catchall {:try_start_b1 .. :try_end_b4} :catchall_24f

    if-eqz v2, :cond_b9

    :try_start_b6
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V
    :try_end_b9
    .catch Ljava/lang/Exception; {:try_start_b6 .. :try_end_b9} :catch_25d

    :cond_b9
    return-void

    :cond_ba
    :try_start_ba
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    const-string v11, "(?:master|video|audio)\\.m3u8|[va][0-9]{5}\\.seg"

    invoke-virtual {v10, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_d3

    invoke-static {v3, v14, v13}, Lmod/netmirror/LocalHlsServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;)V
    :try_end_cd
    .catchall {:try_start_ba .. :try_end_cd} :catchall_24f

    if-eqz v2, :cond_d2

    :try_start_cf
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V
    :try_end_d2
    .catch Ljava/lang/Exception; {:try_start_cf .. :try_end_d2} :catch_25d

    :cond_d2
    return-void

    :cond_d3
    :try_start_d3
    new-instance v11, Ljava/io/File;

    iget-object v12, v1, Lmod/netmirror/LocalHlsServer;->directory:Ljava/io/File;

    invoke-direct {v11, v12, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v11}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v11

    iget-object v12, v1, Lmod/netmirror/LocalHlsServer;->directory:Ljava/io/File;

    invoke-virtual {v11}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v15

    invoke-virtual {v12, v15}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_239

    invoke-virtual {v11}, Ljava/io/File;->isFile()Z

    move-result v12

    if-nez v12, :cond_f2

    goto/16 :goto_239

    :cond_f2
    invoke-virtual {v11}, Ljava/io/File;->length()J

    move-result-wide v12

    const-wide/16 v14, 0x1

    move-object/from16 v17, v9

    sub-long v8, v12, v14

    const-string v6, "range"

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const-wide/16 v18, 0x0

    if-eqz v5, :cond_159

    const-string v6, "bytes=(\\d+)-(\\d*)"

    invoke-static {v6}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    move-result v6
    :try_end_116
    .catchall {:try_start_d3 .. :try_end_116} :catchall_24f

    const-string v14, "Range Not Satisfiable"

    const/16 v15, 0x1a0

    if-nez v6, :cond_125

    :try_start_11c
    invoke-static {v3, v15, v14}, Lmod/netmirror/LocalHlsServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;)V
    :try_end_11f
    .catchall {:try_start_11c .. :try_end_11f} :catchall_24f

    if-eqz v2, :cond_124

    :try_start_121
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V
    :try_end_124
    .catch Ljava/lang/Exception; {:try_start_121 .. :try_end_124} :catch_25d

    :cond_124
    return-void

    :cond_125
    :try_start_125
    invoke-virtual {v5, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v22

    const/4 v6, 0x2

    invoke-virtual {v5, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-nez v16, :cond_144

    invoke-virtual {v5, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    invoke-static {v8, v9, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    :cond_144
    cmp-long v5, v22, v8

    if-gtz v5, :cond_150

    cmp-long v5, v22, v12

    if-ltz v5, :cond_14d

    goto :goto_150

    :cond_14d
    move-wide/from16 v5, v22

    goto :goto_15c

    :cond_150
    :goto_150
    invoke-static {v3, v15, v14}, Lmod/netmirror/LocalHlsServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;)V
    :try_end_153
    .catchall {:try_start_125 .. :try_end_153} :catchall_24f

    if-eqz v2, :cond_158

    :try_start_155
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V
    :try_end_158
    .catch Ljava/lang/Exception; {:try_start_155 .. :try_end_158} :catch_25d

    :cond_158
    return-void

    :cond_159
    move-wide/from16 v5, v18

    const/4 v7, 0x0

    :goto_15c
    :try_start_15c
    const-string v14, ".m3u8"

    invoke-virtual {v10, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_167

    const-string v10, "application/vnd.apple.mpegurl"

    goto :goto_169

    :cond_167
    const-string v10, "application/octet-stream"

    :goto_169
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "HTTP/1.1 "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    if-eqz v7, :cond_179

    const-string v15, "206 Partial Content"

    goto :goto_17b

    :cond_179
    const-string v15, "200 OK"

    :goto_17b
    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, "\r\nContent-Type: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v14, "\r\nContent-Length: "

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    sub-long v14, v8, v5

    const-wide/16 v20, 0x1

    add-long v14, v14, v20

    invoke-virtual {v10, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v1, "\r\nAccept-Ranges: bytes\r\nCache-Control: no-store\r\nConnection: close\r\n"

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1
    :try_end_19f
    .catchall {:try_start_15c .. :try_end_19f} :catchall_24f

    const-string v10, "\r\n"

    if-eqz v7, :cond_1cf

    :try_start_1a3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-wide/from16 v20, v14

    const-string v14, "Content-Range: bytes "

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v14, "-"

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1d3

    :cond_1cf
    move-wide/from16 v20, v14

    const-string v0, ""

    :goto_1d3
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/io/OutputStream;->write([B)V

    const/4 v0, 0x0

    aget-object v1, v4, v0

    move-object/from16 v0, v17

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_1f1
    .catchall {:try_start_1a3 .. :try_end_1f1} :catchall_24f

    if-eqz v0, :cond_1f9

    if-eqz v2, :cond_1f8

    :try_start_1f5
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V
    :try_end_1f8
    .catch Ljava/lang/Exception; {:try_start_1f5 .. :try_end_1f8} :catch_25d

    :cond_1f8
    return-void

    :cond_1f9
    :try_start_1f9
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v0, "r"

    invoke-direct {v1, v11, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_200
    .catchall {:try_start_1f9 .. :try_end_200} :catchall_24f

    :try_start_200
    invoke-virtual {v1, v5, v6}, Ljava/io/RandomAccessFile;->seek(J)V

    const/high16 v0, 0x10000

    new-array v4, v0, [B

    move-wide/from16 v14, v20

    :goto_209
    cmp-long v5, v14, v18

    if-lez v5, :cond_221

    int-to-long v5, v0

    invoke-static {v5, v6, v14, v15}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    long-to-int v5, v5

    const/4 v6, 0x0

    invoke-virtual {v1, v4, v6, v5}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result v5

    if-gez v5, :cond_21b

    goto :goto_221

    :cond_21b
    invoke-virtual {v3, v4, v6, v5}, Ljava/io/OutputStream;->write([BII)V
    :try_end_21e
    .catchall {:try_start_200 .. :try_end_21e} :catchall_22d

    int-to-long v7, v5

    sub-long/2addr v14, v7

    goto :goto_209

    :cond_221
    :goto_221
    :try_start_221
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    invoke-virtual {v3}, Ljava/io/OutputStream;->flush()V
    :try_end_227
    .catchall {:try_start_221 .. :try_end_227} :catchall_24f

    if-eqz v2, :cond_25e

    :try_start_229
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V
    :try_end_22c
    .catch Ljava/lang/Exception; {:try_start_229 .. :try_end_22c} :catch_25d

    goto :goto_25e

    :catchall_22d
    move-exception v0

    move-object v3, v0

    :try_start_22f
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_232
    .catchall {:try_start_22f .. :try_end_232} :catchall_233

    goto :goto_238

    :catchall_233
    move-exception v0

    move-object v1, v0

    :try_start_235
    invoke-virtual {v3, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_238
    throw v3

    :cond_239
    :goto_239
    invoke-static {v3, v14, v13}, Lmod/netmirror/LocalHlsServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;)V
    :try_end_23c
    .catchall {:try_start_235 .. :try_end_23c} :catchall_24f

    if-eqz v2, :cond_241

    :try_start_23e
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V
    :try_end_241
    .catch Ljava/lang/Exception; {:try_start_23e .. :try_end_241} :catch_25d

    :cond_241
    return-void

    :cond_242
    :goto_242
    :try_start_242
    const-string v0, "Method Not Allowed"

    const/16 v1, 0x195

    invoke-static {v3, v1, v0}, Lmod/netmirror/LocalHlsServer;->reply(Ljava/io/OutputStream;ILjava/lang/String;)V
    :try_end_249
    .catchall {:try_start_242 .. :try_end_249} :catchall_24f

    if-eqz v2, :cond_24e

    :try_start_24b
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V
    :try_end_24e
    .catch Ljava/lang/Exception; {:try_start_24b .. :try_end_24e} :catch_25d

    :cond_24e
    return-void

    :catchall_24f
    move-exception v0

    move-object v1, v0

    if-eqz v2, :cond_25c

    :try_start_253
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V
    :try_end_256
    .catchall {:try_start_253 .. :try_end_256} :catchall_257

    goto :goto_25c

    :catchall_257
    move-exception v0

    move-object v2, v0

    :try_start_259
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_25c
    :goto_25c
    throw v1
    :try_end_25d
    .catch Ljava/lang/Exception; {:try_start_259 .. :try_end_25d} :catch_25d

    :catch_25d
    move-exception v0

    :cond_25e
    :goto_25e
    return-void
.end method


# virtual methods
.method public address()Ljava/lang/String;
    .registers 3

    .line 8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http://127.0.0.1:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lmod/netmirror/LocalHlsServer;->socket:Ljava/net/ServerSocket;

    invoke-virtual {v1}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lmod/netmirror/LocalHlsServer;->token:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/master.m3u8"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public close()V
    .registers 2

    .line 11
    iget-boolean v0, p0, Lmod/netmirror/LocalHlsServer;->closed:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lmod/netmirror/LocalHlsServer;->closed:Z

    :try_start_8
    iget-object v0, p0, Lmod/netmirror/LocalHlsServer;->socket:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_d} :catch_e

    goto :goto_f

    :catch_e
    move-exception v0

    :goto_f
    iget-object v0, p0, Lmod/netmirror/LocalHlsServer;->clients:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-void
.end method

.method synthetic lambda$new$0$mod-netmirror-LocalHlsServer(Ljava/net/Socket;)V
    .registers 2

    .line 7
    invoke-direct {p0, p1}, Lmod/netmirror/LocalHlsServer;->serve(Ljava/net/Socket;)V

    return-void
.end method

.method synthetic lambda$new$1$mod-netmirror-LocalHlsServer()V
    .registers 4

    .line 7
    :cond_0
    :goto_0
    iget-boolean v0, p0, Lmod/netmirror/LocalHlsServer;->closed:Z

    if-nez v0, :cond_20

    :try_start_4
    iget-object v0, p0, Lmod/netmirror/LocalHlsServer;->socket:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v0

    iget-object v1, p0, Lmod/netmirror/LocalHlsServer;->clients:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lmod/netmirror/LocalHlsServer$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lmod/netmirror/LocalHlsServer$$ExternalSyntheticLambda0;-><init>(Lmod/netmirror/LocalHlsServer;Ljava/net/Socket;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_14} :catch_17
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_4 .. :try_end_14} :catch_15

    goto :goto_0

    :catch_15
    move-exception v0

    goto :goto_18

    :catch_17
    move-exception v0

    :goto_18
    iget-boolean v0, p0, Lmod/netmirror/LocalHlsServer;->closed:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lmod/netmirror/LocalHlsServer;->close()V

    goto :goto_0

    :cond_20
    return-void
.end method

###### Class mod.netmirror.LocalHlsServer$$ExternalSyntheticLambda0 (mod.netmirror.LocalHlsServer$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/LocalHlsServer$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/LocalHlsServer;

.field public final synthetic f$1:Ljava/net/Socket;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/LocalHlsServer;Ljava/net/Socket;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/LocalHlsServer$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/LocalHlsServer;

    iput-object p2, p0, Lmod/netmirror/LocalHlsServer$$ExternalSyntheticLambda0;->f$1:Ljava/net/Socket;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/LocalHlsServer$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/LocalHlsServer;

    iget-object v1, p0, Lmod/netmirror/LocalHlsServer$$ExternalSyntheticLambda0;->f$1:Ljava/net/Socket;

    invoke-virtual {v0, v1}, Lmod/netmirror/LocalHlsServer;->lambda$new$0$mod-netmirror-LocalHlsServer(Ljava/net/Socket;)V

    return-void
.end method

###### Class mod.netmirror.LocalHlsServer$$ExternalSyntheticLambda1 (mod.netmirror.LocalHlsServer$$ExternalSyntheticLambda1)
.class public final synthetic Lmod/netmirror/LocalHlsServer$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/LocalHlsServer;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/LocalHlsServer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/LocalHlsServer$$ExternalSyntheticLambda1;->f$0:Lmod/netmirror/LocalHlsServer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/LocalHlsServer$$ExternalSyntheticLambda1;->f$0:Lmod/netmirror/LocalHlsServer;

    invoke-virtual {v0}, Lmod/netmirror/LocalHlsServer;->lambda$new$1$mod-netmirror-LocalHlsServer()V

    return-void
.end method
