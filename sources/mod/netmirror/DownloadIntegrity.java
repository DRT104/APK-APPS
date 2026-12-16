package mod.netmirror;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class DownloadIntegrity {
    DownloadIntegrity() {
    }

    static byte[] read(File file, int i3) throws IOException {
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            try {
                byte[] bArr = new byte[8192];
                do {
                    int i4 = fileInputStream.read(bArr);
                    if (i4 == -1) {
                        byte[] byteArray = byteArrayOutputStream.toByteArray();
                        byteArrayOutputStream.close();
                        fileInputStream.close();
                        return byteArray;
                    }
                    byteArrayOutputStream.write(bArr, 0, i4);
                } while (byteArrayOutputStream.size() <= i3);
                throw new IOException("File index is too large");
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

    static String hash(File file) throws IOException {
        int i3;
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
            FileInputStream fileInputStream = new FileInputStream(file);
            try {
                byte[] bArr = new byte[65536];
                while (true) {
                    int i4 = fileInputStream.read(bArr);
                    if (i4 == -1) {
                        break;
                    }
                    messageDigest.update(bArr, 0, i4);
                    throw new IOException(e);
                }
                fileInputStream.close();
                StringBuilder sb = new StringBuilder();
                for (byte b4 : messageDigest.digest()) {
                    sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(b4 & 255)));
                }
                return sb.toString();
            } catch (Throwable th) {
                try {
                    fileInputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (NoSuchAlgorithmException e4) {
            throw new IOException(e4);
        }
    }

    static void write(File file) throws Exception {
        JSONArray jSONArray = new JSONArray();
        File[] fileArrListFiles = file.listFiles();
        if (fileArrListFiles != null) {
            for (File file2 : fileArrListFiles) {
                if (file2.getName().matches("[va][0-9]{5}\\.seg|(?:master|video|audio)\\.m3u8|video\\.(?:mp4|webm)")) {
                    if (file2.length() == 0) {
                        throw new IOException("An offline file is empty");
                    }
                    jSONArray.put(new JSONObject().put("name", file2.getName()).put("size", file2.length()).put("hash", hash(file2)));
                }
            }
        }
        if (jSONArray.length() == 0) {
            throw new IOException("No video files saved");
        }
        File file3 = new File(file, "integrity.json.part");
        FileOutputStream fileOutputStream = new FileOutputStream(file3);
        try {
            fileOutputStream.write(jSONArray.toString().getBytes(StandardCharsets.UTF_8));
            fileOutputStream.close();
            if (!file3.renameTo(new File(file, "integrity.json"))) {
                throw new IOException("Could not save file checks");
            }
        } catch (Throwable th) {
            try {
                fileOutputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    static boolean check(File file, boolean z3) {
        File file2 = new File(file, "integrity.json");
        if (!file2.isFile()) {
            return !z3;
        }
        try {
            byte[] bArr = read(file2, 3000000);
            if (bArr.length > 3000000) {
                return false;
            }
            JSONArray jSONArray = new JSONArray(new String(bArr, StandardCharsets.UTF_8));
            if (jSONArray.length() == 0) {
                return false;
            }
            for (int i3 = 0; i3 < jSONArray.length(); i3++) {
                JSONObject jSONObject = jSONArray.getJSONObject(i3);
                String string = jSONObject.getString("name");
                if (!string.matches("[va][0-9]{5}\\.seg|(?:master|video|audio)\\.m3u8|video\\.(?:mp4|webm)")) {
                    return false;
                }
                File file3 = new File(file, string);
                if (!file3.isFile() || file3.length() != jSONObject.getLong("size") || (z3 && !hash(file3).equals(jSONObject.getString("hash")))) {
                    return false;
                }
            }
            return true;
        } catch (Exception e4) {
            return false;
        }
    }

    static boolean validate(File file) throws Exception {
        if (!new File(file, "integrity.json").isFile()) {
            String[] strArr = {"master.m3u8", "video.m3u8", "audio.m3u8"};
            for (int i3 = 0; i3 < 3; i3++) {
                File file2 = new File(file, strArr[i3]);
                if (file2.isFile()) {
                    for (String str : new String(read(file2, 2000000), StandardCharsets.UTF_8).split("\\r?\\n")) {
                        String strTrim = str.trim();
                        if (!strTrim.isEmpty() && !strTrim.startsWith("#") && (!strTrim.matches("[va][0-9]{5}\\.seg|(?:video|audio)\\.m3u8") || !new File(file, strTrim).isFile() || new File(file, strTrim).length() == 0)) {
                            return false;
                        }
                    }
                }
            }
            write(file);
        }
        return check(file, true);
    }
}
