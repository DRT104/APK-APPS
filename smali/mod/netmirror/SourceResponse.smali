###### Class mod.netmirror.SourceResponse (mod.netmirror.SourceResponse)
.class final Lmod/netmirror/SourceResponse;
.super Ljava/lang/Object;
.source "SourceResponse.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmod/netmirror/SourceResponse$Rejected;,
        Lmod/netmirror/SourceResponse$Repeats;
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static file(Ljava/io/File;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 12
    invoke-static {p0}, Lmod/netmirror/SourceResponse;->prefix(Ljava/io/File;)[B

    move-result-object p0

    invoke-static {p0}, Lmod/netmirror/SourceResponse;->fileBytes([B)Z

    move-result p0

    if-eqz p0, :cond_b

    return-void

    :cond_b
    new-instance p0, Lmod/netmirror/SourceResponse$Rejected;

    const-string v0, "The source did not return a supported video file. Reopen this title and choose Download again."

    invoke-direct {p0, v0}, Lmod/netmirror/SourceResponse$Rejected;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static fileBytes([B)Z
    .registers 8

    .line 10
    array-length v0, p0

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x4

    if-lt v0, v4, :cond_2a

    aget-byte v0, p0, v2

    and-int/lit16 v0, v0, 0xff

    const/16 v5, 0x1a

    if-ne v0, v5, :cond_2a

    aget-byte v0, p0, v3

    and-int/lit16 v0, v0, 0xff

    const/16 v5, 0x45

    if-ne v0, v5, :cond_2a

    const/4 v0, 0x2

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    const/16 v5, 0xdf

    if-ne v0, v5, :cond_2a

    aget-byte v0, p0, v1

    and-int/lit16 v0, v0, 0xff

    const/16 v5, 0xa3

    if-ne v0, v5, :cond_2a

    move v0, v3

    goto :goto_2b

    :cond_2a
    move v0, v2

    :goto_2b
    array-length v5, p0

    sub-int/2addr v5, v1

    const/16 v6, 0x80

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    if-ge v4, v5, :cond_58

    aget-byte v5, p0, v4

    const/16 v6, 0x66

    if-ne v5, v6, :cond_55

    add-int/lit8 v5, v4, 0x1

    aget-byte v5, p0, v5

    const/16 v6, 0x74

    if-ne v5, v6, :cond_55

    add-int/lit8 v5, v4, 0x2

    aget-byte v5, p0, v5

    const/16 v6, 0x79

    if-ne v5, v6, :cond_55

    add-int/lit8 v5, v4, 0x3

    aget-byte v5, p0, v5

    const/16 v6, 0x70

    if-ne v5, v6, :cond_55

    move p0, v3

    goto :goto_59

    :cond_55
    add-int/lit8 v4, v4, 0x1

    goto :goto_2b

    :cond_58
    move p0, v2

    :goto_59
    if-nez v0, :cond_5d

    if-eqz p0, :cond_5e

    :cond_5d
    move v2, v3

    :cond_5e
    return v2
.end method

.method static prefix(Ljava/io/File;)[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 7
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_5
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_3f

    const/16 v1, 0x2000

    :try_start_c
    new-array v2, v1, [B

    :goto_e
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    const/high16 v4, 0x10000

    if-ge v3, v4, :cond_2a

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    sub-int/2addr v4, v3

    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    if-lez v3, :cond_2a

    invoke-virtual {p0, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_e

    :cond_2a
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1
    :try_end_2e
    .catchall {:try_start_c .. :try_end_2e} :catchall_35

    :try_start_2e
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_3f

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-object v1

    :catchall_35
    move-exception v1

    :try_start_36
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_3a

    goto :goto_3e

    :catchall_3a
    move-exception p0

    :try_start_3b
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3e
    throw v1
    :try_end_3f
    .catchall {:try_start_3b .. :try_end_3f} :catchall_3f

    :catchall_3f
    move-exception p0

    :try_start_40
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_43
    .catchall {:try_start_40 .. :try_end_43} :catchall_44

    goto :goto_48

    :catchall_44
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_48
    throw p0
.end method

.method static segment(Ljava/io/File;Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 11
    invoke-static {p0}, Lmod/netmirror/SourceResponse;->prefix(Ljava/io/File;)[B

    move-result-object p0

    invoke-static {p0, p1}, Lmod/netmirror/SourceResponse;->segmentBytes([BZ)Z

    move-result p0

    if-eqz p0, :cond_b

    return-void

    :cond_b
    new-instance p0, Lmod/netmirror/SourceResponse$Rejected;

    const-string p1, "The source returned an unexpected media response. Reopen this title and choose Download again."

    invoke-direct {p0, p1}, Lmod/netmirror/SourceResponse$Rejected;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static segmentBytes([BZ)Z
    .registers 9

    .line 9
    invoke-static {p0}, Lmod/netmirror/SourceResponse;->transport([B)I

    move-result v0

    const/4 v1, 0x1

    if-ltz v0, :cond_8

    return v1

    :cond_8
    array-length v0, p0

    const/16 v2, 0xa

    const/4 v3, 0x0

    if-le v0, v2, :cond_32

    aget-byte v0, p0, v3

    const/16 v4, 0x49

    if-ne v0, v4, :cond_32

    aget-byte v0, p0, v1

    const/16 v4, 0x44

    if-ne v0, v4, :cond_32

    const/4 v0, 0x2

    aget-byte v0, p0, v0

    const/16 v4, 0x33

    if-ne v0, v4, :cond_32

    const/4 v0, 0x6

    move v4, v2

    :goto_23
    if-ge v0, v2, :cond_33

    aget-byte v5, p0, v0

    and-int/lit8 v5, v5, 0x7f

    rsub-int/lit8 v6, v0, 0x9

    mul-int/lit8 v6, v6, 0x7

    shl-int/2addr v5, v6

    add-int/2addr v4, v5

    add-int/lit8 v0, v0, 0x1

    goto :goto_23

    :cond_32
    move v4, v3

    :cond_33
    if-nez p1, :cond_4a

    add-int/lit8 p1, v4, 0x2

    array-length v0, p0

    if-ge p1, v0, :cond_4a

    aget-byte p1, p0, v4

    const/16 v0, 0xff

    and-int/2addr p1, v0

    if-ne p1, v0, :cond_4a

    add-int/2addr v4, v1

    aget-byte p0, p0, v4

    const/16 p1, 0xe0

    and-int/2addr p0, p1

    if-ne p0, p1, :cond_4a

    goto :goto_4b

    :cond_4a
    move v1, v3

    :goto_4b
    return v1
.end method

.method static transport([B)I
    .registers 6

    .line 8
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    add-int/lit16 v2, v1, 0x2f0

    array-length v3, p0

    if-ge v2, v3, :cond_22

    move v2, v0

    :goto_8
    const/4 v3, 0x5

    if-ge v2, v3, :cond_1b

    mul-int/lit16 v3, v2, 0xbc

    add-int/2addr v3, v1

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    const/16 v4, 0x47

    if-eq v3, v4, :cond_18

    move v2, v0

    goto :goto_1c

    :cond_18
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_1b
    const/4 v2, 0x1

    :goto_1c
    if-eqz v2, :cond_1f

    return v1

    :cond_1f
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_22
    const/4 p0, -0x1

    return p0
.end method

.method static type(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lmod/netmirror/SourceResponse$Rejected;
        }
    .end annotation

    .line 6
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_18

    :cond_5
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ";"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_18
    const-string v0, "text/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_31

    const-string v0, "json"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_31

    const-string v0, "xml"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_31

    return-void

    :cond_31
    new-instance p0, Lmod/netmirror/SourceResponse$Rejected;

    const-string v0, "The source returned an error page instead of video. Reopen this title and choose Download again."

    invoke-direct {p0, v0}, Lmod/netmirror/SourceResponse$Rejected;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static verify(Ljava/io/InputStream;I)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 15
    invoke-virtual {p0}, Ljava/io/InputStream;->markSupported()Z

    move-result v0

    if-eqz v0, :cond_d6

    const v0, 0x10001

    invoke-virtual {p0, v0}, Ljava/io/InputStream;->mark(I)V

    const/high16 v0, 0x10000

    new-array v1, v0, [B

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    .line 16
    :goto_13
    const/4 v5, 0x3

    if-ge v3, v0, :cond_43

    sub-int v6, v0, v3

    const/16 v7, 0x2000

    :try_start_1a
    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-virtual {p0, v1, v3, v6}, Ljava/io/InputStream;->read([BII)I

    move-result v6

    if-gez v6, :cond_25

    goto :goto_43

    :cond_25
    if-nez v6, :cond_28

    :cond_27
    goto :goto_13

    :cond_28
    add-int/2addr v3, v6

    invoke-static {v1, v3}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v4

    const/4 v6, 0x1

    if-ne p1, v5, :cond_32

    move v4, v6

    goto :goto_43

    :cond_32
    if-nez p1, :cond_39

    invoke-static {v4}, Lmod/netmirror/SourceResponse;->fileBytes([B)Z

    move-result v4

    goto :goto_41

    :cond_39
    if-ne p1, v6, :cond_3c

    goto :goto_3d

    :cond_3c
    move v6, v2

    :goto_3d
    invoke-static {v4, v6}, Lmod/netmirror/SourceResponse;->segmentBytes([BZ)Z

    move-result v4

    :goto_41
    if-eqz v4, :cond_27

    .line 17
    :cond_43
    :goto_43
    invoke-static {v1, v3}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0
    :try_end_47
    .catchall {:try_start_1a .. :try_end_47} :catchall_d1

    const-string v1, "{\"error"

    const-string v2, "<?xml"

    const-string v3, "The source returned an error page instead of video. Reopen this title and choose Download again."

    const-string v6, "<html"

    const-string v7, "<!doctype html"

    const-string v8, ""

    const-string v9, "\ufeff"

    if-nez v4, :cond_97

    :try_start_57
    new-instance v4, Ljava/lang/String;

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v0, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v4, v9, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_91

    invoke-virtual {v0, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_91

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_91

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_91

    new-instance v0, Lmod/netmirror/SourceResponse$Rejected;

    if-nez p1, :cond_8b

    const-string p1, "The source did not return a supported video file. Reopen this title and choose Download again."

    goto :goto_8d

    :cond_8b
    const-string p1, "The source returned an unexpected media response. Reopen this title and choose Download again."

    :goto_8d
    invoke-direct {v0, p1}, Lmod/netmirror/SourceResponse$Rejected;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_91
    new-instance p1, Lmod/netmirror/SourceResponse$Rejected;

    invoke-direct {p1, v3}, Lmod/netmirror/SourceResponse$Rejected;-><init>(Ljava/lang/String;)V

    throw p1

    .line 18
    :cond_97
    if-ne p1, v5, :cond_cd

    new-instance p1, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, v0, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {p1, v9, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c7

    invoke-virtual {p1, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c7

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c7

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_c7

    goto :goto_cd

    :cond_c7
    new-instance p1, Lmod/netmirror/SourceResponse$Rejected;

    invoke-direct {p1, v3}, Lmod/netmirror/SourceResponse$Rejected;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_cd
    .catchall {:try_start_57 .. :try_end_cd} :catchall_d1

    .line 19
    :cond_cd
    :goto_cd
    invoke-virtual {p0}, Ljava/io/InputStream;->reset()V

    .line 20
    return-void

    .line 19
    :catchall_d1
    move-exception p1

    invoke-virtual {p0}, Ljava/io/InputStream;->reset()V

    throw p1

    .line 15
    :cond_d6
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Video response cannot be checked"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

###### Class mod.netmirror.SourceResponse.Rejected (mod.netmirror.SourceResponse$Rejected)
.class final Lmod/netmirror/SourceResponse$Rejected;
.super Ljava/io/IOException;
.source "SourceResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/SourceResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Rejected"
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 5
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-void
.end method

###### Class mod.netmirror.SourceResponse.Repeats (mod.netmirror.SourceResponse$Repeats)
.class final Lmod/netmirror/SourceResponse$Repeats;
.super Ljava/lang/Object;
.source "SourceResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/SourceResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Repeats"
.end annotation


# instance fields
.field private final seen:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lmod/netmirror/SourceResponse$Repeats;->seen:Ljava/util/Map;

    return-void
.end method

.method static synthetic lambda$add$0(Ljava/lang/String;)Ljava/util/Set;
    .registers 1

    .line 21
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    return-object p0
.end method


# virtual methods
.method add(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lmod/netmirror/SourceResponse$Rejected;
        }
    .end annotation

    .line 21
    iget-object v0, p0, Lmod/netmirror/SourceResponse$Repeats;->seen:Ljava/util/Map;

    new-instance v1, Lmod/netmirror/SourceResponse$Repeats$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lmod/netmirror/SourceResponse$Repeats$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result p1

    const/4 p2, 0x3

    if-ge p1, p2, :cond_18

    return-void

    :cond_18
    new-instance p1, Lmod/netmirror/SourceResponse$Rejected;

    const-string p2, "The source repeated the same video data for different segments. This download could be an error clip. Reopen this title and choose Download again."

    invoke-direct {p1, p2}, Lmod/netmirror/SourceResponse$Rejected;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class mod.netmirror.SourceResponse$Repeats$$ExternalSyntheticLambda0 (mod.netmirror.SourceResponse$Repeats$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/SourceResponse$Repeats$$ExternalSyntheticLambda0;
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
    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lmod/netmirror/SourceResponse$Repeats;->lambda$add$0(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method
