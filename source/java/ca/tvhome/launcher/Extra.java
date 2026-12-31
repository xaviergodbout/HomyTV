package ca.tvhome.launcher;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.ColorDrawable;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
import android.webkit.JavascriptInterface;
import android.widget.Toast;
import java.io.*;
import java.net.*;
import java.security.SecureRandom;
import java.util.Collections;

/**
 * "Extra" in home.html: your own app icons, opening a page inside another app, and what quick settings needs.
 *
 * A picture comes from a phone on the same network. The TV serves one small page for it, only while the QR code is on
 * screen, at an address that has a new secret part every time.
 */
public class Extra {
    private static final int W = 640, H = 360, MAX = 8 * 1024 * 1024;
    private final Main main;
    private ServerSocket server;
    private String key = "", label = "";
    private int wrong;

    Extra(Main m) {
        main = m;
        Update.begin(m);
    }

    private File dir() {
        File f = main.getExternalFilesDir("icons");
        if (f == null) f = new File(main.getFilesDir(), "icons");
        f.mkdirs();
        return f;
    }

    /** File names come from the page's saved settings, so only plain names are accepted. */
    private File icon(String name) {
        return name != null && name.matches("[A-Za-z0-9._-]{1,120}") && !name.startsWith(".") ? new File(dir(), name) : null;
    }

    @JavascriptInterface public String iconDir() { return Uri.fromFile(dir()).toString() + "/"; }

    @JavascriptInterface public void iconDrop(String name) {
        File f = icon(name);
        if (f != null) f.delete();
    }

    /** Keeps a copy of an installed app's picture, so it stays if that app is removed. Returns the new file's name, or "". */
    @JavascriptInterface public String iconCopy(String url) {
        try {
            File from = new File(Uri.parse(url).getPath()).getCanonicalFile(), art = new File(main.getCacheDir(), "art").getCanonicalFile();
            if (!art.equals(from.getParentFile())) return "";
            String name = "app-" + System.currentTimeMillis() + ".png";
            InputStream in = new FileInputStream(from);
            OutputStream out = new FileOutputStream(new File(dir(), name));
            byte[] b = new byte[16384];
            for (int n; (n = in.read(b)) > 0;) out.write(b, 0, n);
            in.close();
            out.close();
            return name;
        } catch (Throwable e) {
            Log.w("TVHome", "icon copy", e);
            return "";
        }
    }

    /** Opens a link in one given app. Returns false when that app is missing or can't open it. */
    @JavascriptInterface public boolean open(String app, String url) {
        try {
            main.startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(url)).setPackage(app).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
            return true;
        } catch (Throwable e) {
            Log.w("TVHome", "open " + app, e);
            return false;
        }
    }

    /** The language chosen in Launcher settings. */
    @JavascriptInterface public void language(String code) { Words.fr = "fr".equals(code); }

    /* ---- quick settings ---- */

    /** False once Google's home app is switched off. Its quick settings panel goes with it. */
    @JavascriptInterface public boolean googleHome() { return Keys.googleHome(main); }

    @JavascriptInterface public void panel() {
        main.runOnUiThread(new Runnable() {
            @Override public void run() { Panel.toggle(main); }
        });
    }

    @JavascriptInterface public void screensaver() {
        main.runOnUiThread(new Runnable() {
            @Override public void run() { Screens.saver(main); }
        });
    }

    /** The page is on screen, so the start picture behind it can go. */
    @JavascriptInterface public void up() {
        main.runOnUiThread(new Runnable() {
            @Override public void run() { main.getWindow().setBackgroundDrawable(new ColorDrawable(0xff07080c)); }
        });
    }

    /** See Cover. */
    @JavascriptInterface public void shoot() { Cover.shootTop(main); }

    @JavascriptInterface public void clockAt(int x, int y, int w, int h, float size, float middle, float line, int color, String pattern, boolean seen) { Cover.clock(x, y, w, h, size, middle, line, color, pattern, seen); }

    @JavascriptInterface public void ready() { Cover.ready(); }

    /* ---- updates, see Update ---- */

    @JavascriptInterface public String update() { return Update.state(main); }

    @JavascriptInterface public void updateCheck() { Update.check(main.getApplicationContext()); }

    @JavascriptInterface public void updateStart() { Update.start(main, true); }

    /** For automatic updates Android has to allow Homy TV to install apps. False when that screen had to be opened. */
    @JavascriptInterface public boolean updateAllow() { return Update.allowed(main) || !Update.ask(main); }

    /* ---- your own icons ---- */

    /** Starts the phone page. Returns its address, or "" when the TV isn't on a home network. */
    @JavascriptInterface public synchronized String iconPage(String appLabel) {
        iconPageEnd();
        try {
            InetAddress ip = address();
            if (ip == null) return "";
            String abc = "abcdefghjkmnpqrstuvwxyz23456789";
            SecureRandom r = new SecureRandom();
            StringBuilder k = new StringBuilder();
            for (int i = 0; i < 8; i++) k.append(abc.charAt(r.nextInt(abc.length())));
            key = k.toString();
            label = appLabel;
            wrong = 0;
            final ServerSocket s = new ServerSocket(0, 8, ip);
            server = s;
            new Thread("icons") {
                @Override public void run() {
                    while (!s.isClosed()) try {
                        final Socket c = s.accept();
                        new Thread("icons-1") {
                            @Override public void run() { serve(s, c); }
                        }.start();
                    } catch (Throwable e) {
                        if (!s.isClosed()) Log.w("TVHome", "icons", e);
                    }
                }
            }.start();
            return "http://" + ip.getHostAddress() + ":" + s.getLocalPort() + "/" + key;
        } catch (Throwable e) {
            Log.w("TVHome", "icons", e);
            return "";
        }
    }

    @JavascriptInterface public synchronized void iconPageEnd() {
        if (server != null) try { server.close(); } catch (IOException e) { /* already closed */ }
        server = null;
    }

    private static InetAddress address() throws SocketException {
        InetAddress best = null;
        for (NetworkInterface n : Collections.list(NetworkInterface.getNetworkInterfaces())) {
            if (!n.isUp() || n.isLoopback() || n.isPointToPoint()) continue;
            for (InetAddress a : Collections.list(n.getInetAddresses()))
                if (a instanceof Inet4Address && a.isSiteLocalAddress() && (best == null || n.getName().matches("(eth|wlan).*"))) best = a;
        }
        return best;
    }

    private void serve(ServerSocket s, Socket c) {
        try {
            c.setSoTimeout(15000);
            InputStream in = new BufferedInputStream(c.getInputStream());
            String[] q = line(in).split(" ");
            int size = 0;
            for (String h; (h = line(in)).length() > 0;)
                if (h.toLowerCase().startsWith("content-length:")) size = Integer.parseInt(h.substring(15).trim());
            if (q.length < 2 || !q[1].equals("/" + key) || s.isClosed()) {
                // The browser asks for /favicon.ico by itself. Anything else that keeps guessing closes the page.
                if (q.length > 1 && !q[1].equals("/favicon.ico") && ++wrong > 30) s.close();
                send(c, "404 Not Found", "text/plain", "Not found".getBytes("UTF-8"));
            } else if (q[0].equals("GET")) {
                send(c, "200 OK", "text/html; charset=utf-8", page().getBytes("UTF-8"));
            } else if (q[0].equals("POST")) {
                String name = size > 0 && size <= MAX ? save(in, size) : "";
                send(c, name.length() > 0 ? "200 OK" : "400 Bad Request", "text/plain", (name.length() > 0 ? "ok" : "bad picture").getBytes("UTF-8"));
                if (name.length() > 0) {
                    s.close();
                    Main.access$000(main, "onIcon('" + name + "')");
                }
            } else send(c, "405 Method Not Allowed", "text/plain", new byte[0]);
        } catch (Throwable e) {
            Log.w("TVHome", "icons", e);
        } finally {
            try { c.close(); } catch (IOException e) { /* gone */ }
        }
    }

    private String save(InputStream in, int size) throws IOException {
        byte[] b = new byte[size];
        new DataInputStream(in).readFully(b);
        BitmapFactory.Options o = new BitmapFactory.Options();
        o.inJustDecodeBounds = true;
        BitmapFactory.decodeByteArray(b, 0, size, o);
        if (o.outWidth < 1 || o.outHeight < 1 || o.outWidth > 4000 || o.outHeight > 4000) return "";
        Bitmap p = BitmapFactory.decodeByteArray(b, 0, size);
        if (p == null) return "";
        if (p.getWidth() != W || p.getHeight() != H) p = Bitmap.createScaledBitmap(p, W, H, true);
        String name = "own-" + System.currentTimeMillis() + ".png";
        OutputStream out = new FileOutputStream(new File(dir(), name));
        p.compress(Bitmap.CompressFormat.PNG, 100, out);
        out.close();
        return name;
    }

    private String page() throws IOException {
        InputStream in = main.getAssets().open("send.html");
        ByteArrayOutputStream o = new ByteArrayOutputStream();
        byte[] b = new byte[8192];
        for (int n; (n = in.read(b)) > 0;) o.write(b, 0, n);
        in.close();
        return o.toString("UTF-8").replace("{{app}}", label.replace("&", "&amp;").replace("<", "&lt;"));
    }

    private static String line(InputStream in) throws IOException {
        StringBuilder s = new StringBuilder();
        for (int c; (c = in.read()) >= 0 && c != '\n';) if (c != '\r') { if (s.length() > 8000) throw new IOException("long line"); s.append((char) c); }
        return s.toString();
    }

    private static void send(Socket c, String status, String type, byte[] body) throws IOException {
        OutputStream o = c.getOutputStream();
        o.write(("HTTP/1.1 " + status + "\r\nContent-Type: " + type + "\r\nContent-Length: " + body.length
            + "\r\nCache-Control: no-store\r\nReferrer-Policy: no-referrer\r\nConnection: close\r\n\r\n").getBytes("UTF-8"));
        o.write(body);
        o.flush();
    }
}
