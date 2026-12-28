package io.github.jordanwoodson.extension.shared.twitch;

import android.util.Log;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

/**
 * TwouichDroid : debloque les VOD Twitch reservees aux abonnes (equivalent VODHunter).
 *
 * Appele par qso.b (chargement du manifeste VOD) : si le jeton d'acces du VOD est restreint
 * (chansub.restricted_bitrates non vide), l'usher Twitch repond 403 vod_manifest_restricted.
 * On interroge alors GQL video(id:) pour obtenir seekPreviewsURL, qui contient la cle CDN
 * (https://hote/cle/storyboards/...) ; le master HLS est reconstruit avec les URL CloudFront
 * non signees (archive : https://hote/cle/qualite/index-dvr.m3u8 ; highlight : https://hote/cle/qualite/highlight-<id>.m3u8 ; repli chunked/... si aucune qualite), puis analyse par hat.m et emballe
 * dans rso/vso exactement comme le fait pso.onLoad.
 *
 * Le source compile (TwitchVodUnlock.smali) est produit avec javac + d8 + baksmali ;
 * les classes obfusquees (hdt, x3o/y3o, u3o, wro, AccessTokenResponse) sont appelees par reflexion.
 * Cible Twitch 32.5.0 + Lurk 1.29.2 (pour 31.7.0 + Lurk 1.15.0 : hat.m, vso, rso, vgp).
 */
public final class TwitchVodUnlock {
    private static final String TAG = "TwitchVodUnlock";
    private static final String CLIENT_ID = "kimne78kx3ncx6brgo4mv6wki5h1ko";
    private static final String[] QUALITIES = {"1080p60", "936p60", "720p60", "480p30", "360p30", "160p30"};
    private static final int[] WIDTHS = {1920, 1664, 1280, 852, 640, 284};
    private static final int[] HEIGHTS = {1080, 936, 720, 480, 360, 160};
    private static final String[] FRAME_RATES = {"60.000", "60.000", "60.000", "30.000", "30.000", "30.000"};
    private static final int[] BANDWIDTHS = {7704894, 6000000, 3249571, 1346122, 648767, 250361};
    /** vid -> [manifest HLS, URL source] */
    private static final Map<String, String[]> CACHE = new HashMap<String, String[]>();

    private TwitchVodUnlock() {
    }

    /**
     * @param usherUrl URL usher du VOD (https://usher.ttvnw.net/vod/&lt;id&gt;.m3u8?...)
     * @param token    AccessTokenResponse du VOD
     * @return un vso (manifeste debloque) si le VOD est reserve aux abonnes et deblocable, sinon null
     */
    public static Object vsoFor(String usherUrl, Object token) {
        try {
            if (usherUrl == null || token == null) {
                return null;
            }
            String vid = vodIdFromUrl(usherUrl);
            String tokenJson = (String) token.getClass().getMethod("getToken").invoke(token);
            boolean subOnly = isSubOnly(tokenJson);
            Log.d(TAG, "vsoFor vid=" + vid + " subOnly=" + subOnly);
            if (vid == null || !subOnly) {
                return null;
            }
            String[] entry;
            synchronized (CACHE) {
                entry = CACHE.get(vid);
            }
            if (entry == null) {
                entry = resolve(vid);
                if (entry == null) {
                    Log.d(TAG, "pas de flux CloudFront pour " + vid);
                    return null;
                }
                synchronized (CACHE) {
                    CACHE.put(vid, entry);
                }
            }
            String manifest = entry[0];
            String sourceUri = entry[1];
            Object vgp = Class.forName("hdt").getMethod("x", String.class).invoke(null, manifest);
            Class<?> rsoClass = Class.forName("u3o");
            Object rso = rsoClass.getConstructor(String.class, Class.forName("wro"), token.getClass(), String.class)
                    .newInstance(sourceUri, vgp, token, manifest);
            Object vso = Class.forName("y3o").getConstructor(rsoClass).newInstance(rso);
            Log.d(TAG, "VOD debloque " + vid + " -> " + sourceUri);
            return vso;
        } catch (Throwable t) {
            Log.w(TAG, "vsoFor: " + t);
            return null;
        }
    }

    private static String vodIdFromUrl(String url) {
        int i = url.indexOf("/vod/");
        if (i < 0) {
            return null;
        }
        int s = i + 5;
        int e = s;
        while (e < url.length() && url.charAt(e) >= '0' && url.charAt(e) <= '9') {
            e++;
        }
        return e == s ? null : url.substring(s, e);
    }

    private static boolean isSubOnly(String tokenJson) {
        if (tokenJson == null || tokenJson.indexOf("\"forbidden\":true") >= 0) {
            return false;
        }
        int i = tokenJson.indexOf("\"restricted_bitrates\"");
        if (i < 0) {
            return false;
        }
        int a = tokenJson.indexOf('[', i);
        int b = a < 0 ? -1 : tokenJson.indexOf(']', a);
        if (a < 0 || b < 0) {
            return false;
        }
        for (int k = a + 1; k < b; k++) {
            if (!Character.isWhitespace(tokenJson.charAt(k))) {
                return true;
            }
        }
        return false;
    }

    /** @return [manifest, url source] ou null */
    private static String[] resolve(String vid) throws Exception {
        String body = gql("query { video(id: \"" + vid + "\") { broadcastType seekPreviewsURL } }");
        if (body == null) {
            return null;
        }
        String seek = stringField(body, "seekPreviewsURL");
        if (seek == null) {
            return null;
        }
        seek = seek.replace("\\/", "/").replace("\\u002F", "/").replace("\\u002f", "/");
        String type = stringField(body, "broadcastType");
        int scheme = seek.indexOf("://");
        int slash = scheme < 0 ? -1 : seek.indexOf('/', scheme + 3);
        int sb = slash < 0 ? -1 : seek.indexOf("/storyboards", slash);
        if (scheme < 0 || slash < 0 || sb < 0) {
            return null;
        }
        String host = seek.substring(scheme + 3, slash);
        String key = seek.substring(slash + 1, sb);
        if (host.length() == 0 || key.length() == 0 || host.indexOf('@') >= 0 || host.indexOf(' ') >= 0
                || host.indexOf('\\') >= 0 || key.indexOf("..") >= 0 || key.indexOf('\\') >= 0) {
            return null;
        }
        String base = "https://" + host + "/" + key;
        StringBuilder out = new StringBuilder();
        out.append("#EXTM3U\n");
        out.append("#EXT-X-TWITCH-INFO:ORIGIN=\"s3\",B=\"false\",REGION=\"EU\",CLUSTER=\"cloudfront_vod\",MANIFEST-CLUSTER=\"cloudfront_vod\"\n");
        // Archives : <base>/<qualite>/index-dvr.m3u8 ; highlights : <base>/<qualite>/highlight-<id>.m3u8
        // (les renditions transcodees existent aussi pour les highlights ; le Source "chunked" peut etre
        //  en 1440p et n'est garde qu'en dernier recours, si aucune qualite ne repond).
        boolean highlight = type != null && type.toLowerCase(Locale.US).contains("highlight");
        String suffix = highlight ? "/highlight-" + vid + ".m3u8" : "/index-dvr.m3u8";
        String first = null;
        for (int i = 0; i < QUALITIES.length; i++) {
            String url = base + "/" + QUALITIES[i] + suffix;
            if (!exists(url)) {
                continue;
            }
            if (first == null) {
                first = url;
            }
            out.append("#EXT-X-MEDIA:TYPE=VIDEO,GROUP-ID=\"").append(QUALITIES[i]).append("\",NAME=\"").append(QUALITIES[i])
                    .append("\",AUTOSELECT=YES,DEFAULT=YES\n");
            out.append("#EXT-X-STREAM-INF:BANDWIDTH=").append(BANDWIDTHS[i])
                    .append(",CODECS=\"avc1.4D402A,mp4a.40.2\",RESOLUTION=").append(WIDTHS[i]).append('x').append(HEIGHTS[i])
                    .append(",VIDEO=\"").append(QUALITIES[i]).append("\",FRAME-RATE=").append(FRAME_RATES[i]).append('\n');
            out.append(url).append('\n');
        }
        if (first == null) {
            String url = base + "/chunked" + (highlight ? "/highlight-" + vid : "/index-dvr") + ".m3u8";
            if (!exists(url)) {
                return null;
            }
            first = url;
            out.append("#EXT-X-MEDIA:TYPE=VIDEO,GROUP-ID=\"chunked\",NAME=\"Source\",AUTOSELECT=YES,DEFAULT=YES\n");
            out.append("#EXT-X-STREAM-INF:BANDWIDTH=8000000,CODECS=\"avc1.4D402A,mp4a.40.2\",RESOLUTION=1920x1080,VIDEO=\"chunked\",FRAME-RATE=60.000\n");
            out.append(url).append('\n');
        }
        String audio = base + "/audio_only" + suffix;
        if (exists(audio)) {
            out.append("#EXT-X-MEDIA:TYPE=VIDEO,GROUP-ID=\"audio_only\",NAME=\"Audio Only\",AUTOSELECT=NO,DEFAULT=NO\n");
            out.append("#EXT-X-STREAM-INF:BANDWIDTH=209099,CODECS=\"mp4a.40.2\",VIDEO=\"audio_only\"\n");
            out.append(audio).append('\n');
        }
        return new String[]{out.toString(), first};
    }

    private static boolean exists(String url) {
        HttpURLConnection c = null;
        try {
            c = (HttpURLConnection) new URL(url).openConnection();
            c.setConnectTimeout(6000);
            c.setReadTimeout(6000);
            c.setRequestMethod("GET");
            c.setRequestProperty("User-Agent", "Mozilla/5.0");
            c.setRequestProperty("Range", "bytes=0-255");
            int code = c.getResponseCode();
            if (code == 200 || code == 206) {
                InputStream in = c.getInputStream();
                in.read();
                in.close();
                return true;
            }
            return false;
        } catch (Throwable t) {
            return false;
        } finally {
            if (c != null) {
                c.disconnect();
            }
        }
    }

    private static String gql(String query) throws Exception {
        HttpURLConnection c = (HttpURLConnection) new URL("https://gql.twitch.tv/gql").openConnection();
        try {
            c.setConnectTimeout(8000);
            c.setReadTimeout(8000);
            c.setRequestMethod("POST");
            c.setRequestProperty("Client-ID", CLIENT_ID);
            c.setRequestProperty("Content-Type", "application/json");
            c.setRequestProperty("User-Agent", "Mozilla/5.0");
            c.setDoOutput(true);
            String q = query.replace("\\", "\\\\").replace("\"", "\\\"");
            byte[] bytes = ("{\"query\":\"" + q + "\"}").getBytes("UTF-8");
            c.setFixedLengthStreamingMode(bytes.length);
            OutputStream os = c.getOutputStream();
            os.write(bytes);
            os.close();
            if (c.getResponseCode() != 200) {
                return null;
            }
            InputStream is = c.getInputStream();
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            byte[] buf = new byte[4096];
            int n;
            while ((n = is.read(buf)) != -1) {
                bos.write(buf, 0, n);
            }
            is.close();
            return new String(bos.toByteArray(), "UTF-8");
        } finally {
            c.disconnect();
        }
    }

    private static String stringField(String json, String name) {
        String pat = "\"" + name + "\":\"";
        int i = json.indexOf(pat);
        if (i < 0) {
            return null;
        }
        StringBuilder sb = new StringBuilder();
        for (int k = i + pat.length(); k < json.length(); k++) {
            char ch = json.charAt(k);
            if (ch == '\\' && k + 1 < json.length()) {
                char nx = json.charAt(k + 1);
                if (nx == 'u' && k + 5 < json.length()) {
                    try {
                        sb.append((char) Integer.parseInt(json.substring(k + 2, k + 6), 16));
                    } catch (Exception ignored) {
                    }
                    k += 5;
                } else {
                    sb.append(nx);
                    k++;
                }
                continue;
            }
            if (ch == '"') {
                return sb.toString();
            }
            sb.append(ch);
        }
        return null;
    }
}
