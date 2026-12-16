package mod.netmirror;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.webkit.WebView;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URI;
import java.net.URL;
import java.net.URLEncoder;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class TamilGunSearch {
    private static volatile HttpURLConnection connection;
    private static volatile long generation;
    private static final ExecutorService worker = Executors.newSingleThreadExecutor();
    private static final Handler main = new Handler(Looper.getMainLooper());

    TamilGunSearch() {
    }

    static boolean host(String str) {
        return "www.tamilgun.now".equalsIgnoreCase(str) || "tamilgun.now".equalsIgnoreCase(str);
    }

    static boolean page(String str) {
        try {
            URI uri = new URI(str);
            return str.length() < 2048 && "https".equals(uri.getScheme()) && host(uri.getHost()) && uri.getRawUserInfo() == null && uri.getPort() == -1 && uri.getPath().startsWith("/video/") && uri.getRawQuery() == null;
        } catch (Exception e4) {
            return false;
        }
    }

    static void cancel() {
        generation++;
        HttpURLConnection httpURLConnection = connection;
        if (httpURLConnection != null) {
            httpURLConnection.disconnect();
        }
    }

    static void consume(Activity activity, final WebView webView, JSONObject jSONObject) {
        String strOptString = jSONObject.optString("action");
        if ("tamilgunCancel".equals(strOptString)) {
            cancel();
            return;
        }
        if ("tamilgunOpen".equals(strOptString)) {
            String strOptString2 = jSONObject.optString("url");
            if (page(strOptString2)) {
                try {
                    activity.startActivity(new Intent(activity, (Class<?>) EmbeddedPlayerActivity.class).putExtra("page", strOptString2).putExtra("title", jSONObject.optString("title", "DRT player")).putExtra("title", jSONObject.optString("title", "DRT player")));
                    return;
                } catch (Exception e4) {
                    return;
                }
            }
            return;
        }
        final boolean zEquals = "tamilgunBrowse".equals(strOptString);
        if (zEquals || "tamilgunSearch".equals(strOptString)) {
            final String strTrim = jSONObject.optString("query").trim();
            final String strOptString3 = jSONObject.optString("requestId");
            if ((zEquals || (strTrim.length() >= 2 && strTrim.length() <= 100)) && strOptString3.length() <= 100 && !strOptString3.isEmpty()) {
                cancel();
                final long j3 = generation;
                final Context applicationContext = activity.getApplicationContext();
                worker.execute(new Runnable() { // from class: mod.netmirror.TamilGunSearch$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() throws IOException {
                        TamilGunSearch.lambda$consume$1(strOptString3, zEquals, strTrim, applicationContext, j3, webView);
                    }
                });
            }
        }
    }

    static /* synthetic */ void lambda$consume$0(long j3, WebView webView, JSONObject jSONObject) {
        if (j3 == generation && webView.isAttachedToWindow() && OfflineDownloads.trusted(webView)) {
            try {
                webView.evaluateJavascript("window.nmTamilGunSearch?.result(" + jSONObject + ")", null);
            } catch (RuntimeException e4) {
            }
        }
    }

    static /* synthetic */ void lambda$consume$1(String str, boolean z3, String str2, Context context, final long j3, final WebView webView) throws IOException {
        String str3;
        long jElapsedRealtime = SystemClock.elapsedRealtime() + 25000;
        final JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("requestId", str);
            String string = z3 ? "https://tamilgun.now/home/" : "https://tamilgun.now/?s=" + URLEncoder.encode(str2, "UTF-8");
            SourceCooldown.check(context, string);
            int i3 = 0;
            while (true) {
                if (i3 >= 4) {
                    str3 = null;
                    break;
                }
                if (j3 != generation) {
                    return;
                }
                if (SystemClock.elapsedRealtime() > jElapsedRealtime) {
                    throw new IOException("timeout");
                }
                URI uri = new URI(string);
                if (string.length() > 8192 || !"https".equals(uri.getScheme()) || !host(uri.getHost()) || uri.getRawUserInfo() != null || uri.getPort() != -1) {
                    throw new IOException("redirect");
                }
                HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(string).openConnection();
                connection = httpURLConnection;
                httpURLConnection.setConnectTimeout(12000);
                httpURLConnection.setReadTimeout(15000);
                httpURLConnection.setInstanceFollowRedirects(false);
                httpURLConnection.setUseCaches(false);
                httpURLConnection.setRequestProperty("User-Agent", "DRT/3.1 catalogue-search");
                httpURLConnection.setRequestProperty("Accept-Encoding", "identity");
                try {
                    int responseCode = httpURLConnection.getResponseCode();
                    if (responseCode >= 300 && responseCode < 400) {
                        String headerField = httpURLConnection.getHeaderField("Location");
                        if (headerField == null) {
                            throw new IOException("redirect");
                        }
                        string = new URL(new URL(string), headerField).toString();
                        httpURLConnection.disconnect();
                        if (connection == httpURLConnection) {
                            connection = null;
                        }
                        i3++;
                    } else {
                        if (responseCode == 429) {
                            SourceCooldown.limit(context, string, httpURLConnection.getHeaderField("Retry-After"));
                            throw new SourceCooldown.Waiting();
                        }
                        if (responseCode != 200) {
                            throw new IOException("http");
                        }
                        String contentType = httpURLConnection.getContentType();
                        if (contentType != null && !contentType.toLowerCase(Locale.ROOT).contains("text/html")) {
                            throw new IOException("format");
                        }
                        InputStream inputStream = httpURLConnection.getInputStream();
                        try {
                            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                            try {
                                byte[] bArr = new byte[8192];
                                while (true) {
                                    int i4 = inputStream.read(bArr);
                                    if (i4 == -1) {
                                        String string2 = byteArrayOutputStream.toString("UTF-8");
                                        byteArrayOutputStream.close();
                                        if (inputStream != null) {
                                            inputStream.close();
                                        }
                                        httpURLConnection.disconnect();
                                        if (connection == httpURLConnection) {
                                            connection = null;
                                        }
                                        str3 = string2;
                                        break;
                                    }
                                    if (j3 != generation) {
                                        byteArrayOutputStream.close();
                                        if (inputStream != null) {
                                            inputStream.close();
                                        }
                                        httpURLConnection.disconnect();
                                        if (connection == httpURLConnection) {
                                            connection = null;
                                            return;
                                        }
                                        return;
                                    }
                                    if (SystemClock.elapsedRealtime() > jElapsedRealtime) {
                                        throw new IOException("timeout");
                                    }
                                    byteArrayOutputStream.write(bArr, 0, i4);
                                    if (byteArrayOutputStream.size() > 524288) {
                                        throw new IOException("large");
                                    }
                                }
                            } catch (Throwable th) {
                                try {
                                    byteArrayOutputStream.close();
                                    throw th;
                                } catch (Throwable th2) {
                                    th.addSuppressed(th2);
                                    throw th;
                                }
                            }
                        } catch (Throwable th3) {
                            if (inputStream == null) {
                                throw th3;
                            }
                            try {
                                inputStream.close();
                                throw th3;
                            } catch (Throwable th4) {
                                th3.addSuppressed(th4);
                                throw th3;
                            }
                        }
                    }
                } catch (Throwable th5) {
                    httpURLConnection.disconnect();
                    if (connection != httpURLConnection) {
                        throw th5;
                    }
                    connection = null;
                    throw th5;
                }
            }
            if (str3 == null) {
                throw new IOException("redirect");
            }
            if (new JSONObject().put("html", str3).toString().length() > 700000) {
                throw new IOException("large");
            }
            jSONObject.put("html", str3);
            if (j3 != generation) {
                return;
            }
            main.post(new Runnable() { // from class: mod.netmirror.TamilGunSearch$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    TamilGunSearch.lambda$consume$0(j3, webView, jSONObject);
                }
            });
        } catch (Exception e4) {
            try {
                jSONObject.put("error", e4 instanceof SourceCooldown.Waiting ? "TamilGun is limiting requests. Try again after the waiting period." : "TamilGun search is unavailable. Try again later.");
            } catch (Exception e5) {
            }
        }
    }
}
