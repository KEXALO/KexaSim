<img src="icon.png" width="112" alt="">

# KexaSim

Run and test Android apps on a Mac without an emulator: in a window, from test flows, or from any AI agent.

- **For people:** open an APK in a phone window, up to four phones at once.
- **For tests:** run flows written in YAML, in the Maestro style.
- **For AI agents:** an MCP server that opens apps, taps, types, reads the screen, and shows the app's logs and API calls.

It is for testing apps you trust. It is not Android, and some apps will not run.

## Install

Needs a Mac with Apple Silicon, macOS 14.4 or later, and about 1.5 GB free while installing (550 MB after). No Android SDK, Xcode, Java or Python.

```sh
curl -fsSL https://raw.githubusercontent.com/KEXALO/KexaSim/main/install.sh | sh
```

It downloads KexaSim, compares its checksum, and installs it in your home folder, without `sudo`. [Read the script](install.sh) first if you like. Run it again to update. `kexasim uninstall` removes it.

Prefer an app? Download the `.dmg` from [Releases](https://github.com/KEXALO/KexaSim/releases/latest), drag KexaSim to Applications and open it. Its first window installs the commands and connects your AI tools. KexaSim is not signed by Apple yet, so macOS stops the first start: open System Settings > Privacy & Security and choose **Open Anyway**. The command above does not have this step.

## Use

```sh
kexasim doctor                                        # is everything ready?
kexasim open my-app.apk                               # the app in a phone window
kexasim test my-flow.yaml --trusted-apk my-app.apk    # run a test flow
```

Apps have no internet until you add `--internet`. The full guide is [GUIDE.md](GUIDE.md).

## Use it from an AI agent

Give your agent this repository's link and say "install KexaSim and test my app". It finds what to do in [AGENTS.md](AGENTS.md).

Or connect it yourself. The folder after `--apps` holds the APKs the agent may open, in subfolders too:

```sh
kexasim connect                          # the AI tools found on this Mac
kexasim connect all --apps ~/my-apks     # connect them
```

It knows Claude Code, Codex, the Claude desktop app, Cursor, VS Code, Windsurf, Gemini CLI and OpenCode. Any other agent that supports MCP:

```json
{"mcpServers": {"kexasim": {"command": "/Users/YOU/.local/bin/kexasim", "args": ["mcp", "--apps", "/Users/YOU/my-apks"]}}}
```

## Limits

[RELEASE_NOTES.md](RELEASE_NOTES.md) lists what does not work yet. Found a problem? [Open an issue](https://github.com/KEXALO/KexaSim/issues). Do not attach private apps or data.

## Licence

KexaSim is owned by KEXALO and free to use, also at work. You may not sell it or publish it again. See [LICENSE.txt](LICENSE.txt). It includes software made by others under their own licences, among them [apksim](https://github.com/aglose/apksim) (Apache 2.0). The download lists them all.
