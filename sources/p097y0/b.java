package p097y0;

import D2.h;
import android.graphics.PointF;
import android.graphics.Rect;
import android.net.Uri;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final b f11018a = new b();

    private b() {
    }

    public static final z0.b.a a(Map map, Map map2, Map map3, Map map4, Rect rect, String str, PointF pointF, Map map5, Object obj, boolean z3, Uri uri) {
        h.f(map, "componentAttribution");
        h.f(map2, "shortcutAttribution");
        z0.b.a aVar = new z0.b.a();
        if (rect != null) {
            aVar.f11038h = rect.width();
            aVar.f11039i = rect.height();
        }
        aVar.f11040j = str;
        if (pointF != null) {
            aVar.f11041k = Float.valueOf(pointF.x);
            aVar.f11042l = Float.valueOf(pointF.y);
        }
        aVar.f11036f = obj;
        aVar.f11043m = z3;
        aVar.f11037g = uri;
        aVar.f11033c = map3;
        aVar.f11034d = map5;
        aVar.f11032b = map2;
        aVar.f11031a = map;
        aVar.f11035e = map4;
        return aVar;
    }
}
