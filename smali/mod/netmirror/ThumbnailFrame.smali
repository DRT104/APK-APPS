###### Class mod.netmirror.ThumbnailFrame (mod.netmirror.ThumbnailFrame)
.class final Lmod/netmirror/ThumbnailFrame;
.super Ljava/lang/Object;
.source "ThumbnailFrame.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# static fields
.field private static current:Lmod/netmirror/ThumbnailFrame;

.field private static final queue:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lmod/netmirror/ThumbnailFrame;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private attempt:I

.field private final callback:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private done:Z

.field private final handler:Landroid/os/Handler;

.field private final id:J

.field private lastCapture:J

.field private player:Landroid/media/MediaPlayer;

.field private server:Lmod/netmirror/LocalHlsServer;

.field private surface:Landroid/view/Surface;

.field private final target:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/ImageView;",
            ">;"
        }
    .end annotation
.end field

.field private texture:Landroid/view/TextureView;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 5
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    sput-object v0, Lmod/netmirror/ThumbnailFrame;->queue:Ljava/util/ArrayDeque;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;JLandroid/widget/ImageView;Ljava/util/function/Consumer;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "J",
            "Landroid/widget/ImageView;",
            "Ljava/util/function/Consumer<",
            "Landroid/graphics/Bitmap;",
            ">;)V"
        }
    .end annotation

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lmod/netmirror/ThumbnailFrame;->handler:Landroid/os/Handler;

    .line 6
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lmod/netmirror/ThumbnailFrame;->context:Landroid/content/Context;

    iput-wide p2, p0, Lmod/netmirror/ThumbnailFrame;->id:J

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lmod/netmirror/ThumbnailFrame;->target:Ljava/lang/ref/WeakReference;

    iput-object p5, p0, Lmod/netmirror/ThumbnailFrame;->callback:Ljava/util/function/Consumer;

    return-void
.end method

.method private attach()V
    .registers 5

    .line 8
    iget-object v0, p0, Lmod/netmirror/ThumbnailFrame;->target:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    if-eqz v0, :cond_53

    invoke-virtual {v0}, Landroid/widget/ImageView;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_53

    invoke-virtual {v0}, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/widget/FrameLayout;

    if-nez v1, :cond_19

    goto :goto_53

    :cond_19
    new-instance v1, Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lmod/netmirror/ThumbnailFrame;->texture:Landroid/view/TextureView;

    iget-object v1, p0, Lmod/netmirror/ThumbnailFrame;->texture:Landroid/view/TextureView;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/view/TextureView;->setOpaque(Z)V

    iget-object v1, p0, Lmod/netmirror/ThumbnailFrame;->texture:Landroid/view/TextureView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/TextureView;->setClickable(Z)V

    iget-object v1, p0, Lmod/netmirror/ThumbnailFrame;->texture:Landroid/view/TextureView;

    invoke-virtual {v1, p0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    invoke-virtual {v0}, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lmod/netmirror/ThumbnailFrame;->texture:Landroid/view/TextureView;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lmod/netmirror/ThumbnailFrame;->handler:Landroid/os/Handler;

    new-instance v1, Lmod/netmirror/ThumbnailFrame$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lmod/netmirror/ThumbnailFrame$$ExternalSyntheticLambda3;-><init>(Lmod/netmirror/ThumbnailFrame;)V

    const-wide/16 v2, 0x2ee0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_53
    :goto_53
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lmod/netmirror/ThumbnailFrame;->finish(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static create(Landroid/content/Context;JLandroid/widget/ImageView;Ljava/util/function/Consumer;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "J",
            "Landroid/widget/ImageView;",
            "Ljava/util/function/Consumer<",
            "Landroid/graphics/Bitmap;",
            ">;)V"
        }
    .end annotation

    .line 7
    sget-object v0, Lmod/netmirror/ThumbnailFrame;->queue:Ljava/util/ArrayDeque;

    new-instance v7, Lmod/netmirror/ThumbnailFrame;

    move-object v1, v7

    move-object v2, p0

    move-wide v3, p1

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lmod/netmirror/ThumbnailFrame;-><init>(Landroid/content/Context;JLandroid/widget/ImageView;Ljava/util/function/Consumer;)V

    invoke-virtual {v0, v7}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    invoke-static {}, Lmod/netmirror/ThumbnailFrame;->next()V

    return-void
.end method

.method private finish(Landroid/graphics/Bitmap;)V
    .registers 4

    .line 11
    iget-boolean v0, p0, Lmod/netmirror/ThumbnailFrame;->done:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lmod/netmirror/ThumbnailFrame;->done:Z

    iget-object v0, p0, Lmod/netmirror/ThumbnailFrame;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lmod/netmirror/ThumbnailFrame;->handler:Landroid/os/Handler;

    new-instance v1, Lmod/netmirror/ThumbnailFrame$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lmod/netmirror/ThumbnailFrame$$ExternalSyntheticLambda0;-><init>(Lmod/netmirror/ThumbnailFrame;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static next()V
    .registers 1

    .line 7
    sget-object v0, Lmod/netmirror/ThumbnailFrame;->current:Lmod/netmirror/ThumbnailFrame;

    if-nez v0, :cond_1c

    sget-object v0, Lmod/netmirror/ThumbnailFrame;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_1c

    :cond_d
    sget-object v0, Lmod/netmirror/ThumbnailFrame;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->remove()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmod/netmirror/ThumbnailFrame;

    sput-object v0, Lmod/netmirror/ThumbnailFrame;->current:Lmod/netmirror/ThumbnailFrame;

    sget-object v0, Lmod/netmirror/ThumbnailFrame;->current:Lmod/netmirror/ThumbnailFrame;

    invoke-direct {v0}, Lmod/netmirror/ThumbnailFrame;->attach()V

    :cond_1c
    :goto_1c
    return-void
.end method


# virtual methods
.method synthetic lambda$attach$0$mod-netmirror-ThumbnailFrame()V
    .registers 2

    .line 8
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lmod/netmirror/ThumbnailFrame;->finish(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method synthetic lambda$finish$3$mod-netmirror-ThumbnailFrame(Landroid/graphics/Bitmap;)V
    .registers 5

    .line 11
    iget-object v0, p0, Lmod/netmirror/ThumbnailFrame;->player:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    :try_start_5
    iget-object v0, p0, Lmod/netmirror/ThumbnailFrame;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_a} :catch_b

    goto :goto_c

    :catch_b
    move-exception v0

    :goto_c
    iput-object v1, p0, Lmod/netmirror/ThumbnailFrame;->player:Landroid/media/MediaPlayer;

    :cond_e
    iget-object v0, p0, Lmod/netmirror/ThumbnailFrame;->surface:Landroid/view/Surface;

    if-eqz v0, :cond_19

    iget-object v0, p0, Lmod/netmirror/ThumbnailFrame;->surface:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    iput-object v1, p0, Lmod/netmirror/ThumbnailFrame;->surface:Landroid/view/Surface;

    :cond_19
    iget-object v0, p0, Lmod/netmirror/ThumbnailFrame;->server:Lmod/netmirror/LocalHlsServer;

    if-eqz v0, :cond_24

    iget-object v0, p0, Lmod/netmirror/ThumbnailFrame;->server:Lmod/netmirror/LocalHlsServer;

    invoke-virtual {v0}, Lmod/netmirror/LocalHlsServer;->close()V

    iput-object v1, p0, Lmod/netmirror/ThumbnailFrame;->server:Lmod/netmirror/LocalHlsServer;

    :cond_24
    iget-object v0, p0, Lmod/netmirror/ThumbnailFrame;->texture:Landroid/view/TextureView;

    if-eqz v0, :cond_3f

    iget-object v0, p0, Lmod/netmirror/ThumbnailFrame;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3f

    iget-object v0, p0, Lmod/netmirror/ThumbnailFrame;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v2, p0, Lmod/netmirror/ThumbnailFrame;->texture:Landroid/view/TextureView;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_3f
    iput-object v1, p0, Lmod/netmirror/ThumbnailFrame;->texture:Landroid/view/TextureView;

    sput-object v1, Lmod/netmirror/ThumbnailFrame;->current:Lmod/netmirror/ThumbnailFrame;

    :try_start_43
    iget-object v0, p0, Lmod/netmirror/ThumbnailFrame;->callback:Ljava/util/function/Consumer;

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V
    :try_end_48
    .catchall {:try_start_43 .. :try_end_48} :catchall_4c

    invoke-static {}, Lmod/netmirror/ThumbnailFrame;->next()V

    return-void

    :catchall_4c
    move-exception p1

    invoke-static {}, Lmod/netmirror/ThumbnailFrame;->next()V

    throw p1
.end method

.method synthetic lambda$onSurfaceTextureAvailable$1$mod-netmirror-ThumbnailFrame(Landroid/media/MediaPlayer;)V
    .registers 4

    .line 9
    iget-boolean v0, p0, Lmod/netmirror/ThumbnailFrame;->done:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v0

    add-int/lit16 v0, v0, -0x3e8

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/16 v1, 0x1388

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->seekTo(I)V

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    return-void
.end method

.method synthetic lambda$onSurfaceTextureAvailable$2$mod-netmirror-ThumbnailFrame(Landroid/media/MediaPlayer;II)Z
    .registers 4

    .line 9
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lmod/netmirror/ThumbnailFrame;->finish(Landroid/graphics/Bitmap;)V

    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .registers 6

    .line 9
    :try_start_0
    new-instance p2, Landroid/media/MediaPlayer;

    invoke-direct {p2}, Landroid/media/MediaPlayer;-><init>()V

    iput-object p2, p0, Lmod/netmirror/ThumbnailFrame;->player:Landroid/media/MediaPlayer;

    new-instance p2, Landroid/view/Surface;

    invoke-direct {p2, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object p2, p0, Lmod/netmirror/ThumbnailFrame;->surface:Landroid/view/Surface;

    iget-object p1, p0, Lmod/netmirror/ThumbnailFrame;->player:Landroid/media/MediaPlayer;

    iget-object p2, p0, Lmod/netmirror/ThumbnailFrame;->surface:Landroid/view/Surface;

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V

    iget-object p1, p0, Lmod/netmirror/ThumbnailFrame;->player:Landroid/media/MediaPlayer;

    const/4 p2, 0x0

    invoke-virtual {p1, p2, p2}, Landroid/media/MediaPlayer;->setVolume(FF)V

    iget-wide p1, p0, Lmod/netmirror/ThumbnailFrame;->id:J

    const-wide/16 v0, -0x1

    cmp-long p1, p1, v0

    if-gez p1, :cond_6f

    iget-object p1, p0, Lmod/netmirror/ThumbnailFrame;->context:Landroid/content/Context;

    iget-wide p2, p0, Lmod/netmirror/ThumbnailFrame;->id:J

    invoke-static {p1, p2, p3}, Lmod/netmirror/HlsDownloads;->get(Landroid/content/Context;J)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_69

    const-string p2, "hls"

    const/4 p3, 0x1

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_57

    new-instance p1, Lmod/netmirror/LocalHlsServer;

    iget-object p2, p0, Lmod/netmirror/ThumbnailFrame;->context:Landroid/content/Context;

    iget-wide v0, p0, Lmod/netmirror/ThumbnailFrame;->id:J

    invoke-static {p2, v0, v1}, Lmod/netmirror/HlsDownloads;->directory(Landroid/content/Context;J)Ljava/io/File;

    move-result-object p2

    invoke-direct {p1, p2}, Lmod/netmirror/LocalHlsServer;-><init>(Ljava/io/File;)V

    iput-object p1, p0, Lmod/netmirror/ThumbnailFrame;->server:Lmod/netmirror/LocalHlsServer;

    iget-object p1, p0, Lmod/netmirror/ThumbnailFrame;->player:Landroid/media/MediaPlayer;

    iget-object p2, p0, Lmod/netmirror/ThumbnailFrame;->context:Landroid/content/Context;

    iget-object p3, p0, Lmod/netmirror/ThumbnailFrame;->server:Lmod/netmirror/LocalHlsServer;

    invoke-virtual {p3}, Lmod/netmirror/LocalHlsServer;->address()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    goto :goto_88

    :cond_57
    iget-object p1, p0, Lmod/netmirror/ThumbnailFrame;->player:Landroid/media/MediaPlayer;

    iget-object p2, p0, Lmod/netmirror/ThumbnailFrame;->context:Landroid/content/Context;

    iget-wide v0, p0, Lmod/netmirror/ThumbnailFrame;->id:J

    invoke-static {p2, v0, v1}, Lmod/netmirror/HlsDownloads;->mediaFile(Landroid/content/Context;J)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    goto :goto_88

    :cond_69
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1}, Ljava/lang/Exception;-><init>()V

    :goto_6e
    throw p1

    :cond_6f
    iget-object p1, p0, Lmod/netmirror/ThumbnailFrame;->context:Landroid/content/Context;

    const-string p2, "download"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/DownloadManager;

    iget-wide p2, p0, Lmod/netmirror/ThumbnailFrame;->id:J

    invoke-virtual {p1, p2, p3}, Landroid/app/DownloadManager;->getUriForDownloadedFile(J)Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_a2

    iget-object p2, p0, Lmod/netmirror/ThumbnailFrame;->player:Landroid/media/MediaPlayer;

    iget-object p3, p0, Lmod/netmirror/ThumbnailFrame;->context:Landroid/content/Context;

    invoke-virtual {p2, p3, p1}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    :goto_88
    iget-object p1, p0, Lmod/netmirror/ThumbnailFrame;->player:Landroid/media/MediaPlayer;

    new-instance p2, Lmod/netmirror/ThumbnailFrame$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lmod/netmirror/ThumbnailFrame$$ExternalSyntheticLambda1;-><init>(Lmod/netmirror/ThumbnailFrame;)V

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    iget-object p1, p0, Lmod/netmirror/ThumbnailFrame;->player:Landroid/media/MediaPlayer;

    new-instance p2, Lmod/netmirror/ThumbnailFrame$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Lmod/netmirror/ThumbnailFrame$$ExternalSyntheticLambda2;-><init>(Lmod/netmirror/ThumbnailFrame;)V

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    iget-object p1, p0, Lmod/netmirror/ThumbnailFrame;->player:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepareAsync()V

    goto :goto_ad

    :cond_a2
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1}, Ljava/lang/Exception;-><init>()V
    :try_end_a7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a7} :catch_a8

    goto :goto_6e

    :catch_a8
    move-exception p1

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lmod/netmirror/ThumbnailFrame;->finish(Landroid/graphics/Bitmap;)V

    :goto_ad
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .registers 2

    .line 13
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lmod/netmirror/ThumbnailFrame;->finish(Landroid/graphics/Bitmap;)V

    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .line 13
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .registers 6

    .line 10
    iget-boolean p1, p0, Lmod/netmirror/ThumbnailFrame;->done:Z

    if-nez p1, :cond_6a

    iget-object p1, p0, Lmod/netmirror/ThumbnailFrame;->player:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_6a

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lmod/netmirror/ThumbnailFrame;->lastCapture:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x258

    cmp-long p1, v0, v2

    if-gez p1, :cond_16

    goto :goto_6a

    :cond_16
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lmod/netmirror/ThumbnailFrame;->lastCapture:J

    :try_start_1c
    iget-object p1, p0, Lmod/netmirror/ThumbnailFrame;->texture:Landroid/view/TextureView;

    const/16 v0, 0x180

    const/16 v1, 0xd8

    invoke-virtual {p1, v0, v1}, Landroid/view/TextureView;->getBitmap(II)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-static {p1}, Lmod/netmirror/OfflineThumbnails;->useful(Landroid/graphics/Bitmap;)Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-direct {p0, p1}, Lmod/netmirror/ThumbnailFrame;->finish(Landroid/graphics/Bitmap;)V

    return-void

    :cond_30
    if-eqz p1, :cond_35

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_35
    iget p1, p0, Lmod/netmirror/ThumbnailFrame;->attempt:I

    const/4 v0, 0x3

    if-ge p1, v0, :cond_6a

    const p1, 0x1d4c0

    const/16 v0, 0x7530

    const v1, 0xea60

    filled-new-array {v0, v1, p1}, [I

    move-result-object p1

    iget-object v0, p0, Lmod/netmirror/ThumbnailFrame;->player:Landroid/media/MediaPlayer;

    iget v1, p0, Lmod/netmirror/ThumbnailFrame;->attempt:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lmod/netmirror/ThumbnailFrame;->attempt:I

    aget p1, p1, v1

    iget-object v1, p0, Lmod/netmirror/ThumbnailFrame;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v1

    add-int/lit16 v1, v1, -0x3e8

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->seekTo(I)V
    :try_end_64
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_64} :catch_65

    goto :goto_6a

    :catch_65
    move-exception p1

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lmod/netmirror/ThumbnailFrame;->finish(Landroid/graphics/Bitmap;)V

    :cond_6a
    :goto_6a
    return-void
.end method

###### Class mod.netmirror.ThumbnailFrame$$ExternalSyntheticLambda0 (mod.netmirror.ThumbnailFrame$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/ThumbnailFrame$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/ThumbnailFrame;

.field public final synthetic f$1:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/ThumbnailFrame;Landroid/graphics/Bitmap;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/ThumbnailFrame$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/ThumbnailFrame;

    iput-object p2, p0, Lmod/netmirror/ThumbnailFrame$$ExternalSyntheticLambda0;->f$1:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/ThumbnailFrame$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/ThumbnailFrame;

    iget-object v1, p0, Lmod/netmirror/ThumbnailFrame$$ExternalSyntheticLambda0;->f$1:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Lmod/netmirror/ThumbnailFrame;->lambda$finish$3$mod-netmirror-ThumbnailFrame(Landroid/graphics/Bitmap;)V

    return-void
.end method

###### Class mod.netmirror.ThumbnailFrame$$ExternalSyntheticLambda1 (mod.netmirror.ThumbnailFrame$$ExternalSyntheticLambda1)
.class public final synthetic Lmod/netmirror/ThumbnailFrame$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/ThumbnailFrame;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/ThumbnailFrame;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/ThumbnailFrame$$ExternalSyntheticLambda1;->f$0:Lmod/netmirror/ThumbnailFrame;

    return-void
.end method


# virtual methods
.method public final onPrepared(Landroid/media/MediaPlayer;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/ThumbnailFrame$$ExternalSyntheticLambda1;->f$0:Lmod/netmirror/ThumbnailFrame;

    invoke-virtual {v0, p1}, Lmod/netmirror/ThumbnailFrame;->lambda$onSurfaceTextureAvailable$1$mod-netmirror-ThumbnailFrame(Landroid/media/MediaPlayer;)V

    return-void
.end method

###### Class mod.netmirror.ThumbnailFrame$$ExternalSyntheticLambda2 (mod.netmirror.ThumbnailFrame$$ExternalSyntheticLambda2)
.class public final synthetic Lmod/netmirror/ThumbnailFrame$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/ThumbnailFrame;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/ThumbnailFrame;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/ThumbnailFrame$$ExternalSyntheticLambda2;->f$0:Lmod/netmirror/ThumbnailFrame;

    return-void
.end method


# virtual methods
.method public final onError(Landroid/media/MediaPlayer;II)Z
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/ThumbnailFrame$$ExternalSyntheticLambda2;->f$0:Lmod/netmirror/ThumbnailFrame;

    invoke-virtual {v0, p1, p2, p3}, Lmod/netmirror/ThumbnailFrame;->lambda$onSurfaceTextureAvailable$2$mod-netmirror-ThumbnailFrame(Landroid/media/MediaPlayer;II)Z

    move-result p1

    return p1
.end method

###### Class mod.netmirror.ThumbnailFrame$$ExternalSyntheticLambda3 (mod.netmirror.ThumbnailFrame$$ExternalSyntheticLambda3)
.class public final synthetic Lmod/netmirror/ThumbnailFrame$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/ThumbnailFrame;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/ThumbnailFrame;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/ThumbnailFrame$$ExternalSyntheticLambda3;->f$0:Lmod/netmirror/ThumbnailFrame;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/ThumbnailFrame$$ExternalSyntheticLambda3;->f$0:Lmod/netmirror/ThumbnailFrame;

    invoke-virtual {v0}, Lmod/netmirror/ThumbnailFrame;->lambda$attach$0$mod-netmirror-ThumbnailFrame()V

    return-void
.end method
