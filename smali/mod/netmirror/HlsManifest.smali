###### Class mod.netmirror.HlsManifest (mod.netmirror.HlsManifest)
.class public final Lmod/netmirror/HlsManifest;
.super Ljava/lang/Object;
.source "HlsManifest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmod/netmirror/HlsManifest$Audio;,
        Lmod/netmirror/HlsManifest$Choice;,
        Lmod/netmirror/HlsManifest$Media;,
        Lmod/netmirror/HlsManifest$OptionsUnavailable;,
        Lmod/netmirror/HlsManifest$Part;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static attributes(Ljava/lang/String;)Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 15
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v1, "([A-Z0-9-]+)=(\"[^\"]*\"|[^,]*)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    :goto_f
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_3a

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\""

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_32

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_32

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v4

    invoke-virtual {v1, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :cond_32
    invoke-virtual {p0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_f

    :cond_3a
    return-object v0
.end method

.method private static audio(Lmod/netmirror/HlsManifest$Choice;Lmod/netmirror/HlsManifest$Audio;)V
    .registers 3

    .line 24
    iget-object v0, p1, Lmod/netmirror/HlsManifest$Audio;->url:Ljava/lang/String;

    iput-object v0, p0, Lmod/netmirror/HlsManifest$Choice;->audio:Ljava/lang/String;

    iget-object v0, p1, Lmod/netmirror/HlsManifest$Audio;->name:Ljava/lang/String;

    iput-object v0, p0, Lmod/netmirror/HlsManifest$Choice;->audioName:Ljava/lang/String;

    iget-object p1, p1, Lmod/netmirror/HlsManifest$Audio;->language:Ljava/lang/String;

    iput-object p1, p0, Lmod/netmirror/HlsManifest$Choice;->audioLanguage:Ljava/lang/String;

    return-void
.end method

.method public static choose(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Lmod/netmirror/HlsManifest$Choice;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 28
    invoke-static {p0, p1}, Lmod/netmirror/HlsManifest;->options(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 29
    if-lez p2, :cond_7

    goto :goto_9

    :cond_7
    const/16 p2, 0x2d0

    :goto_9
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    move-object v1, v0

    :cond_f
    :goto_f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_37

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmod/netmirror/HlsManifest$Choice;

    iget v3, v2, Lmod/netmirror/HlsManifest$Choice;->height:I

    if-gt v3, p2, :cond_f

    if-eqz v1, :cond_35

    iget v3, v2, Lmod/netmirror/HlsManifest$Choice;->height:I

    iget v4, v1, Lmod/netmirror/HlsManifest$Choice;->height:I

    if-gt v3, v4, :cond_35

    iget v3, v2, Lmod/netmirror/HlsManifest$Choice;->height:I

    iget v4, v1, Lmod/netmirror/HlsManifest$Choice;->height:I

    if-ne v3, v4, :cond_f

    iget-wide v3, v2, Lmod/netmirror/HlsManifest$Choice;->bandwidth:J

    iget-wide v5, v1, Lmod/netmirror/HlsManifest$Choice;->bandwidth:J

    cmp-long v3, v3, v5

    if-lez v3, :cond_f

    :cond_35
    move-object v1, v2

    goto :goto_f

    :cond_37
    if-nez v1, :cond_49

    new-instance p1, Lmod/netmirror/HlsManifest$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lmod/netmirror/HlsManifest$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p1}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/Collections;->min(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Lmod/netmirror/HlsManifest$Choice;

    .line 30
    :cond_49
    iget-object p0, v1, Lmod/netmirror/HlsManifest$Choice;->audios:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_7b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lmod/netmirror/HlsManifest$Audio;

    if-eqz v0, :cond_61

    iget-boolean p2, p1, Lmod/netmirror/HlsManifest$Audio;->preferred:Z

    if-eqz p2, :cond_62

    :cond_61
    move-object v0, p1

    :cond_62
    if-eqz p3, :cond_4f

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_4f

    iget-object p2, p1, Lmod/netmirror/HlsManifest$Audio;->name:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_7a

    iget-object p2, p1, Lmod/netmirror/HlsManifest$Audio;->language:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4f

    :cond_7a
    move-object v0, p1

    :cond_7b
    if-eqz v0, :cond_80

    invoke-static {v1, v0}, Lmod/netmirror/HlsManifest;->audio(Lmod/netmirror/HlsManifest$Choice;Lmod/netmirror/HlsManifest$Audio;)V

    :cond_80
    return-object v1
.end method

.method public static exact(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lmod/netmirror/HlsManifest$Choice;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    invoke-static {p0, p1}, Lmod/netmirror/HlsManifest;->options(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lmod/netmirror/HlsManifest$Choice;

    iget-object v0, p1, Lmod/netmirror/HlsManifest$Choice;->key:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    goto :goto_1e

    :cond_1d
    const/4 p1, 0x0

    :goto_1e
    if-eqz p1, :cond_5b

    iget-object p0, p1, Lmod/netmirror/HlsManifest$Choice;->audios:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    const-string p2, "Selected audio is no longer available. Choose another audio language in Downloads."

    if-eqz p0, :cond_37

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_31

    return-object p1

    :cond_31
    new-instance p0, Lmod/netmirror/HlsManifest$OptionsUnavailable;

    invoke-direct {p0, p2}, Lmod/netmirror/HlsManifest$OptionsUnavailable;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_37
    iget-object p0, p1, Lmod/netmirror/HlsManifest$Choice;->audios:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_55

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmod/netmirror/HlsManifest$Audio;

    iget-object v1, v0, Lmod/netmirror/HlsManifest$Audio;->key:Ljava/lang/String;

    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3d

    invoke-static {p1, v0}, Lmod/netmirror/HlsManifest;->audio(Lmod/netmirror/HlsManifest$Choice;Lmod/netmirror/HlsManifest$Audio;)V

    return-object p1

    :cond_55
    new-instance p0, Lmod/netmirror/HlsManifest$OptionsUnavailable;

    invoke-direct {p0, p2}, Lmod/netmirror/HlsManifest$OptionsUnavailable;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5b
    new-instance p0, Lmod/netmirror/HlsManifest$OptionsUnavailable;

    const-string p1, "Selected quality is no longer available. Choose another quality in Downloads."

    invoke-direct {p0, p1}, Lmod/netmirror/HlsManifest$OptionsUnavailable;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$choose$0(Lmod/netmirror/HlsManifest$Choice;)I
    .registers 1

    .line 29
    iget p0, p0, Lmod/netmirror/HlsManifest$Choice;->height:I

    return p0
.end method

.method static lines(Ljava/lang/String;)[Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 16
    if-eqz p0, :cond_6c

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const v1, 0x1e8480

    if-gt v0, v1, :cond_6c

    const-string v0, "\ufeff"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    const-string v3, "#EXTM3U"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6c

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\r?\\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    :goto_2b
    array-length v2, p0

    if-ge v1, v2, :cond_39

    aget-object v2, p0, v1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    aput-object v2, p0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2b

    :cond_39
    array-length v1, p0

    :goto_3a
    if-ge v0, v1, :cond_6b

    aget-object v2, p0, v0

    const-string v3, "#EXT-X-KEY:"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_4e

    const-string v3, "#EXT-X-SESSION-KEY:"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_60

    :cond_4e
    invoke-static {v2}, Lmod/netmirror/HlsManifest;->attributes(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    const-string v3, "METHOD"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "NONE"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_63

    :cond_60
    add-int/lit8 v0, v0, 0x1

    goto :goto_3a

    :cond_63
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Encrypted or DRM-protected streams cannot be downloaded"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6b
    return-object p0

    :cond_6c
    new-instance p0, Ljava/io/IOException;

    const-string v0, "This is not a video playlist"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static master(Lmod/netmirror/HlsManifest$Choice;)Ljava/lang/String;
    .registers 10

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "#EXTM3U\n#EXT-X-VERSION:3\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lmod/netmirror/HlsManifest$Choice;->audio:Ljava/lang/String;

    const-string v2, "\""

    const/16 v3, 0x22

    const-string v4, ""

    if-eqz v1, :cond_50

    const-string v1, "#EXT-X-MEDIA:TYPE=AUDIO,GROUP-ID=\"offline-audio\",NAME=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v5, p0, Lmod/netmirror/HlsManifest$Choice;->audioName:Ljava/lang/String;

    invoke-virtual {v5, v2, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "\n"

    invoke-virtual {v5, v6, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "\r"

    invoke-virtual {v5, v6, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lmod/netmirror/HlsManifest$Choice;->audioLanguage:Ljava/lang/String;

    const-string v5, "[^A-Za-z0-9-]"

    invoke-virtual {v1, v5, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_4b

    const-string v5, ",LANGUAGE=\""

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_4b
    const-string v1, ",DEFAULT=YES,AUTOSELECT=YES,URI=\"audio.m3u8\"\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_50
    const-string v1, "#EXT-X-STREAM-INF:BANDWIDTH="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-wide/16 v5, 0x1

    iget-wide v7, p0, Lmod/netmirror/HlsManifest$Choice;->bandwidth:J

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lmod/netmirror/HlsManifest$Choice;->codecs:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7c

    const-string v1, ",CODECS=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v5, p0, Lmod/netmirror/HlsManifest$Choice;->codecs:Ljava/lang/String;

    invoke-virtual {v5, v2, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_7c
    iget-object v1, p0, Lmod/netmirror/HlsManifest$Choice;->resolution:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8f

    const-string v1, ",RESOLUTION="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lmod/netmirror/HlsManifest$Choice;->resolution:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_8f
    iget-object p0, p0, Lmod/netmirror/HlsManifest$Choice;->audio:Ljava/lang/String;

    if-eqz p0, :cond_98

    const-string p0, ",AUDIO=\"offline-audio\""

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_98
    const-string p0, "\nvideo.m3u8\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static media(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lmod/netmirror/HlsManifest$Media;
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    move-object/from16 v0, p1

    invoke-static/range {p1 .. p1}, Lmod/netmirror/HlsManifest;->lines(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const-string v2, "#EXT-X-ENDLIST"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_19f

    const-string v3, "#EXT-X-STREAM-INF:"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_197

    const-string v3, "#EXT-X-MAP:"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_197

    new-instance v0, Lmod/netmirror/HlsManifest$Media;

    invoke-direct {v0}, Lmod/netmirror/HlsManifest$Media;-><init>()V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "#EXTM3U\n#EXT-X-VERSION:3\n"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 34
    array-length v5, v1

    const/4 v6, 0x0

    const-wide/16 v7, -0x1

    move v9, v6

    move-wide v10, v7

    move-wide v15, v10

    :goto_36
    if-ge v9, v5, :cond_180

    aget-object v12, v1, v9

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_46

    goto/16 :goto_df

    :cond_46
    const-string v13, "#EXT-X-BYTERANGE:"

    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    const-wide/16 v17, 0x0

    if-eqz v13, :cond_a0

    const/16 v10, 0x3a

    :try_start_52
    invoke-virtual {v12, v10}, Ljava/lang/String;->indexOf(I)I

    move-result v10

    const/4 v11, 0x1

    add-int/2addr v10, v11

    invoke-virtual {v12, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    const-string v12, "@"

    invoke-virtual {v10, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    aget-object v12, v10, v6

    invoke-static {v12}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v15

    array-length v12, v10

    if-le v12, v11, :cond_72

    aget-object v10, v10, v11

    invoke-static {v10}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v10

    goto :goto_73

    :cond_72
    move-wide v10, v7

    :goto_73
    cmp-long v12, v15, v17

    if-lez v12, :cond_91

    const-wide/32 v12, 0x4000000

    cmp-long v12, v15, v12

    if-gtz v12, :cond_91

    cmp-long v12, v10, v7

    if-ltz v12, :cond_91

    cmp-long v12, v10, v17

    if-ltz v12, :cond_90

    const-wide v12, 0x7fffffffffffffffL

    sub-long/2addr v12, v15

    cmp-long v12, v10, v12

    if-gtz v12, :cond_91

    :cond_90
    goto :goto_df

    :cond_91
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    throw v0
    :try_end_97
    .catch Ljava/lang/Exception; {:try_start_52 .. :try_end_97} :catch_97

    :catch_97
    move-exception v0

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid segment range"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 35
    :cond_a0
    const-string v13, "#"

    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    const/16 v14, 0xa

    if-eqz v13, :cond_eb

    const-string v13, "#EXTINF:"

    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_d8

    const-string v13, "#EXT-X-TARGETDURATION:"

    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_d8

    const-string v13, "#EXT-X-MEDIA-SEQUENCE:"

    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_d8

    const-string v13, "#EXT-X-DISCONTINUITY"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_d8

    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_d8

    const-string v13, "#EXT-X-PLAYLIST-TYPE:"

    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_df

    :cond_d8
    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 34
    :cond_df
    :goto_df
    move-object/from16 v6, p0

    move-object/from16 v7, p2

    move-object/from16 v19, v1

    move-object/from16 v17, v2

    move-object/from16 v18, v4

    goto/16 :goto_16b

    .line 36
    :cond_eb
    iget-object v13, v0, Lmod/netmirror/HlsManifest$Media;->parts:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v13

    const/16 v6, 0x2710

    if-ge v13, v6, :cond_178

    move-object/from16 v6, p0

    invoke-static {v6, v12}, Lmod/netmirror/HlsManifest;->resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v7, p2

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    sget-object v13, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-object v14, v0, Lmod/netmirror/HlsManifest$Media;->parts:Ljava/util/List;

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v14}, [Ljava/lang/Object;

    move-result-object v14

    move-object/from16 v19, v1

    const-string v1, "%05d.seg"

    invoke-static {v13, v1, v14}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    cmp-long v8, v15, v17

    if-lez v8, :cond_13f

    cmp-long v13, v10, v17

    if-ltz v13, :cond_12f

    goto :goto_13d

    :cond_12f
    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v4, v12, v10}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Long;

    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    :goto_13d
    move-wide v13, v10

    goto :goto_141

    :cond_13f
    move-wide/from16 v13, v17

    :goto_141
    if-lez v8, :cond_14c

    add-long v10, v13, v15

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v4, v12, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_14c
    iget-object v8, v0, Lmod/netmirror/HlsManifest$Media;->parts:Ljava/util/List;

    new-instance v11, Lmod/netmirror/HlsManifest$Part;

    move-object v10, v11

    move-object/from16 v17, v2

    move-object v2, v11

    move-object v11, v12

    move-object v12, v1

    move-object/from16 v18, v4

    const/16 v4, 0xa

    invoke-direct/range {v10 .. v16}, Lmod/netmirror/HlsManifest$Part;-><init>(Ljava/lang/String;Ljava/lang/String;JJ)V

    invoke-interface {v8, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-wide/16 v10, -0x1

    const-wide/16 v15, -0x1

    .line 34
    :goto_16b
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v2, v17

    move-object/from16 v4, v18

    move-object/from16 v1, v19

    const/4 v6, 0x0

    const-wide/16 v7, -0x1

    goto/16 :goto_36

    .line 36
    :cond_178
    new-instance v0, Ljava/io/IOException;

    const-string v1, "This download has too many segments"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 37
    :cond_180
    iget-object v1, v0, Lmod/netmirror/HlsManifest$Media;->parts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_18f

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lmod/netmirror/HlsManifest$Media;->text:Ljava/lang/String;

    return-object v0

    :cond_18f
    new-instance v0, Ljava/io/IOException;

    const-string v1, "The video playlist is empty"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 33
    :cond_197
    new-instance v0, Ljava/io/IOException;

    const-string v1, "This playlist format is not supported for offline watching"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_19f
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Live streams cannot be saved for offline watching"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static options(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lmod/netmirror/HlsManifest$Choice;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 19
    invoke-static {p1}, Lmod/netmirror/HlsManifest;->lines(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 20
    array-length v3, v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v6, v4

    :goto_12
    if-ge v5, v3, :cond_176

    aget-object v7, v0, v5

    const-string v8, "#EXT-X-MEDIA:"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    const-string v9, "AUDIO"

    const-string v10, ""

    const-string v11, "|"

    if-eqz v8, :cond_b9

    invoke-static {v7}, Lmod/netmirror/HlsManifest;->attributes(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v7

    const-string v8, "TYPE"

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_172

    const-string v8, "URI"

    invoke-interface {v7, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_172

    new-instance v9, Lmod/netmirror/HlsManifest$Audio;

    invoke-direct {v9}, Lmod/netmirror/HlsManifest$Audio;-><init>()V

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {p0, v8}, Lmod/netmirror/HlsManifest;->resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v9, Lmod/netmirror/HlsManifest$Audio;->url:Ljava/lang/String;

    const-string v8, "Audio"

    const-string v12, "LANGUAGE"

    invoke-interface {v7, v12, v8}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    const-string v13, "NAME"

    invoke-interface {v7, v13, v8}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    iput-object v8, v9, Lmod/netmirror/HlsManifest$Audio;->name:Ljava/lang/String;

    invoke-interface {v7, v12, v10}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    iput-object v8, v9, Lmod/netmirror/HlsManifest$Audio;->language:Ljava/lang/String;

    const-string v8, "GROUP-ID"

    invoke-interface {v7, v8, v10}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    iput-object v8, v9, Lmod/netmirror/HlsManifest$Audio;->group:Ljava/lang/String;

    const-string v8, "DEFAULT"

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    const-string v8, "YES"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    iput-boolean v7, v9, Lmod/netmirror/HlsManifest$Audio;->preferred:Z

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v9, Lmod/netmirror/HlsManifest$Audio;->group:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v9, Lmod/netmirror/HlsManifest$Audio;->name:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v9, Lmod/netmirror/HlsManifest$Audio;->language:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v9, Lmod/netmirror/HlsManifest$Audio;->url:Ljava/lang/String;

    invoke-static {v8}, Lmod/netmirror/HlsManifest;->path(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v9, Lmod/netmirror/HlsManifest$Audio;->key:Ljava/lang/String;

    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_172

    :cond_b9
    const-string v8, "#EXT-X-STREAM-INF:"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_c7

    invoke-static {v7}, Lmod/netmirror/HlsManifest;->attributes(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v6

    goto/16 :goto_172

    :cond_c7
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_172

    const-string v8, "#"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_172

    if-eqz v6, :cond_172

    new-instance v8, Lmod/netmirror/HlsManifest$Choice;

    invoke-direct {v8}, Lmod/netmirror/HlsManifest$Choice;-><init>()V

    invoke-static {p0, v7}, Lmod/netmirror/HlsManifest;->resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v8, Lmod/netmirror/HlsManifest$Choice;->video:Ljava/lang/String;

    const-string v7, "RESOLUTION"

    invoke-interface {v6, v7, v10}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    iput-object v7, v8, Lmod/netmirror/HlsManifest$Choice;->resolution:Ljava/lang/String;

    :try_start_ec
    iget-object v7, v8, Lmod/netmirror/HlsManifest$Choice;->resolution:Ljava/lang/String;

    const-string v12, "^.*x"

    invoke-virtual {v7, v12, v10}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    iput v7, v8, Lmod/netmirror/HlsManifest$Choice;->height:I
    :try_end_fa
    .catch Ljava/lang/Exception; {:try_start_ec .. :try_end_fa} :catch_fb

    goto :goto_fc

    :catch_fb
    move-exception v7

    :goto_fc
    :try_start_fc
    const-string v7, "BANDWIDTH"

    const-string v12, "1000000"

    invoke-interface {v6, v7, v12}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v12

    iput-wide v12, v8, Lmod/netmirror/HlsManifest$Choice;->bandwidth:J
    :try_end_10c
    .catch Ljava/lang/Exception; {:try_start_fc .. :try_end_10c} :catch_10d

    goto :goto_10e

    :catch_10d
    move-exception v7

    :goto_10e
    const-string v7, "CODECS"

    invoke-interface {v6, v7, v10}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    iput-object v7, v8, Lmod/netmirror/HlsManifest$Choice;->codecs:Ljava/lang/String;

    invoke-interface {v6, v9, v10}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    iput-object v6, v8, Lmod/netmirror/HlsManifest$Choice;->group:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v8, Lmod/netmirror/HlsManifest$Choice;->resolution:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-wide v9, v8, Lmod/netmirror/HlsManifest$Choice;->bandwidth:J

    invoke-virtual {v6, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v8, Lmod/netmirror/HlsManifest$Choice;->codecs:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v8, Lmod/netmirror/HlsManifest$Choice;->group:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v8, Lmod/netmirror/HlsManifest$Choice;->video:Ljava/lang/String;

    invoke-static {v7}, Lmod/netmirror/HlsManifest;->path(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v8, Lmod/netmirror/HlsManifest$Choice;->key:Ljava/lang/String;

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    const/16 v7, 0x64

    if-gt v6, v7, :cond_16a

    move-object v6, v4

    goto :goto_172

    :cond_16a
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Too many video qualities"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_172
    :goto_172
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_12

    .line 21
    :cond_176
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1a4

    const-string v0, "v"

    invoke-static {p0, p1, v0}, Lmod/netmirror/HlsManifest;->media(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lmod/netmirror/HlsManifest$Media;

    new-instance p1, Lmod/netmirror/HlsManifest$Choice;

    invoke-direct {p1}, Lmod/netmirror/HlsManifest$Choice;-><init>()V

    iput-object p0, p1, Lmod/netmirror/HlsManifest$Choice;->video:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "source|"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lmod/netmirror/HlsManifest;->path(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, p1, Lmod/netmirror/HlsManifest$Choice;->key:Ljava/lang/String;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 22
    :cond_1a4
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1a8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1dc

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lmod/netmirror/HlsManifest$Choice;

    iget-object v0, p1, Lmod/netmirror/HlsManifest$Choice;->group:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1a8

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1c0
    :goto_1c0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1a8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lmod/netmirror/HlsManifest$Audio;

    iget-object v4, p1, Lmod/netmirror/HlsManifest$Choice;->group:Ljava/lang/String;

    iget-object v5, v3, Lmod/netmirror/HlsManifest$Audio;->group:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1c0

    iget-object v4, p1, Lmod/netmirror/HlsManifest$Choice;->audios:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1c0

    :cond_1dc
    return-object v1
.end method

.method private static path(Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 17
    :try_start_0
    new-instance v0, Ljava/net/URI;

    invoke-direct {v0, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URI;->getRawPath()Ljava/lang/String;

    move-result-object p0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    return-object p0

    :catch_a
    move-exception p0

    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid video address"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static remote(Ljava/lang/String;)Z
    .registers 5

    .line 13
    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/net/URI;

    invoke-direct {v1, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v3, 0x2000

    if-ge p0, v3, :cond_45

    const-string p0, "https"

    invoke-virtual {v1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_45

    if-eqz v2, :cond_45

    const-string p0, "."

    invoke-virtual {v2, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_45

    const-string p0, "[0-9.]+"

    invoke-virtual {v2, p0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_45

    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, p0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v2, ".local"

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_45

    invoke-virtual {v1}, Ljava/net/URI;->getRawUserInfo()Ljava/lang/String;

    move-result-object p0
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_42} :catch_46

    if-nez p0, :cond_45

    const/4 v0, 0x1

    :cond_45
    return v0

    :catch_46
    move-exception p0

    return v0
.end method

.method static resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 14
    :try_start_0
    new-instance v0, Ljava/net/URI;

    invoke-direct {v0, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/net/URI;->resolve(Ljava/lang/String;)Ljava/net/URI;

    move-result-object p0

    invoke-virtual {p0}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lmod/netmirror/HlsManifest;->remote(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_18

    return-object p0

    :cond_18
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Unsupported video address"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_20
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_20} :catch_22
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_20} :catch_20

    :catch_20
    move-exception p0

    goto :goto_23

    :catch_22
    move-exception p0

    :goto_23
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid video address"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

###### Class mod.netmirror.HlsManifest.Audio (mod.netmirror.HlsManifest$Audio)
.class public final Lmod/netmirror/HlsManifest$Audio;
.super Ljava/lang/Object;
.source "HlsManifest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/HlsManifest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Audio"
.end annotation


# instance fields
.field public group:Ljava/lang/String;

.field public key:Ljava/lang/String;

.field public language:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public preferred:Z

.field public url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class mod.netmirror.HlsManifest.Choice (mod.netmirror.HlsManifest$Choice)
.class public final Lmod/netmirror/HlsManifest$Choice;
.super Ljava/lang/Object;
.source "HlsManifest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/HlsManifest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Choice"
.end annotation


# instance fields
.field public audio:Ljava/lang/String;

.field public audioLanguage:Ljava/lang/String;

.field public audioName:Ljava/lang/String;

.field public audios:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lmod/netmirror/HlsManifest$Audio;",
            ">;"
        }
    .end annotation
.end field

.field public bandwidth:J

.field public codecs:Ljava/lang/String;

.field public group:Ljava/lang/String;

.field public height:I

.field public key:Ljava/lang/String;

.field public resolution:Ljava/lang/String;

.field public video:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "Default audio"

    iput-object v0, p0, Lmod/netmirror/HlsManifest$Choice;->audioName:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lmod/netmirror/HlsManifest$Choice;->audioLanguage:Ljava/lang/String;

    iput-object v0, p0, Lmod/netmirror/HlsManifest$Choice;->codecs:Ljava/lang/String;

    iput-object v0, p0, Lmod/netmirror/HlsManifest$Choice;->resolution:Ljava/lang/String;

    iput-object v0, p0, Lmod/netmirror/HlsManifest$Choice;->key:Ljava/lang/String;

    iput-object v0, p0, Lmod/netmirror/HlsManifest$Choice;->group:Ljava/lang/String;

    const-wide/32 v0, 0xf4240

    iput-wide v0, p0, Lmod/netmirror/HlsManifest$Choice;->bandwidth:J

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lmod/netmirror/HlsManifest$Choice;->audios:Ljava/util/List;

    return-void
.end method

###### Class mod.netmirror.HlsManifest.Media (mod.netmirror.HlsManifest$Media)
.class public final Lmod/netmirror/HlsManifest$Media;
.super Ljava/lang/Object;
.source "HlsManifest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/HlsManifest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Media"
.end annotation


# instance fields
.field public parts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lmod/netmirror/HlsManifest$Part;",
            ">;"
        }
    .end annotation
.end field

.field public text:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lmod/netmirror/HlsManifest$Media;->parts:Ljava/util/List;

    return-void
.end method

###### Class mod.netmirror.HlsManifest.OptionsUnavailable (mod.netmirror.HlsManifest$OptionsUnavailable)
.class public final Lmod/netmirror/HlsManifest$OptionsUnavailable;
.super Ljava/io/IOException;
.source "HlsManifest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/HlsManifest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "OptionsUnavailable"
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 25
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-void
.end method

###### Class mod.netmirror.HlsManifest.Part (mod.netmirror.HlsManifest$Part)
.class public final Lmod/netmirror/HlsManifest$Part;
.super Ljava/lang/Object;
.source "HlsManifest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/HlsManifest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Part"
.end annotation


# instance fields
.field public length:J

.field public name:Ljava/lang/String;

.field public offset:J

.field public url:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;JJ)V
    .registers 7

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/HlsManifest$Part;->url:Ljava/lang/String;

    iput-object p2, p0, Lmod/netmirror/HlsManifest$Part;->name:Ljava/lang/String;

    iput-wide p3, p0, Lmod/netmirror/HlsManifest$Part;->offset:J

    iput-wide p5, p0, Lmod/netmirror/HlsManifest$Part;->length:J

    return-void
.end method

###### Class mod.netmirror.HlsManifest$$ExternalSyntheticLambda0 (mod.netmirror.HlsManifest$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/HlsManifest$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/ToIntFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsInt(Ljava/lang/Object;)I
    .registers 2

    .line 0
    check-cast p1, Lmod/netmirror/HlsManifest$Choice;

    invoke-static {p1}, Lmod/netmirror/HlsManifest;->lambda$choose$0(Lmod/netmirror/HlsManifest$Choice;)I

    move-result p1

    return p1
.end method
