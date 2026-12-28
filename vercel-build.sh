#!/usr/bin/env bash
set -euo pipefail

export CI=true
export FLUTTER_ROOT="${HOME}/flutter"

# Instala Flutter stable si no está disponible en el entorno de build de Vercel
if ! command -v flutter >/dev/null 2>&1; then
  if [ ! -d "${FLUTTER_ROOT}" ]; then
    echo "Instalando Flutter (stable) para compilar Flutter Web..."
    git clone https://github.com/flutter/flutter.git -b stable --depth 1 "${FLUTTER_ROOT}"
  fi
  git config --global --add safe.directory "${FLUTTER_ROOT}" || true
  export PATH="${FLUTTER_ROOT}/bin:${PATH}"
fi

flutter --version
flutter config --no-analytics --enable-web
flutter pub get
flutter build web --release \
  --dart-define=FIREBASE_API_KEY="${FIREBASE_API_KEY:-}" \
  --dart-define=FIREBASE_APP_ID="${FIREBASE_APP_ID:-}" \
  --dart-define=FIREBASE_MESSAGING_SENDER_ID="${FIREBASE_MESSAGING_SENDER_ID:-}" \
  --dart-define=FIREBASE_PROJECT_ID="${FIREBASE_PROJECT_ID:-}"
