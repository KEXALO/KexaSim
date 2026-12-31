# KexaSim 0.3.0

New in 0.3.0:

- **A new window.** Projects comes first: open the folder of an app you are building, see whether it is built, run it, and copy a
  ready message for your own AI to build, change or test it. Apps keeps the APKs you added, each with its own data and backups. Devices
  has your phones and sets.
- **Phones that float.** A phone can leave the window and stay on your desktop as just a phone, then go back.
  Phones your AI opens look the same.
- **Split apps.** KexaSim opens simple `.xapk`, `.apks` and `.apkm` files and folders of APK parts: File menu, Open Temporary Split App…,
  or from your AI and `kexasim test`. They run offline and keep nothing. Files with OBB data or missing parts are refused.
- **Uninstall.** `kexasim uninstall` now shows what it will remove and asks first. App data and backups are kept unless you choose to delete them. Setup has the same under Manage Installation. The old `--remove-devices` option also removed recordings, so it is retired and changes nothing.

- **Faster startup and taps.** The installer prepares a startup cache in `~/Library/Caches/macdroid`.
  Allow 1.5 GB free during installation. The installed files take about 570 MiB and the startup cache adds about 93 MiB. The disk image is about 311 MB and the ZIP is about 338 MB.
- **Updates.** KexaSim looks for a new version once a day and says so once. `kexasim update` or Check for Updates… installs it: a
  broken download goes on where it stopped, only files signed by KexaSim's owner are opened, and the old version comes back
  if the new one does not work. Nothing is ever installed by itself. `kexasim update --auto off` stops the looking.
- **Fewer builds.** `kexasim ready` tells you or your AI whether an app must be built again, only reloaded, or can be used as it is,
  also in a new chat.
- **Fixed: blank OpenGL views.** An app with two `GLSurfaceView`s, or that draws from two threads, stayed blank or got black pixels
  about every second time in 0.2.0 and 0.2.1.
- **Fixed: the Mac keyboard.** Keys typed into a phone's text field did not arrive. Now they do, also delete, enter and the arrow keys.
- Flutter debug apps no longer open a debugging service or show its address in logs. Version 0.2.1 did.
- **One name.** The command is `kexasim`. `macdroid` still works. `kexasim connect` shows an AI tool that has both.

### Performance measurements

On one M1 Mac with 16 GB of memory, we alternated the two installed versions three times per app.
These are median seconds from starting a headless agent to its first screen with the startup cache ready.

| Test app | 0.2.1 | 0.3.0 |
|---|---:|---:|
| Android Views | 4.22 | 2.32 |
| Compose | 4.64 | 2.44 |
| Expo | 6.01 | 4.18 |
| Flutter release | 4.98 | 3.52 |

Median tap response fell from 0.89 to 0.33 seconds in Views, 0.50 to 0.23 in Compose and 0.51 to 0.28 in Flutter.
We did not time taps in Expo. These small tests exclude installation, cache preparation and window rendering.
Results depend on your app and Mac.

### Earlier versions

New in 0.2.1: KexaSim is signed and checked by Apple, so it opens without a trip to System Settings.

New in 0.2.0: KexaSim is a Mac app with its own icon, in a disk image. Its first window installs it and connects the AI tools on your
Mac; `kexasim connect` does the same in Terminal.

A newer engine, based on apksim 0.108.0: Back works as on Android 16, background timers and alarms keep better time,
animations run on every thread that asks for frames, pages support more of what androidx.webkit offers, native code gets
more of Android's network calls, and an app's own accessibility service can be switched on.

For Apple Silicon Macs with macOS 14.4 or later. Run an Android app without an emulator:

- in a window with up to four phones at once, saved phones and sets, and the usual controls;
- from test flows in YAML, which you can also record in the window;
- from an AI agent, over MCP or the command line, which also reads the app's log and API calls;
- with faked API answers, slow connections and airplane mode, so error screens can be tested without a server.

Apps reach the internet only when you switch it on.

## Does not work yet
- Web pages inside apps (WebView) are shown by the Mac's WebKit, not Chrome. Sound that a page plays
  itself is not heard.
- The microphone, the cameras and speech recognition get what a test chooses (a sound file, a picture, a text), never this
  Mac's own. Text-to-speech runs but is not heard. There is no flash, and no camera for native C/C++ code.
- Google maps, location, sign-in and push messages are simulated, with a simple offline map and a made-up account. Other Google services are missing.
- Browsers with their own engine, such as Firefox, open but their pages stay blank. Terminal apps that run Linux programs do
  not work. Contacts and calendar entries belong to one app and are not shared with another.
- Native (C/C++) code beyond common Java, Kotlin, Flutter and React Native or Expo apps often fails.
- No automatic hyphenation for Latvian, Armenian, Russian, Swedish and Hungarian text.
- Tools that read other windows cannot read the KexaSim window; VoiceOver is not tested.
- Tested on macOS 27 only so far; built for 14.4 and later.
- Intel Macs, Windows and Linux are not supported.
