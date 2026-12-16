###### Class mod.netmirror.PlaybackLoading (mod.netmirror.PlaybackLoading)
.class public final Lmod/netmirror/PlaybackLoading;
.super Ljava/lang/Object;
.source "PlaybackLoading.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# static fields
.field private static current:Lmod/netmirror/PlaybackLoading;


# instance fields
.field private height:I

.field private layer:Landroid/widget/FrameLayout;

.field private media:Landroid/media/MediaPlayer;

.field private final owner:Landroid/app/Activity;

.field private released:Z

.field private surface:Landroid/view/Surface;

.field private texture:Landroid/view/TextureView;

.field private width:I


# direct methods
.method public static synthetic $r8$lambda$VHlDAfSx7NK5rq7d8xJWpij1GbI(Lmod/netmirror/PlaybackLoading;)V
    .registers 1

    invoke-direct {p0}, Lmod/netmirror/PlaybackLoading;->dispose()V

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/PlaybackLoading;->owner:Landroid/app/Activity;

    return-void
.end method

.method public static active(Landroid/app/Activity;)Z
    .registers 2

    .line 8
    sget-object v0, Lmod/netmirror/PlaybackLoading;->current:Lmod/netmirror/PlaybackLoading;

    if-eqz v0, :cond_c

    sget-object v0, Lmod/netmirror/PlaybackLoading;->current:Lmod/netmirror/PlaybackLoading;

    iget-object v0, v0, Lmod/netmirror/PlaybackLoading;->owner:Landroid/app/Activity;

    if-ne v0, p0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method private attach()V
    .registers 5

    .line 10
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lmod/netmirror/PlaybackLoading;->owner:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lmod/netmirror/PlaybackLoading;->layer:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lmod/netmirror/PlaybackLoading;->layer:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    iget-object v0, p0, Lmod/netmirror/PlaybackLoading;->layer:Landroid/widget/FrameLayout;

    const-string v2, "Preparing video"

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v0, Landroid/view/TextureView;

    iget-object v2, p0, Lmod/netmirror/PlaybackLoading;->owner:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lmod/netmirror/PlaybackLoading;->texture:Landroid/view/TextureView;

    iget-object v0, p0, Lmod/netmirror/PlaybackLoading;->texture:Landroid/view/TextureView;

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setOpaque(Z)V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    new-instance v1, Landroid/graphics/ColorMatrixColorFilter;

    new-instance v2, Landroid/graphics/ColorMatrix;

    const/16 v3, 0x14

    new-array v3, v3, [F

    fill-array-data v3, :array_80

    invoke-direct {v2, v3}, Landroid/graphics/ColorMatrix;-><init>([F)V

    invoke-direct {v1, v2}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v1, p0, Lmod/netmirror/PlaybackLoading;->texture:Landroid/view/TextureView;

    invoke-virtual {v1, v0}, Landroid/view/TextureView;->setLayerPaint(Landroid/graphics/Paint;)V

    iget-object v0, p0, Lmod/netmirror/PlaybackLoading;->texture:Landroid/view/TextureView;

    invoke-virtual {v0, p0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    iget-object v0, p0, Lmod/netmirror/PlaybackLoading;->layer:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lmod/netmirror/PlaybackLoading;->texture:Landroid/view/TextureView;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lmod/netmirror/PlaybackLoading;->owner:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lmod/netmirror/PlaybackLoading;->layer:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lmod/netmirror/PlaybackLoading$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lmod/netmirror/PlaybackLoading$$ExternalSyntheticLambda3;-><init>(Lmod/netmirror/PlaybackLoading;)V

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    nop

    :array_80
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x41800000    # 16.0f
        0x42000000    # 32.0f
        -0x3e800000    # -16.0f
        0x0
        -0x3ce00000    # -160.0f
    .end array-data
.end method

.method public static clear()V
    .registers 1

    .line 9
    sget-object v0, Lmod/netmirror/PlaybackLoading;->current:Lmod/netmirror/PlaybackLoading;

    if-eqz v0, :cond_9

    sget-object v0, Lmod/netmirror/PlaybackLoading;->current:Lmod/netmirror/PlaybackLoading;

    invoke-direct {v0}, Lmod/netmirror/PlaybackLoading;->remove()V

    :cond_9
    return-void
.end method

.method private dispose()V
    .registers 4

    .line 14
    iget-object v0, p0, Lmod/netmirror/PlaybackLoading;->texture:Landroid/view/TextureView;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lmod/netmirror/PlaybackLoading;->texture:Landroid/view/TextureView;

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    :cond_a
    iget-object v0, p0, Lmod/netmirror/PlaybackLoading;->media:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_17

    :try_start_e
    iget-object v0, p0, Lmod/netmirror/PlaybackLoading;->media:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_13} :catch_14

    goto :goto_15

    :catch_14
    move-exception v0

    :goto_15
    iput-object v1, p0, Lmod/netmirror/PlaybackLoading;->media:Landroid/media/MediaPlayer;

    :cond_17
    iget-object v0, p0, Lmod/netmirror/PlaybackLoading;->surface:Landroid/view/Surface;

    if-eqz v0, :cond_22

    iget-object v0, p0, Lmod/netmirror/PlaybackLoading;->surface:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    iput-object v1, p0, Lmod/netmirror/PlaybackLoading;->surface:Landroid/view/Surface;

    :cond_22
    iget-object v0, p0, Lmod/netmirror/PlaybackLoading;->layer:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_3d

    iget-object v0, p0, Lmod/netmirror/PlaybackLoading;->layer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3d

    iget-object v0, p0, Lmod/netmirror/PlaybackLoading;->layer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v2, p0, Lmod/netmirror/PlaybackLoading;->layer:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_3d
    iput-object v1, p0, Lmod/netmirror/PlaybackLoading;->layer:Landroid/widget/FrameLayout;

    sget-object v0, Lmod/netmirror/PlaybackLoading;->current:Lmod/netmirror/PlaybackLoading;

    if-ne v0, p0, :cond_45

    sput-object v1, Lmod/netmirror/PlaybackLoading;->current:Lmod/netmirror/PlaybackLoading;

    :cond_45
    return-void
.end method

.method private fit()V
    .registers 7

    .line 12
    iget-object v0, p0, Lmod/netmirror/PlaybackLoading;->texture:Landroid/view/TextureView;

    if-eqz v0, :cond_46

    iget v0, p0, Lmod/netmirror/PlaybackLoading;->width:I

    if-eqz v0, :cond_46

    iget v0, p0, Lmod/netmirror/PlaybackLoading;->height:I

    if-nez v0, :cond_d

    goto :goto_46

    :cond_d
    iget-object v0, p0, Lmod/netmirror/PlaybackLoading;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getWidth()I

    move-result v0

    iget-object v1, p0, Lmod/netmirror/PlaybackLoading;->texture:Landroid/view/TextureView;

    invoke-virtual {v1}, Landroid/view/TextureView;->getHeight()I

    move-result v1

    iget v2, p0, Lmod/netmirror/PlaybackLoading;->width:I

    iget v3, p0, Lmod/netmirror/PlaybackLoading;->height:I

    invoke-static {v0, v1, v2, v3}, Lmod/netmirror/SwitchMath;->contain(IIII)[F

    move-result-object v0

    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    const/4 v2, 0x0

    aget v2, v0, v2

    const/4 v3, 0x1

    aget v0, v0, v3

    iget-object v3, p0, Lmod/netmirror/PlaybackLoading;->texture:Landroid/view/TextureView;

    invoke-virtual {v3}, Landroid/view/TextureView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    iget-object v5, p0, Lmod/netmirror/PlaybackLoading;->texture:Landroid/view/TextureView;

    invoke-virtual {v5}, Landroid/view/TextureView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v4

    invoke-virtual {v1, v2, v0, v3, v5}, Landroid/graphics/Matrix;->setScale(FFFF)V

    iget-object v0, p0, Lmod/netmirror/PlaybackLoading;->texture:Landroid/view/TextureView;

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setTransform(Landroid/graphics/Matrix;)V

    :cond_46
    :goto_46
    return-void
.end method

.method private prepare(Landroid/graphics/SurfaceTexture;)V
    .registers 8

    .line 11
    iget-boolean v0, p0, Lmod/netmirror/PlaybackLoading;->released:Z

    if-nez v0, :cond_8f

    iget-object v0, p0, Lmod/netmirror/PlaybackLoading;->media:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_a

    goto/16 :goto_8f

    :cond_a
    :try_start_a
    iget-object v0, p0, Lmod/netmirror/PlaybackLoading;->owner:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drt_video_loading"

    const-string v2, "raw"

    iget-object v3, p0, Lmod/netmirror/PlaybackLoading;->owner:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_24

    invoke-direct {p0}, Lmod/netmirror/PlaybackLoading;->remove()V

    return-void

    :cond_24
    new-instance v1, Landroid/view/Surface;

    invoke-direct {v1, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v1, p0, Lmod/netmirror/PlaybackLoading;->surface:Landroid/view/Surface;

    new-instance p1, Landroid/media/MediaPlayer;

    invoke-direct {p1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object p1, p0, Lmod/netmirror/PlaybackLoading;->media:Landroid/media/MediaPlayer;

    iget-object p1, p0, Lmod/netmirror/PlaybackLoading;->media:Landroid/media/MediaPlayer;

    iget-object v1, p0, Lmod/netmirror/PlaybackLoading;->surface:Landroid/view/Surface;

    invoke-virtual {p1, v1}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V

    iget-object p1, p0, Lmod/netmirror/PlaybackLoading;->media:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    iget-object p1, p0, Lmod/netmirror/PlaybackLoading;->media:Landroid/media/MediaPlayer;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    iget-object p1, p0, Lmod/netmirror/PlaybackLoading;->owner:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->openRawResourceFd(I)Landroid/content/res/AssetFileDescriptor;

    move-result-object p1
    :try_end_4f
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_4f} :catch_8b

    :try_start_4f
    iget-object v0, p0, Lmod/netmirror/PlaybackLoading;->media:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v2

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v4

    invoke-virtual/range {v0 .. v5}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V
    :try_end_60
    .catchall {:try_start_4f .. :try_end_60} :catchall_7f

    if-eqz p1, :cond_65

    :try_start_62
    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->close()V

    :cond_65
    iget-object p1, p0, Lmod/netmirror/PlaybackLoading;->media:Landroid/media/MediaPlayer;

    new-instance v0, Lmod/netmirror/PlaybackLoading$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lmod/netmirror/PlaybackLoading$$ExternalSyntheticLambda0;-><init>(Lmod/netmirror/PlaybackLoading;)V

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    iget-object p1, p0, Lmod/netmirror/PlaybackLoading;->media:Landroid/media/MediaPlayer;

    new-instance v0, Lmod/netmirror/PlaybackLoading$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lmod/netmirror/PlaybackLoading$$ExternalSyntheticLambda1;-><init>(Lmod/netmirror/PlaybackLoading;)V

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    iget-object p1, p0, Lmod/netmirror/PlaybackLoading;->media:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_7e
    .catch Ljava/lang/Exception; {:try_start_62 .. :try_end_7e} :catch_8b

    goto :goto_8f

    :catchall_7f
    move-exception v0

    if-eqz p1, :cond_8a

    :try_start_82
    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_85
    .catchall {:try_start_82 .. :try_end_85} :catchall_86

    goto :goto_8a

    :catchall_86
    move-exception p1

    :try_start_87
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8a
    :goto_8a
    throw v0
    :try_end_8b
    .catch Ljava/lang/Exception; {:try_start_87 .. :try_end_8b} :catch_8b

    :catch_8b
    move-exception p1

    invoke-direct {p0}, Lmod/netmirror/PlaybackLoading;->remove()V

    :cond_8f
    :goto_8f
    return-void
.end method

.method private remove()V
    .registers 3

    .line 13
    iget-boolean v0, p0, Lmod/netmirror/PlaybackLoading;->released:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lmod/netmirror/PlaybackLoading;->released:Z

    sget-object v0, Lmod/netmirror/PlaybackLoading;->current:Lmod/netmirror/PlaybackLoading;

    if-ne v0, p0, :cond_f

    const/4 v0, 0x0

    sput-object v0, Lmod/netmirror/PlaybackLoading;->current:Lmod/netmirror/PlaybackLoading;

    :cond_f
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lmod/netmirror/PlaybackLoading$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lmod/netmirror/PlaybackLoading$$ExternalSyntheticLambda2;-><init>(Lmod/netmirror/PlaybackLoading;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static update(Landroid/app/Activity;Z)V
    .registers 2

    .line 7
    invoke-static {}, Lmod/netmirror/PlaybackLoading;->clear()V

    return-void
.end method


# virtual methods
.method synthetic lambda$attach$0$mod-netmirror-PlaybackLoading()V
    .registers 2

    .line 10
    sget-object v0, Lmod/netmirror/PlaybackLoading;->current:Lmod/netmirror/PlaybackLoading;

    if-ne v0, p0, :cond_7

    invoke-direct {p0}, Lmod/netmirror/PlaybackLoading;->remove()V

    :cond_7
    return-void
.end method

.method synthetic lambda$prepare$1$mod-netmirror-PlaybackLoading(Landroid/media/MediaPlayer;)V
    .registers 3

    .line 11
    iget-boolean v0, p0, Lmod/netmirror/PlaybackLoading;->released:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v0

    iput v0, p0, Lmod/netmirror/PlaybackLoading;->width:I

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result v0

    iput v0, p0, Lmod/netmirror/PlaybackLoading;->height:I

    invoke-direct {p0}, Lmod/netmirror/PlaybackLoading;->fit()V

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    return-void
.end method

.method synthetic lambda$prepare$2$mod-netmirror-PlaybackLoading(Landroid/media/MediaPlayer;II)Z
    .registers 4

    .line 11
    invoke-direct {p0}, Lmod/netmirror/PlaybackLoading;->remove()V

    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .line 15
    invoke-direct {p0, p1}, Lmod/netmirror/PlaybackLoading;->prepare(Landroid/graphics/SurfaceTexture;)V

    invoke-direct {p0}, Lmod/netmirror/PlaybackLoading;->fit()V

    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .registers 2

    .line 15
    invoke-direct {p0}, Lmod/netmirror/PlaybackLoading;->remove()V

    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .line 15
    invoke-direct {p0}, Lmod/netmirror/PlaybackLoading;->fit()V

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .registers 2

    .line 15
    return-void
.end method

###### Class mod.netmirror.PlaybackLoading$$ExternalSyntheticLambda0 (mod.netmirror.PlaybackLoading$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/PlaybackLoading$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/PlaybackLoading;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/PlaybackLoading;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/PlaybackLoading$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/PlaybackLoading;

    return-void
.end method


# virtual methods
.method public final onPrepared(Landroid/media/MediaPlayer;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/PlaybackLoading$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/PlaybackLoading;

    invoke-virtual {v0, p1}, Lmod/netmirror/PlaybackLoading;->lambda$prepare$1$mod-netmirror-PlaybackLoading(Landroid/media/MediaPlayer;)V

    return-void
.end method

###### Class mod.netmirror.PlaybackLoading$$ExternalSyntheticLambda1 (mod.netmirror.PlaybackLoading$$ExternalSyntheticLambda1)
.class public final synthetic Lmod/netmirror/PlaybackLoading$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/PlaybackLoading;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/PlaybackLoading;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/PlaybackLoading$$ExternalSyntheticLambda1;->f$0:Lmod/netmirror/PlaybackLoading;

    return-void
.end method


# virtual methods
.method public final onError(Landroid/media/MediaPlayer;II)Z
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/PlaybackLoading$$ExternalSyntheticLambda1;->f$0:Lmod/netmirror/PlaybackLoading;

    invoke-virtual {v0, p1, p2, p3}, Lmod/netmirror/PlaybackLoading;->lambda$prepare$2$mod-netmirror-PlaybackLoading(Landroid/media/MediaPlayer;II)Z

    move-result p1

    return p1
.end method

###### Class mod.netmirror.PlaybackLoading$$ExternalSyntheticLambda2 (mod.netmirror.PlaybackLoading$$ExternalSyntheticLambda2)
.class public final synthetic Lmod/netmirror/PlaybackLoading$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/PlaybackLoading;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/PlaybackLoading;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/PlaybackLoading$$ExternalSyntheticLambda2;->f$0:Lmod/netmirror/PlaybackLoading;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/PlaybackLoading$$ExternalSyntheticLambda2;->f$0:Lmod/netmirror/PlaybackLoading;

    invoke-static {v0}, Lmod/netmirror/PlaybackLoading;->$r8$lambda$VHlDAfSx7NK5rq7d8xJWpij1GbI(Lmod/netmirror/PlaybackLoading;)V

    return-void
.end method

###### Class mod.netmirror.PlaybackLoading$$ExternalSyntheticLambda3 (mod.netmirror.PlaybackLoading$$ExternalSyntheticLambda3)
.class public final synthetic Lmod/netmirror/PlaybackLoading$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/PlaybackLoading;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/PlaybackLoading;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/PlaybackLoading$$ExternalSyntheticLambda3;->f$0:Lmod/netmirror/PlaybackLoading;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/PlaybackLoading$$ExternalSyntheticLambda3;->f$0:Lmod/netmirror/PlaybackLoading;

    invoke-virtual {v0}, Lmod/netmirror/PlaybackLoading;->lambda$attach$0$mod-netmirror-PlaybackLoading()V

    return-void
.end method
