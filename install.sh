#!/bin/sh
# Installs KexaSim in your home folder, without sudo: downloads it, compares its checksum, runs its own installer.
# https://github.com/KEXALO/KexaSim
set -eu
VERSION=0.2.0

fail() { echo "KexaSim: $*" >&2; exit 1; }

main() {
  name=KexaSim-$VERSION-mac-arm64.zip
  from=${KEXASIM_FROM:-https://github.com/KEXALO/KexaSim/releases/download/v$VERSION}

  [ "$(/usr/bin/uname -s)" = Darwin ] || fail "unsupported_system: it runs on a Mac only."
  [ "$(/usr/sbin/sysctl -n hw.optional.arm64 2>/dev/null || echo 0)" = 1 ] || fail "unsupported_mac: it needs Apple Silicon."
  system=$(/usr/bin/sw_vers -productVersion)
  major=${system%%.*}; rest=${system#*.}; minor=${rest%%.*}
  [ "$major" -gt 14 ] || { [ "$major" -eq 14 ] && [ "$minor" -ge 4 ]; } ||
    fail "unsupported_macos: it needs macOS 14.4 or later, this is $system."

  folder=$(/usr/bin/mktemp -d "${TMPDIR:-/tmp}/kexasim.XXXXXX")
  trap '/bin/rm -rf "$folder"' EXIT
  trap 'exit 1' HUP INT TERM
  free=$(/bin/df -k "$HOME" | /usr/bin/awk 'NR==2 {print int($4 / 1024)}')
  [ "$free" -ge 1500 ] || fail "disk_full: it needs 1500 MB free while installing, there are $free."

  code=$(/usr/bin/curl -sSL --retry 3 -o "$folder/sum" -w '%{http_code}' "$from/$name.sha256") ||
    fail "download_failed: is this Mac online?"
  [ "$code" != 404 ] || fail "not_published: there is no download of version $VERSION yet. See https://github.com/KEXALO/KexaSim"
  [ "$code" = 200 ] || fail "download_failed: the server answered $code."
  echo "Downloading KexaSim $VERSION (about 350 MB)..."
  /usr/bin/curl -fL --retry 3 --progress-bar -o "$folder/$name" "$from/$name" || fail "download_failed: try again."
  want=$(/usr/bin/awk '{print $1; exit}' "$folder/sum")
  have=$(/usr/bin/shasum -a 256 "$folder/$name" | /usr/bin/awk '{print $1}')
  [ "$want" = "$have" ] || fail "wrong_checksum: the download is not the published file. Nothing was installed."

  /usr/bin/ditto -x -k "$folder/$name" "$folder/new" || fail "unpack_failed: is the disk full?"
  "$folder/new/KexaSim-$VERSION/install" > "$folder/log" 2>&1 || { /bin/cat "$folder/log" >&2; fail "install_failed: see above."; }
  "$HOME/.local/bin/kexasim" doctor || fail "installed, but not everything is ready: see the PROBLEM lines above."

  echo
  echo "KexaSim $VERSION is ready: ~/.local/bin/kexasim open my-app.apk"
  case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *) echo "To type just kexasim, add this line to ~/.zshrc:  export PATH=\"\$HOME/.local/bin:\$PATH\"" ;;
  esac
  echo "To connect your AI tools: ~/.local/bin/kexasim connect all --apps FOLDER_WITH_YOUR_APKS"
  echo "Guide: https://github.com/KEXALO/KexaSim/blob/main/GUIDE.md"
}

main "$@"
