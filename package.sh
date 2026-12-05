#!/bin/sh
# Builds the installable bundles for "Meu OPL" (USB/SD and memory card).
#
# Usage: . ./ps2env.sh && make release IGS=1 PADEMU=1 RTL=1 && ./package.sh
#
# Optional environment variables:
#   WIDESCREEN_CHEATS_DIR  local cache of the widescreen cheat collection
#   SKIP_WIDESCREEN_CHEATS  set to 1 to skip the widescreen cheat collection

set -e

ROOT=$(cd "$(dirname "$0")" && pwd)
PACKAGE="$ROOT/package"

WIDESCREEN_CHEATS_REPO="https://github.com/madmodder123/OpenPS2Loader_Widescreen_Cheats.git"
WIDESCREEN_CHEATS_DIR="${WIDESCREEN_CHEATS_DIR:-$ROOT/.cache/widescreen-cheats}"

rm -rf "$PACKAGE"
mkdir -p "$PACKAGE/usb" "$PACKAGE/memory-card"

# Widescreen cheat collection (one .cht per game ID, e.g. SLUS_971.08.cht)
if [ "$SKIP_WIDESCREEN_CHEATS" != "1" ]; then
    if [ ! -d "$WIDESCREEN_CHEATS_DIR" ]; then
        echo "Fetching widescreen cheats..."
        mkdir -p "$(dirname "$WIDESCREEN_CHEATS_DIR")"
        git clone --depth 1 "$WIDESCREEN_CHEATS_REPO" "$WIDESCREEN_CHEATS_DIR"
    fi
fi

for target in usb memory-card; do
    # On the memory card the loader lives inside the OPL folder (mc0:/OPL/),
    # while on USB/SD it goes directly in the device root.
    if [ "$target" = "memory-card" ]; then
        BASE="$PACKAGE/$target/OPL"
    else
        BASE="$PACKAGE/$target"
    fi

    mkdir -p "$BASE/CD" \
             "$BASE/DVD" \
             "$BASE/VMC" \
             "$BASE/CFG" \
             "$BASE/ART" \
             "$BASE/THM" \
             "$BASE/LNG" \
             "$BASE/CHT" \
             "$BASE/APPS"

    cp "$ROOT/OPNPS2LD.ELF" "$BASE/"
    cp "$ROOT"/lng/*.lng "$BASE/LNG/"
    cp -r "$ROOT"/themes/thm_* "$BASE/THM/"
    cp "$ROOT/cht/README.txt" "$BASE/CHT/"
    cp "$ROOT/CREDITS" "$ROOT/README.md" "$BASE/"

    if [ "$SKIP_WIDESCREEN_CHEATS" != "1" ] && [ -d "$WIDESCREEN_CHEATS_DIR" ]; then
        cp "$WIDESCREEN_CHEATS_DIR"/*.cht "$BASE/CHT/"
    fi
done

cd "$PACKAGE/usb" && zip -r ../MeuOPL-USB.zip . -x ".*" > /dev/null
cd "$PACKAGE/memory-card" && zip -r ../MeuOPL-MC.zip . -x ".*" > /dev/null

echo "Packages created:"
ls -la "$PACKAGE"/*.zip
