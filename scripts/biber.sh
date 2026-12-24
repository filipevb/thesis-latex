#!/bin/sh
# Runs biber. Some TeX Live 2025 installations on macOS fail with "extracting arm64
# binary with lipo failed"; in that case the arm64 binary is extracted to a temporary
# folder and used instead. Elsewhere this behaves like plain biber.
B="${TMPDIR:-/tmp}/biber-arm64"
if [ -x "$B" ]; then exec "$B" "$@"; fi
if biber "$@"; then exit 0; fi
if [ "$(uname -s)" = "Darwin" ] && command -v lipo >/dev/null 2>&1; then
  echo "biber.sh: trying the arm64 binary extracted with lipo" >&2
  lipo -thin arm64 -output "$B" "$(readlink -f "$(command -v biber)")" && exec "$B" "$@"
fi
exit 1
