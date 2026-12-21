#!/usr/bin/env bash
# Build the app at $1 (path to a checked-out tag), boot a simulator, launch it,
# and check it is still running after a few seconds.
set -euo pipefail
APP_DIR="$1"
PROJ="$APP_DIR/MusicApp/MusicApp.xcodeproj"
OUT="${2:-build}"

xcodebuild -project "$PROJ" -scheme MusicApp -sdk iphonesimulator \
  -destination 'generic/platform=iOS Simulator' -derivedDataPath "$OUT" \
  CODE_SIGNING_ALLOWED=NO build | tail -n 25

APP=$(find "$OUT/Build/Products" -maxdepth 2 -name '*.app' -path '*iphonesimulator*' | head -n 1)
BUNDLE_ID=$(/usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "$APP/Info.plist")
echo "Built $APP ($BUNDLE_ID)"

UDID=$(xcrun simctl list devices available -j | python3 -c '
import json,sys
d=json.load(sys.stdin)["devices"]
for rt,devs in sorted(d.items(), reverse=True):
    for x in devs:
        if x["name"].startswith("iPhone"):
            print(x["udid"]); sys.exit()
')
echo "Simulator $UDID"
xcrun simctl boot "$UDID" || true
xcrun simctl bootstatus "$UDID" -b >/dev/null
xcrun simctl install "$UDID" "$APP"
xcrun simctl launch "$UDID" "$BUNDLE_ID"
sleep 8
xcrun simctl io "$UDID" screenshot "$OUT/launch.png" || true

LINE=$(xcrun simctl spawn "$UDID" launchctl list | grep "$BUNDLE_ID" || true)
echo "launchctl: $LINE"
PID=$(echo "$LINE" | awk '{print $1}')
if [[ -z "$PID" || "$PID" == "-" ]]; then
  echo "FAIL: app is not running after 8 seconds (it crashed or quit)"
  exit 1
fi
echo "PASS: app still running (pid $PID)"
