package mod.netmirror;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.DialogInterface;
import android.content.Intent;
import android.widget.Toast;

/* JADX INFO: loaded from: classes.dex */
final class CastMenu {
    CastMenu() {
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void mirror(Activity activity) {
        try {
            activity.startActivity(new Intent("android.settings.CAST_SETTINGS"));
        } catch (ActivityNotFoundException e4) {
            try {
                activity.startActivity(new Intent("android.settings.WIRELESS_SETTINGS"));
            } catch (ActivityNotFoundException e5) {
                Toast.makeText(activity, "Wireless display settings are unavailable on this device.", 1).show();
            }
        }
    }

    static void open(final Activity activity) {
        new AlertDialog.Builder(activity).setTitle("Cast to TV").setMessage("Connect your phone and TV to the same Wi-Fi. Screen mirroring uses your phone's wireless display support.").setPositiveButton("Screen mirroring", new DialogInterface.OnClickListener() { // from class: mod.netmirror.CastMenu$$ExternalSyntheticLambda0
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i3) {
                CastMenu.mirror(activity);
            }
        }).setNegativeButton("Back", (DialogInterface.OnClickListener) null).show();
    }
}
