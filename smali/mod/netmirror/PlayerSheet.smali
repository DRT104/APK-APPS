###### Class mod.netmirror.PlayerSheet (mod.netmirror.PlayerSheet)
.class final Lmod/netmirror/PlayerSheet;
.super Ljava/lang/Object;
.source "PlayerSheet.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmod/netmirror/PlayerSheet$Panel;,
        Lmod/netmirror/PlayerSheet$Pick;
    }
.end annotation


# static fields
.field static final DEFAULT:[Ljava/lang/String;

.field private static current:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Dialog;",
            ">;"
        }
    .end annotation
.end field

.field private static owner:Landroid/app/Activity;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 5
    const-string v0, "night"

    const-string v1, "lock"

    const-string v2, "language"

    const-string v3, "quality"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lmod/netmirror/PlayerSheet;->DEFAULT:[Ljava/lang/String;

    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lmod/netmirror/PlayerSheet;->current:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static allowed(Ljava/lang/String;)Z
    .registers 10

    .line 7
    const-string v7, "download"

    const-string v8, "cast"

    const-string v0, "language"

    const-string v1, "quality"

    const-string v2, "night"

    const-string v3, "lock"

    const-string v4, "speed"

    const-string v5, "size"

    const-string v6, "timer"

    filled-new-array/range {v0 .. v8}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static captionChoices(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V
    .registers 12

    .line 20
    invoke-static {p0}, Lmod/netmirror/PlayerSheet;->captions(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "Medium"

    const-string v2, "Large"

    const-string v3, "Small"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "size"

    const/16 v3, 0x16

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    const/16 v5, 0x10

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-ne v4, v5, :cond_1f

    move v2, v8

    goto :goto_2a

    :cond_1f
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    const/16 v3, 0x1e

    if-ne v2, v3, :cond_29

    move v2, v6

    goto :goto_2a

    :cond_29
    move v2, v7

    :goto_2a
    new-instance v3, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda2;

    invoke-direct {v3, v0, p0, p2}, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda2;-><init>(Lorg/json/JSONObject;Landroid/app/Activity;Ljava/lang/Runnable;)V

    const-string v4, "Subtitle size"

    invoke-static {p1, v4, v1, v2, v3}, Lmod/netmirror/PlayerSheet;->choices(Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;ILmod/netmirror/PlayerSheet$Pick;)V

    const-string v1, "White"

    const-string v2, "Yellow"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "color"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "#ffff00"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    new-instance v3, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda3;

    invoke-direct {v3, v0, p0, p2}, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda3;-><init>(Lorg/json/JSONObject;Landroid/app/Activity;Ljava/lang/Runnable;)V

    const-string v4, "Subtitle colour"

    invoke-static {p1, v4, v1, v2, v3}, Lmod/netmirror/PlayerSheet;->choices(Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;ILmod/netmirror/PlayerSheet$Pick;)V

    const-string v1, "Dark"

    const-string v2, "Black"

    const-string v3, "Clear"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "background"

    const/16 v3, 0x4b

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    if-nez v4, :cond_68

    move v6, v8

    goto :goto_72

    :cond_68
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    const/16 v3, 0x64

    if-ne v2, v3, :cond_71

    goto :goto_72

    :cond_71
    move v6, v7

    :goto_72
    new-instance v2, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda4;

    invoke-direct {v2, v0, p0, p2}, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda4;-><init>(Lorg/json/JSONObject;Landroid/app/Activity;Ljava/lang/Runnable;)V

    const-string p0, "Subtitle background"

    invoke-static {p1, p0, v1, v6, v2}, Lmod/netmirror/PlayerSheet;->choices(Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;ILmod/netmirror/PlayerSheet$Pick;)V

    return-void
.end method

.method static captions(Landroid/content/Context;)Lorg/json/JSONObject;
    .registers 3

    .line 19
    invoke-static {p0}, Lmod/netmirror/FriendlyPreferences;->read(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "captions"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_d

    return-object p0

    :cond_d
    :try_start_d
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "size"

    const/16 v1, 0x16

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "color"

    const-string v1, "#ffffff"

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "background"

    const/16 v1, 0x4b

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_2a} :catch_2b

    return-object p0

    :catch_2b
    move-exception p0

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0
.end method

.method static choices(Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;ILmod/netmirror/PlayerSheet$Pick;)V
    .registers 15

    .line 18
    invoke-static {p0, p1}, Lmod/netmirror/PlayerSheet;->heading(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    array-length p1, p2

    const/4 v0, 0x4

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gt p1, v0, :cond_b

    move p1, v1

    goto :goto_c

    :cond_b
    move p1, v2

    :goto_c
    array-length v0, p2

    move v3, v2

    :goto_e
    if-ge v3, v0, :cond_1e

    aget-object v4, p2, v3

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x12

    if-le v4, v5, :cond_1b

    move p1, v2

    :cond_1b
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    :cond_1e
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    xor-int/lit8 v3, p1, 0x1

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move v4, v2

    :goto_35
    array-length v5, p2

    if-ge v4, v5, :cond_a9

    new-instance v5, Landroid/widget/Button;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    aget-object v6, p2, v4

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v5, v2}, Landroid/widget/Button;->setAllCaps(Z)V

    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setTextSize(F)V

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v6

    const/16 v7, 0x2c

    invoke-static {v6, v7}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setMinHeight(I)V

    if-ne v4, p3, :cond_5f

    move v6, v1

    goto :goto_60

    :cond_5f
    move v6, v2

    :goto_60
    invoke-static {v5, v6}, Lmod/netmirror/PlayerSheet;->paint(Landroid/widget/Button;Z)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz p1, :cond_69

    move v7, v2

    goto :goto_6a

    :cond_69
    const/4 v7, -0x1

    :goto_6a
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v8

    const/16 v9, 0x2e

    invoke-static {v8, v9}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result v8

    if-eqz p1, :cond_79

    const/high16 v9, 0x3f800000    # 1.0f

    goto :goto_7a

    :cond_79
    const/4 v9, 0x0

    :goto_7a
    invoke-direct {v6, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v7

    const/4 v8, 0x7

    invoke-static {v7, v8}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    if-eqz p1, :cond_98

    array-length v7, p2

    sub-int/2addr v7, v1

    if-ge v4, v7, :cond_98

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v8}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    :cond_98
    invoke-virtual {v0, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v6, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda0;

    invoke-direct {v6, p4, v4, v3}, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda0;-><init>(Lmod/netmirror/PlayerSheet$Pick;ILjava/util/List;)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_35

    :cond_a9
    return-void
.end method

.method static dismiss(Landroid/app/Activity;)V
    .registers 3

    .line 11
    sget-object v0, Lmod/netmirror/PlayerSheet;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Dialog;

    if-eqz v0, :cond_11

    sget-object v1, Lmod/netmirror/PlayerSheet;->owner:Landroid/app/Activity;

    if-ne v1, p0, :cond_11

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_11
    return-void
.end method

.method static dp(Landroid/content/Context;I)I
    .registers 2

    .line 12
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static heading(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .registers 5

    .line 15
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0x283c69

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p1, 0x0

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    const/16 v1, 0x12

    invoke-static {p1, v1}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    const/16 v2, 0x8

    invoke-static {v1, v2}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, p1, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method static label(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 8
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_78

    :cond_7
    goto :goto_58

    :sswitch_8
    const-string v0, "download"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 p0, 0x7

    goto :goto_59

    :sswitch_12
    const-string v0, "quality"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 p0, 0x1

    goto :goto_59

    :sswitch_1c
    const-string v0, "timer"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 p0, 0x6

    goto :goto_59

    :sswitch_26
    const-string v0, "speed"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 p0, 0x4

    goto :goto_59

    :sswitch_30
    const-string v0, "night"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 p0, 0x2

    goto :goto_59

    :sswitch_3a
    const-string v0, "size"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 p0, 0x5

    goto :goto_59

    :sswitch_44
    const-string v0, "lock"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 p0, 0x3

    goto :goto_59

    :sswitch_4e
    const-string v0, "language"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 p0, 0x0

    goto :goto_59

    :goto_58
    const/4 p0, -0x1

    :goto_59
    packed-switch p0, :pswitch_data_9a

    const-string p0, "Cast"

    return-object p0

    :pswitch_5f
    const-string p0, "Download"

    return-object p0

    :pswitch_62
    const-string p0, "Timer"

    return-object p0

    :pswitch_65
    const-string p0, "Fit / Fill"

    return-object p0

    :pswitch_68
    const-string p0, "Speed"

    return-object p0

    :pswitch_6b
    const-string p0, "Lock"

    return-object p0

    :pswitch_6e
    const-string p0, "Night Dim"

    return-object p0

    :pswitch_71
    const-string p0, "Quality"

    return-object p0

    :pswitch_74
    const-string p0, "Audio"

    return-object p0

    nop

    :sswitch_data_78
    .sparse-switch
        -0x602d6ca8 -> :sswitch_4e
        0x32c52b -> :sswitch_44
        0x35e001 -> :sswitch_3a
        0x63f6418 -> :sswitch_30
        0x6890047 -> :sswitch_26
        0x6940745 -> :sswitch_1c
        0x26d0c0ff -> :sswitch_12
        0x551ac888 -> :sswitch_8
    .end sparse-switch

    :pswitch_data_9a
    .packed-switch 0x0
        :pswitch_74
        :pswitch_71
        :pswitch_6e
        :pswitch_6b
        :pswitch_68
        :pswitch_65
        :pswitch_62
        :pswitch_5f
    .end packed-switch
.end method

.method static synthetic lambda$captionChoices$2(Lorg/json/JSONObject;Landroid/app/Activity;Ljava/lang/Runnable;I)Z
    .registers 8

    .line 20
    :try_start_0
    const-string v0, "size"

    const/16 v1, 0x1e

    const/16 v2, 0x10

    const/16 v3, 0x16

    filled-new-array {v2, v3, v1}, [I

    move-result-object v1

    aget p3, v1, p3

    invoke-virtual {p0, v0, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "captions"

    invoke-virtual {p3, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p1, p0}, Lmod/netmirror/FriendlyPreferences;->patch(Landroid/content/Context;Lorg/json/JSONObject;)V

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_22} :catch_24

    const/4 p0, 0x1

    return p0

    :catch_24
    move-exception p0

    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$captionChoices$3(Lorg/json/JSONObject;Landroid/app/Activity;Ljava/lang/Runnable;I)Z
    .registers 5

    .line 20
    :try_start_0
    const-string v0, "color"

    if-nez p3, :cond_7

    const-string p3, "#ffffff"

    goto :goto_9

    :cond_7
    const-string p3, "#ffff00"

    :goto_9
    invoke-virtual {p0, v0, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "captions"

    invoke-virtual {p3, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p1, p0}, Lmod/netmirror/FriendlyPreferences;->patch(Landroid/content/Context;Lorg/json/JSONObject;)V

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1d} :catch_1f

    const/4 p0, 0x1

    return p0

    :catch_1f
    move-exception p0

    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$captionChoices$4(Lorg/json/JSONObject;Landroid/app/Activity;Ljava/lang/Runnable;I)Z
    .registers 8

    .line 20
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "background"

    const/16 v2, 0x64

    const/16 v3, 0x4b

    filled-new-array {v0, v3, v2}, [I

    move-result-object v2

    aget p3, v2, p3

    invoke-virtual {p0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "captions"

    invoke-virtual {p3, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p1, p0}, Lmod/netmirror/FriendlyPreferences;->patch(Landroid/content/Context;Lorg/json/JSONObject;)V

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_21} :catch_23

    const/4 p0, 0x1

    return p0

    :catch_23
    move-exception p0

    return v0
.end method

.method static synthetic lambda$choices$1(Lmod/netmirror/PlayerSheet$Pick;ILjava/util/List;Landroid/view/View;)V
    .registers 6

    .line 18
    invoke-interface {p0, p1}, Lmod/netmirror/PlayerSheet$Pick;->choose(I)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/4 p0, 0x0

    move p3, p0

    :goto_8
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-ge p3, v0, :cond_1f

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    if-ne p3, p1, :cond_18

    const/4 v1, 0x1

    goto :goto_19

    :cond_18
    move v1, p0

    :goto_19
    invoke-static {v0, v1}, Lmod/netmirror/PlayerSheet;->paint(Landroid/widget/Button;Z)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_8

    :cond_1f
    return-void
.end method

.method static synthetic lambda$open$0(Landroid/app/Dialog;Ljava/lang/Runnable;Landroid/content/DialogInterface;)V
    .registers 3

    .line 14
    sget-object p2, Lmod/netmirror/PlayerSheet;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p2

    if-ne p2, p0, :cond_10

    sget-object p0, Lmod/netmirror/PlayerSheet;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->clear()V

    const/4 p0, 0x0

    sput-object p0, Lmod/netmirror/PlayerSheet;->owner:Landroid/app/Activity;

    :cond_10
    if-eqz p1, :cond_15

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_15
    return-void
.end method

.method static note(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 5

    .line 16
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0x4a4a41

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    const/4 v1, 0x7

    invoke-static {p1, v1}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    const/16 v2, 0x8

    invoke-static {v1, v2}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, p1, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method static open(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)Lmod/netmirror/PlayerSheet$Panel;
    .registers 13

    .line 14
    invoke-static {p0}, Lmod/netmirror/PlayerSheet;->dismiss(Landroid/app/Activity;)V

    new-instance v0, Landroid/app/Dialog;

    const v1, 0x103022e

    invoke-direct {v0, p0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v4, -0xeae9e3

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v4, 0x10

    invoke-static {p0, v4}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-static {p0, v2}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result v4

    const v5, -0xb9bfc9

    invoke-virtual {v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, -0x1

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41a80000    # 21.0f

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p1, 0x0

    invoke-virtual {v3, p1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/16 p1, 0x16

    invoke-static {p0, p1}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v5, 0x14

    invoke-static {p0, v5}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, p1}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result v7

    const/16 v8, 0xa

    invoke-static {p0, v8}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v3, v4, v6, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v3, 0x64

    invoke-static {p0, v3}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-double v6, v4

    const-wide v8, 0x3feb333333333333L    # 0.85

    mul-double/2addr v6, v8

    double-to-int v4, v6

    const/16 v6, 0x4b

    invoke-static {p0, v6}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result v6

    sub-int/2addr v4, v6

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    new-instance v4, Lmod/netmirror/PlayerSheet$1;

    invoke-direct {v4, p0, v3}, Lmod/netmirror/PlayerSheet$1;-><init>(Landroid/content/Context;I)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {p0, p1}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, p1}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result p1

    invoke-static {p0, v5}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result v5

    const/4 v7, 0x0

    invoke-virtual {v3, v6, v7, p1, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v4, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setCancelable(Z)V

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    new-instance p1, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda1;

    invoke-direct {p1, v0, p2}, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda1;-><init>(Landroid/app/Dialog;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const p2, 0x106000d

    invoke-virtual {p1, p2}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Landroid/view/Window;->addFlags(I)V

    const p2, 0x3f0ccccd    # 0.55f

    invoke-virtual {p1, p2}, Landroid/view/Window;->setDimAmount(F)V

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v2

    invoke-virtual {p2, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    const/high16 p2, -0x1000000

    invoke-virtual {p1, p2}, Landroid/view/Window;->setNavigationBarColor(I)V

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt p2, v2, :cond_f3

    invoke-virtual {p1, v7}, Landroid/view/Window;->setNavigationBarDividerColor(I)V

    :cond_f3
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1d

    if-lt p2, v4, :cond_fc

    invoke-virtual {p1, v7}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    :cond_fc
    const/16 p2, 0x51

    invoke-virtual {p1, p2}, Landroid/view/Window;->setGravity(I)V

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    invoke-static {v1}, Lmod/netmirror/CinemaMotion;->sheet(Landroid/view/View;)V

    const/16 p2, 0x230

    invoke-static {p0, p2}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result p2

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-static {p0, v2}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 v1, -0x2

    invoke-virtual {p1, p2, v1}, Landroid/view/Window;->setLayout(II)V

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    const/16 v1, 0xe

    invoke-static {p0, v1}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result v1

    iput v1, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-virtual {p1, p2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    sput-object p0, Lmod/netmirror/PlayerSheet;->owner:Landroid/app/Activity;

    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lmod/netmirror/PlayerSheet;->current:Ljava/lang/ref/WeakReference;

    new-instance p0, Lmod/netmirror/PlayerSheet$Panel;

    invoke-direct {p0, v0, v3}, Lmod/netmirror/PlayerSheet$Panel;-><init>(Landroid/app/Dialog;Landroid/widget/LinearLayout;)V

    return-object p0
.end method

.method static paint(Landroid/widget/Button;Z)V
    .registers 6

    .line 17
    invoke-virtual {p0}, Landroid/widget/Button;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz p1, :cond_a

    const v1, -0xe6eaf2

    goto :goto_b

    :cond_a
    const/4 v1, -0x1

    :goto_b
    invoke-virtual {p0, v1}, Landroid/widget/Button;->setTextColor(I)V

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v2, -0x27437d

    if-eqz p1, :cond_1a

    move v3, v2

    goto :goto_1d

    :cond_1a
    const v3, -0xdfded7

    :goto_1d
    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v3, 0x9

    invoke-static {v0, v3}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v3, 0x1

    invoke-static {v0, v3}, Lmod/netmirror/PlayerSheet;->dp(Landroid/content/Context;I)I

    move-result v0

    if-eqz p1, :cond_32

    goto :goto_35

    :cond_32
    const v2, -0xc8c7bf

    :goto_35
    invoke-virtual {v1, v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {p0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, p1}, Landroid/widget/Button;->setSelected(Z)V

    return-void
.end method

.method static pins(Landroid/content/Context;Z)[Ljava/lang/String;
    .registers 8

    .line 9
    invoke-static {p0}, Lmod/netmirror/FriendlyPreferences;->read(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "playerPins"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    if-eqz p0, :cond_41

    move v2, v1

    :goto_13
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_41

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lmod/netmirror/PlayerSheet;->allowed(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3e

    if-eqz p1, :cond_35

    const-string v4, "download"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3e

    const-string v4, "cast"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3e

    :cond_35
    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3e

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3e
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    :cond_41
    sget-object p0, Lmod/netmirror/PlayerSheet;->DEFAULT:[Ljava/lang/String;

    array-length p1, p0

    move v2, v1

    :goto_45
    const/4 v3, 0x4

    if-ge v2, p1, :cond_5c

    aget-object v4, p0, v2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v5, v3, :cond_59

    invoke-interface {v0, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_59

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_59
    add-int/lit8 v2, v2, 0x1

    goto :goto_45

    :cond_5c
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    invoke-static {v3, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-interface {v0, v1, p0}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p0

    new-array p1, v1, [Ljava/lang/String;

    invoke-interface {p0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method static showing(Landroid/app/Activity;)Z
    .registers 3

    .line 10
    sget-object v0, Lmod/netmirror/PlayerSheet;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Dialog;

    sget-object v1, Lmod/netmirror/PlayerSheet;->owner:Landroid/app/Activity;

    if-ne v1, p0, :cond_16

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    goto :goto_17

    :cond_16
    const/4 p0, 0x0

    :goto_17
    return p0
.end method

###### Class mod.netmirror.PlayerSheet.AnonymousClass1 (mod.netmirror.PlayerSheet$1)
.class Lmod/netmirror/PlayerSheet$1;
.super Landroid/widget/ScrollView;
.source "PlayerSheet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmod/netmirror/PlayerSheet;->open(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)Lmod/netmirror/PlayerSheet$Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cap:I


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .registers 3

    .line 14
    iput p2, p0, Lmod/netmirror/PlayerSheet$1;->val$cap:I

    invoke-direct {p0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .registers 4

    .line 14
    iget p2, p0, Lmod/netmirror/PlayerSheet$1;->val$cap:I

    const/high16 v0, -0x80000000

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-super {p0, p1, p2}, Landroid/widget/ScrollView;->onMeasure(II)V

    return-void
.end method

###### Class mod.netmirror.PlayerSheet.Panel (mod.netmirror.PlayerSheet$Panel)
.class final Lmod/netmirror/PlayerSheet$Panel;
.super Ljava/lang/Object;
.source "PlayerSheet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/PlayerSheet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Panel"
.end annotation


# instance fields
.field final body:Landroid/widget/LinearLayout;

.field final dialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Landroid/app/Dialog;Landroid/widget/LinearLayout;)V
    .registers 3

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/PlayerSheet$Panel;->dialog:Landroid/app/Dialog;

    iput-object p2, p0, Lmod/netmirror/PlayerSheet$Panel;->body:Landroid/widget/LinearLayout;

    return-void
.end method

###### Class mod.netmirror.PlayerSheet.Pick (mod.netmirror.PlayerSheet$Pick)
.class interface abstract Lmod/netmirror/PlayerSheet$Pick;
.super Ljava/lang/Object;
.source "PlayerSheet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/PlayerSheet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Pick"
.end annotation


# virtual methods
.method public abstract choose(I)Z
.end method

###### Class mod.netmirror.PlayerSheet$$ExternalSyntheticLambda0 (mod.netmirror.PlayerSheet$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/PlayerSheet$Pick;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/PlayerSheet$Pick;ILjava/util/List;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/PlayerSheet$Pick;

    iput p2, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda0;->f$2:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/PlayerSheet$Pick;

    iget v1, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda0;->f$2:Ljava/util/List;

    invoke-static {v0, v1, v2, p1}, Lmod/netmirror/PlayerSheet;->lambda$choices$1(Lmod/netmirror/PlayerSheet$Pick;ILjava/util/List;Landroid/view/View;)V

    return-void
.end method

###### Class mod.netmirror.PlayerSheet$$ExternalSyntheticLambda1 (mod.netmirror.PlayerSheet$$ExternalSyntheticLambda1)
.class public final synthetic Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Dialog;

.field public final synthetic f$1:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Dialog;Ljava/lang/Runnable;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda1;->f$0:Landroid/app/Dialog;

    iput-object p2, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda1;->f$1:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda1;->f$0:Landroid/app/Dialog;

    iget-object v1, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda1;->f$1:Ljava/lang/Runnable;

    invoke-static {v0, v1, p1}, Lmod/netmirror/PlayerSheet;->lambda$open$0(Landroid/app/Dialog;Ljava/lang/Runnable;Landroid/content/DialogInterface;)V

    return-void
.end method

###### Class mod.netmirror.PlayerSheet$$ExternalSyntheticLambda2 (mod.netmirror.PlayerSheet$$ExternalSyntheticLambda2)
.class public final synthetic Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lmod/netmirror/PlayerSheet$Pick;


# instance fields
.field public final synthetic f$0:Lorg/json/JSONObject;

.field public final synthetic f$1:Landroid/app/Activity;

.field public final synthetic f$2:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lorg/json/JSONObject;Landroid/app/Activity;Ljava/lang/Runnable;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda2;->f$0:Lorg/json/JSONObject;

    iput-object p2, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda2;->f$1:Landroid/app/Activity;

    iput-object p3, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda2;->f$2:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final choose(I)Z
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda2;->f$0:Lorg/json/JSONObject;

    iget-object v1, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda2;->f$1:Landroid/app/Activity;

    iget-object v2, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda2;->f$2:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2, p1}, Lmod/netmirror/PlayerSheet;->lambda$captionChoices$2(Lorg/json/JSONObject;Landroid/app/Activity;Ljava/lang/Runnable;I)Z

    move-result p1

    return p1
.end method

###### Class mod.netmirror.PlayerSheet$$ExternalSyntheticLambda3 (mod.netmirror.PlayerSheet$$ExternalSyntheticLambda3)
.class public final synthetic Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lmod/netmirror/PlayerSheet$Pick;


# instance fields
.field public final synthetic f$0:Lorg/json/JSONObject;

.field public final synthetic f$1:Landroid/app/Activity;

.field public final synthetic f$2:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lorg/json/JSONObject;Landroid/app/Activity;Ljava/lang/Runnable;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda3;->f$0:Lorg/json/JSONObject;

    iput-object p2, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda3;->f$1:Landroid/app/Activity;

    iput-object p3, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda3;->f$2:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final choose(I)Z
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda3;->f$0:Lorg/json/JSONObject;

    iget-object v1, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda3;->f$1:Landroid/app/Activity;

    iget-object v2, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda3;->f$2:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2, p1}, Lmod/netmirror/PlayerSheet;->lambda$captionChoices$3(Lorg/json/JSONObject;Landroid/app/Activity;Ljava/lang/Runnable;I)Z

    move-result p1

    return p1
.end method

###### Class mod.netmirror.PlayerSheet$$ExternalSyntheticLambda4 (mod.netmirror.PlayerSheet$$ExternalSyntheticLambda4)
.class public final synthetic Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lmod/netmirror/PlayerSheet$Pick;


# instance fields
.field public final synthetic f$0:Lorg/json/JSONObject;

.field public final synthetic f$1:Landroid/app/Activity;

.field public final synthetic f$2:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lorg/json/JSONObject;Landroid/app/Activity;Ljava/lang/Runnable;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda4;->f$0:Lorg/json/JSONObject;

    iput-object p2, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda4;->f$1:Landroid/app/Activity;

    iput-object p3, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda4;->f$2:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final choose(I)Z
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda4;->f$0:Lorg/json/JSONObject;

    iget-object v1, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda4;->f$1:Landroid/app/Activity;

    iget-object v2, p0, Lmod/netmirror/PlayerSheet$$ExternalSyntheticLambda4;->f$2:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2, p1}, Lmod/netmirror/PlayerSheet;->lambda$captionChoices$4(Lorg/json/JSONObject;Landroid/app/Activity;Ljava/lang/Runnable;I)Z

    move-result p1

    return p1
.end method
