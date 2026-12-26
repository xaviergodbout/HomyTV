package android.view;
import android.graphics.*;
import android.os.Handler;
/** Android 8. Only for compiling. */
public class PixelCopy {
    public interface OnPixelCopyFinishedListener { void onPixelCopyFinished(int result); }
    public static void request(Window w, Rect r, Bitmap b, OnPixelCopyFinishedListener l, Handler h) {}
}
