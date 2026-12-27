# KexaSim 0.2.1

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
