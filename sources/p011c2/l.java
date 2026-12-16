package p011c2;

import com.facebook.soloader.E;
import com.facebook.soloader.InterfaceC0444b;
import com.facebook.soloader.m;
import com.facebook.soloader.p;

/* JADX INFO: loaded from: classes.dex */
public class l implements h {
    /* JADX WARN: Multi-variable type inference failed */
    @Override // p011c2.h
    public boolean a(UnsatisfiedLinkError unsatisfiedLinkError, E[] eArr) {
        for (m mVar : eArr) {
            if (mVar instanceof InterfaceC0444b) {
                p.b("SoLoader", "Waiting on SoSource " + mVar.c());
                mVar.b();
            }
        }
        return true;
    }
}
