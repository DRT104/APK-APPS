package mod.netmirror;

import java.io.BufferedReader;
import java.io.Closeable;
import java.io.File;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.RandomAccessFile;
import java.net.InetAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.Locale;
import java.util.UUID;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.RejectedExecutionException;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class LocalHlsServer implements Closeable {
    private volatile boolean closed;
    private final File directory;
    private final String token = UUID.randomUUID().toString();
    private final ExecutorService clients = Executors.newFixedThreadPool(3);
    private final ServerSocket socket = new ServerSocket(0, 12, InetAddress.getByName("127.0.0.1"));

    public LocalHlsServer(File file) throws IOException {
        this.directory = file.getCanonicalFile();
        Thread thread = new Thread(new Runnable() { // from class: mod.netmirror.LocalHlsServer$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m49lambda$new$1$modnetmirrorLocalHlsServer();
            }
        }, "Offline video server");
        thread.setDaemon(true);
        thread.start();
    }

    /* JADX INFO: renamed from: lambda$new$1$mod-netmirror-LocalHlsServer, reason: not valid java name */
    /* synthetic */ void m49lambda$new$1$modnetmirrorLocalHlsServer() {
        while (!this.closed) {
            try {
                final Socket socketAccept = this.socket.accept();
                this.clients.execute(new Runnable() { // from class: mod.netmirror.LocalHlsServer$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m48lambda$new$0$modnetmirrorLocalHlsServer(socketAccept);
                    }
                });
            } catch (IOException | RejectedExecutionException e4) {
                if (!this.closed) {
                    close();
                }
            }
        }
    }

    public String address() {
        return "http://127.0.0.1:" + this.socket.getLocalPort() + "/" + this.token + "/master.m3u8";
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: serve, reason: merged with bridge method [inline-methods] */
    public void m48lambda$new$0$modnetmirrorLocalHlsServer(Socket socket) {
        long j3;
        int i3;
        try {
            try {
                socket.setSoTimeout(15000);
                BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(socket.getInputStream(), StandardCharsets.US_ASCII));
                String line = bufferedReader.readLine();
                if (line == null) {
                    if (socket != null) {
                        socket.close();
                        return;
                    }
                    return;
                }
                String[] strArrSplit = line.split(" ");
                HashMap map = new HashMap();
                int i4 = 0;
                while (true) {
                    String line2 = bufferedReader.readLine();
                    if (line2 != null && !line2.isEmpty()) {
                        int i5 = i4 + 1;
                        if (i4 >= 50) {
                            break;
                        }
                        int iIndexOf = line2.indexOf(58);
                        if (iIndexOf > 0) {
                            map.put(line2.substring(0, iIndexOf).toLowerCase(Locale.ROOT), line2.substring(iIndexOf + 1).trim());
                        }
                        i4 = i5;
                    } else {
                        break;
                    }
                }
                OutputStream outputStream = socket.getOutputStream();
                if (strArrSplit.length >= 2 && ("GET".equals(strArrSplit[0]) || "HEAD".equals(strArrSplit[0]))) {
                    boolean z3 = true;
                    String str = strArrSplit[1].split("\\?", 2)[0];
                    String str2 = "/" + this.token + "/";
                    if (!str.startsWith(str2)) {
                        reply(outputStream, 404, "Not Found");
                        if (socket != null) {
                            socket.close();
                            return;
                        }
                        return;
                    }
                    String strSubstring = str.substring(str2.length());
                    if (!strSubstring.matches("(?:master|video|audio)\\.m3u8|[va][0-9]{5}\\.seg")) {
                        reply(outputStream, 404, "Not Found");
                        if (socket != null) {
                            socket.close();
                            return;
                        }
                        return;
                    }
                    File canonicalFile = new File(this.directory, strSubstring).getCanonicalFile();
                    if (this.directory.equals(canonicalFile.getParentFile()) && canonicalFile.isFile()) {
                        long length = canonicalFile.length();
                        long jMin = length - 1;
                        String str3 = (String) map.get("range");
                        if (str3 != null) {
                            Matcher matcher = Pattern.compile("bytes=(\\d+)-(\\d*)").matcher(str3);
                            if (!matcher.matches()) {
                                reply(outputStream, 416, "Range Not Satisfiable");
                                if (socket != null) {
                                    socket.close();
                                    return;
                                }
                                return;
                            }
                            long j4 = Long.parseLong(matcher.group(1));
                            if (!matcher.group(2).isEmpty()) {
                                jMin = Math.min(jMin, Long.parseLong(matcher.group(2)));
                            }
                            if (j4 <= jMin && j4 < length) {
                                j3 = j4;
                            }
                            reply(outputStream, 416, "Range Not Satisfiable");
                            if (socket != null) {
                                socket.close();
                                return;
                            }
                            return;
                        }
                        j3 = 0;
                        z3 = false;
                        long j5 = (jMin - j3) + 1;
                        outputStream.write(("HTTP/1.1 " + (z3 ? "206 Partial Content" : "200 OK") + "\r\nContent-Type: " + (strSubstring.endsWith(".m3u8") ? "application/vnd.apple.mpegurl" : "application/octet-stream") + "\r\nContent-Length: " + j5 + "\r\nAccept-Ranges: bytes\r\nCache-Control: no-store\r\nConnection: close\r\n" + (z3 ? "Content-Range: bytes " + j3 + "-" + jMin + "/" + length + "\r\n" : "") + "\r\n").getBytes(StandardCharsets.US_ASCII));
                        if ("HEAD".equals(strArrSplit[0])) {
                            if (socket != null) {
                                socket.close();
                                return;
                            }
                            return;
                        }
                        RandomAccessFile randomAccessFile = new RandomAccessFile(canonicalFile, "r");
                        try {
                            randomAccessFile.seek(j3);
                            byte[] bArr = new byte[65536];
                            long j6 = j5;
                            while (j6 > 0 && (i3 = randomAccessFile.read(bArr, 0, (int) Math.min(65536, j6))) >= 0) {
                                outputStream.write(bArr, 0, i3);
                                j6 -= (long) i3;
                            }
                            randomAccessFile.close();
                            outputStream.flush();
                            if (socket != null) {
                                socket.close();
                                return;
                            }
                            return;
                        } catch (Throwable th) {
                            try {
                                randomAccessFile.close();
                                throw th;
                            } catch (Throwable th2) {
                                th.addSuppressed(th2);
                                throw th;
                            }
                        }
                    }
                    reply(outputStream, 404, "Not Found");
                    if (socket != null) {
                        socket.close();
                        return;
                    }
                    return;
                }
                reply(outputStream, 405, "Method Not Allowed");
                if (socket != null) {
                    socket.close();
                }
            } catch (Throwable th3) {
                if (socket == null) {
                    throw th3;
                }
                try {
                    socket.close();
                    throw th3;
                } catch (Throwable th4) {
                    th3.addSuppressed(th4);
                    throw th3;
                }
            }
        } catch (Exception e4) {
        }
    }

    private static void reply(OutputStream outputStream, int i3, String str) throws IOException {
        outputStream.write(("HTTP/1.1 " + i3 + " " + str + "\r\nContent-Length: 0\r\nConnection: close\r\n\r\n").getBytes(StandardCharsets.US_ASCII));
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        if (this.closed) {
            return;
        }
        this.closed = true;
        try {
            this.socket.close();
        } catch (IOException e4) {
        }
        this.clients.shutdownNow();
    }
}
