###### Class mod.netmirror.StartupMath (mod.netmirror.StartupMath)
.class public final Lmod/netmirror/StartupMath;
.super Ljava/lang/Object;
.source "StartupMath.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static cover(IIII)[F
    .registers 7

    .line 3
    const/4 v0, 0x2

    if-lez p0, :cond_23

    if-lez p1, :cond_23

    if-lez p2, :cond_23

    if-gtz p3, :cond_a

    goto :goto_23

    :cond_a
    int-to-float p0, p0

    int-to-float p2, p2

    div-float v1, p0, p2

    int-to-float p1, p1

    int-to-float p3, p3

    div-float v2, p1, p3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    mul-float/2addr p2, v1

    div-float/2addr p2, p0

    mul-float/2addr p3, v1

    div-float/2addr p3, p1

    new-array p0, v0, [F

    const/4 p1, 0x0

    aput p2, p0, p1

    const/4 p1, 0x1

    aput p3, p0, p1

    return-object p0

    :cond_23
    :goto_23
    new-array p0, v0, [F

    fill-array-data p0, :array_2a

    return-object p0

    nop

    :array_2a
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static reveal(ZZZZ)Z
    .registers 4

    .line 4
    if-eqz p0, :cond_a

    if-eqz p1, :cond_a

    if-eqz p2, :cond_a

    if-nez p3, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method
