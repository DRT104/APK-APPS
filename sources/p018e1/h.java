package p018e1;

import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public abstract class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final long f9368a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final float f9369b;

    static {
        TimeUnit timeUnit = TimeUnit.NANOSECONDS;
        f9368a = timeUnit.convert(20L, TimeUnit.MILLISECONDS);
        f9369b = timeUnit.convert(3L, TimeUnit.SECONDS);
    }
}
