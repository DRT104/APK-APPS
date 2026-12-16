package mod.netmirror;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
final class CinemaPalette {
    static final int ACCENT = -2575250;
    static final int BG = -15988216;
    static final int LINE = -12963804;
    static final int MUTED = -5200749;
    static final int RAISED = -14673388;
    static final int SURFACE = -15396338;
    static final int TEXT = -527381;

    private CinemaPalette() {
    }

    static String theme(Context context) {
        return FriendlyPreferences.read(context).optString("theme", "gold");
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:11:0x0020  */
    static int bg(Context context) {
        switch (theme(context)) {
            case "black":
                return -16316406;
            case "blue":
                return -16381420;
            default:
                return BG;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:11:0x0020  */
    static int surface(Context context) {
        switch (theme(context)) {
            case "black":
                return -15724010;
            case "blue":
                return -15919833;
            default:
                return SURFACE;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:11:0x0020  */
    static int raised(Context context) {
        switch (theme(context)) {
            case "black":
                return -15197406;
            case "blue":
                return -15392453;
            default:
                return RAISED;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:11:0x0020  */
    static int accent(Context context) {
        switch (theme(context)) {
            case "black":
                return -1710101;
            case "blue":
                return -7092739;
            default:
                return ACCENT;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:11:0x0020  */
    static int ink(Context context) {
        switch (theme(context)) {
            case "black":
                return -16184819;
            case "blue":
                return -16314336;
            default:
                return -15593975;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:11:0x0020  */
    static int text(Context context) {
        switch (theme(context)) {
            case "black":
                return -657414;
            case "blue":
                return -985345;
            default:
                return TEXT;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:11:0x0020  */
    static int muted(Context context) {
        switch (theme(context)) {
            case "black":
                return -6511697;
            case "blue":
                return -7034680;
            default:
                return MUTED;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:11:0x0020  */
    static int line(Context context) {
        switch (theme(context)) {
            case "black":
                return -13618115;
            case "blue":
                return -13943466;
            default:
                return LINE;
        }
    }
}
