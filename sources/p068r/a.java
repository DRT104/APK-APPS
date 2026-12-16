package p068r;

import android.os.Bundle;
import android.text.style.ClickableSpan;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class a extends ClickableSpan {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final int f10431a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final v f10432b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final int f10433c;

    public a(int i3, v vVar, int i4) {
        this.f10431a = i3;
        this.f10432b = vVar;
        this.f10433c = i4;
    }

    @Override // android.text.style.ClickableSpan
    public void onClick(View view) {
        Bundle bundle = new Bundle();
        bundle.putInt("ACCESSIBILITY_CLICKABLE_SPAN_ID", this.f10431a);
        this.f10432b.f0(this.f10433c, bundle);
    }
}
