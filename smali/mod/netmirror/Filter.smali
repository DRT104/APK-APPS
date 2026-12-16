###### Class mod.netmirror.Filter (mod.netmirror.Filter)
.class public final Lmod/netmirror/Filter;
.super Ljava/lang/Object;


# direct methods
.method public static response(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .registers 6

    if-eqz p0, :cond_26

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_26

    const-string v1, "(?i)^(?:.*\\.)?(?:doubleclick\\.net|googlesyndication\\.com|googleadservices\\.com|adservice\\.google\\.com|amazon\\-adsystem\\.com|adnxs\\.com|taboola\\.com|outbrain\\.com|mgid\\.com|popads\\.net|popcash\\.net|propellerads\\.com|adsterra\\.com|exoclick\\.com|clickadu\\.com|trafficjunky\\.net|juicyads\\.com|hilltopads\\.net|monetag\\.com|onclicka\\.com|onclickalgo\\.com|histats\\.com|whos\\.amung\\.us|scorecardresearch\\.com)$"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_26

    new-instance v0, Landroid/webkit/WebResourceResponse;

    const-string v1, "text/plain"

    const-string v2, "UTF-8"

    new-instance v3, Ljava/io/ByteArrayInputStream;

    const/4 v4, 0x0

    new-array v4, v4, [B

    invoke-direct {v3, v4}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v0, v1, v2, v3}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    return-object v0

    :cond_26
    const/4 v0, 0x0

    return-object v0
.end method
