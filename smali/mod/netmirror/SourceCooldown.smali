###### Class mod.netmirror.SourceCooldown (mod.netmirror.SourceCooldown)
.class final Lmod/netmirror/SourceCooldown;
.super Ljava/lang/Object;
.source "SourceCooldown.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmod/netmirror/SourceCooldown$Waiting;
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static allow(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 7

    .line 11
    invoke-static {p0, p1}, Lmod/netmirror/SourceCooldown;->remaining(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    const/4 v2, 0x1

    if-gtz p1, :cond_c

    return v2

    :cond_c
    instance-of p1, p0, Landroid/app/Activity;

    if-eqz p1, :cond_3e

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Source limit \u00b7 Try again in about "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-wide/32 v3, 0xea5f

    add-long/2addr v0, v3

    const-wide/32 v3, 0xea60

    div-long/2addr v0, v3

    const-wide/16 v3, 0x1

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " min"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_3e
    const/4 p0, 0x0

    return p0
.end method

.method static check(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lmod/netmirror/SourceCooldown$Waiting;
        }
    .end annotation

    .line 10
    invoke-static {p0, p1}, Lmod/netmirror/SourceCooldown;->remaining(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide p0

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-gtz p0, :cond_b

    return-void

    :cond_b
    new-instance p0, Lmod/netmirror/SourceCooldown$Waiting;

    invoke-direct {p0}, Lmod/netmirror/SourceCooldown$Waiting;-><init>()V

    throw p0
.end method

.method static key(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 5
    :try_start_0
    new-instance v0, Ljava/net/URI;

    invoke-direct {v0, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    return-object p0

    :catch_10
    move-exception p0

    const-string p0, ""

    return-object p0
.end method

.method static limit(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    .line 7
    invoke-static {p1}, Lmod/netmirror/SourceCooldown;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5e

    const-string v0, "drt-source-waits"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p2, v0, v1}, Lmod/netmirror/SourceCooldown;->until(Ljava/lang/String;J)J

    move-result-wide v0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-wide/16 v2, 0x0

    invoke-interface {p0, p1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    invoke-interface {p2, p1, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "http429|"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p0

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    invoke-interface {p2, v4, p0, p1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_5e
    return-void
.end method

.method static mediaTimer(JJZLjava/lang/String;)Z
    .registers 8

    .line 8
    invoke-static {p5}, Lmod/netmirror/DownloadIssue;->code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    if-eqz p4, :cond_33

    const-wide/16 v0, 0x0

    cmp-long p4, p2, v0

    if-lez p4, :cond_33

    sub-long/2addr p0, p2

    const-wide/32 p2, 0x48c10

    cmp-long p2, p0, p2

    if-ltz p2, :cond_33

    const-wide/32 p2, 0x493e0

    cmp-long p0, p0, p2

    if-gtz p0, :cond_33

    const-string p0, "FILE_FORMAT"

    const-string p1, "REPEATED_SEGMENTS"

    const-string p2, "HTML_RESPONSE"

    const-string p3, "SEGMENT_FORMAT"

    filled-new-array {p2, p3, p0, p1}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_33

    const/4 p0, 0x1

    goto :goto_34

    :cond_33
    const/4 p0, 0x0

    :goto_34
    return p0
.end method

.method static remaining(Landroid/content/Context;Ljava/lang/String;)J
    .registers 24

    .line 9
    invoke-static/range {p1 .. p1}, Lmod/netmirror/SourceCooldown;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_d

    return-wide v2

    :cond_d
    const-string v1, "drt-source-waits"

    const/4 v4, 0x0

    move-object/from16 v5, p0

    invoke-virtual {v5, v1, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-interface {v1, v0, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v14

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "http429|"

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v1, v8, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v10

    cmp-long v8, v14, v6

    if-lez v8, :cond_d4

    cmp-long v8, v10, v6

    if-gtz v8, :cond_d4

    invoke-static/range {p0 .. p0}, Lmod/netmirror/HlsDownloads;->entries(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v5

    move v8, v4

    move/from16 v16, v8

    :goto_44
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v4, v9, :cond_b5

    invoke-virtual {v5, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    if-eqz v9, :cond_aa

    const-string v12, "url"

    invoke-virtual {v9, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lmod/netmirror/SourceCooldown;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_64

    move-wide/from16 v20, v10

    move-object v3, v13

    goto :goto_ad

    :cond_64
    const-string v12, "error"

    invoke-virtual {v9, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    const-string v12, "RATE_LIMIT"

    invoke-static/range {v17 .. v17}, Lmod/netmirror/DownloadIssue;->code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_78

    const/4 v2, 0x1

    goto :goto_79

    :cond_78
    move v2, v8

    :goto_79
    const-string v8, "status"

    invoke-virtual {v9, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v12, "failed"

    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_a5

    const-string v8, "updated"

    invoke-virtual {v9, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v18

    const-string v8, "sourceRejected"

    invoke-virtual {v9, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v12

    move-wide v8, v14

    move-wide/from16 v20, v10

    move-wide/from16 v10, v18

    move-object v3, v13

    move-object/from16 v13, v17

    invoke-static/range {v8 .. v13}, Lmod/netmirror/SourceCooldown;->mediaTimer(JJZLjava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_a8

    move v8, v2

    const/16 v16, 0x1

    goto :goto_ad

    :cond_a5
    move-wide/from16 v20, v10

    move-object v3, v13

    :cond_a8
    move v8, v2

    goto :goto_ad

    :cond_aa
    move-wide/from16 v20, v10

    move-object v3, v13

    :goto_ad
    add-int/lit8 v4, v4, 0x1

    move-object v13, v3

    move-wide/from16 v10, v20

    const-wide/16 v2, 0x0

    goto :goto_44

    :cond_b5
    move-wide/from16 v20, v10

    move-object v3, v13

    if-eqz v16, :cond_d7

    if-nez v8, :cond_d7

    const-wide/16 v4, 0x0

    invoke-interface {v1, v0, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v8

    cmp-long v2, v8, v14

    if-nez v2, :cond_d7

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    const-wide/16 v14, 0x0

    goto :goto_d7

    :cond_d4
    move-wide/from16 v20, v10

    move-object v3, v13

    :cond_d7
    :goto_d7
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-wide/from16 v2, v20

    invoke-interface {v1, v0, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    invoke-static {v14, v15, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    sub-long/2addr v0, v6

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method static until(Ljava/lang/String;J)J
    .registers 11

    .line 6
    if-eqz p0, :cond_5b

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :try_start_6
    const-string v0, "[0-9]+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    const-wide v2, 0x7fffffffffffffffL

    sub-long v4, v2, p1

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_1c} :catch_25

    cmp-long p0, v0, v4

    if-lez p0, :cond_21

    goto :goto_24

    :cond_21
    mul-long/2addr v0, v6

    add-long v2, p1, v0

    :goto_24
    return-wide v2

    :catch_25
    move-exception v0

    :cond_26
    const-string v0, "EEEE, dd-MMM-yy HH:mm:ss zzz"

    const-string v1, "EEE MMM d HH:mm:ss yyyy"

    const-string v2, "EEE, dd MMM yyyy HH:mm:ss zzz"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_32
    const/4 v3, 0x3

    if-ge v2, v3, :cond_5b

    aget-object v3, v0, v2

    :try_start_37
    new-instance v4, Ljava/text/SimpleDateFormat;

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v4, v3, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {v4, v1}, Ljava/text/SimpleDateFormat;->setLenient(Z)V

    const-string v3, "GMT"

    invoke-static {v3}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    invoke-virtual {v4, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v3
    :try_end_52
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_52} :catch_57

    cmp-long v5, v3, p1

    if-lez v5, :cond_58

    return-wide v3

    :catch_57
    move-exception v3

    :cond_58
    add-int/lit8 v2, v2, 0x1

    goto :goto_32

    :cond_5b
    const-wide/16 v0, 0x7530

    add-long/2addr p1, v0

    return-wide p1
.end method

###### Class mod.netmirror.SourceCooldown.Waiting (mod.netmirror.SourceCooldown$Waiting)
.class final Lmod/netmirror/SourceCooldown$Waiting;
.super Ljava/io/IOException;
.source "SourceCooldown.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/SourceCooldown;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Waiting"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 2

    .line 4
    const-string v0, "The source is limiting requests. Wait before trying this download again."

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-void
.end method
