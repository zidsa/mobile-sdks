#!/usr/bin/env bash
# Usage: ./run-ios-simulator.sh [store-host] [simulator-name]
#
# The simulator this script boots is shut down when the app exits or you press Ctrl-C: a booted
# iPhone simulator holds a couple of GB until the machine reboots (2026-11-29). A simulator that was
# already running before the script is left alone, and ZID_SIM_KEEP=1 keeps it up on purpose.
set -euo pipefail
cd "$(dirname "$0")"
store="${1:-shop.zid.store}" sim="${2:-iPhone 17 Pro}" dd=.build/ios-sim bundle=sa.zid.storefront.example

booted_here=0
# grep without -q reads to EOF: -q closes the pipe early, simctl takes SIGPIPE and pipefail reads 141 as no match.
if ! xcrun simctl list devices booted | grep -F "  $sim (" >/dev/null; then
  booted_here=1
  xcrun simctl boot "$sim" 2>/dev/null || true
fi
cleanup() {
  if [ "$booted_here" = 1 ] && [ "${ZID_SIM_KEEP:-0}" != "1" ]; then
    if xcrun simctl shutdown "$sim" >/dev/null 2>&1; then echo "shut down $sim"; fi
  fi
}
trap cleanup EXIT
trap 'exit 130' INT TERM
xcodebuild -scheme ZidStorefrontExample -destination "platform=iOS Simulator,name=$sim" -derivedDataPath "$dd" build -quiet
products="$dd/Build/Products/Debug-iphonesimulator" app="$dd/ZidStorefrontExample.app"
rm -rf "$app" && mkdir -p "$app"
cp "$products/ZidStorefrontExample" "$app/" && cp -R "$products/ZidStorefrontExample_ZidStorefrontExample.bundle" "$app/"
plutil -create xml1 "$app/Info.plist"
for kv in CFBundleExecutable=ZidStorefrontExample CFBundleIdentifier=sa.zid.storefront.example CFBundlePackageType=APPL \
          CFBundleShortVersionString=0.1.0 CFBundleVersion=1 MinimumOSVersion=16.0; do
  plutil -insert "${kv%%=*}" -string "${kv#*=}" "$app/Info.plist"
done
plutil -insert UILaunchScreen -dictionary "$app/Info.plist"
codesign -s - --force "$app"
xcrun simctl install "$sim" "$app"
SIMCTL_CHILD_ZID_STORE="$store" SIMCTL_CHILD_ZID_SCRIPTS="${ZID_SCRIPTS:-on}" xcrun simctl launch --terminate-running-process "$sim" "$bundle"

if [ "${ZID_SIM_KEEP:-0}" = "1" ]; then
  echo "$sim stays booted (ZID_SIM_KEEP=1)"
  exit 0
fi
echo "Close the app in the simulator (or press Ctrl-C): the simulator shuts down with this script."
while xcrun simctl spawn "$sim" launchctl list 2>/dev/null | grep -F "$bundle" >/dev/null; do sleep 2; done
