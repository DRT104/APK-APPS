package mod.netmirror;

import android.app.Activity;
import android.content.DialogInterface;
import android.webkit.WebView;
import android.widget.CheckBox;
import org.json.JSONObject;

/* JADX INFO: compiled from: D8$$SyntheticClass */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class OfflineDownloads$$ExternalSyntheticLambda0 implements DialogInterface.OnClickListener {
    public final /* synthetic */ boolean f$0;
    public final /* synthetic */ Activity f$1;
    public final /* synthetic */ WebView f$2;
    public final /* synthetic */ JSONObject f$3;
    public final /* synthetic */ CheckBox f$4;
    public final /* synthetic */ String f$5;
    public final /* synthetic */ String f$6;

    public /* synthetic */ OfflineDownloads$$ExternalSyntheticLambda0(boolean z3, Activity activity, WebView webView, JSONObject jSONObject, CheckBox checkBox, String str, String str2) {
        this.f$0 = z3;
        this.f$1 = activity;
        this.f$2 = webView;
        this.f$3 = jSONObject;
        this.f$4 = checkBox;
        this.f$5 = str;
        this.f$6 = str2;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i3) {
        OfflineDownloads.lambda$consume$0(this.f$0, this.f$1, this.f$2, this.f$3, this.f$4, this.f$5, this.f$6, dialogInterface, i3);
    }
}
