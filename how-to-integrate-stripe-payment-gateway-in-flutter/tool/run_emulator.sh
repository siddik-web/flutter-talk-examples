#!/usr/bin/env bash
# Emulator-only run: Auth on 10.0.2.2:9099, Functions on 10.0.2.2:5001.
# Start the Firebase emulators first:  firebase emulators:start --only auth,functions
# Reads STRIPE_PUBLISHABLE_KEY from .env (never printed). Needs functions/.secret.local
# (the secret key, gitignored) for the Functions emulator.
set -euo pipefail
cd "$(dirname "$0")/.."
pk=$(grep '^STRIPE_PUBLISHABLE_KEY=' .env | head -n1 | cut -d= -f2- | tr -d '\r ')
if [ -z "$pk" ]; then echo "STRIPE_PUBLISHABLE_KEY missing in .env" >&2; exit 1; fi
exec flutter run \
  --dart-define=USE_FIREBASE_EMULATOR=true \
  --dart-define=STRIPE_PUBLISHABLE_KEY="$pk" "$@"
