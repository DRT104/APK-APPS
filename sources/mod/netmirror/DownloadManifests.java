package mod.netmirror;

import android.content.Context;
import android.webkit.CookieManager;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class DownloadManifests {
    private static Context context;

    DownloadManifests() {
    }

    private static Context app() {
        return context;
    }

    static void context(Context context2) {
        context = context2.getApplicationContext();
    }

    static final class Result {
        String address;
        String text;

        Result(String str, String str2) {
            this.address = str;
            this.text = str2;
        }
    }

    static long size(String str, JSONObject jSONObject) throws IOException {
        int i3 = 0;
        while (true) {
            long jMax = 0;
            if (i3 >= 5 || !DownloadFile.supported(str)) {
                return 0L;
            }
            if (app() != null) {
                SourceCooldown.check(app(), str);
            }
            HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
            httpURLConnection.setInstanceFollowRedirects(false);
            httpURLConnection.setRequestMethod("HEAD");
            httpURLConnection.setConnectTimeout(10000);
            httpURLConnection.setReadTimeout(10000);
            httpURLConnection.setRequestProperty("User-Agent", jSONObject.optString("agent"));
            httpURLConnection.setRequestProperty("Referer", jSONObject.optString("referer"));
            httpURLConnection.setRequestProperty("Accept-Encoding", "identity");
            String cookie = CookieManager.getInstance().getCookie(str);
            if (cookie != null) {
                httpURLConnection.setRequestProperty("Cookie", cookie);
            }
            try {
                int responseCode = httpURLConnection.getResponseCode();
                if (responseCode >= 300 && responseCode < 400) {
                    String headerField = httpURLConnection.getHeaderField("Location");
                    if (headerField != null) {
                        str = new URL(new URL(str), headerField).toString();
                        httpURLConnection.disconnect();
                        i3++;
                    }
                } else {
                    if (responseCode == 429) {
                        if (app() != null) {
                            SourceCooldown.limit(app(), str, httpURLConnection.getHeaderField("Retry-After"));
                        }
                        throw new SourceCooldown.Waiting();
                    }
                    if (responseCode == 200) {
                        jMax = Math.max(0L, httpURLConnection.getContentLengthLong());
                    }
                }
                httpURLConnection.disconnect();
                return jMax;
            } catch (Throwable th) {
                httpURLConnection.disconnect();
                throw th;
            }
        }
    }

    static Result load(String str, JSONObject jSONObject) throws IOException {
        for (int i3 = 0; i3 < 5; i3++) {
            if (!HlsManifest.remote(str)) {
                throw new IOException("Unsupported video address");
            }
            if (app() != null) {
                SourceCooldown.check(app(), str);
            }
            HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
            httpURLConnection.setInstanceFollowRedirects(false);
            httpURLConnection.setConnectTimeout(15000);
            httpURLConnection.setReadTimeout(20000);
            httpURLConnection.setRequestProperty("User-Agent", jSONObject.optString("agent"));
            httpURLConnection.setRequestProperty("Referer", jSONObject.optString("referer"));
            httpURLConnection.setRequestProperty("Accept-Encoding", "identity");
            String cookie = CookieManager.getInstance().getCookie(str);
            if (cookie != null) {
                httpURLConnection.setRequestProperty("Cookie", cookie);
            }
            try {
                int responseCode = httpURLConnection.getResponseCode();
                if (responseCode < 300 || responseCode >= 400) {
                    if (responseCode == 429) {
                        if (app() != null) {
                            SourceCooldown.limit(app(), str, httpURLConnection.getHeaderField("Retry-After"));
                        }
                        throw new SourceCooldown.Waiting();
                    }
                    if (responseCode != 200) {
                        throw new IOException("Video server returned " + responseCode + ". Reopen this title and try again.");
                    }
                    InputStream inputStream = httpURLConnection.getInputStream();
                    try {
                        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                        try {
                            byte[] bArr = new byte[8192];
                            do {
                                int i4 = inputStream.read(bArr);
                                if (i4 < 0) {
                                    Result result = new Result(httpURLConnection.getURL().toString(), new String(byteArrayOutputStream.toByteArray(), StandardCharsets.UTF_8));
                                    byteArrayOutputStream.close();
                                    if (inputStream != null) {
                                        inputStream.close();
                                    }
                                    httpURLConnection.disconnect();
                                    return result;
                                }
                                if (Thread.currentThread().isInterrupted()) {
                                    throw new IOException("Download options cancelled");
                                }
                                byteArrayOutputStream.write(bArr, 0, i4);
                            } while (byteArrayOutputStream.size() <= 2000000);
                            throw new IOException("Video playlist is too large");
                        } catch (Throwable th) {
                            try {
                                byteArrayOutputStream.close();
                            } catch (Throwable th2) {
                                th.addSuppressed(th2);
                            }
                            throw th;
                        }
                    } catch (Throwable th3) {
                        if (inputStream != null) {
                            try {
                                inputStream.close();
                            } catch (Throwable th4) {
                                th3.addSuppressed(th4);
                            }
                        }
                        throw th3;
                    }
                }
                String headerField = httpURLConnection.getHeaderField("Location");
                if (headerField == null) {
                    throw new IOException("Video server returned an invalid redirect");
                }
                str = new URL(new URL(str), headerField).toString();
                httpURLConnection.disconnect();
            } catch (Throwable th5) {
                httpURLConnection.disconnect();
                throw th5;
            }
        }
        throw new IOException("Too many video redirects");
    }
}
