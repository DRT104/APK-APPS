###### Class p005b0.a (b0.a)
.class public abstract Lb0/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Cloneable;
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lb0/a$c;
    }
.end annotation


# static fields
.field private static f:Ljava/lang/Class;

.field private static g:I

.field private static final h:Lb0/h;

.field private static final i:Lb0/a$c;


# instance fields
.field protected b:Z

.field protected final c:Lb0/i;

.field protected final d:Lb0/a$c;

.field protected final e:Ljava/lang/Throwable;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    const-class v0, Lb0/a;

    .line 2
    .line 3
    sput-object v0, Lb0/a;->f:Ljava/lang/Class;

    .line 4
    .line 5
    new-instance v0, Lb0/a$a;

    .line 6
    .line 7
    invoke-direct {v0}, Lb0/a$a;-><init>()V

    .line 8
    .line 9
    .line 10
    sput-object v0, Lb0/a;->h:Lb0/h;

    .line 11
    .line 12
    new-instance v0, Lb0/a$b;

    .line 13
    .line 14
    invoke-direct {v0}, Lb0/a$b;-><init>()V

    .line 15
    .line 16
    .line 17
    sput-object v0, Lb0/a;->i:Lb0/a$c;

    .line 18
    .line 19
    return-void
.end method

.method protected constructor <init>(Lb0/i;Lb0/a$c;Ljava/lang/Throwable;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lb0/a;->b:Z

    .line 3
    invoke-static {p1}, LX/k;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lb0/i;

    iput-object v0, p0, Lb0/a;->c:Lb0/i;

    .line 4
    invoke-virtual {p1}, Lb0/i;->b()V

    .line 5
    iput-object p2, p0, Lb0/a;->d:Lb0/a$c;

    .line 6
    iput-object p3, p0, Lb0/a;->e:Ljava/lang/Throwable;

    return-void
.end method

.method protected constructor <init>(Ljava/lang/Object;Lb0/h;Lb0/a$c;Ljava/lang/Throwable;Z)V
    .registers 7

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 8
    iput-boolean v0, p0, Lb0/a;->b:Z

    .line 9
    new-instance v0, Lb0/i;

    invoke-direct {v0, p1, p2, p5}, Lb0/i;-><init>(Ljava/lang/Object;Lb0/h;Z)V

    iput-object v0, p0, Lb0/a;->c:Lb0/i;

    .line 10
    iput-object p3, p0, Lb0/a;->d:Lb0/a$c;

    .line 11
    iput-object p4, p0, Lb0/a;->e:Ljava/lang/Throwable;

    return-void
.end method

.method public static A(Lb0/a;)Lb0/a;
    .registers 1

    .line 1
    if-eqz p0, :cond_7

    .line 2
    .line 3
    invoke-virtual {p0}, Lb0/a;->z()Lb0/a;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    goto :goto_8

    .line 8
    :cond_7
    const/4 p0, 0x0

    .line 9
    :goto_8
    return-object p0
.end method

.method public static D(Lb0/a;)V
    .registers 1

    .line 1
    if-eqz p0, :cond_5

    .line 2
    .line 3
    invoke-virtual {p0}, Lb0/a;->close()V

    .line 4
    .line 5
    .line 6
    :cond_5
    return-void
.end method

.method public static c0(Lb0/a;)Z
    .registers 1

    .line 1
    if-eqz p0, :cond_a

    .line 2
    .line 3
    invoke-virtual {p0}, Lb0/a;->a0()Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    if-eqz p0, :cond_a

    .line 8
    .line 9
    const/4 p0, 0x1

    .line 10
    goto :goto_b

    .line 11
    :cond_a
    const/4 p0, 0x0

    .line 12
    :goto_b
    return p0
.end method

.method public static d0(Ljava/io/Closeable;)Lb0/a;
    .registers 2

    .line 1
    sget-object v0, Lb0/a;->h:Lb0/h;

    .line 2
    .line 3
    invoke-static {p0, v0}, Lb0/a;->n0(Ljava/lang/Object;Lb0/h;)Lb0/a;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public static e0(Ljava/io/Closeable;Lb0/a$c;)Lb0/a;
    .registers 5

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p0, :cond_4

    .line 3
    .line 4
    return-object v0

    .line 5
    :cond_4
    sget-object v1, Lb0/a;->h:Lb0/h;

    .line 6
    .line 7
    invoke-interface {p1}, Lb0/a$c;->a()Z

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    if-eqz v2, :cond_11

    .line 12
    .line 13
    new-instance v0, Ljava/lang/Throwable;

    .line 14
    .line 15
    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    .line 16
    .line 17
    .line 18
    :cond_11
    invoke-static {p0, v1, p1, v0}, Lb0/a;->u0(Ljava/lang/Object;Lb0/h;Lb0/a$c;Ljava/lang/Throwable;)Lb0/a;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0
.end method

.method public static n0(Ljava/lang/Object;Lb0/h;)Lb0/a;
    .registers 3

    .line 1
    sget-object v0, Lb0/a;->i:Lb0/a$c;

    .line 2
    .line 3
    invoke-static {p0, p1, v0}, Lb0/a;->t0(Ljava/lang/Object;Lb0/h;Lb0/a$c;)Lb0/a;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public static t0(Ljava/lang/Object;Lb0/h;Lb0/a$c;)Lb0/a;
    .registers 5

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p0, :cond_4

    .line 3
    .line 4
    return-object v0

    .line 5
    :cond_4
    invoke-interface {p2}, Lb0/a$c;->a()Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-eqz v1, :cond_f

    .line 10
    .line 11
    new-instance v0, Ljava/lang/Throwable;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    .line 14
    .line 15
    .line 16
    :cond_f
    invoke-static {p0, p1, p2, v0}, Lb0/a;->u0(Ljava/lang/Object;Lb0/h;Lb0/a$c;Ljava/lang/Throwable;)Lb0/a;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    return-object p0
.end method

.method public static u0(Ljava/lang/Object;Lb0/h;Lb0/a$c;Ljava/lang/Throwable;)Lb0/a;
    .registers 6

    .line 1
    if-nez p0, :cond_4

    .line 2
    .line 3
    const/4 p0, 0x0

    .line 4
    return-object p0

    .line 5
    :cond_4
    instance-of v0, p0, Landroid/graphics/Bitmap;

    .line 6
    .line 7
    if-nez v0, :cond_c

    .line 8
    .line 9
    instance-of v0, p0, Lb0/d;

    .line 10
    .line 11
    if-eqz v0, :cond_17

    .line 12
    .line 13
    :cond_c
    sget v0, Lb0/a;->g:I

    .line 14
    .line 15
    const/4 v1, 0x1

    .line 16
    if-eq v0, v1, :cond_29

    .line 17
    .line 18
    const/4 v1, 0x2

    .line 19
    if-eq v0, v1, :cond_23

    .line 20
    .line 21
    const/4 v1, 0x3

    .line 22
    if-eq v0, v1, :cond_1d

    .line 23
    .line 24
    :cond_17
    new-instance v0, Lb0/b;

    .line 25
    .line 26
    invoke-direct {v0, p0, p1, p2, p3}, Lb0/b;-><init>(Ljava/lang/Object;Lb0/h;Lb0/a$c;Ljava/lang/Throwable;)V

    .line 27
    .line 28
    .line 29
    return-object v0

    .line 30
    :cond_1d
    new-instance p1, Lb0/e;

    .line 31
    .line 32
    invoke-direct {p1, p0}, Lb0/e;-><init>(Ljava/lang/Object;)V

    .line 33
    .line 34
    .line 35
    return-object p1

    .line 36
    :cond_23
    new-instance v0, Lb0/g;

    .line 37
    .line 38
    invoke-direct {v0, p0, p1, p2, p3}, Lb0/g;-><init>(Ljava/lang/Object;Lb0/h;Lb0/a$c;Ljava/lang/Throwable;)V

    .line 39
    .line 40
    .line 41
    return-object v0

    .line 42
    :cond_29
    new-instance v0, Lb0/c;

    .line 43
    .line 44
    invoke-direct {v0, p0, p1, p2, p3}, Lb0/c;-><init>(Ljava/lang/Object;Lb0/h;Lb0/a$c;Ljava/lang/Throwable;)V

    .line 45
    .line 46
    .line 47
    return-object v0
.end method

.method static bridge synthetic v()Ljava/lang/Class;
    .registers 1

    .line 1
    sget-object v0, Lb0/a;->f:Ljava/lang/Class;

    return-object v0
.end method


# virtual methods
.method public declared-synchronized P()Ljava/lang/Object;
    .registers 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    iget-boolean v0, p0, Lb0/a;->b:Z

    .line 3
    .line 4
    xor-int/lit8 v0, v0, 0x1

    .line 5
    .line 6
    invoke-static {v0}, LX/k;->i(Z)V

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lb0/a;->c:Lb0/i;

    .line 10
    .line 11
    invoke-virtual {v0}, Lb0/i;->f()Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-static {v0}, LX/k;->g(Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v0
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_14

    .line 19
    monitor-exit p0

    .line 20
    return-object v0

    .line 21
    :catchall_14
    move-exception v0

    .line 22
    :try_start_15
    monitor-exit p0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_14

    .line 23
    throw v0
.end method

.method public X()I
    .registers 2

    .line 1
    invoke-virtual {p0}, Lb0/a;->a0()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_11

    .line 6
    .line 7
    iget-object v0, p0, Lb0/a;->c:Lb0/i;

    .line 8
    .line 9
    invoke-virtual {v0}, Lb0/i;->f()Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-static {v0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    goto :goto_12

    .line 18
    :cond_11
    const/4 v0, 0x0

    .line 19
    :goto_12
    return v0
.end method

.method public declared-synchronized a0()Z
    .registers 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    iget-boolean v0, p0, Lb0/a;->b:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_7

    .line 3
    .line 4
    xor-int/lit8 v0, v0, 0x1

    .line 5
    .line 6
    monitor-exit p0

    .line 7
    return v0

    .line 8
    :catchall_7
    move-exception v0

    .line 9
    :try_start_8
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_8 .. :try_end_9} :catchall_7

    .line 10
    throw v0
.end method

.method public close()V
    .registers 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    iget-boolean v0, p0, Lb0/a;->b:Z

    .line 3
    .line 4
    if-eqz v0, :cond_9

    .line 5
    .line 6
    monitor-exit p0

    .line 7
    return-void

    .line 8
    :catchall_7
    move-exception v0

    .line 9
    goto :goto_13

    .line 10
    :cond_9
    const/4 v0, 0x1

    .line 11
    iput-boolean v0, p0, Lb0/a;->b:Z

    .line 12
    .line 13
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_7

    .line 14
    iget-object v0, p0, Lb0/a;->c:Lb0/i;

    .line 15
    .line 16
    invoke-virtual {v0}, Lb0/i;->d()V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :goto_13
    :try_start_13
    monitor-exit p0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_7

    .line 21
    throw v0
.end method

.method public abstract y()Lb0/a;
.end method

.method public declared-synchronized z()Lb0/a;
    .registers 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    invoke-virtual {p0}, Lb0/a;->a0()Z

    .line 3
    .line 4
    .line 5
    move-result v0

    .line 6
    if-eqz v0, :cond_f

    .line 7
    .line 8
    invoke-virtual {p0}, Lb0/a;->y()Lb0/a;

    .line 9
    .line 10
    .line 11
    move-result-object v0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    .line 12
    monitor-exit p0

    .line 13
    return-object v0

    .line 14
    :catchall_d
    move-exception v0

    .line 15
    goto :goto_12

    .line 16
    :cond_f
    monitor-exit p0

    .line 17
    const/4 v0, 0x0

    .line 18
    return-object v0

    .line 19
    :goto_12
    :try_start_12
    monitor-exit p0
    :try_end_13
    .catchall {:try_start_12 .. :try_end_13} :catchall_d

    .line 20
    throw v0
.end method

###### Class p005b0.a.C0087a (b0.a$a)
.class Lb0/a$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lb0/h;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lb0/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    .line 1
    check-cast p1, Ljava/io/Closeable;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lb0/a$a;->b(Ljava/io/Closeable;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public b(Ljava/io/Closeable;)V
    .registers 3

    .line 1
    const/4 v0, 0x1

    .line 2
    :try_start_1
    invoke-static {p1, v0}, LX/b;->a(Ljava/io/Closeable;Z)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_4} :catch_4

    .line 3
    .line 4
    .line 5
    :catch_4
    return-void
.end method

###### Class b0.a.b (b0.a$b)
.class Lb0/a$b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lb0/a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lb0/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public a()Z
    .registers 2

    .line 1
    const/4 v0, 0x0

    .line 2
    return v0
.end method

.method public b(Lb0/i;Ljava/lang/Throwable;)V
    .registers 5

    .line 1
    invoke-virtual {p1}, Lb0/i;->f()Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p2

    .line 5
    invoke-static {}, Lb0/a;->v()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    if-nez p2, :cond_1c

    .line 26
    .line 27
    const/4 p2, 0x0

    .line 28
    goto :goto_24

    .line 29
    :cond_1c
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 30
    .line 31
    .line 32
    move-result-object p2

    .line 33
    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object p2

    .line 37
    :goto_24
    filled-new-array {v1, p1, p2}, [Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object p1

    .line 41
    const-string p2, "Finalized without closing: %x %x (type = %s)"

    .line 42
    .line 43
    invoke-static {v0, p2, p1}, LY/a;->G(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    return-void
.end method

###### Class b0.a.c (b0.a$c)
.class public interface abstract Lb0/a$c;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lb0/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "c"
.end annotation


# virtual methods
.method public abstract a()Z
.end method

.method public abstract b(Lb0/i;Ljava/lang/Throwable;)V
.end method
