#!/bin/sh
# App Store screenshots from the iOS Simulator.
# Usage: sh scripts/ios_screenshots.sh "<simulator name>" <out dir>
#   e.g. sh scripts/ios_screenshots.sh "iPhone 17 Pro Max" store/screenshots/ios/iphone
# Fresh install each run (so no consent form or ads), clean 9:41 status bar.
set -e
NAME="$1"; OUT="$2"; BUNDLE=com.eried.whereiskenny
ID=$(xcrun simctl list devices available | grep -F "    $NAME (" | head -1 | sed -E 's/.*\(([0-9A-F-]{36})\).*/\1/')
[ -n "$ID" ] || { echo "no simulator named $NAME"; exit 1; }
mkdir -p "$OUT"
xcrun simctl boot "$ID" 2>/dev/null || true
xcrun simctl bootstatus "$ID" >/dev/null
xcrun simctl uninstall "$ID" $BUNDLE 2>/dev/null || true
xcrun simctl status_bar "$ID" override --time 9:41 --dataNetwork wifi --wifiMode active --wifiBars 3 \
  --cellularMode active --cellularBars 4 --batteryState charged --batteryLevel 100
xcrun simctl location "$ID" set 69.697476,18.832721

LOG=$(mktemp)
( flutter test integration_test/screenshots_test.dart -d "$ID" > "$LOG" 2>&1; echo "EXIT $?" >> "$LOG" ) &
GRANTED=0; SEEN=0
while :; do
  # Grant location as soon as the app is installed, before it asks.
  if [ $GRANTED = 0 ] && xcrun simctl get_app_container "$ID" $BUNDLE >/dev/null 2>&1; then
    xcrun simctl privacy "$ID" grant location $BUNDLE && GRANTED=1
  fi
  N=$(grep -c "SHOT_\|^EXIT" "$LOG" || true)
  if [ "$N" -gt "$SEEN" ]; then
    grep "SHOT_\|^EXIT" "$LOG" | sed -n "$((SEEN+1)),${N}p" | while read -r a b c d; do
      case "$a $b" in
        *SHOT_LOC*) set -- $(echo "$a $b $c $d" | sed 's/.*SHOT_LOC //'); xcrun simctl location "$ID" set "$1,$2" ;;
        *SHOT_TAKE*) n=$(echo "$a $b $c" | sed 's/.*SHOT_TAKE //' | tr -d ' \r'); sleep 1; xcrun simctl io "$ID" screenshot "$OUT/$n.png" >/dev/null 2>&1; echo "saved $OUT/$n.png" ;;
      esac
    done
    SEEN=$N
  fi
  grep -q "^EXIT\|SHOT_DONE" "$LOG" && { sleep 2; break; }
  sleep 0.3
done
pkill -f "flutter_tools.*screenshots_test" 2>/dev/null || true
xcrun simctl status_bar "$ID" clear
