###### Class mod.netmirror.OfflineDownloads$$ExternalSyntheticLambda0 (mod.netmirror.OfflineDownloads$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/OfflineDownloads$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Landroid/app/Activity;

.field public final synthetic f$2:Landroid/webkit/WebView;

.field public final synthetic f$3:Lorg/json/JSONObject;

.field public final synthetic f$4:Landroid/widget/CheckBox;

.field public final synthetic f$5:Ljava/lang/String;

.field public final synthetic f$6:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(ZLandroid/app/Activity;Landroid/webkit/WebView;Lorg/json/JSONObject;Landroid/widget/CheckBox;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lmod/netmirror/OfflineDownloads$$ExternalSyntheticLambda0;->f$0:Z

    iput-object p2, p0, Lmod/netmirror/OfflineDownloads$$ExternalSyntheticLambda0;->f$1:Landroid/app/Activity;

    iput-object p3, p0, Lmod/netmirror/OfflineDownloads$$ExternalSyntheticLambda0;->f$2:Landroid/webkit/WebView;

    iput-object p4, p0, Lmod/netmirror/OfflineDownloads$$ExternalSyntheticLambda0;->f$3:Lorg/json/JSONObject;

    iput-object p5, p0, Lmod/netmirror/OfflineDownloads$$ExternalSyntheticLambda0;->f$4:Landroid/widget/CheckBox;

    iput-object p6, p0, Lmod/netmirror/OfflineDownloads$$ExternalSyntheticLambda0;->f$5:Ljava/lang/String;

    iput-object p7, p0, Lmod/netmirror/OfflineDownloads$$ExternalSyntheticLambda0;->f$6:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 12

    .line 0
    iget-boolean v0, p0, Lmod/netmirror/OfflineDownloads$$ExternalSyntheticLambda0;->f$0:Z

    iget-object v1, p0, Lmod/netmirror/OfflineDownloads$$ExternalSyntheticLambda0;->f$1:Landroid/app/Activity;

    iget-object v2, p0, Lmod/netmirror/OfflineDownloads$$ExternalSyntheticLambda0;->f$2:Landroid/webkit/WebView;

    iget-object v3, p0, Lmod/netmirror/OfflineDownloads$$ExternalSyntheticLambda0;->f$3:Lorg/json/JSONObject;

    iget-object v4, p0, Lmod/netmirror/OfflineDownloads$$ExternalSyntheticLambda0;->f$4:Landroid/widget/CheckBox;

    iget-object v5, p0, Lmod/netmirror/OfflineDownloads$$ExternalSyntheticLambda0;->f$5:Ljava/lang/String;

    iget-object v6, p0, Lmod/netmirror/OfflineDownloads$$ExternalSyntheticLambda0;->f$6:Ljava/lang/String;

    move-object v7, p1

    move v8, p2

    invoke-static/range {v0 .. v8}, Lmod/netmirror/OfflineDownloads;->lambda$consume$0(ZLandroid/app/Activity;Landroid/webkit/WebView;Lorg/json/JSONObject;Landroid/widget/CheckBox;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method
