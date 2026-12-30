#!/bin/sh
# Packs the connector and writes its checksum into server.json. Publishes nothing.
set -eu
cd "$(dirname "$0")"
version=$(/usr/bin/plutil -extract version raw -o - package/manifest.json)
file=kexasim-$version.mcpb
cp ../LICENSE.txt package/LICENSE.txt
pnpm dlx @anthropic-ai/mcpb@2.1.2 validate package/manifest.json
pnpm dlx @anthropic-ai/mcpb@2.1.2 pack package "$file"
sum=$(/usr/bin/shasum -a 256 "$file" | /usr/bin/cut -d' ' -f1)
/usr/bin/sed -i '' -E "s/(\"fileSha256\": \")[0-9a-f]{64}/\1$sum/" server.json
echo "$sum  $file"
