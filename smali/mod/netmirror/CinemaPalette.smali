###### Class mod.netmirror.CinemaPalette (mod.netmirror.CinemaPalette)
.class final Lmod/netmirror/CinemaPalette;
.super Ljava/lang/Object;
.source "CinemaPalette.java"


# static fields
.field static final ACCENT:I = -0x274b92

.field static final BG:I = -0xf3f5f8

.field static final LINE:I = -0xc5cfdc

.field static final MUTED:I = -0x4f5b6d

.field static final RAISED:I = -0xdfe5ec

.field static final SURFACE:I = -0xeaedf2

.field static final TEXT:I = -0x80c15


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static accent(Landroid/content/Context;)I
    .registers 2

    .line 14
    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->theme(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_30

    :cond_b
    goto :goto_20

    :sswitch_c
    const-string v0, "black"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    const/4 p0, 0x0

    goto :goto_21

    :sswitch_16
    const-string v0, "blue"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    const/4 p0, 0x1

    goto :goto_21

    :goto_20
    const/4 p0, -0x1

    :goto_21
    packed-switch p0, :pswitch_data_3a

    const p0, -0x274b92

    return p0

    :pswitch_28
    const p0, -0x6c3a03

    return p0

    :pswitch_2c
    const p0, -0x1a1815

    return p0

    :sswitch_data_30
    .sparse-switch
        0x2e305a -> :sswitch_16
        0x5978fff -> :sswitch_c
    .end sparse-switch

    :pswitch_data_3a
    .packed-switch 0x0
        :pswitch_2c
        :pswitch_28
    .end packed-switch
.end method

.method static bg(Landroid/content/Context;)I
    .registers 2

    .line 11
    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->theme(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_30

    :cond_b
    goto :goto_20

    :sswitch_c
    const-string v0, "black"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    const/4 p0, 0x0

    goto :goto_21

    :sswitch_16
    const-string v0, "blue"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    const/4 p0, 0x1

    goto :goto_21

    :goto_20
    const/4 p0, -0x1

    :goto_21
    packed-switch p0, :pswitch_data_3a

    const p0, -0xf3f5f8

    return p0

    :pswitch_28
    const p0, -0xf9f5ec

    return p0

    :pswitch_2c
    const p0, -0xf8f7f6

    return p0

    :sswitch_data_30
    .sparse-switch
        0x2e305a -> :sswitch_16
        0x5978fff -> :sswitch_c
    .end sparse-switch

    :pswitch_data_3a
    .packed-switch 0x0
        :pswitch_2c
        :pswitch_28
    .end packed-switch
.end method

.method static ink(Landroid/content/Context;)I
    .registers 2

    .line 15
    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->theme(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_30

    :cond_b
    goto :goto_20

    :sswitch_c
    const-string v0, "black"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    const/4 p0, 0x0

    goto :goto_21

    :sswitch_16
    const-string v0, "blue"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    const/4 p0, 0x1

    goto :goto_21

    :goto_20
    const/4 p0, -0x1

    :goto_21
    packed-switch p0, :pswitch_data_3a

    const p0, -0xedf1f7

    return p0

    :pswitch_28
    const p0, -0xf8efe0

    return p0

    :pswitch_2c
    const p0, -0xf6f5f3

    return p0

    :sswitch_data_30
    .sparse-switch
        0x2e305a -> :sswitch_16
        0x5978fff -> :sswitch_c
    .end sparse-switch

    :pswitch_data_3a
    .packed-switch 0x0
        :pswitch_2c
        :pswitch_28
    .end packed-switch
.end method

.method static line(Landroid/content/Context;)I
    .registers 2

    .line 18
    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->theme(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_30

    :cond_b
    goto :goto_20

    :sswitch_c
    const-string v0, "black"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    const/4 p0, 0x0

    goto :goto_21

    :sswitch_16
    const-string v0, "blue"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    const/4 p0, 0x1

    goto :goto_21

    :goto_20
    const/4 p0, -0x1

    :goto_21
    packed-switch p0, :pswitch_data_3a

    const p0, -0xc5cfdc

    return p0

    :pswitch_28
    const p0, -0xd4c2aa

    return p0

    :pswitch_2c
    const p0, -0xcfcbc3

    return p0

    :sswitch_data_30
    .sparse-switch
        0x2e305a -> :sswitch_16
        0x5978fff -> :sswitch_c
    .end sparse-switch

    :pswitch_data_3a
    .packed-switch 0x0
        :pswitch_2c
        :pswitch_28
    .end packed-switch
.end method

.method static muted(Landroid/content/Context;)I
    .registers 2

    .line 17
    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->theme(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_30

    :cond_b
    goto :goto_20

    :sswitch_c
    const-string v0, "black"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    const/4 p0, 0x0

    goto :goto_21

    :sswitch_16
    const-string v0, "blue"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    const/4 p0, 0x1

    goto :goto_21

    :goto_20
    const/4 p0, -0x1

    :goto_21
    packed-switch p0, :pswitch_data_3a

    const p0, -0x4f5b6d

    return p0

    :pswitch_28
    const p0, -0x6b5738

    return p0

    :pswitch_2c
    const p0, -0x635c51

    return p0

    :sswitch_data_30
    .sparse-switch
        0x2e305a -> :sswitch_16
        0x5978fff -> :sswitch_c
    .end sparse-switch

    :pswitch_data_3a
    .packed-switch 0x0
        :pswitch_2c
        :pswitch_28
    .end packed-switch
.end method

.method static raised(Landroid/content/Context;)I
    .registers 2

    .line 13
    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->theme(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_30

    :cond_b
    goto :goto_20

    :sswitch_c
    const-string v0, "black"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    const/4 p0, 0x0

    goto :goto_21

    :sswitch_16
    const-string v0, "blue"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    const/4 p0, 0x1

    goto :goto_21

    :goto_20
    const/4 p0, -0x1

    :goto_21
    packed-switch p0, :pswitch_data_3a

    const p0, -0xdfe5ec

    return p0

    :pswitch_28
    const p0, -0xeadec5

    return p0

    :pswitch_2c
    const p0, -0xe7e4de

    return p0

    :sswitch_data_30
    .sparse-switch
        0x2e305a -> :sswitch_16
        0x5978fff -> :sswitch_c
    .end sparse-switch

    :pswitch_data_3a
    .packed-switch 0x0
        :pswitch_2c
        :pswitch_28
    .end packed-switch
.end method

.method static surface(Landroid/content/Context;)I
    .registers 2

    .line 12
    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->theme(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_30

    :cond_b
    goto :goto_20

    :sswitch_c
    const-string v0, "black"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    const/4 p0, 0x0

    goto :goto_21

    :sswitch_16
    const-string v0, "blue"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    const/4 p0, 0x1

    goto :goto_21

    :goto_20
    const/4 p0, -0x1

    :goto_21
    packed-switch p0, :pswitch_data_3a

    const p0, -0xeaedf2

    return p0

    :pswitch_28
    const p0, -0xf2ead9

    return p0

    :pswitch_2c
    const p0, -0xefedea

    return p0

    :sswitch_data_30
    .sparse-switch
        0x2e305a -> :sswitch_16
        0x5978fff -> :sswitch_c
    .end sparse-switch

    :pswitch_data_3a
    .packed-switch 0x0
        :pswitch_2c
        :pswitch_28
    .end packed-switch
.end method

.method static text(Landroid/content/Context;)I
    .registers 2

    .line 16
    invoke-static {p0}, Lmod/netmirror/CinemaPalette;->theme(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_30

    :cond_b
    goto :goto_20

    :sswitch_c
    const-string v0, "black"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    const/4 p0, 0x0

    goto :goto_21

    :sswitch_16
    const-string v0, "blue"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    const/4 p0, 0x1

    goto :goto_21

    :goto_20
    const/4 p0, -0x1

    :goto_21
    packed-switch p0, :pswitch_data_3a

    const p0, -0x80c15

    return p0

    :pswitch_28
    const p0, -0xf0901

    return p0

    :pswitch_2c
    const p0, -0xa0806

    return p0

    :sswitch_data_30
    .sparse-switch
        0x2e305a -> :sswitch_16
        0x5978fff -> :sswitch_c
    .end sparse-switch

    :pswitch_data_3a
    .packed-switch 0x0
        :pswitch_2c
        :pswitch_28
    .end packed-switch
.end method

.method static theme(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 10
    invoke-static {p0}, Lmod/netmirror/FriendlyPreferences;->read(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "theme"

    const-string v1, "gold"

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
