#!/usr/bin/env bash
set -euo pipefail

FLUTTER_DIR="${HOME}/flutter"
if [ ! -d "${FLUTTER_DIR}" ]; then
  git clone --depth 1 --branch stable https://github.com/flutter/flutter.git "${FLUTTER_DIR}"
fi
export PATH="${FLUTTER_DIR}/bin:${PATH}"

flutter --version
flutter config --enable-web --no-analytics

cd demo_flutter
flutter pub get

if [ -n "${SERVER_URL:-}" ]; then
  flutter build web --release --dart-define="SERVER_URL=${SERVER_URL}"
else
  flutter build web --release
fi
