package android.content.pm;
/** Only the part Update.java uses, from Android 5 (setRequireUserAction: Android 12). Only for compiling. */
public class PackageInstaller {
    public int createSession(SessionParams p) throws java.io.IOException { return 0; }
    public Session openSession(int id) throws java.io.IOException { return null; }
    public void abandonSession(int id) {}
    public java.util.List<SessionInfo> getMySessions() { return null; }
    public static class SessionInfo { public int getSessionId() { return 0; } }
    public static class SessionParams {
        public SessionParams(int mode) {}
        public void setAppPackageName(String p) {}
        public void setSize(long n) {}
        public void setRequireUserAction(int n) {}
    }
    public static class Session implements java.io.Closeable {
        public java.io.OutputStream openWrite(String name, long at, long size) throws java.io.IOException { return null; }
        public void fsync(java.io.OutputStream o) throws java.io.IOException {}
        public void commit(android.content.IntentSender s) {}
        public void close() {}
    }
}
