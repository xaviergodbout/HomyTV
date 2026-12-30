package ca.tvhome.launcher;

import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.widget.Toast;

/** Opens the TV's own settings screens and its screensaver. Names differ per maker, so each has a list, best first. */
class Screens {
    private static final String BLUETOOTH = "android.permission.BLUETOOTH_CONNECT";
    static final String[] GEAR = {"android.settings.SETTINGS"}, NET = {"android.settings.WIFI_SETTINGS"},
        BT = {"com.android.tv.settings.ACCESSORIES_CONNECTED_DEVICES", "slice:content://com.android.tv.settings.accessories.sliceprovider/general", "android.settings.BLUETOOTH_SETTINGS"},
        DEV = {"android.settings.APPLICATION_DEVELOPMENT_SETTINGS"},
        SAVER = {"com.google.android.tv.settings.ambient", "android.settings.DREAM_SETTINGS"};

    static String[] named(String n) { return n.equals("net") ? NET : n.equals("bt") ? BT : n.equals("dev") ? DEV : GEAR; }

    /** what is an action, or "slice:" and the address of a page inside the TV's settings. Google's own panel opens its Bluetooth page that way. */
    private static Intent intent(String what) {
        return what.startsWith("slice:") ? new Intent("android.settings.SLICE_SETTINGS").putExtra("slice_uri", what.substring(6)) : new Intent(what);
    }

    private static boolean granted(Context c, String p) { return c.checkCallingOrSelfPermission(p) == PackageManager.PERMISSION_GRANTED; }

    /** Whether this TV has that screen and lets an ordinary app open it. "android" is Android asking which of several to use. */
    private static ResolveInfo find(Context c, String what) {
        ResolveInfo r = c.getPackageManager().resolveActivity(intent(what), 0);
        return r != null && !r.activityInfo.packageName.equals("android") && r.activityInfo.exported && r.activityInfo.enabled
            && (r.activityInfo.permission == null || r.activityInfo.permission.equals(BLUETOOTH) || granted(c, r.activityInfo.permission)) ? r : null;
    }

    /** Opens the first one that works. False when none does. */
    static boolean open(Activity a, String[] list) {
        for (String what : list) try {
            ResolveInfo r = find(a, what);
            if (r == null) continue;
            if (BLUETOOTH.equals(r.activityInfo.permission) && !granted(a, BLUETOOTH)) { ask(a); return true; }
            // CLEAR_TASK, or Settings would show the page it was left on.
            a.startActivity(intent(what).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TASK));
            return true;
        } catch (Throwable e) {
            Log.w("TVHome", "screen " + what, e);
        }
        return false;
    }

    /**
     * Some TVs only let apps with the Bluetooth permission open that screen. Android asks, and once it is allowed the button works.
     * After two refusals Android no longer asks. Then its page about this app opens, where it can be allowed.
     */
    private static void ask(Activity a) throws Exception {
        SharedPreferences p = a.getSharedPreferences("asked", 0);
        if (p.getBoolean(BLUETOOTH, false) && !(Boolean) Activity.class.getMethod("shouldShowRequestPermissionRationale", String.class).invoke(a, BLUETOOTH)) {
            a.startActivity(new Intent("android.settings.APPLICATION_DETAILS_SETTINGS", Uri.parse("package:" + a.getPackageName())).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
            return;
        }
        p.edit().putBoolean(BLUETOOTH, true).apply();
        Activity.class.getMethod("requestPermissions", String[].class, int.class).invoke(a, new String[] {BLUETOOTH}, 7);
    }

    /**
     * Starts the screensaver. Some TVs (TCL) take the request and do nothing: when Android hasn't said within two seconds that it
     * started, the TV's screensaver page opens instead, on its Start now. That is remembered until the TV's software changes.
     */
    static void saver(final Activity a) {
        final SharedPreferences p = a.getSharedPreferences("asked", 0);
        if (Build.FINGERPRINT.equals(p.getString("deaf", "")) && open(a, SAVER)) { done(a); return; }
        final Context app = a.getApplicationContext();
        final boolean[] began = {false};
        final BroadcastReceiver r = new BroadcastReceiver() {
            @Override public void onReceive(Context c, Intent i) { began[0] = true; }
        };
        app.registerReceiver(r, new IntentFilter("android.intent.action.DREAMING_STARTED"));
        boolean sent = true;
        try {
            a.startActivity(new Intent(Intent.ACTION_MAIN).setClassName("com.android.systemui", "com.android.systemui.Somnambulator").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
        } catch (Throwable e) {
            sent = false;
        }
        new Handler(Looper.getMainLooper()).postDelayed(new Runnable() {
            @Override public void run() {
                app.unregisterReceiver(r);
                // Without focus someone has moved on to something else.
                if (began[0] || a.isFinishing() || !a.hasWindowFocus()) { done(a); return; }
                if (open(a, SAVER)) {
                    p.edit().putString("deaf", Build.FINGERPRINT).apply();
                    done(a);
                } else {
                    Toast.makeText(a, Words.t("This TV doesn’t let Homy TV start the screensaver"), Toast.LENGTH_LONG).show();
                    done(a);
                }
            }
        }, sent ? 2000 : 0);
    }

    private static void done(Activity a) { if (a instanceof Panel) a.finish(); }
}
