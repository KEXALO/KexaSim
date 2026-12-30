#!/bin/sh
# Starts the MCP server of the KexaSim that is installed on this Mac. Downloads nothing.
# $1: folder with the APKs the AI may open. $2: "true" lets the apps reach the internet.
set -eu
kexasim=$HOME/.local/bin/kexasim
if [ ! -x "$kexasim" ]; then
  echo "KexaSim is not installed. Get it at https://kexalo.com/products/kexasim/download, then try again." >&2
  exit 1
fi
if [ ! -d "${1:-}" ]; then
  echo "KexaSim: choose the folder with your APKs in this extension's settings." >&2
  exit 1
fi
if [ "${2:-false}" = true ]; then exec "$kexasim" mcp --apps "$1" --internet; fi
exec "$kexasim" mcp --apps "$1"
