# KexaSim for the MCP Registry

A small connector (MCPB) that starts the KexaSim already installed on the Mac. It downloads nothing.

- `package/`: what goes into the `.mcpb` file.
- `server.json`: the registry entry.
- `./build.sh`: packs the file and writes its checksum into `server.json`.

## To publish
1. Run `./build.sh` once. Every build has a different checksum, so upload the very file it made and do not build again.
2. Attach `kexasim-0.2.1.mcpb` to the GitHub release named in `server.json`, and commit `server.json`.
3. Merge to `main`, then start **Actions → Publish to the MCP Registry → Run workflow**. It checks the released file
   against `server.json` first. It signs in with GitHub's own identity, so no token is needed. A published version cannot
   be changed, only replaced by a new one.

For a later release, change the version in `manifest.json` and `server.json`, and the address in `server.json`.
