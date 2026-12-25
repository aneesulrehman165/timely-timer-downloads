#!/bin/sh
# Timely Linux installer: downloads and verifies the latest public amd64 DEB.
set -eu

RELEASE_API="https://api.github.com/repos/aneesulrehman165/timely-timer-downloads/releases/latest"
RELEASES_PAGE="https://github.com/aneesulrehman165/timely-timer-downloads/releases"

say() { printf '%s\n' "$*"; }
fail() { say "Timely installer: $*" >&2; exit 1; }

[ "$(id -u)" -ne 0 ] || fail "Run this as your normal user, not as root."
command -v curl >/dev/null 2>&1 || fail "curl is required."
command -v python3 >/dev/null 2>&1 || fail "python3 is required."
command -v sudo >/dev/null 2>&1 || fail "sudo is required to install the Debian package."
command -v dpkg >/dev/null 2>&1 || fail "This installer requires a Debian-based Linux distribution."

case "$(uname -m)" in
    x86_64|amd64) ;;
    *) fail "This release currently supports 64-bit x86 (amd64) Linux only." ;;
esac

TMP_DIR="$(mktemp -d)"
cleanup() { rm -rf "$TMP_DIR"; }
trap cleanup EXIT HUP INT TERM

say ""
say "  TIMELY — Linux installer"
say "  Looking up the latest official release..."
say ""

if ! curl -fsSL --retry 2 "$RELEASE_API" -o "$TMP_DIR/release.json"; then
    fail "No public Timely release is available yet, or GitHub could not be reached. Check: $RELEASES_PAGE"
fi

ASSET_URLS="$(python3 - "$TMP_DIR/release.json" <<'PY'
import json
import re
import sys

with open(sys.argv[1], "r", encoding="utf-8") as stream:
    release = json.load(stream)

assets = release.get("assets", [])
pattern = re.compile(r"^timely_[0-9]+\\.[0-9]+\\.[0-9]+_amd64\\.deb$")
package = next((a for a in assets if pattern.match(a.get("name", ""))), None)
checksums = next((a for a in assets if a.get("name") == "SHA256SUMS.txt"), None)

if not package or not checksums:
    raise SystemExit("The latest release is missing its amd64 DEB or SHA256SUMS.txt asset.")

print(package["name"])
print(package["browser_download_url"])
print(checksums["browser_download_url"])
PY
)" || fail "The latest release does not contain the expected Debian package and checksum."

PACKAGE_NAME="$(printf '%s\n' "$ASSET_URLS" | sed -n '1p')"
PACKAGE_URL="$(printf '%s\n' "$ASSET_URLS" | sed -n '2p')"
CHECKSUM_URL="$(printf '%s\n' "$ASSET_URLS" | sed -n '3p')"

[ -n "$PACKAGE_NAME" ] && [ -n "$PACKAGE_URL" ] && [ -n "$CHECKSUM_URL" ] ||
    fail "Could not read the release download links."

say "Downloading $PACKAGE_NAME..."
curl -fL --retry 3 "$PACKAGE_URL" -o "$TMP_DIR/$PACKAGE_NAME" ||
    fail "Could not download the Debian package."
curl -fL --retry 3 "$CHECKSUM_URL" -o "$TMP_DIR/SHA256SUMS.txt" ||
    fail "Could not download the checksum file."

say "Verifying package checksum..."
(
    cd "$TMP_DIR"
    sha256sum -c SHA256SUMS.txt
) || fail "Checksum verification failed. The package will not be installed."

say ""
say "Installing Timely..."
sudo apt install -y "$TMP_DIR/$PACKAGE_NAME"

say ""
say "Timely installation finished."
say "Open it from your Applications menu or run: timely"
