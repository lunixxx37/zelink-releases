#!/bin/sh
# Zelink – one-command installer.
#
#   curl -fsSL https://raw.githubusercontent.com/lunixxx37/zelink-releases/main/get.sh | sh
#
# Finds the latest release, downloads the package, checks it against its SHA-256 file, unpacks it into a
# temporary folder and runs the package's own install.sh. It installs for your user only and needs no root
# rights. Your save game is never touched. Run it again later to update.
#
# Options (environment variables):
#   ZELINK_PACKAGE=/path/to/zelink-x.y.z-bN.tar.gz   install from a package you already downloaded
#   ZELINK_START=0                                    do not start the game afterwards
#   ZELINK_TMP=/some/folder                           work there instead of ~/.cache (about 1.5 GB, removed afterwards)
set -eu

REPO="lunixxx37/zelink-releases"
say()  { printf '%s\n' "$*"; }
fail() { printf 'Zelink installer: %s\n' "$*" >&2; exit 1; }

# everything lives in a function, so a download that breaks off halfway cannot run half a script
main() {
    [ "$(uname -s)" = "Linux" ] || fail "Zelink is currently available for Linux only."
    for tool in tar python3 sha256sum; do
        command -v "$tool" >/dev/null 2>&1 || fail "'$tool' was not found. Please install it first."
    done
    command -v qs >/dev/null 2>&1 || fail "Quickshell (the 'qs' command) was not found. Install Quickshell first: https://quickshell.org"
    [ -n "${HYPRLAND_INSTANCE_SIGNATURE:-}" ] || say "Note: you do not seem to be running Hyprland. Zelink needs it to find your windows."

    # Work in the cache folder, not in /tmp: /tmp is often a RAM disk and too small for download plus unpacking.
    CACHE="${ZELINK_TMP:-${XDG_CACHE_HOME:-$HOME/.cache}}"
    mkdir -p "$CACHE" || fail "cannot create $CACHE."
    FREE="$(df -Pk "$CACHE" 2>/dev/null | awk 'NR==2 {print $4}')"
    if [ -n "$FREE" ] && [ "$FREE" -lt 1500000 ]; then
        fail "not enough free space in $CACHE (about 1.5 GB are needed while installing). Free some space, or set ZELINK_TMP to another folder."
    fi
    WORK="$(mktemp -d "$CACHE/zelink-install.XXXXXX")"
    trap 'rm -rf "$WORK"' EXIT INT TERM

    if [ -n "${ZELINK_PACKAGE:-}" ]; then
        [ -f "$ZELINK_PACKAGE" ] || fail "$ZELINK_PACKAGE does not exist."
        cp "$ZELINK_PACKAGE" "$WORK/"
        [ -f "$ZELINK_PACKAGE.sha256" ] && cp "$ZELINK_PACKAGE.sha256" "$WORK/"
        FILE="$(basename "$ZELINK_PACKAGE")"
    else
        command -v curl >/dev/null 2>&1 || fail "'curl' was not found. Please install it first."
        say "Looking for the latest Zelink release ..."
        curl -fsSL "https://api.github.com/repos/$REPO/releases/latest" -o "$WORK/release.json" \
            || fail "could not reach GitHub, or there is no published release yet."
        URLS="$(python3 -I -c '
import json, sys
for a in json.load(open(sys.argv[1])).get("assets", []):
    n, u = a.get("name", ""), a.get("browser_download_url", "")
    if n.startswith("zelink-") and (n.endswith(".tar.gz") or n.endswith(".tar.gz.sha256")) and u.startswith("https://github.com/"):
        print(n, u)
' "$WORK/release.json")"
        FILE="$(printf '%s\n' "$URLS" | awk '$1 ~ /\.tar\.gz$/ {print $1; exit}')"
        [ -n "$FILE" ] || fail "the latest release has no package attached."
        printf '%s\n' "$URLS" | while read -r name url; do
            [ -n "$name" ] || continue
            say "Downloading $name ..."
            case "$name" in
                *.sha256) curl -fsSL "$url" -o "$WORK/$name" ;;
                *)        curl -fL --progress-bar "$url" -o "$WORK/$name" ;;
            esac
        done
    fi

    cd "$WORK"
    if [ -f "$FILE.sha256" ]; then
        sha256sum -c "$FILE.sha256" >/dev/null 2>&1 || fail "the download does not match its checksum. Nothing was installed; please try again."
        say "Checksum is fine."
    else
        say "Note: no checksum file next to the package, so it was not verified."
    fi

    tar -xzf "$FILE"
    DIR="${FILE%.tar.gz}"
    [ -x "$DIR/install.sh" ] || fail "the package looks broken (no install.sh inside)."

    RUNNING=0
    pgrep -f 'qs -c (link|zelda)$' >/dev/null 2>&1 && RUNNING=1
    if [ "$RUNNING" = 1 ] && [ -x "$HOME/.local/bin/zelink" ]; then
        "$HOME/.local/bin/zelink" stop
        sleep 1
    fi

    sh "$DIR/install.sh" || fail "the installation did not finish (see the message above). Nothing else was changed."

    if [ "${ZELINK_START:-1}" != 0 ]; then
        "$HOME/.local/bin/zelink" start
        say "Zelink is running. Move the mouse over the hero to begin."
    fi
}

main "$@"
