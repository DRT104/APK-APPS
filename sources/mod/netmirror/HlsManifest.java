package mod.netmirror;

import java.io.IOException;
import java.net.URI;
import java.net.URISyntaxException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.function.ToIntFunction;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class HlsManifest {

    public static final class Audio {
        public String group;
        public String key;
        public String language;
        public String name;
        public boolean preferred;
        public String url;
    }

    public static final class Choice {
        public String audio;
        public int height;
        public String video;
        public String audioName = "Default audio";
        public String audioLanguage = "";
        public String codecs = "";
        public String resolution = "";
        public String key = "";
        public String group = "";
        public long bandwidth = 1000000;
        public List<Audio> audios = new ArrayList();
    }

    public static final class Media {
        public List<Part> parts = new ArrayList();
        public String text;
    }

    public static final class Part {
        public long length;
        public String name;
        public long offset;
        public String url;

        Part(String str, String str2, long j3, long j4) {
            this.url = str;
            this.name = str2;
            this.offset = j3;
            this.length = j4;
        }
    }

    public static boolean remote(String str) {
        try {
            URI uri = new URI(str);
            String host = uri.getHost();
            return str.length() < 8192 && "https".equalsIgnoreCase(uri.getScheme()) && host != null && host.contains(".") && !host.matches("[0-9.]+") && !host.toLowerCase(Locale.ROOT).endsWith(".local") && uri.getRawUserInfo() == null;
        } catch (Exception e4) {
            return false;
        }
    }

    static String resolve(String str, String str2) throws IOException {
        try {
            String string = new URI(str).resolve(str2.trim()).toString();
            if (remote(string)) {
                return string;
            }
            throw new IOException("Unsupported video address");
        } catch (IllegalArgumentException | URISyntaxException e4) {
            throw new IOException("Invalid video address");
        }
    }

    static Map<String, String> attributes(String str) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        Matcher matcher = Pattern.compile("([A-Z0-9-]+)=(\"[^\"]*\"|[^,]*)").matcher(str);
        while (matcher.find()) {
            String strGroup = matcher.group(2);
            if (strGroup.startsWith("\"") && strGroup.endsWith("\"")) {
                strGroup = strGroup.substring(1, strGroup.length() - 1);
            }
            linkedHashMap.put(matcher.group(1), strGroup);
        }
        return linkedHashMap;
    }

    static String[] lines(String str) throws IOException {
        if (str == null || str.length() > 2000000 || !str.replace("\ufeff", "").trim().startsWith("#EXTM3U")) {
            throw new IOException("This is not a video playlist");
        }
        String[] strArrSplit = str.replace("\ufeff", "").split("\\r?\\n");
        for (int i3 = 0; i3 < strArrSplit.length; i3++) {
            strArrSplit[i3] = strArrSplit[i3].trim();
        }
        for (String str2 : strArrSplit) {
            if ((str2.startsWith("#EXT-X-KEY:") || str2.startsWith("#EXT-X-SESSION-KEY:")) && !"NONE".equals(attributes(str2).get("METHOD"))) {
                throw new IOException("Encrypted or DRM-protected streams cannot be downloaded");
            }
        }
        return strArrSplit;
    }

    private static String path(String str) throws IOException {
        try {
            return new URI(str).getRawPath();
        } catch (Exception e4) {
            throw new IOException("Invalid video address");
        }
    }

    public static List<Choice> options(String str, String str2) throws IOException {
        String[] strArrLines = lines(str2);
        ArrayList<Choice> arrayList = new ArrayList();
        ArrayList<Audio> arrayList2 = new ArrayList();
        Map<String, String> mapAttributes = null;
        for (String str3 : strArrLines) {
            if (str3.startsWith("#EXT-X-MEDIA:")) {
                Map<String, String> mapAttributes2 = attributes(str3);
                if ("AUDIO".equals(mapAttributes2.get("TYPE")) && mapAttributes2.containsKey("URI")) {
                    Audio audio = new Audio();
                    audio.url = resolve(str, mapAttributes2.get("URI"));
                    audio.name = mapAttributes2.getOrDefault("NAME", mapAttributes2.getOrDefault("LANGUAGE", "Audio"));
                    audio.language = mapAttributes2.getOrDefault("LANGUAGE", "");
                    audio.group = mapAttributes2.getOrDefault("GROUP-ID", "");
                    audio.preferred = "YES".equals(mapAttributes2.get("DEFAULT"));
                    audio.key = audio.group + "|" + audio.name + "|" + audio.language + "|" + path(audio.url);
                    arrayList2.add(audio);
                }
            } else if (str3.startsWith("#EXT-X-STREAM-INF:")) {
                mapAttributes = attributes(str3);
            } else if (!str3.isEmpty() && !str3.startsWith("#") && mapAttributes != null) {
                Choice choice = new Choice();
                choice.video = resolve(str, str3);
                choice.resolution = mapAttributes.getOrDefault("RESOLUTION", "");
                try {
                    choice.height = Integer.parseInt(choice.resolution.replaceFirst("^.*x", ""));
                } catch (Exception e4) {
                }
                try {
                    choice.bandwidth = Long.parseLong(mapAttributes.getOrDefault("BANDWIDTH", "1000000"));
                } catch (Exception e5) {
                }
                choice.codecs = mapAttributes.getOrDefault("CODECS", "");
                choice.group = mapAttributes.getOrDefault("AUDIO", "");
                choice.key = choice.resolution + "|" + choice.bandwidth + "|" + choice.codecs + "|" + choice.group + "|" + path(choice.video);
                arrayList.add(choice);
                if (arrayList.size() > 100) {
                    throw new IOException("Too many video qualities");
                }
                mapAttributes = null;
            }
        }
        if (arrayList.isEmpty()) {
            media(str, str2, "v");
            Choice choice2 = new Choice();
            choice2.video = str;
            choice2.key = "source|" + path(str);
            arrayList.add(choice2);
        }
        for (Choice choice3 : arrayList) {
            if (!choice3.group.isEmpty()) {
                for (Audio audio2 : arrayList2) {
                    if (choice3.group.equals(audio2.group)) {
                        choice3.audios.add(audio2);
                    }
                }
            }
        }
        return arrayList;
    }

    public static final class OptionsUnavailable extends IOException {
        OptionsUnavailable(String str) {
            super(str);
        }
    }

    private static void audio(Choice choice, Audio audio) {
        choice.audio = audio.url;
        choice.audioName = audio.name;
        choice.audioLanguage = audio.language;
    }

    public static Choice exact(String str, String str2, String str3, String str4) throws IOException {
        Choice next;
        Iterator<Choice> it = options(str, str2).iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!next.key.equals(str3));
        if (next == null) {
            throw new OptionsUnavailable("Selected quality is no longer available. Choose another quality in Downloads.");
        }
        if (next.audios.isEmpty()) {
            if (str4.isEmpty()) {
                return next;
            }
            throw new OptionsUnavailable("Selected audio is no longer available. Choose another audio language in Downloads.");
        }
        for (Audio audio : next.audios) {
            if (audio.key.equals(str4)) {
                audio(next, audio);
                return next;
            }
        }
        throw new OptionsUnavailable("Selected audio is no longer available. Choose another audio language in Downloads.");
    }

    public static Choice choose(String str, String str2, int i3, String str3) throws IOException {
        List<Choice> listOptions = options(str, str2);
        if (i3 <= 0) {
            i3 = 720;
        }
        Audio audio = null;
        Choice choice = null;
        for (Choice choice2 : listOptions) {
            if (choice2.height <= i3 && (choice == null || choice2.height > choice.height || (choice2.height == choice.height && choice2.bandwidth > choice.bandwidth))) {
                choice = choice2;
            }
        }
        if (choice == null) {
            choice = (Choice) Collections.min(listOptions, Comparator.comparingInt(new ToIntFunction() { // from class: mod.netmirror.HlsManifest$$ExternalSyntheticLambda0
                @Override // java.util.function.ToIntFunction
                public final int applyAsInt(Object obj) {
                    return ((HlsManifest.Choice) obj).height;
                }
            }));
        }
        for (Audio audio2 : choice.audios) {
            if (audio == null || audio2.preferred) {
                audio = audio2;
            }
            if (str3 != null && !str3.isEmpty() && (audio2.name.equalsIgnoreCase(str3) || audio2.language.equalsIgnoreCase(str3))) {
                audio = audio2;
                break;
            }
        }
        if (audio != null) {
            audio(choice, audio);
        }
        return choice;
    }

    public static Media media(String str, String str2, String str3) throws IOException {
        long j3;
        String[] strArrLines = lines(str2);
        String str4 = "#EXT-X-ENDLIST";
        if (!str2.contains("#EXT-X-ENDLIST")) {
            throw new IOException("Live streams cannot be saved for offline watching");
        }
        if (str2.contains("#EXT-X-STREAM-INF:") || str2.contains("#EXT-X-MAP:")) {
            throw new IOException("This playlist format is not supported for offline watching");
        }
        Media media = new Media();
        StringBuilder sb = new StringBuilder("#EXTM3U\n#EXT-X-VERSION:3\n");
        HashMap map = new HashMap();
        int length = strArrLines.length;
        char c4 = 0;
        long j4 = -1;
        int i3 = 0;
        long jLongValue = -1;
        long j5 = -1;
        while (i3 < length) {
            String strTrim = strArrLines[i3].trim();
            if (!strTrim.isEmpty()) {
                if (strTrim.startsWith("#EXT-X-BYTERANGE:")) {
                    try {
                        String[] strArrSplit = strTrim.substring(strTrim.indexOf(58) + 1).split("@");
                        j5 = Long.parseLong(strArrSplit[c4]);
                        jLongValue = strArrSplit.length > 1 ? Long.parseLong(strArrSplit[1]) : j4;
                        if (j5 <= 0 || j5 > 67108864 || jLongValue < j4 || (jLongValue >= 0 && jLongValue > Long.MAX_VALUE - j5)) {
                            throw new Exception();
                        }
                    } catch (Exception e4) {
                        throw new IOException("Invalid segment range");
                    }
                } else if (strTrim.startsWith("#")) {
                    if (strTrim.startsWith("#EXTINF:") || strTrim.startsWith("#EXT-X-TARGETDURATION:") || strTrim.startsWith("#EXT-X-MEDIA-SEQUENCE:") || strTrim.equals("#EXT-X-DISCONTINUITY") || strTrim.equals(str4) || strTrim.startsWith("#EXT-X-PLAYLIST-TYPE:")) {
                        sb.append(strTrim).append('\n');
                    }
                } else {
                    if (media.parts.size() >= 10000) {
                        throw new IOException("This download has too many segments");
                    }
                    String strResolve = resolve(str, strTrim);
                    String str5 = str3 + String.format(Locale.ROOT, "%05d.seg", Integer.valueOf(media.parts.size()));
                    if (j5 > 0) {
                        if (jLongValue < 0) {
                            jLongValue = ((Long) map.getOrDefault(strResolve, 0L)).longValue();
                        }
                        j3 = jLongValue;
                    } else {
                        j3 = 0;
                    }
                    if (j5 > 0) {
                        map.put(strResolve, Long.valueOf(j3 + j5));
                    }
                    media.parts.add(new Part(strResolve, str5, j3, j5));
                    sb.append(str5).append('\n');
                    jLongValue = -1;
                    j5 = -1;
                }
            }
            i3++;
            str4 = str4;
            map = map;
            strArrLines = strArrLines;
            c4 = 0;
            j4 = -1;
        }
        if (media.parts.isEmpty()) {
            throw new IOException("The video playlist is empty");
        }
        media.text = sb.toString();
        return media;
    }

    public static String master(Choice choice) {
        StringBuilder sb = new StringBuilder("#EXTM3U\n#EXT-X-VERSION:3\n");
        if (choice.audio != null) {
            sb.append("#EXT-X-MEDIA:TYPE=AUDIO,GROUP-ID=\"offline-audio\",NAME=\"").append(choice.audioName.replace("\"", "").replace("\n", "").replace("\r", "")).append('\"');
            String strReplaceAll = choice.audioLanguage.replaceAll("[^A-Za-z0-9-]", "");
            if (!strReplaceAll.isEmpty()) {
                sb.append(",LANGUAGE=\"").append(strReplaceAll).append('\"');
            }
            sb.append(",DEFAULT=YES,AUTOSELECT=YES,URI=\"audio.m3u8\"\n");
        }
        sb.append("#EXT-X-STREAM-INF:BANDWIDTH=").append(Math.max(1L, choice.bandwidth));
        if (!choice.codecs.isEmpty()) {
            sb.append(",CODECS=\"").append(choice.codecs.replace("\"", "")).append('\"');
        }
        if (!choice.resolution.isEmpty()) {
            sb.append(",RESOLUTION=").append(choice.resolution);
        }
        if (choice.audio != null) {
            sb.append(",AUDIO=\"offline-audio\"");
        }
        return sb.append("\nvideo.m3u8\n").toString();
    }
}
