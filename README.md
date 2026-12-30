<img src="icon.png" width="96" alt="KexaSim icon">

# KexaSim: run Android apps on your Mac without an emulator

KexaSim is a free Mac app that opens an Android app (an APK file) in seconds, so you can test it by hand, with YAML flows, or with AI agents like Claude Code, Codex and Cursor.

![An APK opens in a phone window on a Mac and is used by hand, then a recorded test replays on three phones at once](media/demo.gif)

<sub>Our own demo app with made-up data. KexaSim 0.3.0 on an M1 MacBook Pro, at real speed, with one cut.</sub>

**Install** (Apple Silicon, macOS 14.4 or later):

```sh
curl -fsSL https://raw.githubusercontent.com/KEXALO/KexaSim/main/install.sh | sh
```

**Use an app yourself:**

```sh
kexasim open my-app.apk
```

**Let your AI agent use it:** connect it once, restart it, then ask *"Open my app in KexaSim, sign up with made-up data and tell me what breaks."*

```sh
kexasim connect claude --apps ~/my-apks    # or codex, cursor, vscode, gemini, ..., all
```

[Website](https://kexalo.com/products/kexasim) · [Download the app](https://kexalo.com/products/kexasim/download) · [Guide](GUIDE.md) · [What does not work yet](#limits)

## An Android emulator alternative for everyday checks

An emulator starts a whole virtual phone. KexaSim runs only your app.

| | KexaSim | Android emulator |
|---|---|---|
| App on screen, from fully closed | **About 5 s** | About 20 s, or about 1 s if it is already running |
| Memory while an AI tests one app | **About 0.6 GB** | About 4 GB |
| Disk | **0.6 GB** | 3.5 GB |
| Needs the Android SDK | **No** | Yes |
| Runs any Android app | No, many but not all | **Almost all** |
| Google Play services | Simulated, some missing | **Yes**, on Google images |
| Intel Macs, Windows, Linux | No | **Yes** |

<sub>How we measured: December 2026, one M1 Mac with 16 GB, our own small demo app, a 0.3.0 test build with its window open against an Android 16 emulator (Pixel 8, 4 GB) with its window open. Your numbers will differ.</sub>

Use KexaSim while you build. Before a release, check on a real phone or an emulator, above all for looks, speed and Google services.

## How fast is 0.3.0?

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

## Limits

KexaSim is not a full Android phone, and **some apps will not run**. The main limits:

- Android apps only, not iOS. Apple Silicon Macs only.
- Google maps, location, sign-in and push messages are simulated. Other Google services are missing.
- Web pages inside apps are shown by the Mac's WebKit, not Chrome.
- KexaSim is for testing apps, not for playing. Most big games will not run, nor will many apps with copy protection.
- Apps with a lot of their own native (C/C++) code often fail.
- Tested on macOS 27 only so far; built for 14.4 and later.

[RELEASE_NOTES.md](RELEASE_NOTES.md#does-not-work-yet) has the full list. If your app does not open, [tell us](https://github.com/KEXALO/KexaSim/issues/new/choose).

## What you can do

- **Open the project you are building:** KexaSim shows whether it is built, runs it, and writes a message for your own AI to change or test it.
- **Float a phone** on your desktop, without a window around it.
- **See it on several phones:** up to four side by side, each with its own size, language, text size and dark mode.
- **Record a test** by using the app, and replay it on one phone or all of them.
- **Run YAML flows** in the style of [Maestro](https://maestro.dev), with JSON and JUnit reports.
- **Cause the hard cases:** server errors and slow answers without a server, no internet, refused permissions, Android closing the app.
- **Feed the app** a camera picture, a location, a contact, a file or spoken words.
- **Look inside:** the app's log, errors and API calls.

It is made for Kotlin, Java, Flutter, React Native and Expo apps. Open only apps you trust.

**Private by default.** Apps have no internet until you allow it, and never get your Mac's microphone, camera or files. KexaSim itself looks at GitHub once a day for a new version and sends nothing about you or your apps; `kexasim update --auto off` stops that.

## Install

Allow 1.5 GB free during installation. The installed files take about 570 MiB and the startup cache adds about 93 MiB. The disk image is about 313 MB and the ZIP is about 338 MB. You do not need the Android SDK, Xcode, Java or Python.

The command above downloads KexaSim, compares its checksum, and installs it in your home folder, without `sudo`. [Read the script](install.sh) first if you like. If your shell does not find `kexasim`, the last lines of the install say what to add to `~/.zshrc`. If the download breaks off, run the command again: it goes on where it stopped. `kexasim update` installs newer versions. `kexasim uninstall` removes KexaSim: it shows what goes, asks first, and keeps your data unless you choose otherwise.

Prefer an app? [Download the `.dmg`](https://github.com/KEXALO/KexaSim/releases/latest), drag KexaSim to Applications and open it. It is signed and checked by Apple.

## Run a test flow

```yaml
appId: com.example.app
---
- launchApp
- tapOn: "Add"
- assertVisible: "Count 1"
```

```sh
kexasim test my-flow.yaml --trusted-apk my-app.apk
```

## Use it from an AI agent (MCP server)

Give your agent this repository's link and say "install KexaSim and test my app". It finds what to do in [AGENTS.md](AGENTS.md).

Or connect it yourself. The agent may open only the APKs in the folder after `--apps`:

```sh
kexasim connect                          # the AI tools found on this Mac
kexasim connect all --apps ~/my-apks     # connect them
```

It knows Claude Code, Codex, the Claude desktop app, Cursor, VS Code, Windsurf, Gemini CLI and OpenCode. For any other agent that supports MCP:

```json
{"mcpServers": {"kexasim": {"command": "/Users/YOU/.local/bin/kexasim", "args": ["mcp", "--apps", "/Users/YOU/my-apks"]}}}
```

The agent's main tools are `act` (tap, type, read the screen), `test` (run flows), `logs`, and `ready`, which says whether the app must be built again.

## Help

[Report a problem or an app that does not run](https://github.com/KEXALO/KexaSim/issues/new/choose), or see [how to help](CONTRIBUTING.md). Do not attach private apps or data.

## Credit and licence

KexaSim's engine is based on [apksim](https://github.com/aglose/apksim) (Apache 2.0). Thank you to its authors.

KexaSim is made and owned by [KEXALO](https://kexalo.com). It is free to use, also at work, but it is not open source: you may not sell it or publish it again. See [LICENSE.txt](LICENSE.txt). It includes software made by others under their own licences; the download lists them all.
