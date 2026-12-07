#!/usr/bin/env bash
set -euo pipefail

if ! command -v psp-config >/dev/null 2>&1; then
  echo "PSPSDK not found. Install PSPSDK and add its bin directory to PATH."
  exit 1
fi

make clean || true
make
test -f EBOOT.PBP
echo "Build successful: EBOOT.PBP"
