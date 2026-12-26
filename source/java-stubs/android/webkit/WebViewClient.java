package android.webkit;
/** Only the parts Panel.java uses, up to Android 8. Only for compiling. */
public class WebViewClient {
    public void onPageFinished(WebView v, String url) { }
    public boolean onRenderProcessGone(WebView v, RenderProcessGoneDetail d) { return false; }
}
