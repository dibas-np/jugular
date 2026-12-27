#!/bin/sh
# macOS ties permissions to the signature, so sign with the same identity each time: the first one in
# the keychain, or JUGULAR_IDENTITY. Without one the signature is ad hoc, and macOS asks for the
# permissions again after each build.
set -eu
cd "$(dirname "$0")"
PATH="$HOME/.blood/bin:$PATH"
mode=${1:-}
case $mode in "" | install | release) ;; *) echo "usage: ./build.sh [install | release]" >&2; exit 2 ;; esac
version=$(awk -F'"' '/^    version:/ { print $2 }' package.blood)
if [ "$mode" = release ]; then
    out=build/release kind="Developer ID Application" stamp=--timestamp
else
    out=build kind="" stamp=--timestamp=none
fi
app=$out/Jugular.app
identity=${JUGULAR_IDENTITY:-$(security find-identity -v -p codesigning | awk -v kind="$kind" '$1 ~ /^[0-9]+\)$/ && index($0, kind) { print $2; exit }')}
if [ "$mode" = release ] && [ -z "$identity" ]; then echo "There is no Developer ID in the keychain." >&2; exit 1; fi

rm -rf "$app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
blood pkg fetch
if [ "$mode" = release ]; then blood check src; blood test; fi
blood build jugular.main --release --opt z --lto full -o "$app/Contents/MacOS/jugular"
cp support/Info.plist "$app/Contents/"
for key in CFBundleShortVersionString CFBundleVersion; do plutil -insert "$key" -string "$version" "$app/Contents/Info.plist"; done
cp icon/Jugular.icns icon/menubar.pdf LICENSE support/Licenses.txt "$app/Contents/Resources/"
codesign --force "$stamp" --options runtime --sign "${identity:--}" "$app"
codesign --verify --strict "$app"
echo "Built $app"

if [ "$mode" = install ]; then
    to=/Applications/Jugular.app
    "$app/Contents/MacOS/jugular" --quit 2>/dev/null || true
    for _ in $(seq 25); do pgrep -xq jugular && sleep 0.2; done
    if pgrep -xq jugular; then echo "Jugular does not quit. Stop it, then try again." >&2; exit 1; fi
    rm -rf "$to"
    ditto "$app" "$to"
    open "$to"
    echo "Installed $to"
elif [ "$mode" = release ]; then
    dmg=$out/Jugular.dmg
    rm -f "$dmg"
    uvx dmgbuild@2.0.0 -s support/dmg.py Jugular "$dmg"
    codesign --timestamp --sign "$identity" "$dmg"
    xcrun notarytool submit "$dmg" --keychain-profile "${NOTARY_PROFILE:-jugular}" --wait
    # Without the notary's yes there is no ticket, and this fails.
    xcrun stapler staple "$dmg"
    # The updater takes this one. With the ticket in it, it can check the app without asking Apple.
    xcrun stapler staple "$app"
    rm -f "$out/Jugular.zip"
    ditto -c -k --keepParent "$app" "$out/Jugular.zip"
    # Installed copies accept only this signature, so a wrong one would end all updates.
    rule=$(sed -n 's/^const SIGNER: str = "\(.*\)"$/\1/p' src/updates.blood | tr -d '\\')
    rm -rf "$out/check"
    ditto -x -k "$out/Jugular.zip" "$out/check"
    codesign --verify --strict -R="$rule and notarized" "$out/check/Jugular.app"
    rm -rf "$out/check"
    spctl --assess --type open --context context:primary-signature "$dmg"
    sum=$(shasum -a 256 "$dmg" | cut -d' ' -f1)
    sed -e "s/VERSION/$version/" -e "s/SHA256/$sum/" support/cask.rb > "$out/jugular.rb"
    echo "Made $dmg, $out/Jugular.zip and $out/jugular.rb for version $version"
fi
