#!/bin/sh
# Installs KexaSim in your home folder, without sudo: downloads it, compares its checksum, runs its own installer.
# https://github.com/KEXALO/KexaSim
set -eu
VERSION=0.3.0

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
  echo "Downloading KexaSim $VERSION (about 338 MB)..."
  want=$(/usr/bin/awk '{print $1; exit}' "$folder/sum")
  # What arrived is kept, under the name of its checksum, so a slow line needs no luck: the next try goes on from there.
  kept="$HOME/Library/Caches/kexasim-install"
  file="$kept/$want.zip"
  /bin/mkdir -p "$kept"
  size() { /usr/bin/stat -f %z "$file" 2>/dev/null || echo 0; }
  matches() { [ "$(/usr/bin/shasum -a 256 "$file" 2>/dev/null | /usr/bin/awk '{print $1}')" = "$want" ]; }
  idle=0
  until matches; do
    before=$(size)
    if /usr/bin/curl -fL --connect-timeout 20 --speed-limit 200 --speed-time 45 --progress-bar -C - -o "$file" "$from/$name"; then
      matches && break
      /bin/rm -f "$file"
      fail "wrong_checksum: the download is not the published file. Nothing was installed."
    else
      code=$?
    fi
    if [ "$(size)" -gt "$before" ]; then idle=0; else idle=$((idle + 1)); fi
    # The server refuses to go on from here: 22 is its answer, 33 that it cannot. Start again.
    if [ "$idle" -eq 2 ] && { [ "$code" -eq 22 ] || [ "$code" -eq 33 ]; }; then /bin/rm -f "$file"; fi
    [ "$idle" -lt 4 ] || fail "download_failed: the connection stopped. Run the same command again: it goes on from where it was."
    echo "The connection stopped. Going on from $(($(size) / 1000000)) MB..."
    /bin/sleep $((idle * 2 + 1))
  done

  /usr/bin/ditto -x -k "$file" "$folder/new" || fail "unpack_failed: is the disk full?"
  "$folder/new/KexaSim-$VERSION/install" > "$folder/log" 2>&1 || { /bin/cat "$folder/log" >&2; fail "install_failed: see above."; }
  /bin/rm -rf "$kept"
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
