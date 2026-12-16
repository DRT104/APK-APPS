###### Class mod.netmirror.NightDim (mod.netmirror.NightDim)
.class final Lmod/netmirror/NightDim;
.super Ljava/lang/Object;
.source "NightDim.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmod/netmirror/NightDim$Changed;
    }
.end annotation


# static fields
.field static final PREFS:Ljava/lang/String; = "drt-night-dim"

.field private static synced:J


# direct methods
.method constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static append(Landroid/app/Activity;Landroid/widget/LinearLayout;Lmod/netmirror/NightDim$Changed;)V
    .registers 11

    .line 13
    const-string v0, ""

    invoke-static {p1, v0}, Lmod/netmirror/PlayerSheet;->note(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    new-instance v0, Landroid/widget/SeekBar;

    invoke-direct {v0, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x4b

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    const-string v1, "Night dim percentage"

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x30

    invoke-static {p0, v2}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v4, -0x1

    invoke-direct {v1, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v7, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    invoke-static {v7, v1}, Lmod/netmirror/PlayerSheet;->paint(Landroid/widget/Button;Z)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x2e

    invoke-static {p0, v2}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-direct {v1, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "Dims the video while keeping playback controls readable."

    invoke-static {p1, v1}, Lmod/netmirror/PlayerSheet;->note(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    new-instance p1, Lmod/netmirror/NightDim$$ExternalSyntheticLambda0;

    move-object v1, p1

    move-object v2, p0

    move-object v4, v7

    move-object v5, v0

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lmod/netmirror/NightDim$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/Button;Landroid/widget/SeekBar;Lmod/netmirror/NightDim$Changed;)V

    new-instance p2, Lmod/netmirror/NightDim$1;

    invoke-direct {p2, p0, p1}, Lmod/netmirror/NightDim$1;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    new-instance p2, Lmod/netmirror/NightDim$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0, p1}, Lmod/netmirror/NightDim$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V

    invoke-virtual {v7, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static clamp(I)I
    .registers 2

    .line 7
    const/16 v0, 0x4b

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static consume(Landroid/app/Activity;Landroid/webkit/WebView;Lorg/json/JSONObject;)V
    .registers 7

    .line 11
    if-eqz p0, :cond_31

    if-eqz p2, :cond_31

    invoke-static {p1}, Lmod/netmirror/OfflineDownloads;->trusted(Landroid/webkit/WebView;)Z

    move-result p1

    if-eqz p1, :cond_31

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-string p1, "created"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/16 v2, 0x2710

    cmp-long p1, v0, v2

    if-lez p1, :cond_20

    goto :goto_31

    :cond_20
    const-string p1, "level"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    const-string v0, "last"

    const/16 v1, 0x23

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    invoke-static {p0, p1, p2}, Lmod/netmirror/NightDim;->set(Landroid/content/Context;II)V

    :cond_31
    :goto_31
    return-void
.end method

.method static synthetic lambda$append$0(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/Button;Landroid/widget/SeekBar;Lmod/netmirror/NightDim$Changed;)V
    .registers 7

    .line 13
    invoke-static {p0}, Lmod/netmirror/NightDim;->level(Landroid/content/Context;)I

    move-result p0

    if-lez p0, :cond_20

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Dimming: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_22

    :cond_20
    const-string v0, "Night Dim is off"

    :goto_22
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-lez p0, :cond_2a

    const-string p1, "Turn off"

    goto :goto_2c

    :cond_2a
    const-string p1, "Turn on"

    :goto_2c
    invoke-virtual {p2, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p3, p0}, Landroid/widget/SeekBar;->setProgress(I)V

    invoke-interface {p4, p0}, Lmod/netmirror/NightDim$Changed;->level(I)V

    return-void
.end method

.method static synthetic lambda$append$1(Landroid/app/Activity;Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 4

    .line 13
    invoke-static {p0}, Lmod/netmirror/NightDim;->level(Landroid/content/Context;)I

    move-result p2

    if-lez p2, :cond_8

    const/4 p2, 0x0

    goto :goto_c

    :cond_8
    invoke-static {p0}, Lmod/netmirror/NightDim;->last(Landroid/content/Context;)I

    move-result p2

    :goto_c
    invoke-static {p0}, Lmod/netmirror/NightDim;->last(Landroid/content/Context;)I

    move-result v0

    invoke-static {p0, p2, v0}, Lmod/netmirror/NightDim;->set(Landroid/content/Context;II)V

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static last(Landroid/content/Context;)I
    .registers 3

    .line 9
    const-string v0, "drt-night-dim"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "last"

    const/16 v1, 0x23

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {p0}, Lmod/netmirror/NightDim;->clamp(I)I

    move-result p0

    const/4 v0, 0x5

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static level(Landroid/content/Context;)I
    .registers 3

    .line 8
    const-string v0, "drt-night-dim"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "level"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {p0}, Lmod/netmirror/NightDim;->clamp(I)I

    move-result p0

    return p0
.end method

.method static menu(Landroid/app/Activity;Lmod/netmirror/NightDim$Changed;)Landroid/app/Dialog;
    .registers 4

    .line 14
    const-string v0, "Night Dim"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lmod/netmirror/PlayerSheet;->open(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)Lmod/netmirror/PlayerSheet$Panel;

    move-result-object v0

    iget-object v1, v0, Lmod/netmirror/PlayerSheet$Panel;->body:Landroid/widget/LinearLayout;

    invoke-static {p0, v1, p1}, Lmod/netmirror/NightDim;->append(Landroid/app/Activity;Landroid/widget/LinearLayout;Lmod/netmirror/NightDim$Changed;)V

    iget-object p0, v0, Lmod/netmirror/PlayerSheet$Panel;->dialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static set(Landroid/content/Context;II)V
    .registers 5

    .line 10
    invoke-static {p1}, Lmod/netmirror/NightDim;->clamp(I)I

    move-result p1

    const-string v0, "drt-night-dim"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "level"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    if-lez p1, :cond_18

    goto :goto_21

    :cond_18
    const/4 p1, 0x5

    invoke-static {p2}, Lmod/netmirror/NightDim;->clamp(I)I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    :goto_21
    const-string p2, "last"

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "updated"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-interface {p0, p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method static sync(Landroid/app/Activity;Landroid/webkit/WebView;)V
    .registers 7

    .line 12
    const-string v0, "updated"

    if-eqz p0, :cond_67

    invoke-static {p1}, Lmod/netmirror/OfflineDownloads;->trusted(Landroid/webkit/WebView;)Z

    move-result v1

    if-eqz v1, :cond_67

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sget-wide v3, Lmod/netmirror/NightDim;->synced:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x708

    cmp-long v1, v1, v3

    if-gez v1, :cond_18

    goto :goto_67

    :cond_18
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sput-wide v1, Lmod/netmirror/NightDim;->synced:J

    :try_start_1e
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "level"

    invoke-static {p0}, Lmod/netmirror/NightDim;->level(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "last"

    invoke-static {p0}, Lmod/netmirror/NightDim;->last(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "drt-night-dim"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-wide/16 v2, 0x0

    invoke-interface {p0, v0, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "window.nmNightDim?.applyNative("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_65
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_65} :catch_66

    goto :goto_67

    :catch_66
    move-exception p0

    :cond_67
    :goto_67
    return-void
.end method

###### Class mod.netmirror.NightDim.AnonymousClass1 (mod.netmirror.NightDim$1)
.class Lmod/netmirror/NightDim$1;
.super Ljava/lang/Object;
.source "NightDim.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmod/netmirror/NightDim;->append(Landroid/app/Activity;Landroid/widget/LinearLayout;Lmod/netmirror/NightDim$Changed;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$render:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 13
    iput-object p1, p0, Lmod/netmirror/NightDim$1;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lmod/netmirror/NightDim$1;->val$render:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 4

    .line 13
    if-eqz p3, :cond_12

    iget-object p1, p0, Lmod/netmirror/NightDim$1;->val$a:Landroid/app/Activity;

    iget-object p3, p0, Lmod/netmirror/NightDim$1;->val$a:Landroid/app/Activity;

    invoke-static {p3}, Lmod/netmirror/NightDim;->last(Landroid/content/Context;)I

    move-result p3

    invoke-static {p1, p2, p3}, Lmod/netmirror/NightDim;->set(Landroid/content/Context;II)V

    iget-object p1, p0, Lmod/netmirror/NightDim$1;->val$render:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_12
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 13
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 13
    return-void
.end method

###### Class mod.netmirror.NightDim.Changed (mod.netmirror.NightDim$Changed)
.class interface abstract Lmod/netmirror/NightDim$Changed;
.super Ljava/lang/Object;
.source "NightDim.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/NightDim;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Changed"
.end annotation


# virtual methods
.method public abstract level(I)V
.end method

###### Class mod.netmirror.NightDim$$ExternalSyntheticLambda0 (mod.netmirror.NightDim$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/NightDim$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Landroid/widget/Button;

.field public final synthetic f$3:Landroid/widget/SeekBar;

.field public final synthetic f$4:Lmod/netmirror/NightDim$Changed;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/Button;Landroid/widget/SeekBar;Lmod/netmirror/NightDim$Changed;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/NightDim$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lmod/netmirror/NightDim$$ExternalSyntheticLambda0;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lmod/netmirror/NightDim$$ExternalSyntheticLambda0;->f$2:Landroid/widget/Button;

    iput-object p4, p0, Lmod/netmirror/NightDim$$ExternalSyntheticLambda0;->f$3:Landroid/widget/SeekBar;

    iput-object p5, p0, Lmod/netmirror/NightDim$$ExternalSyntheticLambda0;->f$4:Lmod/netmirror/NightDim$Changed;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    .line 0
    iget-object v0, p0, Lmod/netmirror/NightDim$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lmod/netmirror/NightDim$$ExternalSyntheticLambda0;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lmod/netmirror/NightDim$$ExternalSyntheticLambda0;->f$2:Landroid/widget/Button;

    iget-object v3, p0, Lmod/netmirror/NightDim$$ExternalSyntheticLambda0;->f$3:Landroid/widget/SeekBar;

    iget-object v4, p0, Lmod/netmirror/NightDim$$ExternalSyntheticLambda0;->f$4:Lmod/netmirror/NightDim$Changed;

    invoke-static {v0, v1, v2, v3, v4}, Lmod/netmirror/NightDim;->lambda$append$0(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/Button;Landroid/widget/SeekBar;Lmod/netmirror/NightDim$Changed;)V

    return-void
.end method

###### Class mod.netmirror.NightDim$$ExternalSyntheticLambda1 (mod.netmirror.NightDim$$ExternalSyntheticLambda1)
.class public final synthetic Lmod/netmirror/NightDim$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/NightDim$$ExternalSyntheticLambda1;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lmod/netmirror/NightDim$$ExternalSyntheticLambda1;->f$1:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/NightDim$$ExternalSyntheticLambda1;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lmod/netmirror/NightDim$$ExternalSyntheticLambda1;->f$1:Ljava/lang/Runnable;

    invoke-static {v0, v1, p1}, Lmod/netmirror/NightDim;->lambda$append$1(Landroid/app/Activity;Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method
