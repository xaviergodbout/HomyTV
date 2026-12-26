package ca.tvhome.launcher;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.PixelCopy;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.WebView;
import android.widget.FrameLayout;
import android.widget.ImageView;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/**
 * After another app was on screen, the web page needs up to a second before it draws again, and the screen was dark until then.
 * So a picture of the page is shown at once, and taken away as soon as the page has drawn. There are two:
 * top, the home screen as Home shows it, and last, the page exactly as it was left, for coming back with Back.
 */
class Cover {
    private static final Handler ui = new Handler(Looper.getMainLooper());
    private static final Bitmap[] kept = new Bitmap[2];
    /** Whether the old time is already taken out of each picture. */
    private static final boolean[] blanked = new boolean[2];
    private static final int TOP = 0, LAST = 1;
    private static Bitmap spare;
    private static ImageView view;
    private static WebView web;
    private static Typeface font;
    private static boolean away, busy, homed;
    private static int turn;
    /** Where the clock is on the window, its letter size and color, the point its digits are centred on (the line they stand on), and how it writes the time. "" when that isn't known. */
    private static Rect clock = new Rect();
    private static float letters, middle, line;
    private static int color = 0xffffffff;
    private static String time = "";
    /** Whether the clock was in sight when the page was left. Other pages cover it. */
    private static boolean seen;
    private static boolean writes;

    /** Puts the page on screen, with room for the picture on top of it. */
    static void set(Main m, WebView w) {
        web = w;
        view = new ImageView(m) {
            @Override protected void onDraw(Canvas c) {
                super.onDraw(c);
                if (writes) write(c);
            }
        };
        view.setScaleType(ImageView.ScaleType.FIT_XY);
        view.setVisibility(View.GONE);
        FrameLayout f = new FrameLayout(m);
        f.addView(w, -1, -1);
        f.addView(view, -1, -1);
        m.setContentView(f);
        Panel.prepare(m);
        if (font == null) try { font = Typeface.createFromAsset(m.getAssets(), "clock.ttf"); } catch (Throwable e) { font = Typeface.DEFAULT; }
    }

    static void left(Main m) {
        hide();
        kept[LAST] = null;
        shoot(m, LAST);
        away = true;
        homed = false;
    }

    /** Home was pressed. Android calls this before back(), and before anything is drawn. */
    static void home() {
        if (!away) return;
        homed = true;
        show(TOP);
    }

    static void back() {
        if (away && !homed) show(LAST);
        away = false;
    }

    private static void show(int which) {
        if (kept[which] == null || view == null) return;
        writes = time.length() > 0 && !clock.isEmpty() && (which == TOP || seen);
        if (writes && !blanked[which]) try { blanked[which] = true; blank(kept[which], (float) kept[which].getWidth() / Math.max(1, web.getWidth())); } catch (Throwable e) { Log.w("TVHome", "cover", e); }
        view.setImageBitmap(kept[which]);
        view.setVisibility(View.VISIBLE);
        final int me = ++turn;
        ui.postDelayed(new Runnable() {
            @Override public void run() { if (me == turn) hide(); }
        }, 4000);
    }

    /** The time is written when the picture is shown, so it is right, and on the screen itself, so it is as sharp as the page's. */
    private static void write(Canvas c) {
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.SUBPIXEL_TEXT_FLAG);
        p.setTypeface(font);
        p.setColor(color);
        p.setTextAlign(Paint.Align.CENTER);
        p.setTextSize(letters);
        // The page's shadow is .5em wide. Android counts that differently.
        p.setShadowLayer(Math.max(.1f, (letters / 4 - .5f) / .57735f), 0, 0, 0xaa000000);
        c.drawText(new SimpleDateFormat(time, Locale.US).format(new Date()), middle, line, p);
    }

    private static void hide() {
        turn++;
        if (view == null || view.getVisibility() == View.GONE) return;
        view.setVisibility(View.GONE);
        view.setImageBitmap(null);
    }

    /** The page is as it should be. Once that is really on screen, the picture goes. */
    static void ready() {
        ui.post(new Runnable() {
            @Override public void run() {
                if (view == null || view.getVisibility() == View.GONE) return;
                final int me = turn;
                web.postVisualStateCallback(me, new WebView.VisualStateCallback() {
                    @Override public void onComplete(long id) {
                        // It is drawn with the next frame, so wait for two.
                        view.postDelayed(new Runnable() {
                            @Override public void run() { if (me == turn) hide(); }
                        }, 40);
                    }
                });
            }
        });
    }

    static void clock(final int x, final int y, final int w, final int h, final float size, final float mid, final float base, final int ink, final String pattern, final boolean inSight) {
        ui.post(new Runnable() {
            @Override public void run() {
                seen = inSight;
                if (w == 0) return;
                clock = new Rect(x, y, x + w, y + h);
                letters = size;
                middle = mid;
                line = base;
                color = ink;
                time = pattern;
            }
        });
    }

    static void shootTop(final Main m) {
        ui.post(new Runnable() {
            @Override public void run() { if (!away) shoot(m, TOP); }
        });
    }

    private static void shoot(Main m, final int which) {
        if (Build.VERSION.SDK_INT < 26 || busy || web == null || web.getWidth() == 0 || (view != null && view.getVisibility() != View.GONE)) return;
        try {
            final int all = web.getWidth(), ww = Math.min(1280, all), hh = ww * web.getHeight() / all;
            final Bitmap b = spare != null && spare.getWidth() == ww && spare.getHeight() == hh ? spare : Bitmap.createBitmap(ww, hh, Bitmap.Config.RGB_565);
            spare = null;
            busy = true;
            PixelCopy.request(m.getWindow(), new Rect(0, 0, all, web.getHeight()), b, new PixelCopy.OnPixelCopyFinishedListener() {
                @Override public void onPixelCopyFinished(int result) {
                    busy = false;
                    if (result != 0 || (which == TOP && away)) return;
                    spare = kept[which];
                    kept[which] = b;
                    blanked[which] = false;
                }
            }, ui);
        } catch (Throwable e) {
            busy = false;
            Log.w("TVHome", "cover", e);
        }
    }

    /** Takes the time out of the clock's bubble. Every line is painted from its colour just left of the digits to its colour just right of them, and it starts and ends gradually, or its edges would show. */
    private static void blank(Bitmap b, float k) {
        float h = clock.height() * k;
        int x0 = Math.round(clock.left * k + h * .22f), x1 = Math.round(clock.right * k - h * .22f), n = x1 - x0;
        int y0 = Math.round(clock.top * k + h * .16f), y1 = Math.round(clock.bottom * k - h * .16f);
        if (n < 4 || x0 < 3 || y0 < 0 || x1 + 3 > b.getWidth() || y1 > b.getHeight()) return;
        int[] row = new int[n * (y1 - y0)];
        for (int y = y0; y < y1; y++) {
            int l = near(b, x0 - 3, y, y0, y1), r = near(b, x1, y, y0, y1);
            int full = Math.max(1, Math.round(h * .14f)), part = Math.min(full, Math.min(y - y0, y1 - 1 - y) + 1);
            for (int i = 0; i < n; i++) {
                int was = b.getPixel(x0 + i, y);
                row[(y - y0) * n + i] = 0xff000000 | mix(was >> 16, mix(l >> 16, r >> 16, i, n), part, full) << 16 | mix(was >> 8, mix(l >> 8, r >> 8, i, n), part, full) << 8 | mix(was, mix(l, r, i, n), part, full);
            }
        }
        b.setPixels(row, 0, n, x0, y0, n, y1 - y0);
    }

    /** The mean colour around a point. A single dot would leave streaks. */
    private static int near(Bitmap b, int x, int y, int y0, int y1) {
        int r = 0, g = 0, u = 0, n = 0;
        for (int j = Math.max(y0, y - 3); j <= Math.min(y1 - 1, y + 3); j++) for (int i = x; i < x + 3; i++, n++) {
            int c = b.getPixel(i, j);
            r += c >> 16 & 255;
            g += c >> 8 & 255;
            u += c & 255;
        }
        return r / n << 16 | g / n << 8 | u / n;
    }

    private static int mix(int a, int b, int i, int n) { return ((a & 255) * (n - i) + (b & 255) * i) / n; }
}
