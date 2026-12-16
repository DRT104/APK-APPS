package mod.netmirror;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.function.Function;

/* JADX INFO: loaded from: classes.dex */
final class SourceResponse {

    static final class Rejected extends IOException {
        Rejected(String str) {
            super(str);
        }
    }

    SourceResponse() {
    }

    static void type(String str) throws Rejected {
        String strTrim = str == null ? "" : str.toLowerCase(Locale.ROOT).split(";")[0].trim();
        if (strTrim.startsWith("text/") || strTrim.contains("json") || strTrim.contains("xml")) {
            throw new Rejected("The source returned an error page instead of video. Reopen this title and choose Download again.");
        }
    }

    static byte[] prefix(File file) throws IOException {
        int i3;
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            try {
                byte[] bArr = new byte[8192];
                while (byteArrayOutputStream.size() < 65536 && (i3 = fileInputStream.read(bArr, 0, Math.min(8192, 65536 - byteArrayOutputStream.size()))) > 0) {
                    byteArrayOutputStream.write(bArr, 0, i3);
                }
                byte[] byteArray = byteArrayOutputStream.toByteArray();
                byteArrayOutputStream.close();
                fileInputStream.close();
                return byteArray;
            } catch (Throwable th) {
                try {
                    byteArrayOutputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (Throwable th3) {
            try {
                fileInputStream.close();
            } catch (Throwable th4) {
                th3.addSuppressed(th4);
            }
            throw th3;
        }
    }

    static int transport(byte[] bArr) {
        boolean z3;
        for (int i3 = 0; i3 + 752 < bArr.length; i3++) {
            int i4 = 0;
            while (true) {
                if (i4 >= 5) {
                    z3 = true;
                    break;
                }
                if ((bArr[(i4 * 188) + i3] & 255) != 71) {
                    z3 = false;
                    break;
                }
                i4++;
            }
            if (z3) {
                return i3;
            }
        }
        return -1;
    }

    static boolean segmentBytes(byte[] bArr, boolean z3) {
        int i3;
        if (transport(bArr) >= 0) {
            return true;
        }
        if (bArr.length > 10 && bArr[0] == 73 && bArr[1] == 68 && bArr[2] == 51) {
            i3 = 10;
            for (int i4 = 6; i4 < 10; i4++) {
                i3 += (bArr[i4] & 127) << ((9 - i4) * 7);
            }
        } else {
            i3 = 0;
        }
        return !z3 && i3 + 2 < bArr.length && (bArr[i3] & 255) == 255 && (bArr[i3 + 1] & 224) == 224;
    }

    static boolean fileBytes(byte[] bArr) {
        boolean z3;
        int i3 = 4;
        boolean z4 = bArr.length >= 4 && (bArr[0] & 255) == 26 && (bArr[1] & 255) == 69 && (bArr[2] & 255) == 223 && (bArr[3] & 255) == 163;
        while (true) {
            if (i3 >= Math.min(bArr.length - 3, 128)) {
                z3 = false;
                break;
            }
            if (bArr[i3] == 102 && bArr[i3 + 1] == 116 && bArr[i3 + 2] == 121 && bArr[i3 + 3] == 112) {
                z3 = true;
                break;
            }
            i3++;
        }
        return z4 || z3;
    }

    static void segment(File file, boolean z3) throws IOException {
        if (!segmentBytes(prefix(file), z3)) {
            throw new Rejected("The source returned an unexpected media response. Reopen this title and choose Download again.");
        }
    }

    static void file(File file) throws IOException {
        if (!fileBytes(prefix(file))) {
            throw new Rejected("The source did not return a supported video file. Reopen this title and choose Download again.");
        }
    }

    static void verify(InputStream inputStream, int i3) throws IOException {
        if (!inputStream.markSupported()) {
            throw new IOException("Video response cannot be checked");
        }
        inputStream.mark(65537);
        byte[] bArr = new byte[65536];
        int i4 = 0;
        boolean zSegmentBytes = false;
        while (i4 < 65536) {
            try {
                int i5 = inputStream.read(bArr, i4, Math.min(8192, 65536 - i4));
                if (i5 < 0) {
                    break;
                }
                if (i5 != 0) {
                    i4 += i5;
                    byte[] bArrCopyOf = Arrays.copyOf(bArr, i4);
                    boolean z3 = true;
                    if (i3 == 3) {
                        zSegmentBytes = true;
                        break;
                    }
                    if (i3 == 0) {
                        zSegmentBytes = fileBytes(bArrCopyOf);
                    } else {
                        if (i3 != 1) {
                            z3 = false;
                        }
                        zSegmentBytes = segmentBytes(bArrCopyOf, z3);
                    }
                    if (zSegmentBytes) {
                        break;
                    }
                }
            } catch (Throwable th) {
                inputStream.reset();
                throw th;
            }
        }
        byte[] bArrCopyOf2 = Arrays.copyOf(bArr, i4);
        if (!zSegmentBytes) {
            String lowerCase = new String(bArrCopyOf2, StandardCharsets.UTF_8).replace("\ufeff", "").trim().toLowerCase(Locale.ROOT);
            if (lowerCase.startsWith("<!doctype html") || lowerCase.startsWith("<html") || lowerCase.startsWith("<?xml") || lowerCase.startsWith("{\"error")) {
                throw new Rejected("The source returned an error page instead of video. Reopen this title and choose Download again.");
            }
            throw new Rejected(i3 == 0 ? "The source did not return a supported video file. Reopen this title and choose Download again." : "The source returned an unexpected media response. Reopen this title and choose Download again.");
        }
        if (i3 == 3) {
            String lowerCase2 = new String(bArrCopyOf2, StandardCharsets.UTF_8).replace("\ufeff", "").trim().toLowerCase(Locale.ROOT);
            if (lowerCase2.startsWith("<!doctype html") || lowerCase2.startsWith("<html") || lowerCase2.startsWith("<?xml") || lowerCase2.startsWith("{\"error")) {
                throw new Rejected("The source returned an error page instead of video. Reopen this title and choose Download again.");
            }
        }
        inputStream.reset();
    }

    static final class Repeats {
        private final Map<String, Set<String>> seen = new HashMap();

        Repeats() {
        }

        static /* synthetic */ Set lambda$add$0(String str) {
            return new HashSet();
        }

        void add(String str, String str2) throws Rejected {
            Set<String> setComputeIfAbsent = this.seen.computeIfAbsent(str, new Function() { // from class: mod.netmirror.SourceResponse$Repeats$$ExternalSyntheticLambda0
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return SourceResponse.Repeats.lambda$add$0((String) obj);
                }
            });
            setComputeIfAbsent.add(str2);
            if (setComputeIfAbsent.size() >= 3) {
                throw new Rejected("The source repeated the same video data for different segments. This download could be an error clip. Reopen this title and choose Download again.");
            }
        }
    }
}
