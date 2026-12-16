package p085v0;

import android.content.Context;
import android.view.MotionEvent;
import android.view.ViewConfiguration;

/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    InterfaceC0149a f10887a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    final float f10888b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    boolean f10889c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    boolean f10890d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    long f10891e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    float f10892f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    float f10893g;

    /* JADX INFO: renamed from: v0.a$a, reason: collision with other inner class name */
    public interface InterfaceC0149a {
        boolean f();
    }

    public a(Context context) {
        this.f10888b = ViewConfiguration.get(context).getScaledTouchSlop();
        a();
    }

    public static a c(Context context) {
        return new a(context);
    }

    public void a() {
        this.f10887a = null;
        e();
    }

    public boolean b() {
        return this.f10889c;
    }

    public boolean d(MotionEvent motionEvent) {
        InterfaceC0149a interfaceC0149a;
        int action = motionEvent.getAction();
        if (action == 0) {
            this.f10889c = true;
            this.f10890d = true;
            this.f10891e = motionEvent.getEventTime();
            this.f10892f = motionEvent.getX();
            this.f10893g = motionEvent.getY();
        } else if (action == 1) {
            this.f10889c = false;
            if (Math.abs(motionEvent.getX() - this.f10892f) > this.f10888b || Math.abs(motionEvent.getY() - this.f10893g) > this.f10888b) {
                this.f10890d = false;
            }
            if (this.f10890d && motionEvent.getEventTime() - this.f10891e <= ViewConfiguration.getLongPressTimeout() && (interfaceC0149a = this.f10887a) != null) {
                interfaceC0149a.f();
            }
            this.f10890d = false;
        } else if (action != 2) {
            if (action == 3) {
                this.f10889c = false;
                this.f10890d = false;
            }
        } else if (Math.abs(motionEvent.getX() - this.f10892f) > this.f10888b || Math.abs(motionEvent.getY() - this.f10893g) > this.f10888b) {
            this.f10890d = false;
        }
        return true;
    }

    public void e() {
        this.f10889c = false;
        this.f10890d = false;
    }

    public void f(InterfaceC0149a interfaceC0149a) {
        this.f10887a = interfaceC0149a;
    }
}
