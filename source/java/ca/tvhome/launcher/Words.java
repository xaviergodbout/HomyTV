package ca.tvhome.launcher;

/** The few messages that Android shows itself, in the language chosen in Launcher settings. The rest is in assets/lang.js. */
final class Words {
    static volatile boolean fr;

    private static final String[] FR = {
        "That app can't be opened", "Impossible d’ouvrir cette application",
        "The Plex app isn't installed", "L’application Plex n’est pas installée",
        "Plex can't be opened", "Impossible d’ouvrir Plex",
        "This TV doesn't let the launcher switch inputs", "Ce téléviseur ne permet pas au lanceur de changer d’entrée",
        "This TV doesn't let the launcher start the screensaver", "Ce téléviseur ne permet pas au lanceur de démarrer l’écran de veille",
        "This TV doesn’t let Homy TV start the screensaver", "Ce téléviseur ne permet pas à Homy TV de démarrer l’écran de veille",
        "TV settings can't be opened", "Impossible d’ouvrir les paramètres du téléviseur",
        "App info can't be opened", "Impossible d’ouvrir les infos de l’application",
        "This TV can’t open that screen", "Ce téléviseur ne peut pas ouvrir cet écran",
        "That didn’t work on this TV", "Cela n’a pas fonctionné sur ce téléviseur",
        "Turn on Homy TV here, so it can update itself", "Activez Homy TV ici pour qu’il puisse se mettre à jour",
        "Homy TV is up to date", "Homy TV est à jour",
        "Cancel", "Annuler"
    };

    static String t(String s) {
        if (fr) for (int i = 0; i < FR.length; i += 2) if (FR[i].equals(s)) return FR[i + 1];
        return s;
    }
}
