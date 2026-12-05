#!/bin/sh
# Builds the installable bundles for "Meu OPL" (USB/SD and memory card).
#
# Usage: . ./ps2env.sh && make release IGS=1 PADEMU=1 RTL=1 && ./package.sh

set -e

ROOT=$(cd "$(dirname "$0")" && pwd)
PACKAGE="$ROOT/package"

rm -rf "$PACKAGE"
mkdir -p "$PACKAGE/usb" "$PACKAGE/memory-card"

for target in usb memory-card; do
    mkdir -p "$PACKAGE/$target/CD" \
             "$PACKAGE/$target/DVD" \
             "$PACKAGE/$target/VMC" \
             "$PACKAGE/$target/CFG" \
             "$PACKAGE/$target/ART" \
             "$PACKAGE/$target/THM" \
             "$PACKAGE/$target/LNG" \
             "$PACKAGE/$target/CHT" \
             "$PACKAGE/$target/APPS"

    cp "$ROOT/OPNPS2LD.ELF" "$PACKAGE/$target/"
    cp "$ROOT"/lng/*.lng "$PACKAGE/$target/LNG/"
    cp -r "$ROOT"/themes/thm_* "$PACKAGE/$target/THM/"
    cp "$ROOT/cht/README.txt" "$PACKAGE/$target/CHT/"
    cp "$ROOT/CREDITS" "$ROOT/README.md" "$PACKAGE/$target/"
done

cd "$PACKAGE/usb" && zip -r ../MeuOPL-USB.zip . -x ".*" > /dev/null
cd "$PACKAGE/memory-card" && zip -r ../MeuOPL-MC.zip . -x ".*" > /dev/null

echo "Packages created:"
ls -la "$PACKAGE"/*.zip
