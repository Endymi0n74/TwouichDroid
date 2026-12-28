package io.github.jordanwoodson.extension.shared.twitch;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Application;
import android.content.DialogInterface;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.Locale;

/**
 * TwouichDroid : verification de mise a jour au demarrage.
 *
 * Appele par TwitchApplication.onCreate (init). Au premier ecran affiche, lit la derniere
 * release GitHub (api.github.com/repos/Endymi0n74/TwouichDroid/releases/latest) dans un
 * thread de fond. Si le tag (ex. v1.0.3) est plus recent que la version installee
 * (__TWOUICH_VERSION__, remplacee par apply-fixes.sh via TWOUICH_VERSION), affiche une
 * boite de dialogue proposant d'ouvrir la page de telechargement dans le navigateur.
 * Derniere version non publiee = recule (409) ; toute erreur reseau ou API est ignoree
 * silencieusement (le demarrage de l'appli n'est pas affecte).
 *
 * Le source compile (TwouichUpdater.smali) est produit par fixes/rebuild-updater.sh
 * (javac + d8 + baksmali, android.jar API 34).
 */
public final class TwouichUpdater implements Application.ActivityLifecycleCallbacks, Runnable,
        DialogInterface.OnClickListener {
    private static final String TAG = "TwouichUpdater";
    private static final String VERSION = "__TWOUICH_VERSION__";
    private static final String API_URL =
            "https://api.github.com/repos/Endymi0n74/TwouichDroid/releases/latest";
    private static final String RELEASE_URL =
            "https://github.com/Endymi0n74/TwouichDroid/releases/tag/";
    private static final int DELAY_MS = 1500;

    private static final int STAGE_IDLE = 0;
    private static final int STAGE_NETWORK = 1;
    private static final int STAGE_SHOW = 2;

    private static final TwouichUpdater INSTANCE = new TwouichUpdater();
    private static boolean registered;
    private static boolean netStarted;
    private static boolean pendingDialog;
    private static boolean dialogShown;
    private static volatile int stage = STAGE_IDLE;
    private static volatile String latestTag;
    private static volatile String latestUrl;
    private static Activity pendingActivity;
    private static Handler mainHandler;

    private TwouichUpdater() {
    }

    /** A appeler depuis TwitchApplication.onCreate. */
    public static void init(Application app) {
        try {
            if (registered || app == null) {
                return;
            }
            registered = true;
            mainHandler = new Handler(Looper.getMainLooper());
            app.registerActivityLifecycleCallbacks(INSTANCE);
        } catch (Throwable t) {
            Log.w(TAG, "init: " + t);
        }
    }

    private static void onResumed(Activity activity) {
        try {
            if (activity != null) {
                pendingActivity = activity;
            }
            if (pendingDialog && !dialogShown) {
                scheduleDialog(activity);
            }
            if (!netStarted) {
                netStarted = true;
                stage = STAGE_NETWORK;
                Thread t = new Thread(INSTANCE, "TwouichUpdater");
                t.setDaemon(true);
                t.start();
            }
        } catch (Throwable t) {
            Log.w(TAG, "resume: " + t);
        }
    }

    private static void scheduleDialog(Activity activity) {
        if (activity == null || activity.isFinishing() || dialogShown) {
            return;
        }
        pendingActivity = activity;
        if (stage == STAGE_IDLE) {
            stage = STAGE_SHOW;
            mainHandler.postDelayed(INSTANCE, DELAY_MS);
        }
    }

    @Override
    public void run() {
        if (stage == STAGE_NETWORK) {
            checkNetwork();
        } else if (stage == STAGE_SHOW) {
            showDialog();
        }
    }

    private static void checkNetwork() {
        try {
            String[] release = fetchLatest();
            if (release == null) {
                stage = STAGE_IDLE;
                return;
            }
            if (!isNewer(release[0], VERSION)) {
                Log.d(TAG, "a jour : " + VERSION + " (derniere : " + release[0] + ")");
                stage = STAGE_IDLE;
                return;
            }
            latestTag = release[0];
            latestUrl = release[1];
            pendingDialog = true;
            Log.d(TAG, "mise a jour disponible : " + latestTag + " (installee : " + VERSION + ")");
            // Le premier ecran (LandingActivity) peut etre en cours de fermeture : le
            // prochain onActivityResumed replanifiera l'affichage si besoin.
            if (pendingActivity != null && !pendingActivity.isFinishing()) {
                stage = STAGE_SHOW;
                mainHandler.postDelayed(INSTANCE, DELAY_MS);
            } else {
                stage = STAGE_IDLE;
            }
        } catch (Throwable t) {
            Log.w(TAG, "verification: " + t);
            stage = STAGE_IDLE;
        }
    }

    private static void showDialog() {
        try {
            Activity activity = pendingActivity;
            if (dialogShown || activity == null || activity.isFinishing()) {
                stage = STAGE_IDLE;
                return;
            }
            String tag = latestTag;
            if (tag == null || tag.length() == 0) {
                stage = STAGE_IDLE;
                return;
            }
            String latest = tag.startsWith("v") || tag.startsWith("V") ? tag.substring(1) : tag;
            dialogShown = true;
            stage = STAGE_IDLE;
            new AlertDialog.Builder(activity)
                    .setTitle("Mise à jour disponible")
                    .setMessage("TwouichDroid " + latest + " est disponible (version installée : "
                            + VERSION + ").\n\nOuvrir la page de téléchargement ?")
                    .setPositiveButton("Télécharger", INSTANCE)
                    .setNegativeButton("Plus tard", null)
                    .show();
            Log.d(TAG, "mise a jour proposee : " + latest);
        } catch (Throwable t) {
            Log.w(TAG, "dialogue: " + t);
            stage = STAGE_IDLE;
        }
    }

    @Override
    public void onClick(DialogInterface dialog, int which) {
        try {
            String url = latestUrl;
            if (url == null || url.length() == 0) {
                return;
            }
            Activity activity = pendingActivity;
            if (activity == null) {
                return;
            }
            Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse(url));
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            activity.startActivity(intent);
            Log.d(TAG, "page de telechargement ouverte : " + url);
        } catch (Throwable t) {
            Log.w(TAG, "ouverture: " + t);
        }
    }

    /** @return [tag, url] de la derniere release, ou null */
    private static String[] fetchLatest() throws Exception {
        HttpURLConnection c = null;
        try {
            c = (HttpURLConnection) new URL(API_URL).openConnection();
            c.setConnectTimeout(5000);
            c.setReadTimeout(5000);
            c.setRequestMethod("GET");
            c.setRequestProperty("User-Agent", "TwouichDroid");
            c.setRequestProperty("Accept", "application/vnd.github+json");
            if (c.getResponseCode() != 200) {
                return null;
            }
            InputStream is = c.getInputStream();
            try {
                ByteArrayOutputStream bos = new ByteArrayOutputStream();
                byte[] buf = new byte[4096];
                int n;
                int total = 0;
                while ((n = is.read(buf)) != -1) {
                    total += n;
                    if (total > 262144) {
                        return null;
                    }
                    bos.write(buf, 0, n);
                }
                String body = new String(bos.toByteArray(), "UTF-8");
                String tag = stringField(body, "tag_name");
                String url = stringField(body, "html_url");
                if (tag == null || tag.length() == 0 || tag.length() > 32 || !validTag(tag)) {
                    return null;
                }
                if (url == null || !url.startsWith(RELEASE_URL)) {
                    url = RELEASE_URL + tag;
                }
                return new String[]{tag, url};
            } finally {
                is.close();
            }
        } finally {
            if (c != null) {
                c.disconnect();
            }
        }
    }

    private static boolean validTag(String tag) {
        for (int i = 0; i < tag.length(); i++) {
            char ch = tag.charAt(i);
            boolean ok = (ch >= '0' && ch <= '9') || (ch >= 'a' && ch <= 'z')
                    || (ch >= 'A' && ch <= 'Z') || ch == '.' || ch == '-' || ch == '_';
            if (!ok) {
                return false;
            }
        }
        return true;
    }

    /** @return true si latest (ex. v1.0.3) est plus recent que current (ex. 1.0.2) */
    static boolean isNewer(String latest, String current) {
        int[] a = parseVersion(latest);
        int[] b = parseVersion(current);
        if (a == null || b == null) {
            return false;
        }
        int len = Math.max(a.length, b.length);
        for (int i = 0; i < len; i++) {
            int x = i < a.length ? a[i] : 0;
            int y = i < b.length ? b[i] : 0;
            if (x != y) {
                return x > y;
            }
        }
        return false;
    }

    private static int[] parseVersion(String s) {
        if (s == null) {
            return null;
        }
        s = s.trim();
        if (s.startsWith("v") || s.startsWith("V")) {
            s = s.substring(1);
        }
        int cut = s.indexOf('-');
        if (cut >= 0) {
            s = s.substring(0, cut);
        }
        if (s.length() == 0) {
            return null;
        }
        String[] parts = s.split("\\.", -1);
        if (parts.length > 6) {
            return null;
        }
        int[] out = new int[parts.length];
        for (int i = 0; i < parts.length; i++) {
            String p = parts[i];
            if (p.length() == 0 || p.length() > 9) {
                return null;
            }
            for (int k = 0; k < p.length(); k++) {
                if (p.charAt(k) < '0' || p.charAt(k) > '9') {
                    return null;
                }
            }
            out[i] = Integer.parseInt(p);
        }
        return out;
    }

    private static String stringField(String json, String name) {
        String pat = "\"" + name + "\":\"";
        int i = json.indexOf(pat);
        if (i < 0) {
            pat = "\"" + name + "\": \"";
            i = json.indexOf(pat);
            if (i < 0) {
                return null;
            }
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

    @Override
    public void onActivityCreated(Activity activity, Bundle savedInstanceState) {
    }

    @Override
    public void onActivityStarted(Activity activity) {
    }

    @Override
    public void onActivityResumed(Activity activity) {
        onResumed(activity);
    }

    @Override
    public void onActivityPaused(Activity activity) {
    }

    @Override
    public void onActivityStopped(Activity activity) {
    }

    @Override
    public void onActivitySaveInstanceState(Activity activity, Bundle outState) {
    }

    @Override
    public void onActivityDestroyed(Activity activity) {
    }
}
