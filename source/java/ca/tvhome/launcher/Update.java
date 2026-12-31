package ca.tvhome.launcher;

import android.app.Activity;
import android.app.Application;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.content.pm.PackageInstaller;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.widget.Toast;
import java.io.*;
import java.net.HttpURLConnection;
import java.net.URL;
import java.security.MessageDigest;
import org.json.JSONArray;
import org.json.JSONObject;

/**
 * New versions of Homy TV, from the releases on GitHub.
 *
 * It asks GitHub every six hours. A newer version shows in quick settings, Launcher settings and About, and is installed when
 * someone chooses it, or by itself with "Update automatically" on. Android only accepts one signed with the same key as this app.
 * From Android 12 an app may update itself without a question, once it is allowed to install apps. Before that Android asks each time.
 */
public class Update extends BroadcastReceiver {
    private static final String FEED = "https://api.github.com/repos/xaviergodbout/HomyTV/releases/latest";
    private static final long MINUTE = 60000, EVERY = 6 * 60 * MINUTE, RETRY = 30 * MINUTE;
    private static final int MAX = 100 * 1024 * 1024;
    private static final Handler ui = new Handler(Looper.getMainLooper());
    private static Context app;
    /** Whether the home screen is showing. */
    private static int shown;
    /** "", "check", "down", "install", "confirm" or "allow", and what went wrong last: "", "check", "down", "space", "blocked" or "install". */
    private static volatile String st = "", err = "", msg = "";
    private static volatile int pct;
    private static volatile boolean byHand;
    private static long tried;

    private static SharedPreferences prefs(Context c) { return c.getSharedPreferences("update", 0); }

    private static JSONObject settings(Context c) {
        try {
            return new JSONObject(c.getSharedPreferences("home", 0).getString("state", "{}"));
        } catch (Throwable e) {
            return new JSONObject();
        }
    }

    /* ---- looking for a new version ---- */

    /** Called when the home screen or the Homy TV button starts, on the main thread. */
    static void begin(Context c) {
        if (app != null) return;
        app = c.getApplicationContext();
        ((Application) app).registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() {
            @Override public void onActivityStarted(Activity a) {
                if (!(a instanceof Main)) return;
                shown++;
                prefs(app).edit().remove("reopen").apply();
            }
            @Override public void onActivityStopped(Activity a) { if (a instanceof Main) shown--; }
            @Override public void onActivityCreated(Activity a, Bundle b) {}
            @Override public void onActivityResumed(Activity a) {}
            @Override public void onActivityPaused(Activity a) {}
            @Override public void onActivitySaveInstanceState(Activity a, Bundle b) {}
            @Override public void onActivityDestroyed(Activity a) {}
        });
        ui.postDelayed(new Runnable() {
            @Override public void run() {
                try {
                    tick();
                } catch (Throwable e) {
                    Log.w("TVHome", "update", e);
                }
                ui.postDelayed(this, 10 * MINUTE);
            }
        }, MINUTE);
        // Android closes the app when it is allowed to install apps, so what asked for it goes on from here.
        waitForLeave();
    }

    private static void tick() {
        long now = System.currentTimeMillis(), at = prefs(app).getLong("at", 0);
        if (busy()) return;
        if ((now - at > EVERY || at > now) && (now - tried > RETRY || tried > now)) check(app);
        else if (due()) start(app, false);
    }

    /** An automatic update waits until the home screen is out of sight, because Homy TV closes for a moment. */
    private static boolean due() {
        String v = found(app);
        return v.length() > 0 && shown <= 0 && !Panel.open() && Build.VERSION.SDK_INT >= 31 && allowed(app)
            && !v.equals(prefs(app).getString("skip", "")) && settings(app).optBoolean("autoUp");
    }

    private static boolean busy() { return st.equals("check") || st.equals("down") || st.equals("install"); }

    static synchronized void check(final Context c) {
        if (busy()) return;
        st = "check";
        err = "";
        tried = System.currentTimeMillis();
        new Thread("update-check") {
            @Override public void run() {
                try {
                    HttpURLConnection h = connect(FEED);
                    // 404: there is no release at all.
                    String s = h.getResponseCode() == 404 ? "{}" : text(h);
                    h.disconnect();
                    read(c, new JSONObject(s));
                } catch (Throwable e) {
                    fail("check", e);
                } finally {
                    st = "";
                }
                ui.post(new Runnable() {
                    @Override public void run() { if (app != null && err.length() == 0 && !busy() && due()) Update.start(app, false); }
                });
            }
        }.start();
    }

    /** A release without an APK is still being made, so it doesn't count yet. */
    private static void read(Context c, JSONObject r) throws Exception {
        SharedPreferences.Editor e = prefs(c).edit().putLong("at", System.currentTimeMillis()).remove("v");
        JSONArray l = r.optJSONArray("assets");
        for (int i = 0; l != null && i < l.length(); i++) {
            JSONObject a = l.getJSONObject(i);
            if (!a.optString("name").toLowerCase().endsWith(".apk")) continue;
            e.putString("v", r.optString("tag_name").replaceFirst("^[vV]", "")).putString("url", a.optString("browser_download_url"))
                .putInt("size", a.optInt("size")).putString("sum", a.optString("digest")).putString("note", note(r.optString("body")));
            break;
        }
        e.apply();
    }

    /** The first sentence of the release note. */
    static String note(String body) {
        for (String l : body.split("\r?\n")) {
            l = l.trim();
            if (l.length() == 0 || "#-*!|`<>[".indexOf(l.charAt(0)) >= 0 && !l.startsWith("**")) continue;
            l = l.replaceAll("\\[([^\\]]*)\\]\\([^)]*\\)", "$1").replaceAll("[*`]", "");
            return l.length() > 140 ? l.substring(0, 139).trim() + "…" : l;
        }
        return "";
    }

    /** The version on GitHub when it is newer than this one, or "". */
    private static String found(Context c) {
        String v = prefs(c).getString("v", "");
        return newer(v, version(c)) ? v : "";
    }

    static boolean newer(String a, String b) {
        if (!a.matches("\\d{1,6}(\\.\\d{1,6}){0,3}")) return false;
        String[] x = a.split("\\."), y = b.split("\\.");
        for (int i = 0; i < Math.max(x.length, y.length); i++) {
            int p = i < x.length ? Integer.parseInt(x[i]) : 0, q = i < y.length ? Integer.parseInt("0" + y[i].replaceAll("\\D.*", "")) : 0;
            if (p != q) return p > q;
        }
        return false;
    }

    private static PackageInfo me(Context c) {
        try {
            return c.getPackageManager().getPackageInfo(c.getPackageName(), 0);
        } catch (Throwable e) {
            return new PackageInfo();
        }
    }

    private static String version(Context c) {
        String v = me(c).versionName;
        return v == null ? "0" : v;
    }

    /** What the pages show. */
    static String state(Context c) {
        try {
            SharedPreferences p = prefs(c);
            String v = found(c);
            return new JSONObject().put("v", v).put("note", v.length() > 0 ? p.getString("note", "") : "").put("st", st).put("pct", pct).put("err", err).put("msg", msg)
                .put("at", p.getLong("at", 0)).put("silent", Build.VERSION.SDK_INT >= 31).toString();
        } catch (Throwable e) {
            return "{}";
        }
    }

    /* ---- being allowed to install ---- */

    static boolean allowed(Context c) {
        if (Build.VERSION.SDK_INT < 26) return true;
        try {
            return (Boolean) PackageManager.class.getMethod("canRequestPackageInstalls").invoke(c.getPackageManager());
        } catch (Throwable e) {
            return true;
        }
    }

    /** Whether Homy TV may install apps. If not, the TV's screen for that opens, and the home screen comes back once it is allowed. */
    static boolean allow(Context c) {
        if (allowed(c) || !ask(c)) return true;
        await(c, false);
        return false;
    }

    private static void await(Context c, boolean go) {
        boolean waiting = prefs(c).getLong("wait", 0) != 0;
        prefs(c).edit().putLong("wait", System.currentTimeMillis()).putBoolean("go", go).commit();
        if (!waiting && app != null) ui.post(new Runnable() {
            @Override public void run() { waitForLeave(); }
        });
    }

    /** Opens the TV's screen where Homy TV can be allowed to install apps. */
    private static boolean ask(Context c) {
        for (Uri u : new Uri[] {Uri.parse("package:" + c.getPackageName()), null}) try {
            c.startActivity(new Intent("android.settings.MANAGE_UNKNOWN_APP_SOURCES", u)
                // NO_HISTORY: the list closes once the home screen is back, so it can't show again while Homy TV is being replaced.
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_NO_HISTORY));
            return true;
        } catch (Throwable e) {
            Log.w("TVHome", "update", e);
        }
        return false;
    }

    private static void waitForLeave() {
        long since = prefs(app).getLong("wait", 0), now = System.currentTimeMillis();
        if (since == 0) return;
        if (now - since > 5 * MINUTE || now < since) {
            prefs(app).edit().remove("wait").apply();
            if (st.equals("allow")) st = "";
        } else if (allowed(app)) {
            prefs(app).edit().remove("wait").commit();
            // Away from the TV's list of apps: another press there would change some other app.
            home(app);
            if (prefs(app).getBoolean("go", false)) ui.postDelayed(new Runnable() {
                @Override public void run() { start(app, true, true); }
            }, 2500);
            else if (st.equals("allow")) st = "";
        } else ui.postDelayed(new Runnable() {
            @Override public void run() { waitForLeave(); }
        }, 1000);
    }

    /* ---- installing ---- */

    static void start(Context c, boolean hand) { start(c, hand, hand && shown > 0); }

    /** c is the screen it was asked from, or the app. back: open the home screen again afterwards. */
    private static synchronized void start(final Context c, final boolean hand, boolean back) {
        if (busy() || found(c).length() == 0) return;
        err = "";
        if (hand && !allowed(c) && ask(c)) {
            st = "allow";
            await(c, true);
            say(c, "Turn on Homy TV here, so it can update itself");
            return;
        }
        byHand = hand;
        pct = 0;
        st = "down";
        // Whoever was on the home screen comes back to it.
        prefs(c).edit().putLong("reopen", back ? System.currentTimeMillis() : 0).putLong("tell", hand ? System.currentTimeMillis() : 0).commit();
        final Context a = c.getApplicationContext();
        new Thread("update") {
            @Override public void run() {
                String at = "down";
                try {
                    File f = download(a);
                    at = "install";
                    st = "install";
                    install(a, f);
                } catch (Throwable e) {
                    if (at.equals("install") && !hand) skip(a);
                    fail(at, e);
                    st = "";
                }
            }
        }.start();
    }

    private static File download(Context c) throws Exception {
        SharedPreferences p = prefs(c);
        File f = new File(c.getCacheDir(), "update.apk");
        int size = p.getInt("size", 0), got = 0;
        MessageDigest d = MessageDigest.getInstance("SHA-256");
        HttpURLConnection h = connect(p.getString("url", ""));
        if (h.getResponseCode() != 200) throw new IOException("HTTP " + h.getResponseCode());
        InputStream in = h.getInputStream();
        OutputStream out = new FileOutputStream(f);
        try {
            byte[] b = new byte[16384];
            for (int n; (n = in.read(b)) > 0;) {
                out.write(b, 0, n);
                d.update(b, 0, n);
                if ((got += n) > MAX) throw new IOException("too large");
                if (size > 0) pct = Math.min(100, (int) (got * 100L / size));
            }
        } finally {
            out.close();
            in.close();
            h.disconnect();
        }
        if (size > 0 && got != size) throw new IOException(got + " of " + size + " bytes");
        String sum = p.getString("sum", "");
        if (sum.startsWith("sha256:")) {
            StringBuilder s = new StringBuilder("sha256:");
            for (byte x : d.digest()) s.append(String.format("%02x", x));
            if (!s.toString().equalsIgnoreCase(sum)) throw new IOException("checksum differs");
        }
        return f;
    }

    private static void install(Context c, File f) throws Exception {
        PackageInfo n = c.getPackageManager().getPackageArchiveInfo(f.getPath(), 0);
        if (n == null || !c.getPackageName().equals(n.packageName)) throw new IOException("not Homy TV");
        if (n.versionCode <= me(c).versionCode) throw new IOException("version code " + n.versionCode + " is not newer than " + me(c).versionCode);
        PackageInstaller i = (PackageInstaller) PackageManager.class.getMethod("getPackageInstaller").invoke(c.getPackageManager());
        for (PackageInstaller.SessionInfo old : i.getMySessions()) try { i.abandonSession(old.getSessionId()); } catch (Throwable e) { /* already gone */ }
        PackageInstaller.SessionParams p = new PackageInstaller.SessionParams(1 /* MODE_FULL_INSTALL */);
        p.setAppPackageName(c.getPackageName());
        p.setSize(f.length());
        if (Build.VERSION.SDK_INT >= 31) p.setRequireUserAction(2 /* USER_ACTION_NOT_REQUIRED */);
        int id = i.createSession(p);
        PackageInstaller.Session s = i.openSession(id);
        try {
            InputStream in = new FileInputStream(f);
            OutputStream out = s.openWrite("HomyTV.apk", 0, f.length());
            byte[] b = new byte[16384];
            for (int k; (k = in.read(b)) > 0;) out.write(b, 0, k);
            s.fsync(out);
            out.close();
            in.close();
            // Android adds the result to this intent, so from Android 12 it has to be marked as mutable.
            s.commit(PendingIntent.getBroadcast(c, id, new Intent(c, Update.class).setAction("result"),
                PendingIntent.FLAG_UPDATE_CURRENT | (Build.VERSION.SDK_INT >= 31 ? 0x02000000 /* FLAG_MUTABLE */ : 0)).getIntentSender());
        } finally {
            s.close();
        }
    }

    @Override public void onReceive(Context c, Intent i) {
        try {
            if (Intent.ACTION_MY_PACKAGE_REPLACED.equals(i.getAction())) replaced(c);
            else if ("result".equals(i.getAction())) result(c, i);
        } catch (Throwable e) {
            Log.w("TVHome", "update", e);
        }
    }

    /** Only news that isn't good: after a successful update this app has been closed and started anew. */
    private static void result(Context c, Intent i) throws Exception {
        int s = i.getIntExtra("android.content.pm.extra.STATUS", 1);
        if (s == 0) return;
        if (s == -1 /* STATUS_PENDING_USER_ACTION */) {
            if (byHand) {
                st = "confirm";
                c.startActivity(((Intent) i.getParcelableExtra(Intent.EXTRA_INTENT)).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
                return;
            }
            // Nobody asked for this now, so no question on top of what is being watched. It stays available by hand.
            skip(c);
            st = "";
            ((PackageInstaller) PackageManager.class.getMethod("getPackageInstaller").invoke(c.getPackageManager())).abandonSession(i.getIntExtra("android.content.pm.extra.SESSION_ID", 0));
            return;
        }
        st = "";
        if (s == 3 /* STATUS_FAILURE_ABORTED: cancelled */) return;
        if (!byHand) skip(c);
        fail(s == 2 ? "blocked" : s == 6 ? "space" : "install", new IOException(s + " " + i.getStringExtra("android.content.pm.extra.STATUS_MESSAGE")));
    }

    /** This version doesn't install by itself, so it isn't tried again and again. */
    private static void skip(Context c) { prefs(c).edit().putString("skip", prefs(c).getString("v", "")).apply(); }

    private static void replaced(Context c) {
        new File(c.getCacheDir(), "update.apk").delete();
        // The home screen may already be back by itself. Then "reopen" is gone.
        boolean back = recent(c, "reopen"), tell = recent(c, "tell");
        prefs(c).edit().remove("skip").remove("tell").apply();
        begin(c);
        if (tell) {
            Words.fr = "fr".equals(settings(c).optString("lang"));
            Toast.makeText(c, Words.t("Homy TV is up to date") + " (" + version(c) + ")", Toast.LENGTH_LONG).show();
        }
        if (!back) return;
        home(app);
        // Android may only let this app open a screen once the Homy TV button is running again.
        for (int s = 2; s <= 6; s += 2) ui.postDelayed(new Runnable() {
            @Override public void run() { if (shown <= 0 && prefs(app).contains("reopen")) home(app); }
        }, s * 1000);
    }

    private static boolean recent(Context c, String key) {
        long since = System.currentTimeMillis() - prefs(c).getLong(key, 0);
        return since >= 0 && since < 5 * MINUTE;
    }

    /* ---- small things ---- */

    /** Opens the home screen the way Android does for the Home button. By its name, Android would keep it apart from the home app and open a second one later. */
    private static void home(Context c) {
        try {
            Intent i = new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_HOME);
            ResolveInfo r = c.getPackageManager().resolveActivity(i, PackageManager.MATCH_DEFAULT_ONLY);
            if (r == null || !c.getPackageName().equals(r.activityInfo.packageName)) i = new Intent(c, Main.class).setAction(Intent.ACTION_MAIN);
            c.startActivity(i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
        } catch (Throwable e) {
            Log.w("TVHome", "update", e);
        }
    }

    private static void fail(String what, Throwable e) {
        err = what;
        msg = String.valueOf(e);
        Log.w("TVHome", "update " + what, e);
    }

    private static void say(final Context c, final String t) {
        ui.post(new Runnable() {
            @Override public void run() { Toast.makeText(c.getApplicationContext(), Words.t(t), Toast.LENGTH_LONG).show(); }
        });
    }

    private static HttpURLConnection connect(String url) throws IOException {
        HttpURLConnection h = (HttpURLConnection) new URL(url).openConnection();
        h.setConnectTimeout(15000);
        h.setReadTimeout(20000);
        h.setUseCaches(false);
        h.setRequestProperty("User-Agent", "HomyTV");
        return h;
    }

    private static String text(HttpURLConnection h) throws IOException {
        if (h.getResponseCode() != 200) throw new IOException("HTTP " + h.getResponseCode());
        InputStream in = h.getInputStream();
        ByteArrayOutputStream o = new ByteArrayOutputStream();
        byte[] b = new byte[8192];
        for (int n; (n = in.read(b)) > 0 && o.size() < 2000000;) o.write(b, 0, n);
        in.close();
        return o.toString("UTF-8");
    }
}
