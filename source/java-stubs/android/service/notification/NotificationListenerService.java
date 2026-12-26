package android.service.notification;
/** Only the parts Notes.java uses. Only for compiling. */
public abstract class NotificationListenerService extends android.app.Service {
    public android.os.IBinder onBind(android.content.Intent i) { return null; }
    public void onListenerConnected() {}
    public void onListenerDisconnected() {}
    public void onNotificationPosted(StatusBarNotification n) {}
    public void onNotificationRemoved(StatusBarNotification n) {}
    public StatusBarNotification[] getActiveNotifications() { return null; }
    public final void cancelNotification(String key) {}
    public final void cancelAllNotifications() {}
}
