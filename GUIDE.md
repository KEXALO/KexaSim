# KexaSim guide

The command is `kexasim`. `macdroid`, its old name, still works, and some folders keep that name.

## The window
Open KexaSim, or run `kexasim open`. The list on the left has three pages. `kexasim open app.apk` opens one app at once, and
`--size galaxy-s24` or `--size 1080x2400@2.75` (width x height @ density) picks a screen.

- **Projects:** the apps you are building. Open a project's folder, and KexaSim shows whether it is built and opens it on a
  phone. New app with AI, Add a feature, Test this app and Check the design write a message you paste to your own AI.
  KexaSim itself has no AI and sends nothing.
- **Apps:** APKs you added. Each gets its own phone, keeps its data and opens offline. An app's menu has updates, backups,
  storage, and a second phone with separate data.
- **Devices:** your saved phones and sets. Up to four phones run at once in the window.

A phone can be in the window or float on the desktop without one; the arrows move it. Drag a floating phone by its
bar and resize it at its edge. Under each phone are Back, Home, Restart and sound. On the right are dark mode, language, text size, layout
lines, rotation, pictures, app file, size, permissions, internet, a local server and links, for one phone or all
running ones.

A rebuilt APK at the same path is picked up and keeps the app's data. Closing the window stops its phones; saved
phones keep their data.

## Record a test
Press the round button, use the app with made-up data, stop, and give it a name. Play it on one phone or on all.
The file is in `~/.config/macdroid/recordings` and also runs with `kexasim test`. It repeats what you did; add
`assertVisible` lines for what you expect to see. Typing in a password field stops the recording and saves nothing.

## Flows
A flow is a YAML file of steps, in the Maestro style:

    appId: com.example.app
    ---
    - launchApp
    - tapOn: "Add"
    - assertVisible: "Count 1"

`kexasim test flow.yaml --trusted-apk app.apk` runs it, or every flow in a folder, and reports as JSON and JUnit.
A step KexaSim cannot do fails with its name.

## AI agents (MCP)
`kexasim connect` lists the AI tools on this Mac. `kexasim connect all --apps ~/my-apks` connects them, or name some, like
`kexasim connect claude codex --apps ~/my-apks`; `--remove` undoes it. The window does the same: KexaSim menu, Connect Your AI.
Restart the AI tool afterwards. For any other one, add to your agent's MCP settings, with full paths:

    {"mcpServers": {"kexasim": {"command": "/Users/YOU/.local/bin/kexasim",
                                "args": ["mcp", "--apps", "/Users/YOU/my-apks"]}}}

If an AI tool still has an entry from the first versions, named `macdroid`, `kexasim connect` shows it beside the new
one with its folders. `kexasim connect all --remove-old` removes it only where the new entry allows the same.

The agent gets `act` (do steps, read the screen), `test`, `logs` and `ready`. `kexasim agent --apps DIR` is the same
without MCP. Add `"--internet"` to `args` if the apps may reach the internet.

`ready` answers, before a build, whether one is needed. `kexasim ready ~/my-app` does the same in Terminal. It finds the
project's APK, looks at what changed since it was written, and names the least work that still tests the current code:
use the APK again, load the new JavaScript from Metro, or one incremental build with its command. It runs nothing and
reads no file's text except the project's settings. With several apps in a project it asks for `--module`. It says to use an
APK again only with proof: the build tool's own note beside it, and no file that changed, came or went since. An APK copied
from elsewhere has none, so it says to build. After an edit that changes nothing in the app, such as a comment, it goes on saying
so, and that build ends at once. It cannot see files that Git ignores (a few common ones are checked) or edits made while a build was
running. `kexasim builds` lists the APKs opened before and `--clear` forgets them.

`logs` shows what the app printed (console, `Log`, errors) since the last call. With `requests` it lists the app's API
calls with status and time, and with `request` one call's headers and body. Sign-in headers and cookies are hidden;
bodies are not, so use made-up accounts. Calls that fail are also named in the reply to `act`. A flow that fails
saves `log.txt` and `requests.json` beside its picture.

## Saved phones from the command line
`kexasim devices add NAME app.apk`, then `start`, `stop`, `list`, `remove`. `kexasim devices set PAIR A B` groups
phones that start together.

## Internet and servers on your Mac
Apps have no internet until you allow it: the Internet switch in the window, or `--internet` with `test`,
`agent`, `mcp` and `devices add` (not with `open`). An app with internet can also reach other devices on your network, but not this
Mac's own services. To reach a server you run on this Mac, name its port: `--port 3000` with `open` and `test`,
`--allow-port 3000` with `agent` and `mcp`. A React Native debug build also needs `--metro-port 8081`.

## Updates
KexaSim looks for a new version once a day, when you use it, and says so once. It only reads the public release list on
GitHub, and sends nothing about you, your projects or your apps. It never installs anything by itself.

| Command | What it does |
|---|---|
| `kexasim version` | this version, the installed one and the newest known; `--json` for programs |
| `kexasim update --check` | looks now |
| `kexasim update` | downloads, checks the signature, installs and tries the new version; puts the old one back if that fails |
| `kexasim update --to 0.3.0` | goes to that version, also an older one |
| `kexasim update --channel beta` | also offers test versions; `stable` goes back |
| `kexasim update --auto off` | stops the daily look |

A download that breaks off goes on where it stopped. Open phones, running tests and connected AI tools keep the version
they started with, so an update does not stop them. Restart your AI tool, or its kexasim connection, to use the new one.
Tests need no internet and no update.

## Uninstall
`kexasim uninstall` shows what it will remove and asks before it does. App data and backups stay unless you choose to
delete them too. Recordings, saved phones, test results and imported APKs always stay. Close open phones first. If you
installed from the disk image, also move KexaSim from Applications to the Trash.
