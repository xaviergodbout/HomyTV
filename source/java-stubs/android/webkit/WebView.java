package android.webkit;
/** Only the parts Cover.java and Panel.java use, with some from after Android 4. Only for compiling. */
public class WebView extends android.view.View {
    public WebView(android.content.Context c) { super(c); }
    public abstract static class VisualStateCallback { public abstract void onComplete(long id); }
    public void evaluateJavascript(String js, ValueCallback<String> c) {}
    public void postVisualStateCallback(long id, VisualStateCallback c) {}
    public WebSettings getSettings() { return null; }
    public void setWebViewClient(WebViewClient c) {}
    public void addJavascriptInterface(Object o, String name) {}
    public void loadUrl(String url) {}
    public void destroy() {}
}
