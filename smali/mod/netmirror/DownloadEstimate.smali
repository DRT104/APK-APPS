###### Class mod.netmirror.DownloadEstimate (mod.netmirror.DownloadEstimate)
.class final Lmod/netmirror/DownloadEstimate;
.super Ljava/lang/Object;
.source "DownloadEstimate.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static bytes(DJ)J
    .registers 7

    .line 5
    const-wide/16 v0, 0x0

    cmpl-double v0, p0, v0

    const-wide/16 v1, 0x0

    if-lez v0, :cond_18

    cmp-long v0, p2, v1

    if-lez v0, :cond_18

    long-to-double p2, p2

    mul-double/2addr p0, p2

    const-wide/high16 p2, 0x4020000000000000L    # 8.0

    div-double/2addr p0, p2

    const-wide p2, 0x3ff0cccccccccccdL    # 1.05

    mul-double/2addr p0, p2

    double-to-long v1, p0

    :cond_18
    return-wide v1
.end method

.method static seconds(Ljava/lang/String;)D
    .registers 5

    .line 4
    const-string v0, "(?m)^#EXTINF:([0-9.]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-wide/16 v0, 0x0

    :goto_c
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_1f

    const/4 v2, 0x1

    :try_start_13
    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_1b} :catch_1d

    add-double/2addr v0, v2

    goto :goto_c

    :catch_1d
    move-exception v2

    goto :goto_c

    :cond_1f
    return-wide v0
.end method

.method static size(J)Ljava/lang/String;
    .registers 5

    .line 6
    const-wide/32 v0, 0x40000000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_1c

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v1, 0x41d0000000000000L    # 1.073741824E9

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f GB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_36

    :cond_1c
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-wide/16 v1, 0x0

    invoke-static {v1, v2, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    long-to-double p0, p0

    const-wide/high16 v1, 0x4130000000000000L    # 1048576.0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f MB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_36
    return-object p0
.end method
