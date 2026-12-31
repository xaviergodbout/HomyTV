package ca.tvhome.launcher;

import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.AccessibilityServiceInfo;
import android.content.Context;
import android.util.Log;
import android.view.KeyEvent;

/**
 * The remote's Settings button. Android only lets it open the panel of Google's home app, so with that app off it does nothing.
 * Then it opens or closes Homy TV's quick settings, over whatever is on screen.
 */
class Keys {
    /** Called when Android starts the Homy TV button. While Google's home app is on, Android sends no keys here. */
    static void start(AccessibilityService s) {
        try {
            Update.begin(s);
            AccessibilityServiceInfo i = s.getServiceInfo();
            if (i == null || googleHome(s)) return;
            i.flags |= 32; // FLAG_REQUEST_FILTER_KEY_EVENTS
            s.setServiceInfo(i);
        } catch (Throwable e) {
            Log.w("TVHome", "keys", e);
        }
    }

    /** True keeps the press from everyone else. Any other button is passed on right away. */
    static boolean key(AccessibilityService s, KeyEvent e) {
        if (!settings(e) || googleHome(s)) return false;
        if (e.getAction() == KeyEvent.ACTION_DOWN && e.getRepeatCount() == 0) try {
            Panel.toggle(s);
        } catch (Throwable x) {
            Log.w("TVHome", "keys", x);
        }
        return true;
    }

    /** The TCL remote's Settings button is Android's Notification key. Some remotes send the button without Android knowing its name. 171 and 579 are Linux's numbers for it. */
    private static boolean settings(KeyEvent e) {
        int k = e.getKeyCode(), c = e.getScanCode();
        return k == KeyEvent.KEYCODE_SETTINGS || k == KeyEvent.KEYCODE_NOTIFICATION || k == KeyEvent.KEYCODE_UNKNOWN && (c == 171 || c == 579);
    }

    static boolean googleHome(Context c) {
        for (String p : new String[] {"com.google.android.apps.tv.launcherx", "com.google.android.tvlauncher"}) try {
            if (c.getPackageManager().getApplicationInfo(p, 0).enabled) return true;
        } catch (Throwable e) { /* not on this TV */ }
        return false;
    }
}
