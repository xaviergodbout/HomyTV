package ca.tvhome.launcher;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.MutableContextWrapper;
import android.media.tv.TvContract;
import android.media.tv.TvInputInfo;
import android.media.tv.TvInputManager;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.JavascriptInterface;
import android.webkit.RenderProcessGoneDetail;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.Toast;
import org.json.JSONArray;
import org.json.JSONObject;

/**
 * Quick settings (assets/panel.html), over whatever is on screen. It is a see-through window, so the app below stays visible and
 * comes back when the panel closes. The gear button of the home screen and the remote's Settings button open it.
 */
public class Panel extends Activity {
    private static final Handler ui = new Handler(Looper.getMainLooper());
    private static Panel live;
    /** The page is loaded once and kept, because loading it takes most of a second. Its context is the panel while that is open, and the app otherwise. */
    private static WebView web;
    private static MutableContextWrapper around;
    private static boolean ready;

    /** Opens the panel, or closes it when it is open. */
    static void toggle(Context c) {
        if (live == null) c.startActivity(new Intent(c, Panel.class).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_NO_ANIMATION));
        else if (ready) js("close()");
        else live.finish();
    }

    /** Loads the page once the home screen has had time to settle. */
    static void prepare(Context c) {
        final Context app = c.getApplicationContext();
        ui.postDelayed(new Runnable() {
            @Override public void run() {
                try {
                    load(app);
                } catch (Throwable e) {
                    Log.w("TVHome", "panel", e);
                }
            }
        }, 8000);
    }

    private static void load(Context app) {
        if (web != null) return;
        ready = false;
        around = new MutableContextWrapper(app);
        web = new WebView(around);
        web.setBackgroundColor(0);
        web.getSettings().setJavaScriptEnabled(true);
        web.getSettings().setTextZoom(100);
        web.setWebViewClient(new WebViewClient() {
            @Override public void onPageFinished(WebView v, String url) {
                if (v != web) return;
                ready = true;
                if (live != null) live.enter();
            }

            // Without this Android would close all of Homy TV. The next opening loads the page again.
            @Override public boolean onRenderProcessGone(WebView v, RenderProcessGoneDetail d) {
                if (v == web) {
                    web = null;
                    ready = false;
                    if (live != null) live.finish();
                }
                if (v.getParent() != null) ((ViewGroup) v.getParent()).removeView(v);
                v.destroy();
                return true;
            }
        });
        web.addJavascriptInterface(new Bridge(app), "P");
        web.loadUrl("file:///android_asset/panel.html");
    }

    @Override protected void onCreate(Bundle b) {
        super.onCreate(b);
        overridePendingTransition(0, 0);
        live = this;
        load(getApplicationContext());
        around.setBaseContext(this);
        if (web.getParent() != null) ((ViewGroup) web.getParent()).removeView(web);
        web.setVisibility(View.INVISIBLE);
        setContentView(web);
        if (ready) enter();
    }

    /** The page's last picture is of an earlier time, so it stays invisible until it has drawn anew. */
    private void enter() {
        final WebView w = web;
        final Runnable in = new Runnable() {
            boolean done;

            @Override public void run() {
                if (done || live != Panel.this || w != web) return;
                done = true;
                w.setVisibility(View.VISIBLE);
                w.requestFocus();
                js("enter()");
            }
        };
        js("show()");
        w.postVisualStateCallback(1, new WebView.VisualStateCallback() {
            @Override public void onComplete(long id) { in.run(); }
        });
        ui.postDelayed(in, 700);
    }

    /** Something else covers it, such as a settings screen, the home screen or the screensaver. */
    @Override protected void onStop() {
        super.onStop();
        finish();
    }

    /** From here on the Settings button opens a new panel, even if Android takes a while to remove this one. */
    @Override public void finish() {
        if (live == this) live = null;
        if (web != null && around.getBaseContext() == this) web.setVisibility(View.INVISIBLE);
        super.finish();
        overridePendingTransition(0, 0);
    }

    @Override protected void onDestroy() {
        if (live == this) live = null;
        // A new panel may already have taken the page.
        if (web != null && around.getBaseContext() == this) {
            js("hide()");
            if (web.getParent() != null) ((ViewGroup) web.getParent()).removeView(web);
            around.setBaseContext(getApplicationContext());
        }
        super.onDestroy();
    }

    static boolean open() { return live != null; }

    private static void js(String s) { if (web != null) web.evaluateJavascript(s, null); }

    @Override public boolean dispatchKeyEvent(KeyEvent e) {
        String k;
        switch (e.getKeyCode()) {
            case KeyEvent.KEYCODE_DPAD_LEFT: k = "ArrowLeft"; break;
            case KeyEvent.KEYCODE_DPAD_RIGHT: k = "ArrowRight"; break;
            case KeyEvent.KEYCODE_DPAD_UP: k = "ArrowUp"; break;
            case KeyEvent.KEYCODE_DPAD_DOWN: k = "ArrowDown"; break;
            case KeyEvent.KEYCODE_DPAD_CENTER: case KeyEvent.KEYCODE_ENTER: case KeyEvent.KEYCODE_NUMPAD_ENTER: case KeyEvent.KEYCODE_BUTTON_A: k = "OK"; break;
            case KeyEvent.KEYCODE_BACK: case KeyEvent.KEYCODE_ESCAPE: case KeyEvent.KEYCODE_BUTTON_B: k = "Back"; break;
            default: return super.dispatchKeyEvent(e);
        }
        boolean arrow = k.startsWith("Arrow");
        if (e.getAction() == KeyEvent.ACTION_DOWN && (arrow || e.getRepeatCount() == 0)) js("press('" + k + "')");
        return true;
    }

    /** What the page can ask for. It outlives each panel, so actions go to the one that is open, if any. */
    static class Bridge {
        private final Context app;

        Bridge(Context c) { app = c; }

        /** The launcher's own settings, for the names and hidden inputs. */
        @JavascriptInterface public String saved() { return app.getSharedPreferences("home", 0).getString("state", "{}"); }

        @JavascriptInterface public String network() { return Panel.network(app); }

        @JavascriptInterface public String notes() { return Notes.list(app); }

        @JavascriptInterface public String inputs() {
            JSONArray a = new JSONArray();
            try {
                TvInputManager m = (TvInputManager) app.getSystemService("tv_input");
                if (m != null) for (TvInputInfo i : m.getTvInputList())
                    if (i.isPassthroughInput() && i.getParentId() == null)
                        a.put(new JSONObject().put("id", i.getId()).put("label", String.valueOf(i.loadLabel(app))).put("state", m.getInputState(i.getId())));
            } catch (Throwable e) {
                Log.w("TVHome", "inputs", e);
            }
            return a.toString();
        }

        @JavascriptInterface public void input(final String id) {
            run(new Do() {
                @Override public void with(Panel p) { p.startActivity(new Intent(Intent.ACTION_VIEW, TvContract.buildChannelUriForPassthroughInput(id)).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)); p.finish(); }
            });
        }

        @JavascriptInterface public void open(final String what) {
            run(new Do() {
                @Override public void with(Panel p) {
                    if (!Screens.open(p, Screens.named(what))) p.say("This TV can’t open that screen");
                }
            });
        }

        @JavascriptInterface public void screensaver() {
            run(new Do() {
                @Override public void with(Panel p) { Screens.saver(p); }
            });
        }

        @JavascriptInterface public void note(final String key) {
            run(new Do() {
                @Override public void with(Panel p) { if (Notes.open(p, key)) p.finish(); }
            });
        }

        @JavascriptInterface public String update() { return Update.state(app); }

        @JavascriptInterface public void updateStart() { Update.start(app, true); }

        @JavascriptInterface public void clear(String key) { Notes.clear(); }

        @JavascriptInterface public void toast(final String t) {
            run(new Do() {
                @Override public void with(Panel p) { p.say(t); }
            });
        }

        @JavascriptInterface public void close() {
            run(new Do() {
                @Override public void with(Panel p) { p.finish(); }
            });
        }
    }

    interface Do { void with(Panel p); }

    private static void run(final Do d) {
        ui.post(new Runnable() {
            @Override public void run() {
                Panel p = live;
                if (p == null) return;
                try {
                    d.with(p);
                } catch (Throwable e) {
                    Log.w("TVHome", "panel", e);
                    p.say("That didn’t work on this TV");
                }
            }
        });
    }

    private void say(String t) { Toast.makeText(this, Words.t(t), Toast.LENGTH_LONG).show(); }

    /** "wifi", "cable", "other", or "" when the TV is offline. Android names the one in use, so a cable wins over Wi-Fi. */
    static String network(Context c) {
        NetworkInfo n = ((ConnectivityManager) c.getSystemService("connectivity")).getActiveNetworkInfo();
        return n == null || !n.isConnected() ? "" : n.getType() == ConnectivityManager.TYPE_WIFI ? "wifi" : n.getType() == ConnectivityManager.TYPE_ETHERNET ? "cable" : "other";
    }
}
