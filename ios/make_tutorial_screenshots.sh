#!/bin/bash
# Retakes the pictures of docs/tutorial.md in the simulator, from made-up data (never real data).
#
#     ios/make_tutorial_screenshots.sh ["iPhone 18 Pro"]
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DEVICE="${1:-iPhone 18 Pro}"
PYTHON="${PYTHON:-$HOME/miniconda3/envs/budgettracker/bin/python}"
DATA="$(mktemp -d)/demo"
SHOTS="$ROOT/docs/tutorial"

"$PYTHON" "$ROOT/ios/make_demo_data.py" "$DATA"
rm -rf "$SHOTS" && mkdir -p "$SHOTS"

# A tidy status bar: 9:41, full battery and signal
xcrun simctl boot "$DEVICE" 2>/dev/null || true
xcrun simctl bootstatus "$DEVICE" -b >/dev/null
xcrun simctl ui "$DEVICE" appearance light
# A fresh install: no chart choice or hidden categories left over from earlier runs
xcrun simctl uninstall "$DEVICE" EvanRL.ExpenseAnalyzer
xcrun simctl status_bar "$DEVICE" override --time 9:41 --batteryState charged --batteryLevel 100 \
  --cellularBars 4 --wifiBars 3 --dataNetwork wifi

TEST_RUNNER_DATA_FOLDER="$DATA" TEST_RUNNER_SCREENSHOT_DIR="$SHOTS" \
  xcodebuild test -quiet -project "$ROOT/ios/ExpenseAnalyzer.xcodeproj" -scheme ExpenseAnalyzer \
  -destination "platform=iOS Simulator,name=$DEVICE" ${DERIVED_DATA:+-derivedDataPath "$DERIVED_DATA"} \
  -parallel-testing-enabled NO -only-testing:ExpenseAnalyzerUITests/TutorialScreenshots

xcrun simctl status_bar "$DEVICE" clear
# The test skips itself when it can't see the folders; don't report success with no pictures
if ! compgen -G "$SHOTS/*.png" >/dev/null; then
  echo "No pictures were taken: the screenshot tests were skipped" >&2
  exit 1
fi
# Half size keeps the repository small and is still sharp on a screen
for picture in "$SHOTS"/*.png; do
  sips --resampleWidth 600 "$picture" >/dev/null
done
echo "Pictures in $SHOTS"
