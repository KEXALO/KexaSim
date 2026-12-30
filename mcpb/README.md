# KexaSim for the MCP Registry

A small connector (MCPB) that starts the KexaSim already installed on the Mac. It downloads nothing.
Not published yet. Do not merge or upload before KEXALO approves.

- `package/`: what goes into the `.mcpb` file.
- `server.json`: the registry entry.
- `./build.sh`: packs the file and writes its checksum into `server.json`.

## To publish
1. Run `./build.sh` once. Every build has a different checksum, so upload the very file it made and do not build again.
2. Attach `kexasim-0.2.1.mcpb` to the GitHub release named in `server.json`, and commit `server.json`.
3. As an owner of the KEXALO organisation, sign in to `mcp-publisher`. `login github` cannot publish for an organisation
   today; use GitHub Actions or a personal access token. See the
   [registry's guide](https://github.com/modelcontextprotocol/registry/blob/main/docs/modelcontextprotocol-io/authentication.mdx).
4. Run `mcp-publisher publish` in this folder. A published version cannot be changed, only replaced by a new one.

For a later release, change the version in `manifest.json` and `server.json`, and the address in `server.json`.
