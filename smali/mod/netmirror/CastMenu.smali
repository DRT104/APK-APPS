###### Class mod.netmirror.CastMenu (mod.netmirror.CastMenu)
.class final Lmod/netmirror/CastMenu;
.super Ljava/lang/Object;
.source "CastMenu.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$open$0(Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 18
    invoke-static {p0}, Lmod/netmirror/CastMenu;->mirror(Landroid/app/Activity;)V

    return-void
.end method

.method static mirror(Landroid/app/Activity;)V
    .registers 3

    .line 9
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.CAST_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_a
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_a} :catch_b

    .line 13
    goto :goto_22

    .line 10
    :catch_b
    move-exception v0

    .line 11
    :try_start_c
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.WIRELESS_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_16
    .catch Landroid/content/ActivityNotFoundException; {:try_start_c .. :try_end_16} :catch_17

    .line 12
    goto :goto_22

    :catch_17
    move-exception v0

    const-string v0, "Wireless display settings are unavailable on this device."

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 14
    :goto_22
    return-void
.end method

.method static open(Landroid/app/Activity;)V
    .registers 3

    .line 16
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Cast to TV"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 17
    const-string v1, "Connect your phone and TV to the same Wi-Fi. Screen mirroring uses your phone\'s wireless display support."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lmod/netmirror/CastMenu$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lmod/netmirror/CastMenu$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;)V

    .line 18
    const-string p0, "Screen mirroring"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 19
    const-string v0, "Back"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 20
    return-void
.end method

###### Class mod.netmirror.CastMenu$$ExternalSyntheticLambda0 (mod.netmirror.CastMenu$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/CastMenu$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/CastMenu$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/CastMenu$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    invoke-static {v0, p1, p2}, Lmod/netmirror/CastMenu;->lambda$open$0(Landroid/app/Activity;Landroid/content/DialogInterface;I)V

    return-void
.end method
