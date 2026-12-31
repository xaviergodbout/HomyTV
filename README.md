[![x-g logo](https://github.com/user-attachments/assets/747c69e5-1165-48f2-b535-44608a8b7de1)](https://x-g.ca/)

# <img src="./docs/icon.png" alt="" width="48" align="absmiddle"> Homy TV

> A home screen for Android TV and Google TV with your apps, what you're watching on Plex, and suggestions from Plex and Seerr.

[![Download the latest APK](https://img.shields.io/badge/Download-latest_APK-222?style=for-the-badge)](../../releases/latest)

![Homy TV home screen showing a suggested series above a row of apps](./docs/screenshots/home.jpg)

## Your home screen

- Put your apps in your own order. Hold **OK** on an app to move it, hide it, or change its icon, even to a picture from your phone.
- Continue watching from Plex, with a row for each profile you turn on. Choose whether OK opens the title in Plex or plays it where you left off.
- Get suggestions: the biggest releases of the month, movies and shows that are new on your Plex, and picks from Seerr based on what you watch.
- Follow your teams in the NHL, LHJMQ, PWHL, NFL, MLB, NBA and IIHF World Juniors. On game day, the matchup comes first, with the live score once it starts.
- See today's games in their own row, for the leagues or teams you choose.
- Show the weather beside the clock, from [Open-Meteo](https://open-meteo.com).
- Update Homy TV from the TV, by hand or automatically.
- Open your inputs, with your own names for them.
- Use it in English or French.
- Choose the order of the rows, the size of the cards, posters or title cards, and when app labels show.

| | |
| --- | --- |
| ![Continue watching row with posters](./docs/screenshots/continue-watching.jpg) | ![App row with a label under each app](./docs/screenshots/app-labels.jpg) |
| ![Quick settings panel over the home screen](./docs/screenshots/quick-settings.jpg) | ![Launcher settings](./docs/screenshots/launcher-settings.jpg) |

The titles and artwork in these screenshots are made up.

## Game day

![Live game between the Blue Jackets and the Canadiens in the suggestions, with the score, the period and the time left](./docs/screenshots/game-day.jpg)

Choose your teams in Launcher settings, under **Suggestions** > **Sport**. On the day they play, the matchup is the first suggestion. During the game, it shows the score, the period and the time left. The score in this screenshot is made up. Team names and logos belong to their owners, and Homy TV has no connection to the leagues.

## Works with SeerrTV

![Page of a suggested series with the Request and See on Seerr buttons](./docs/screenshots/request.jpg)

Request a suggested movie or series from the home screen. With [SeerrTV](https://github.com/xaviergodbout/SeerrTV) installed, **See on Seerr** opens the title there, and **Back** returns to Homy TV.

## Install

You need a TV or box with Android TV or Google TV (Android 7 or later). Homy TV has been tested on a Hisense TV with Android 12 and a TCL TV with Android 14. Plex and Seerr are optional, and Seerr needs your Plex account.

### On the TV

1. Install **Downloader** from the Play Store on the TV.
2. In the TV's settings, allow Downloader to install unknown apps.
3. In Downloader, enter the address of `HomyTV-1.20.0.apk` from the [latest release](../../releases/latest), then choose **Install**.

You can also send the APK from a phone or computer with **Send Files to TV**, then open it with a file manager on the TV.

### With ADB

Turn on ADB debugging on the TV, then run these commands from the folder with the APK:

```sh
adb connect <TV address>
adb install -r HomyTV-1.20.0.apk
```

Open Homy TV and follow the setup. The last step opens the TV's accessibility settings. Turn on **Homy TV button** there, so that the remote's **Home** button opens Homy TV.

## Update

From version 1.20.0, Homy TV looks for a new [release](../../releases) every six hours. When there is one, it shows in quick settings, at the top of Launcher settings, and in **About Homy TV**. Choose it to update. Your settings are kept.

The first time, the TV asks you to allow Homy TV to install apps. To have new versions installed while you're not on the home screen, turn on **Update automatically** in Launcher settings, under **Updates**. This needs Android 12 or later. Older versions ask you to confirm each update.

A release counts when it is the latest one, its tag is a version number such as `v1.20.0`, and an APK is attached. Android only installs it if it has a higher version code and is signed with the same key.

## Replace Google's home screen

Google's home screen can still show for a moment when you press **Home**. To stop that, turn it off with ADB, in this order:

```sh
adb shell pm disable-user --user 0 com.google.android.tungsten.setupwraith
adb shell pm disable-user --user 0 com.google.android.apps.tv.launcherx
adb shell cmd role add-role-holder --user 0 android.app.role.HOME ca.tvhome.home
```

This also turns off Google's quick settings panel. Homy TV has its own, which opens with the gear button or the remote's **Settings** button. To show notifications in it, run:

```sh
adb shell cmd notification allow_listener ca.tvhome.home/ca.tvhome.launcher.Notes
```

To bring Google's home screen back, run:

```sh
adb shell pm enable --user 0 com.google.android.apps.tv.launcherx
adb shell pm enable --user 0 com.google.android.tungsten.setupwraith
adb shell cmd role add-role-holder --user 0 android.app.role.HOME com.google.android.apps.tv.launcherx
```

## Build

You need JDK 11 or later, Bash, and curl. On Windows, use Git Bash.

```sh
bash build.sh 59 1.20.1
```

The two values are the version code, which must go up with every release, and the version name. The script downloads [Apktool](https://apktool.org) and [uber-apk-signer](https://github.com/patrickfav/uber-apk-signer), then writes `HomyTV-1.20.1.apk`. After a change in `source/java`, run `bash source/java/build.sh` first. It also needs `zip`.

The first build makes a signing key in `signing/`. Git ignores that folder. Android only installs an update signed with the same key as the installed app.

To run the tests, install Node.js, then:

```sh
npm install --no-save playwright jsqr pngjs
npx playwright install chromium
node source/test-panel.js
```

## Credits

The app logos come from [Simple Icons](https://github.com/simple-icons/simple-icons), [SVG Logos](https://github.com/gilbarbara/logos), [Dashboard Icons](https://github.com/homarr-labs/dashboard-icons), and [Custom Brand Icons](https://github.com/elax46/custom-brand-icons), and belong to their owners. The flags come from [flag-icons](https://github.com/lipis/flag-icons). The QR codes are made with [QR Code Generator](https://github.com/kazuhikoarase/qrcode-generator).

This app was generated with [Claude](https://claude.com/claude-code).

This project is not affiliated with Google, Plex, or Seerr.

## License

[The Unlicense](./LICENSE), except for the bundled font, icons, flags, and QR code generator, which keep their own [licenses](./licenses).
