package p011c2;

import com.facebook.soloader.p;
import java.io.File;

/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final String[] f5686a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f5687b;

    public a(int i3) {
        if (i3 <= 0) {
            throw new IllegalArgumentException();
        }
        this.f5686a = new String[i3];
        this.f5687b = 0;
    }

    public synchronized boolean a(String str) {
        String[] strArr = this.f5686a;
        int length = strArr.length;
        int i3 = 0;
        while (true) {
            if (i3 >= length) {
                StringBuilder sb = new StringBuilder("Recording new base apk path: ");
                sb.append(str);
                sb.append("\n");
                b(sb);
                p.g("SoLoader", sb.toString());
                String[] strArr2 = this.f5686a;
                int i4 = this.f5687b;
                strArr2[i4 % strArr2.length] = str;
                this.f5687b = i4 + 1;
                return true;
            }
            if (str.equals(strArr[i3])) {
                return false;
            }
            i3++;
        }
    }

    public synchronized void b(StringBuilder sb) {
        try {
            sb.append("Previously recorded ");
            sb.append(this.f5687b);
            sb.append(" base apk paths.");
            if (this.f5687b > 0) {
                sb.append(" Most recent ones:");
            }
            int i3 = 0;
            while (true) {
                String[] strArr = this.f5686a;
                if (i3 < strArr.length) {
                    int i4 = (this.f5687b - i3) - 1;
                    if (i4 >= 0) {
                        String str = strArr[i4 % strArr.length];
                        sb.append("\n");
                        sb.append(str);
                        sb.append(" (");
                        sb.append(new File(str).exists() ? "exists" : "does not exist");
                        sb.append(")");
                    }
                    i3++;
                }
            }
        } catch (Throwable th) {
            throw th;
        }
    }

    public synchronized int c() {
        return this.f5687b;
    }
}
