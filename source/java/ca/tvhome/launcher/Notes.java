package ca.tvhome.launcher;

import android.app.Activity;
import android.app.Notification;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Bundle;
import android.provider.Settings;
import android.service.notification.NotificationListenerService;
import android.service.notification.StatusBarNotification;
import android.util.Base64;
import android.util.Log;
import java.io.ByteArrayOutputStream;
import java.util.HashMap;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/**
 * The notifications in the quick settings panel. Android only runs this once Homy TV has been given access to notifications.
 * They are read when the panel asks for them, and never saved or sent anywhere.
 */
public class Notes extends NotificationListenerService {
    private static Notes live;
    private static final Map<String, String> icons = new HashMap<String, String>();

    @Override public void onListenerConnected() { live = this; }

    @Override public void onListenerDisconnected() { live = null; }

    @Override public void onDestroy() {
        live = null;
        super.onDestroy();
    }

    @Override public void onNotificationPosted(StatusBarNotification n) {}

    @Override public void onNotificationRemoved(StatusBarNotification n) { synchronized (icons) { icons.remove(n.getKey()); } }

    static String list(Context c) {
        JSONObject o = new JSONObject();
        JSONArray a = new JSONArray();
        Notes s = live;
        try {
            o.put("dev", Settings.Global.getInt(c.getContentResolver(), "development_settings_enabled", 0) == 1);
            o.put("on", s != null);
            if (s != null) for (StatusBarNotification n : s.getActiveNotifications()) {
                // Those that can't be cleared only say that some app is running.
                if (!n.isClearable() || (n.getNotification().flags & 0x200 /* FLAG_GROUP_SUMMARY */) != 0) continue;
                Bundle x = (Bundle) Notification.class.getField("extras").get(n.getNotification());
                String title = text(x, "android.title"), body = text(x, "android.text");
                if (title.length() + body.length() == 0) continue;
                a.put(new JSONObject().put("key", n.getKey()).put("app", app(c, n.getPackageName())).put("title", title).put("text", body).put("icon", icon(c, n)));
            }
            o.put("list", a);
        } catch (Throwable e) {
            Log.w("TVHome", "notes", e);
            try { o.put("list", new JSONArray()); } catch (Throwable x) { /* can't happen */ }
        }
        return o.toString();
    }

    private static String text(Bundle b, String k) {
        CharSequence t = b.getCharSequence(k);
        return t == null ? "" : t.toString().trim();
    }

    private static String app(Context c, String p) {
        try {
            PackageManager m = c.getPackageManager();
            return m.getApplicationLabel(m.getApplicationInfo(p, 0)).toString();
        } catch (Throwable e) {
            return "Notification";
        }
    }

    /** The small icon as a picture the page can show, or "". */
    private static String icon(Context c, StatusBarNotification n) {
        synchronized (icons) {
            String had = icons.get(n.getKey());
            if (had != null) return had;
            String s = "";
            try {
                Object i = Notification.class.getMethod("getSmallIcon").invoke(n.getNotification());
                Drawable d = (Drawable) i.getClass().getMethod("loadDrawable", Context.class).invoke(i, c);
                Bitmap b = Bitmap.createBitmap(64, 64, Bitmap.Config.ARGB_8888);
                d.setBounds(0, 0, 64, 64);
                d.setColorFilter(0xffffffff, android.graphics.PorterDuff.Mode.SRC_IN);
                d.draw(new Canvas(b));
                ByteArrayOutputStream o = new ByteArrayOutputStream();
                b.compress(Bitmap.CompressFormat.PNG, 100, o);
                s = "data:image/png;base64," + Base64.encodeToString(o.toByteArray(), Base64.NO_WRAP);
            } catch (Throwable e) { /* a bell is shown instead */ }
            icons.put(n.getKey(), s);
            return s;
        }
    }

    /** Does what a click on the notification does. False when it does nothing. */
    static boolean open(Activity a, String key) {
        Notes s = live;
        try {
            if (s != null) for (StatusBarNotification n : s.getActiveNotifications()) {
                if (!n.getKey().equals(key)) continue;
                PendingIntent p = n.getNotification().contentIntent;
                if (p == null) return false;
                if (Build.VERSION.SDK_INT >= 34) {
                    // From Android 14, whoever sends it has to say that it may open a screen.
                    Class<?> k = Class.forName("android.app.ActivityOptions");
                    Object o = k.getMethod("makeBasic").invoke(null);
                    k.getMethod("setPendingIntentBackgroundActivityStartMode", int.class).invoke(o, 1);
                    PendingIntent.class.getMethod("send", Context.class, int.class, Intent.class, PendingIntent.OnFinished.class, android.os.Handler.class, String.class, Bundle.class)
                        .invoke(p, a, 0, null, null, null, null, k.getMethod("toBundle").invoke(o));
                } else p.send();
                if ((n.getNotification().flags & Notification.FLAG_AUTO_CANCEL) != 0) s.cancelNotification(key);
                return true;
            }
        } catch (Throwable e) {
            Log.w("TVHome", "note", e);
        }
        return false;
    }

    static void clear() {
        Notes s = live;
        if (s != null) s.cancelAllNotifications();
    }
}
