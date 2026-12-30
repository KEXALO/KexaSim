# KexaSim guide

The command is `kexasim`. `macdroid`, its old name, still works, and some folders keep that name.

## The window
`kexasim open` shows your saved phones, `kexasim open app.apk` one app. `--size galaxy-s24` or
`--size 1080x2400@2.75` (width x height @ density) picks a screen.

- **Left:** running and saved phones, and sets. Plus adds a phone. Up to four run at once.
- **Under each phone:** Back, Home and Restart, for that phone only.
- **Right:** dark mode, language, text size, layout lines, rotation, pictures, app file, size, permissions,
  internet, a local server and links, for one phone or all running ones.
- **Arrows at the top:** the phone only, without the lists.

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

The agent gets `act` (do steps, read the screen), `test` and `logs`. `kexasim agent --apps DIR` is the same
without MCP. Add `"--internet"` to `args` if the apps may reach the internet.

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

## Where things are
| Place | What |
|---|---|
| `~/.local/share/kexasim` | the program, and results of test runs |
| `~/.local/bin/kexasim`, `macdroid` | two links to the same command |
| `~/Library/Caches/macdroid` | session files |
| `~/.config/macdroid` | your saved phones, their app data, and recordings |
| `~/Pictures` | screenshots you take in the window |

`kexasim uninstall` removes the first three and disconnects your AI tools.
